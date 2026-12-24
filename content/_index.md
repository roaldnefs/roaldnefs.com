---
title: Engineering Resilience — Software and Security by Roald Nefs
description: "Engineering Resilience is the personal blog of Roald Nefs, about how software, hardware, and AI fail, how to limit the damage, and what to learn from it."
# The page is built from the fields below by layouts/index.html. Text fields are Markdown.
headline: Engineering Resilience
lede: Everything fails at some point. A personal blog by Roald Nefs on finding out how, limiting the damage, and getting back up.
note:
  eyebrow: Hi, I'm Roald
  title: Everything breaks.<br>What counts is what’s next.
  text: |
    I build software every day, and my other job is breaking into things.

    One of my first talks was about learning from failure, and that question never went away. You can only make something resilient once you know how it fails. So I take things apart: coding agents, routers, radio signals, and lately a Mercedes that won't start. This is where I write down what I find, including the parts that didn't work.

    By day I'm CTO at [Warpnet](https://warpnet.nl) and [Enlite](https://enlite.nl).
  image: images/authors/roald-nefs-avatar.webp
  alt: Studio portrait of Roald Nefs in a dark grey sweater, looking to the side against a black background.
# A sentence from one of the posts; "post" is a file in content/posts
quote:
  text: Assume the wall fails once, and make sure you hear it.
  post: 2026-11-13-sandboxing-coding-agents
themes:
  eyebrow: What resilience takes
  title: Break, contain, recover
  # "posts" are files in content/posts, "links" are other pages
  steps:
    - name: Break
      title: Find out how it fails
      text: Every system rests on assumptions. Opening up routers, cars, and pet microchips shows which ones don't hold, before someone else finds out.
      image: images/posts/2019/12/15/sitecom_03.jpg
      size: 375x375
      alt: An opened wireless router with probes on its serial port, in front of an oscilloscope.
      posts: [2026-01-04-car-hacking-test-bench, 2022-11-30-spoofing-microchips, 2019-12-15-hardware-re-sitecom]
    - name: Contain
      title: Limit the damage when it does
      text: No wall holds forever. What counts is what sits behind it, whose keys are in reach, and how soon you know that something got through.
      image: images/videos/zl8k_aF1VR0.jpg
      size: 640x640
      anchor: Left
      alt: Roald Nefs at the lectern at aiGrunn, beside a cardboard astronaut and a slide about running a coding agent in Docker.
      posts: [2026-11-13-sandboxing-coding-agents, 2026-12-08-post-quantum-week]
    - name: Recover
      title: Get back up, and learn from it
      text: Write down what happened, without blame, and share it. And practise before it counts, so the first time is not the real one.
      image: images/training/car-hacking-village-bsides-luxembourg-2026.jpeg
      anchor: Top
      alt: Roald Nefs leaning on a workshop table with instrument clusters and laptops, talking with attendees of the Car Hacking Village.
      links:
        - {name: Learning from Failure, text: "Slides on postmortems, DUO, 2019", url: /slides/Learning_from_Failure.pdf}
        - {name: Site Reliability Engineering, text: "Slides, KPN, 2021", url: /slides/Site_Reliability_Engineering_KPN.pdf}
        - {name: Hands-on workshops, text: Practise on real hardware, url: /training/}
  credit: "Car Hacking Village photo: DLH"
topics:
  eyebrow: Browse by topic
  title: The same question, in four fields
  # Shown under the category with the same name in the URL
  questions:
    ai: What can the agent reach?
    hardware-hacking: What did they leave open?
    information-security: What if the wall fails?
    software-engineering: Will it still work next year?
favourites:
  eyebrow: From the archive
  title: Posts worth going back to
talks:
  eyebrow: Rather watch than read?
  title: Talks
  text: Recordings of talks on how cars, hardware, AI, and applications break, and how to defend them.
closing:
  title: What broke on you lately?
  action: Get in touch
  url: /about/#get-in-touch
---
