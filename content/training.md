---
title: Training & Workshops
layout: training
description: Hands-on automotive security and hardware hacking workshops by Roald Nefs, provided by Warpnet. On-site in the Netherlands and across Europe.
# The page is built from the fields below by layouts/_default/training.html, and its
# Markdown version by layouts/_default/training.md. Text fields are Markdown.
eyebrow: Provided by Warpnet
lede:
  - Short on slideware, long on probes, packets, and breaking things you actually own.
  - I run hands-on workshops on automotive security and hardware hacking, the kind of sessions I'd want to attend myself. They're tailored to the audience and provided through [Warpnet](https://warpnet.nl), where I'm CTO.
facts:
  - name: Workshops
    text: "[Automotive systems](#hands-on-hacking-automotive-systems) and [hardware hacking](#hands-on-hardware-hacking)"
  - name: Length
    text: From a one-hour talk to a full day in the lab
  - name: Where
    text: On-site in the Netherlands and across Europe. The talk also works remotely
  - name: Cost
    text: Free for community events, travel aside. Companies get a [quote](#faq)
image:
  file: images/training/car-hacking-village-bsides-luxembourg-2026.jpeg
  anchor: Top
  alt: Roald Nefs leaning on a workshop table with instrument clusters and laptops, talking with attendees of the Car Hacking Village.
  caption: "BSides Luxembourg 2026. Photo: DLH"
# The titles are also the anchors that the menu and data/workshops.yaml link to
workshops:
  - title: Hands-on Hacking Automotive Systems
    text: |
      Modern vehicles are computers on wheels. Dozens of ECUs talk over CAN, LIN, and increasingly automotive Ethernet. Yet most engineers, and most security teams, have never put a probe on one. This workshop closes that gap.

      Participants leave able to read live CAN traffic, craft and replay frames, and reason about where the real attack surface lives in a connected vehicle.
    image:
      file: images/training/car-hacking-village-cluster.jpeg
      anchor: Bottom
      alt: A powered Škoda Fabia instrument cluster on a workshop bench beside a laptop running the Car Hacking Village challenges.
      caption: "An instrument cluster on the bench. Photo: DLH"
    learn:
      - How modern vehicle networks work, and where the trust boundaries are (or aren't).
      - Reading and decoding live CAN traffic from a controlled lab bench.
      - Crafting, injecting, and replaying frames using open-source tooling like [WebUSB CAN](https://roaldnefs.github.io/webusb-can/).
      - Walking through realistic attacks on the CAN bus, end to end.
      - "Where to go next: tools, references, and how to build your own bench."
    audience:
      - Security engineers and researchers branching into vehicle systems.
      - Platform and embedded engineers working with CAN-connected hardware.
      - Students and professionals moving into automotive cybersecurity.
    prerequisites: No prior automotive experience required. Comfort with a Linux terminal helps.
    formats:
      - name: 1-hour talk
        style: Lecture + live demo
        text: High-level introduction with live CAN demonstrations
      - name: Half-day workshop
        style: Hands-on lab
        text: Guided CAN sniffing, decoding, and injection on a lab bench
      - name: Full-day technical training
        style: Deep dive
        text: Reverse engineering, attack labs, and a take-home tooling setup
      - name: Car Hacking Village
        url: https://roaldnefs.github.io/car-hacking-village/
        style: Drop-in conference booth
        text: Multi-day village with rotating demos and try-it-yourself stations
    note: All formats are delivered on a controlled lab setup. No production vehicles or shared infrastructure are touched.
  - title: Hands-on Hardware Hacking
    text: |
      Consumer routers, embedded controllers, and IoT devices ship with debug interfaces left open and firmware that was never meant to be read. This workshop teaches you to find those interfaces, talk to them, and pull the firmware off the chip: nothing more exotic than a multimeter, a logic analyzer, and a CH341A programmer.

      Participants leave able to identify and connect to UART debug ports, interact with a live serial console, and dump flash firmware for offline analysis.
    image:
      file: images/posts/2019/12/15/sitecom_03.jpg
      size: 500x375
      anchor: Center
      alt: An opened wireless router on a desk with probes on its serial port, in front of an oscilloscope showing the signal.
      caption: "Finding the serial port of a router. [Read the post](/posts/2019/12/hardware-reverse-a-wireless-router/)"
    learn:
      - Identifying debug headers on a PCB and locating the UART TX, RX, and GND pins using a multimeter and logic analyzer.
      - Measuring and matching voltage levels (3.3 V vs. 5 V) and using logic level converters to avoid damaging target hardware.
      - Connecting a USB-to-UART adapter to get an interactive shell, including root shells on older TP-Link router firmware.
      - Dumping SPI flash firmware with a CH341A programmer for offline analysis.
      - "Where to go next: reading firmware images, extracting filesystems, and what to look for inside."
    audience:
      - Security engineers and researchers new to embedded and hardware targets.
      - Developers working on embedded Linux or IoT products who want to understand the attacker's perspective.
      - Students and professionals moving into hardware or product security.
    prerequisites: No prior hardware experience required. Comfort with a Linux terminal helps.
    formats:
      - name: 1-hour talk
        style: Lecture + live demo
        text: Introduction to hardware attack surfaces with live UART and flash demonstrations
      - name: Half-day workshop
        style: Hands-on lab
        text: Guided UART identification, serial console access, and firmware dumping on real hardware
      - name: Full-day technical training
        style: Deep dive
        text: "End-to-end: find the port, get the shell, dump and analyse the firmware"
    note: All formats use owned, controlled devices. No production systems are touched.
sessions:
  title: Past sessions
  text: Conferences, companies, and community events, besides hardware hacking sessions for the Warpnet team and at meetups. The recorded talks are on the [videos](/videos/) page.
  years:
    - year: 2026
      items:
        - {name: Tozetta, url: "https://www.tozetta.com/", text: Hardware hacking and car hacking workshops}
        - {name: aiGrunn, url: "/videos/#zl8k_aF1VR0", text: Talk on sandboxing coding agents}
        - {name: OrangeCon, text: Car Hacking Village}
        - {name: BSides Luxembourg, url: /bsidesluxembourg.pdf, text: Automotive hacking workshop and Car Hacking Village}
        - {name: BSides Groningen, text: Car Hacking Village}
        - {name: EHGN, url: "/videos/#HH47sE9umsA", text: "Car hacking for beginners, in Dutch"}
    - year: 2025
      items:
        - {name: aiGrunn, url: "/videos/#ii90UM4S5B0", text: "Talk, Teaching AI to Hunt for Vulnerabilities"}
        - {name: J-Fall, url: "/videos/#ujLLlRNcvJ8", text: "Automotive hacking talk, Java edition"}
        - {name: PyGrunn, url: "/videos/#Wnn3krHydwE", text: "Automotive hacking talk, Python edition"}
        - {name: BSides Kraków, text: Automotive hacking talk}
        - {name: OrangeCon, text: Automotive hacking workshop}
        - {name: Cyberbootcamp, text: Automotive hacking workshop for Challenge the Cyber}
        - {name: CJIB, text: Automotive hacking workshop}
        - {name: NLJUG, url: "/videos/#nlmlmfh0YHw", text: "Pwning your Java service, published in January"}
  # Shown when the visitor opens "Earlier sessions"
  earlier:
    - year: 2024
      items:
        - {name: Recorded talk, url: "/videos/#s22WKWZO1Eg", text: An Introduction to Hardware Hacking using Python}
    - year: 2023
      items:
        - {name: Warpnet, text: Hacking Animals for Fun and Profit}
        - {name: Warpnet, text: Create and Deploy SaaS Applications using Azure App Service}
    - year: 2021
      items:
        - {name: KPN, text: Site Reliability Engineering talk}
    - year: 2019
      items:
        - {name: DC3158, text: Software Defined Radio workshop}
        - {name: DUO, text: Talks on postmortems and site reliability engineering}
        - {name: Hanze, text: Guest lecture on SaltStack at the University of Applied Sciences}
booking:
  title: Book a session
  text: |
    Hosting a meetup, internal training day, or a track at your conference? I'd like to hear about it.

    Prefer email? Write to [info@roaldnefs.com](mailto:info@roaldnefs.com) with your audience size and background, the format you have in mind, and a tentative date and location.
faq:
  - question: What does a workshop or talk cost?
    answer: Sessions at community meetups and conferences are free, or cost only my travel expenses. Sessions for companies are quoted per engagement by [Warpnet](https://warpnet.nl), based on the format, group size, and location. [Send a request](/training/#book-a-session) with those details to get a quote.
  - question: Where are the sessions available?
    answer: On-site in the Netherlands and the rest of Europe. The one-hour talk is also available remotely.
  - question: When are the sessions available?
    answer: There is no fixed calendar. Dates are agreed per session, so include a tentative date in your request.
  - question: Who provides the training?
    answer: Roald Nefs, CTO at [Warpnet](https://warpnet.nl), or a colleague from Warpnet. Warpnet also handles booking requests.
---
