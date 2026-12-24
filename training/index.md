# Training & Workshops

> Hands-on automotive security and hardware hacking workshops by Roald Nefs, provided by Warpnet. On-site in the Netherlands and across Europe.

Short on slideware, long on probes, packets, and breaking things you actually own.

I run hands-on workshops on automotive security and hardware hacking, the kind of sessions I'd want to attend myself. They're tailored to the audience and provided through [Warpnet](https://warpnet.nl), where I'm CTO.

- Workshops: [Automotive systems](#hands-on-hacking-automotive-systems) and [hardware hacking](#hands-on-hardware-hacking)
- Length: From a one-hour talk to a full day in the lab
- Where: On-site in the Netherlands and across Europe. The talk also works remotely
- Cost: Free for community events, travel aside. Companies get a [quote](#faq)

## Hands-on Hacking Automotive Systems

Modern vehicles are computers on wheels. Dozens of ECUs talk over CAN, LIN, and increasingly automotive Ethernet. Yet most engineers, and most security teams, have never put a probe on one. This workshop closes that gap.

Participants leave able to read live CAN traffic, craft and replay frames, and reason about where the real attack surface lives in a connected vehicle.

### What you'll learn

- How modern vehicle networks work, and where the trust boundaries are (or aren't).
- Reading and decoding live CAN traffic from a controlled lab bench.
- Crafting, injecting, and replaying frames using open-source tooling like [WebUSB CAN](https://roaldnefs.github.io/webusb-can/).
- Walking through realistic attacks on the CAN bus, end to end.
- Where to go next: tools, references, and how to build your own bench.

### Who it's for

- Security engineers and researchers branching into vehicle systems.
- Platform and embedded engineers working with CAN-connected hardware.
- Students and professionals moving into automotive cybersecurity.

No prior automotive experience required. Comfort with a Linux terminal helps.

### Format options

| Duration | Style | What's included |
|:----------|:--------|:-------------|
| **1-hour talk** | Lecture + live demo | High-level introduction with live CAN demonstrations |
| **Half-day workshop** | Hands-on lab | Guided CAN sniffing, decoding, and injection on a lab bench |
| **Full-day technical training** | Deep dive | Reverse engineering, attack labs, and a take-home tooling setup |
| **[Car Hacking Village](https://roaldnefs.github.io/car-hacking-village/)** | Drop-in conference booth | Multi-day village with rotating demos and try-it-yourself stations |

All formats are delivered on a controlled lab setup. No production vehicles or shared infrastructure are touched.

## Hands-on Hardware Hacking

Consumer routers, embedded controllers, and IoT devices ship with debug interfaces left open and firmware that was never meant to be read. This workshop teaches you to find those interfaces, talk to them, and pull the firmware off the chip: nothing more exotic than a multimeter, a logic analyzer, and a CH341A programmer.

Participants leave able to identify and connect to UART debug ports, interact with a live serial console, and dump flash firmware for offline analysis.

### What you'll learn

- Identifying debug headers on a PCB and locating the UART TX, RX, and GND pins using a multimeter and logic analyzer.
- Measuring and matching voltage levels (3.3 V vs. 5 V) and using logic level converters to avoid damaging target hardware.
- Connecting a USB-to-UART adapter to get an interactive shell, including root shells on older TP-Link router firmware.
- Dumping SPI flash firmware with a CH341A programmer for offline analysis.
- Where to go next: reading firmware images, extracting filesystems, and what to look for inside.

### Who it's for

- Security engineers and researchers new to embedded and hardware targets.
- Developers working on embedded Linux or IoT products who want to understand the attacker's perspective.
- Students and professionals moving into hardware or product security.

No prior hardware experience required. Comfort with a Linux terminal helps.

### Format options

| Duration | Style | What's included |
|:----------|:--------|:-------------|
| **1-hour talk** | Lecture + live demo | Introduction to hardware attack surfaces with live UART and flash demonstrations |
| **Half-day workshop** | Hands-on lab | Guided UART identification, serial console access, and firmware dumping on real hardware |
| **Full-day technical training** | Deep dive | End-to-end: find the port, get the shell, dump and analyse the firmware |

All formats use owned, controlled devices. No production systems are touched.

Try it first in the [playground](https://roaldnefs.com/playground/): free, hands-on exercises you can do in your browser, each with hints, solutions and a score.

## Past sessions

Conferences, companies, and community events, besides hardware hacking sessions for the Warpnet team and at meetups. The recorded talks are on the [videos](/videos/) page.

### 2026

- [Tozetta](https://www.tozetta.com/): Hardware hacking and car hacking workshops
- [aiGrunn](/videos/#zl8k_aF1VR0): Talk on sandboxing coding agents
- OrangeCon: Car Hacking Village
- [BSides Luxembourg](/bsidesluxembourg.pdf): Automotive hacking workshop and Car Hacking Village
- BSides Groningen: Car Hacking Village
- [EHGN](/videos/#HH47sE9umsA): Car hacking for beginners, in Dutch

### 2025

- [aiGrunn](/videos/#ii90UM4S5B0): Talk, Teaching AI to Hunt for Vulnerabilities
- [J-Fall](/videos/#ujLLlRNcvJ8): Automotive hacking talk, Java edition
- [PyGrunn](/videos/#Wnn3krHydwE): Automotive hacking talk, Python edition
- BSides Kraków: Automotive hacking talk
- OrangeCon: Automotive hacking workshop
- Cyberbootcamp: Automotive hacking workshop for Challenge the Cyber
- CJIB: Automotive hacking workshop
- [NLJUG](/videos/#nlmlmfh0YHw): Pwning your Java service, published in January

### 2024

- [Recorded talk](/videos/#s22WKWZO1Eg): An Introduction to Hardware Hacking using Python

### 2023

- Warpnet: Hacking Animals for Fun and Profit
- Warpnet: Create and Deploy SaaS Applications using Azure App Service

### 2021

- KPN: Site Reliability Engineering talk

### 2019

- DC3158: Software Defined Radio workshop
- DUO: Talks on postmortems and site reliability engineering
- Hanze: Guest lecture on SaltStack at the University of Applied Sciences

## Book a session

Hosting a meetup, internal training day, or a track at your conference? I'd like to hear about it.

Prefer email? Write to [info@roaldnefs.com](mailto:info@roaldnefs.com) with your audience size and background, the format you have in mind, and a tentative date and location.

## Frequently asked questions

### What does a workshop or talk cost?

Sessions at community meetups and conferences are free, or cost only my travel expenses. Sessions for companies are quoted per engagement by [Warpnet](https://warpnet.nl), based on the format, group size, and location. [Send a request](/training/#book-a-session) with those details to get a quote.

### Where are the sessions available?

On-site in the Netherlands and the rest of Europe. The one-hour talk is also available remotely.

### When are the sessions available?

There is no fixed calendar. Dates are agreed per session, so include a tentative date in your request.

### Who provides the training?

Roald Nefs, CTO at [Warpnet](https://warpnet.nl), or a colleague from Warpnet. Warpnet also handles booking requests.
