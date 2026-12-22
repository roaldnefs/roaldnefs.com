#!/usr/bin/env bash
# Builds the site into a temporary directory and checks the SEO, GEO and
# analytics output. Usage: scripts/check-seo.sh
set -euo pipefail

cd "$(dirname "$0")/.."
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT

hugo --quiet --destination "$out"
scripts/render-covers.sh "$out"

python3 - "$out" <<'EOF'
import glob, html, json, os, re, struct, sys
from urllib.parse import urlparse

out = sys.argv[1]
failures = []

def check(ok, message):
    if not ok:
        failures.append(message)

def read(path):
    with open(os.path.join(out, path), encoding="utf-8") as f:
        return f.read()

def meta(page, attr, name):
    m = re.search(r'<meta %s="%s" content="([^"]*)"' % (attr, re.escape(name)), page)
    return html.unescape(m.group(1)) if m else None

def json_ld(page):
    blocks = re.findall(r'<script type="application/ld\+json">(.*?)</script>', page, re.S)
    return [json.loads(b) for b in blocks]

def types(page):
    return [b.get("@type") for b in json_ld(page)]

def cover_size(url):
    """Width and height of the cover PNG a preview image URL points at, or None."""
    path = os.path.join(out, urlparse(url or "").path.lstrip("/"))
    if not re.search(r"/covers/[^/]+\.png$", path) or not os.path.isfile(path):
        return None
    with open(path, "rb") as f:
        header = f.read(24)
    if header[:8] != b"\x89PNG\r\n\x1a\n":
        return None
    return struct.unpack(">II", header[16:24])

site_default = meta(read("404.html"), "name", "description")

posts = sorted(glob.glob(os.path.join(out, "posts", "*", "*", "*", "index.html")))
check(len(posts) >= 14, "expected at least 14 posts, found %d" % len(posts))

seen = {}
covers = {}
for path in posts:
    rel = os.path.relpath(path, out)
    page = read(rel)
    desc = meta(page, "name", "description")
    check(desc, "%s: no meta description" % rel)
    check(desc != site_default, "%s: meta description is the site default" % rel)
    check(desc not in seen, "%s: same meta description as %s" % (rel, seen.get(desc)))
    seen[desc] = rel
    check(desc and len(desc) <= 165, "%s: meta description longer than 165 characters" % rel)
    check(meta(page, "property", "og:description") == desc, "%s: og:description differs from meta description" % rel)
    image = meta(page, "property", "og:image")
    check(cover_size(image) == (1200, 630), "%s: og:image is not a 1200x630 generated cover PNG: %s" % (rel, image))
    check(image not in covers, "%s: same og:image as %s" % (rel, covers.get(image)))
    covers[image] = rel
    check(meta(page, "name", "twitter:image") == image, "%s: twitter:image differs from og:image" % rel)
    check(meta(page, "property", "article:published_time"), "%s: no article:published_time" % rel)
    try:
        found = types(page)
        check("BlogPosting" in found, "%s: no BlogPosting JSON-LD" % rel)
        check("BreadcrumbList" in found, "%s: no BreadcrumbList JSON-LD" % rel)
        faq = re.search(r'<section class="prose faq">(.*?)</section>', page, re.S)
        if faq:
            questions = [q for b in json_ld(page) if b.get("@type") == "FAQPage" for q in b["mainEntity"]]
            check(questions and len(questions) == faq.group(1).count("<h3"), "%s: FAQPage JSON-LD does not match the FAQ on the page" % rel)
            check(all(q["name"] and q["acceptedAnswer"]["text"] and "<" not in q["acceptedAnswer"]["text"] for q in questions), "%s: FAQPage JSON-LD has an empty answer or HTML in an answer" % rel)
            check("## Frequently asked questions" in read(os.path.join(os.path.dirname(rel), "index.md")), "%s: FAQ missing from the Markdown version" % rel)
    except ValueError as e:
        check(False, "%s: JSON-LD does not parse: %s" % (rel, e))
    check(os.path.exists(os.path.join(os.path.dirname(path), "index.md")), "%s: no Markdown version" % rel)
    check('type="text/markdown"' in page, "%s: no link to the Markdown version" % rel)

home = read("index.html")
try:
    found = types(home)
    check("WebSite" in found and "Person" in found, "home: WebSite and Person JSON-LD expected, found %s" % found)
    business = [b for b in json_ld(home) if b.get("@type") == "Organization"]
    check(len(business) == 1 and business[0]["name"] == "Warpnet" and len(business[0]["makesOffer"]) == 2, "home: no Organization JSON-LD for Warpnet with two workshops")
    for b in business:
        logo = urlparse(b["logo"]).path.lstrip("/")
        check(os.path.isfile(os.path.join(out, logo)), "home: Organization logo does not exist: %s" % logo)
