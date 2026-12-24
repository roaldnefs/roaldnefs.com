---
title: About Roald Nefs
layout: about
description: Roald Nefs is CTO at Warpnet and Enlite, working on resilience across security, platform engineering, and AI, and a co-organizer of BSides Groningen.
# The page is built from the fields below by layouts/_default/about.html, and its
# Markdown version by layouts/_default/about.md. Text fields are Markdown.
lede:
  - I build software, break it, and work on what makes it hold up.
  - I'm a software engineer with over ten years of experience in security and platform engineering, and CTO at two companies.
portrait:
  image: images/authors/roald-nefs-avatar.webp
  alt: Studio portrait of Roald Nefs in a dark grey sweater, looking to the side against a black background.
role: CTO at Warpnet and Enlite
facts:
  - name: Based in
    text: The Netherlands
  - name: Organizes
    text: BSides Groningen, BSides Amsterdam, and Cloud Native Groningen
  - name: Teaches
    text: Automotive security and hardware hacking
# "style" is split (text beside a photo), companies (data/companies.yaml) or list
sections:
  - title: Background
    style: split
    text: |
      I build things every day, and my other job is breaking into them. The two meet in resilience: knowing how something fails, so it can take a hit and recover. At [Enlite](https://enlite.nl) we build secure and effective software; at [Warpnet](https://warpnet.nl) we secure technology, from code and cloud to hardware.

      Over the past decade I've worked on software engineering, security, and platform engineering at organizations like [DUO](https://duo.nl/), [KPN](https://www.kpn.com/), [CJIB](https://www.cjib.nl/), and [DICTU](https://www.dictu.nl/). My early talks at DUO and KPN were about reliability: keeping production systems running, and learning from failure when they break.

      The question stayed the same, but these days I'm as likely to ask it about a CAN bus or a coding agent. I share what I learn along the way: on [this blog](/posts/), in [talks](/videos/), and in [hands-on workshops](/training/).
    image: images/training/car-hacking-village-bsides-luxembourg-2026.jpeg
    size: 1200x900
    anchor: Top
    alt: Roald Nefs leaning on a workshop table with instrument clusters and laptops, talking with attendees of the Car Hacking Village.
    caption: "Car Hacking Village, BSides Luxembourg 2026. Photo: DLH"
  - title: Where I work
    style: companies
    text: CTO at two companies in the Netherlands.
  - title: What I work on
    style: list
    text: "One question in different fields: what happens when it fails?"
    items:
      - name: Automotive security
        text: Reading, spoofing, and replaying CAN traffic
        url: /posts/2026/01/building-a-car-hacking-test-bench/
      - name: Hardware hacking
        text: Debug ports, serial consoles, and firmware
        url: /posts/2019/12/hardware-reverse-a-wireless-router/
      - name: AI and coding agents
        text: Building with agents, and keeping them in a sandbox
        url: /posts/2026/11/your-coding-agent-runs-as-you/
      - name: Radio and RFID
        text: Software defined radio and animal microchips
        url: /posts/2022/11/spoofing-microchips-used-for-animal-identification/
      - name: Software engineering
        text: Developer tooling and small tools without a build step
        url: /posts/2026/11/slides-as-a-single-html-file/
      - name: Application security
        text: Teaching developers how attackers look at their code
        url: /playground/think-like-an-attacker/
  - title: Speaking
    style: list
    text: A selection of talks. See [all sessions](/training/#past-sessions) or [watch the recordings](/videos/).
    items:
      - name: "--dangerously-skip-permissions"
        text: aiGrunn, 2026
        url: /videos/#zl8k_aF1VR0
      - name: Car hacking for beginners
        text: EHGN, 2026, in Dutch
        url: /videos/#HH47sE9umsA
      - name: Revving Up with Java
        text: J-Fall, 2025
        url: /videos/#ujLLlRNcvJ8
      - name: Python on Wheels
        text: PyGrunn, 2025
        url: /videos/#Wnn3krHydwE
      - name: Site Reliability Engineering
        text: KPN, 2021, slides
        url: /slides/Site_Reliability_Engineering_KPN.pdf
      - name: Learning from Failure
        text: DUO, 2019, slides
        url: /slides/Learning_from_Failure.pdf
  - title: Community
    style: list
    text: Grassroots events for the curious, the technical, and the occasionally reckless.
    items:
      - name: BSides Groningen
        text: Co-organizer
        url: https://bsidesgrunn.org/
      - name: BSides Amsterdam
        text: Co-organizer
        url: https://www.bsidesams.org/
      - name: Cloud Native Groningen
        text: Co-organizer
        url: https://cloudnativegroningen.nl/
      - name: Car Hacking Village
        text: Operator, at conferences across Europe
        url: https://roaldnefs.github.io/car-hacking-village/
  - title: Open source
    style: list
    text: Most of my code lives on [GitHub](https://github.com/roaldnefs). I've also contributed to [SaltStack](https://github.com/saltstack/salt/pulls?q=is%3Apr+author%3Aroaldnefs), [Prometheus](https://github.com/prometheus/client_golang/pulls?q=is%3Apr+author%3Aroaldnefs), and [rfcat](https://github.com/atlas0fd00m/rfcat/pulls?q=is%3Apr+author%3Aroaldnefs).
    items:
      - name: WebUSB CAN
        text: A CAN bus console in a browser tab
        url: https://github.com/roaldnefs/webusb-can
      - name: deckfile
        text: A whole presentation in one HTML file
        url: https://github.com/roaldnefs/deckfile
  - title: Off the keyboard
    style: split
    text: |
      Outside of work, automotive security and hardware hacking are the rabbit holes I keep ending up in. The [workshops](/training/) and the [Car Hacking Village](https://roaldnefs.github.io/car-hacking-village/) both come from that hobby.

      The latest one is a 2002 Mercedes C-Class I rescued from a salvage yard, to turn into a [portable car hacking test bench](/posts/2026/01/building-a-car-hacking-test-bench/). It has just one problem: it won't start.

      Before that I built a device that [rings a doorbell over the air](/posts/2020/01/ding-dong-ditch-using-sdr-and-arduino/), and showed that a [pet's microchip can be spoofed](/posts/2022/11/spoofing-microchips-used-for-animal-identification/) for around €50. I also tinker with electronics and lockpicking. The [Tools](/tools/) page lists what's currently on the bench.
    image: images/posts/2026/01/04/w203.jpeg
    size: 816x544
    anchor: Center
    alt: A black Mercedes-Benz C-Class sedan parked among autumn leaves in front of a hedge.
    caption: The Mercedes-Benz W203, a future test bench.
contact:
  title: Get in touch
  email: info@roaldnefs.com
  text: Email me at [info@roaldnefs.com](mailto:info@roaldnefs.com), or find me on [Mastodon](https://infosec.exchange/@roald) and [GitHub](https://github.com/roaldnefs). My full work history, education, and certifications are on [LinkedIn](https://www.linkedin.com/in/roaldnefs/).
---