except ValueError as e:
    check(False, "home: JSON-LD does not parse: %s" % e)
check(meta(home, "property", "og:description") == meta(home, "name", "description"), "home: og:description differs from meta description")
home_image = meta(home, "property", "og:image") or ""
check(home_image.endswith("/covers/overcast.png") and cover_size(home_image) == (1200, 630), "home: og:image is not the 1200x630 hero cover PNG: %s" % home_image)

robots = read("robots.txt")
check("Sitemap: https://roaldnefs.com/sitemap.xml" in robots, "robots.txt: no Sitemap line")
for bot in ("GPTBot", "ClaudeBot", "PerplexityBot", "Google-Extended"):
    check("User-agent: %s" % bot in robots, "robots.txt: no group for %s" % bot)
check("Disallow: /" not in robots, "robots.txt: blocks crawling")

check(os.path.exists(os.path.join(out, "llms.txt")), "llms.txt missing")
if os.path.exists(os.path.join(out, "llms.txt")):
    check("/index.md" in read("llms.txt"), "llms.txt: posts do not link to their Markdown versions")

term = read("categories/hardware-hacking/index.html")
h1 = re.search(r"<h1[^>]*>(.*?)</h1>", term, re.S).group(1).strip()
check(h1 != "Blog", "category page h1 is still 'Blog'")
check(meta(term, "name", "description") != site_default, "category page uses the site default description")

for kind in ("tags", "categories"):
    check(not os.path.exists(os.path.join(out, kind, "index.html")), "/%s/ index page still built" % kind)

not_found = read("404.html")
check(meta(not_found, "name", "robots") == "noindex", "404: no noindex")
check('rel="canonical"' not in not_found, "404: has a canonical link")

for path in glob.glob(os.path.join(out, "**", "*.html"), recursive=True):
    page = read(os.path.relpath(path, out))
    rel = os.path.relpath(path, out)
    default = page.find('gtag("consent", "default"')
    tag = page.find("https://www.googletagmanager.com/gtm.js?id=GTM-WXSC6L3R")
    check(tag != -1, "%s: no Google tag" % rel)
    check(-1 < default < tag, "%s: consent default is not set before the Google tag loads" % rel)
    check('var analyticsConsent = "denied";' in page, "%s: analytics consent does not start as denied" % rel)
check("data-consent" in home, "home: no consent banner")

def text(markup):
    return " ".join(html.unescape(re.sub(r"<[^>]+>", " ", markup)).split())

title = text(re.search(r"<title>(.*?)</title>", home, re.S).group(1))
check(50 <= len(title) <= 60, "home: title is %d characters, expected 50 to 60: %s" % (len(title), title))

headings = [text(h) for h in re.findall(r"<h[1-6][^>]*>(.*?)</h[1-6]>", home, re.S)]
for h in sorted(set(headings)):
    check(headings.count(h) == 1, "home: heading used %d times: %s" % (headings.count(h), h))

for href, body in re.findall(r'<a\s[^>]*href="?(/[^" >]*)"?[^>]*>(.*?)</a>', home, re.S):
    check(len(text(body)) <= 80, "home: link text to %s is longer than 80 characters: %s" % (href, text(body)))

def hreflangs(page):
    return dict(re.findall(r'<link rel="?alternate"? hreflang="?([\w-]+)"? href="?([^" >]+)"?', page))

for rel in ("index.html", os.path.relpath(posts[0], out)):
    page = read(rel)
    canonical = re.search(r'<link rel="?canonical"? href="?([^" >]+)"?', page).group(1)
    check(hreflangs(page) == {"en": canonical, "x-default": canonical}, "%s: hreflang en and x-default should both be the canonical URL" % rel)
check(not hreflangs(not_found), "404: has hreflang links")

for path in glob.glob(os.path.join(out, "**", "*.html"), recursive=True):
    rel = os.path.relpath(path, out)
    page = read(rel)
    if "<head>" not in page:
        continue
    check('name="viewport"' in page or "name=viewport" in page, "%s: no viewport meta" % rel)
    for img in re.findall(r"<img\s[^>]*>", page):
        check(re.search(r"\salt[=\s>]", img), "%s: image without alt attribute: %s" % (rel, img))

for path in posts:
    rel = os.path.relpath(path, out)
    alts = [html.unescape(a) for a in re.findall(r'<img\s[^>]*src="?/images/posts/[^>]*\salt="([^"]+)"', read(rel))]
    for alt in sorted(set(alts)):
        check(len(alt.split()) >= 3, "%s: image alt is too short to describe the image: %s" % (rel, alt))
        check(alts.count(alt) == 1, "%s: image alt used %d times: %s" % (rel, alts.count(alt), alt))

training = read("training/index.html")
booking = re.search(r"<form\s[^>]*data-book-form.*?</form>", training, re.S)
check(booking, "training: no booking form")
if booking:
    booking = booking.group(0)
    check("https://api-eu1.hsforms.com/submissions/v3/integration/submit/145914087/b25f6924-0eaf-4ccf-bd79-d8231c4cc72f" in booking, "training: booking form does not post to the HubSpot form")
    for name in ("email", "firstname", "lastname", "company", "session_format", "session_audience", "session_date_location", "message"):
        check(re.search(r'\sname="?%s[" >]' % name, booking), "training: booking form has no %s field" % name)
check("hsforms.net" not in training, "training: loads a HubSpot script")
check("mailto:info@roaldnefs.com" in training, "training: no email fallback next to the booking form")
training_md = read("training/index.md")
check("<form" not in training_md, "training: Markdown version contains the booking form markup")
check("mailto:info@roaldnefs.com" in training_md, "training: Markdown version has no email address to book by")

services = [b for b in json_ld(training) if b.get("@type") == "Service"]
check(len(services) == 2, "training: expected 2 Service JSON-LD blocks, found %d" % len(services))
for service in services:
    check(service["provider"]["name"] == "Warpnet", "training: %s is not provided by Warpnet" % service["name"])
    anchor = urlparse(service["url"]).fragment
    check(re.search(r'<h2 id="?%s[" >]' % re.escape(anchor), training), "training: no section for the Service URL #%s" % anchor)
training_faq = [q["name"] for b in json_ld(training) if b.get("@type") == "FAQPage" for q in b["mainEntity"]]
check("What does a workshop or talk cost?" in training_faq, "training: FAQPage JSON-LD does not answer what a session costs")
for question in training_faq:
    check("<h3>%s</h3>" % question in training and "### %s" % question in training_md, "training: FAQ question missing from the page or its Markdown version: %s" % question)

check(os.path.exists(os.path.join(out, ".nojekyll")), ".nojekyll missing: GitHub Pages would not serve /.well-known/")
try:
    api = json.loads(read(".well-known/openapi.json"))
    for path, item in api["paths"].items():
        if "get" in item:
            check(os.path.isfile(os.path.join(out, path.lstrip("/"))), "openapi.json: %s does not exist" % path)
    submits = [(item["servers"][0]["url"] + path, item["post"]) for path, item in api["paths"].items() if "post" in item]
    check(len(submits) == 1, "openapi.json: expected one POST operation, found %d" % len(submits))
    if booking and submits:
        url, operation = submits[0]
        check(url in booking, "openapi.json: session request does not go to the booking form's URL")
        schema = operation["requestBody"]["content"]["application/json"]["schema"]
        names = set(schema["properties"]["fields"]["items"]["properties"]["name"]["enum"])
        fields = set(re.findall(r'\sname="?([\w-]+)', booking)) - {"website"}
        check(names == fields, "openapi.json: fields differ from the booking form: %s" % sorted(names ^ fields))
except (OSError, ValueError) as e:
    check(False, "openapi.json: missing or does not parse: %s" % e)
check("/.well-known/openapi.json" in read("llms.txt"), "llms.txt: no link to the OpenAPI description")

video_ids = ("HH47sE9umsA", "ujLLlRNcvJ8", "nlmlmfh0YHw", "Wnn3krHydwE", "s22WKWZO1Eg", "ii90UM4S5B0")
check(os.path.exists(os.path.join(out, "videos", "index.html")), "videos: page missing")
if os.path.exists(os.path.join(out, "videos", "index.html")):
    videos = read("videos/index.html")
    videos_md = read("videos/index.md")
    for video in video_ids:
        check(re.search(r'<button\s[^>]*data-video-id="?%s[" >]' % video, videos), "videos: no play button for %s" % video)
        check("https://www.youtube.com/watch?v=%s" % video in videos, "videos: no YouTube link for %s" % video)
        check(os.path.exists(os.path.join(out, "images", "videos", video + ".jpg")), "videos: no thumbnail for %s" % video)
        check("https://www.youtube.com/watch?v=%s" % video in videos_md, "videos: Markdown version has no link for %s" % video)
    video_cards = re.findall(r'<article class="?card video-card.*?</article>', videos, re.S)
    check(len(video_cards) == len(video_ids) and all("card-summary" in card for card in video_cards), "videos: not every video has a description")
    check("<iframe" not in videos, "videos: a player is embedded before the visitor asks for it")
    check("ytimg.com" not in videos, "videos: thumbnails are loaded from YouTube")
    check("<button" not in videos_md and "<article" not in videos_md, "videos: Markdown version contains the card markup")
check(re.search(r'<a\s[^>]*href="?/videos/[" >]', home), "home: navigation has no link to the videos page")

for f in failures:
    print("FAIL " + f)
print("%d check(s) failed" % len(failures) if failures else "all checks passed")
sys.exit(1 if failures else 0)
EOF
