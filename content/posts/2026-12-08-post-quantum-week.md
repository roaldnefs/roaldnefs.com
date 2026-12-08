---
title: The Week Post-Quantum Stopped Being About Quantum
date: 2026-12-08T20:00:00+01:00
type: post
authors:
  - Roald Nefs
categories:
  - Information security
  - AI
tags:
  - featured
draft: false
description: "AI models found weaknesses in cryptography we use today, and the NSA wants a faster move to post-quantum. What happened and what to do now."
summary: AI did not break encryption, but models at Anthropic and OpenAI found weaknesses in some of the algorithms we use today, and it is not public which ones. I go through what happened, what post-quantum cryptography is, what the NSA and NIST now advise, and what to do now.
faq:
  - question: "What about WireGuard?"
    answer: "WireGuard may be affected. Its handshake uses Curve25519 and nothing else, and the algorithms are fixed in the protocol, so peers cannot switch to another one. Curve25519 is one of the 256-bit curves the NSA advisory asks teams to flag, although it is not confirmed that it is weakened. WireGuard has an optional 256-bit pre-shared key for this situation. Generate one with `wg genpsk` and set it as `PresharedKey` in the `[Peer]` section on both sides. Use a separate key for every pair of peers, and send it over a channel that does not depend on the same curves. A key you add today does not protect traffic that was recorded before."
---
## Introduction
On 2 December 2026 the NSA told the owners of National Security Systems to "immediately accelerate" the move to post-quantum cryptography[^nsa-press]. It did not say what had been found. Three days later Anthropic and OpenAI explained part of it[^joint].

A lot of the early coverage said AI had broken the new post-quantum algorithms. That is the wrong way around. Anthropic did publish an attack on post-quantum cryptography, but nobody can run it. The findings the labs kept private are about the algorithms we already use, and those are the reason the NSA wants everyone to move.

{{< callout type="tldr" >}}
- AI did not break encryption. Models at Anthropic and OpenAI found weaknesses in some of the algorithms we use today. Which ones is not public.
- Anthropic's published attack on post-quantum lattices is far too expensive to run.
- The NSA asks for faster migration. NIST keeps its standards and will retire RSA and elliptic curves earlier.
- For now: turn on hybrid key exchange and find the P-256 CA keys in your certificate chains before 15 March 2027, when Chrome plans to stop trusting them.
{{< /callout >}}

In this post I go through what happened, what post-quantum cryptography is, what the NSA and NIST advise, and what is still unknown.

## What happened
The order of events was confusing. First came a paper, then a government warning, and only then an explanation of what the warning was about.

![Timeline from the first AI cryptanalysis results in July to the joint statement on 5 December](/images/posts/2026/12/08/timeline.svg)

### July: some background
On 28 July Anthropic published two cryptanalysis results from an unreleased model: a key-recovery attack on HAWK, a post-quantum signature candidate, and a faster attack on AES reduced to 7 rounds[^green]. Neither is a deployed standard, and Matthew Green pointed out that the HAWK attack was still exponential and shown on a weakened instance[^green]. But it did show that a model can come up with new cryptanalysis.

### 30 November: the lattice papers
Anthropic posted four mathematics papers with machine-checked proofs, found by an internal Claude model[^anthropic-lattices]. One of them gives a quantum algorithm for certain module-lattice problems, the problems ML-KEM and ML-DSA are built on. That caused the alarmed headlines.

ML-KEM is not broken. A panel of 21 cryptographers, the Cryptography Incident Review Group (CIRG), reviewed the work before release and calls the cost of the attack "galactic". Even 2^1000 quantum operations are not enough against the smallest parameter sets[^cirg].

The speedup depends on a parameter called ring degree. The standards keep ring degree at 256 and get their security from module rank, and in that rank the attack is still exponential[^ibm]. The UK NCSC came to the same conclusion and left its guidance unchanged[^ncsc-uk].

### 2 December: the warning
Two days later the NSA published its advisory. The reason it gave was that AI companies had disclosed discoveries that affect some cryptography in use today[^nsa-press].

The same day ONCD, NSA and CISA put out a joint statement. They see no "immediate and widespread threat" and ask everyone to upgrade quickly anyway[^oncd]. Neither document names a company, an algorithm or the discovery, so for three days most people assumed it was about the lattice papers.

### 3 December: NIST and the browsers
NIST said it remains confident in its post-quantum standards, and promised a "revised and more aggressive deprecation timeline" for the old algorithms[^nist-statement].

Chrome announced that it intends to stop trusting certificate authority keys on ECDSA P-256 from 15 March 2027[^chrome]. Mozilla said Firefox will prefer P-384 over X25519 and P-256 when hybrid post-quantum key exchange is not available, without giving a release date[^mozilla].

### 5 December: the joint statement
Anthropic and OpenAI published the same statement on both websites[^joint]. Researchers at each company, testing unreleased models, separately found weaknesses in part of the cryptography the internet relies on. The weaknesses are in the underlying mathematics and "have always existed". They do not affect NIST's post-quantum standards and have nothing to do with the lattice papers. These are the discoveries the government meant on 2 December. Methods and dates stay private.

Both labs also moved their own post-quantum migration to the first half of 2027[^joint]. To me that says more than the statement does.

So there are two findings, and they are easy to mix up:

![The published lattice papers and the undisclosed findings compared](/images/posts/2026/12/08/two-findings.svg)

| | Lattice papers (30 Nov) | Undisclosed findings (5 Dec) |
| --- | --- | --- |
| Target | Math under the new standards | Some cryptography in use today |
| Needs a quantum computer | Yes | Not stated |
| Practical | No | Not stated |
| Reviewed by | CIRG, NCSC, NIST, IBM | Governments only |

The advisory is about the second one.

## What post-quantum cryptography is
Post-quantum cryptography (PQC) is normal cryptography. It runs on the hardware you already have and arrives as a software update. The name is about the attacker it has to resist, a quantum computer.

Public-key cryptography does two jobs on the internet: agreeing on a secret key, and signing things like certificates, software updates and firmware. Today both jobs use RSA and elliptic curves, which depend on factoring and discrete logarithms being hard. Shor's algorithm solves both on a large, error-corrected quantum computer.

That computer does not exist yet, but the estimates of what it takes keep dropping. In 2019 breaking RSA-2048 was estimated at about 20 million physical qubits. In 2025 Craig Gidney got it under one million[^gidney]. Symmetric cryptography is much less affected. AES-256 and SHA-384 remain fine.

### Harvest now, decrypt later
Why migrate before the attack exists? Because an attacker can record your encrypted traffic today and decrypt it later. Anything that has to stay secret for years is already at risk, and the NSA says adversaries are doing this[^nsa-press].

![Harvest now, decrypt later: record today, store for years, decrypt later](/images/posts/2026/12/08/harvest-now.svg)

Signatures are different. Nobody can forge an old handshake afterwards, but once a signature scheme breaks, certificates and firmware can be forged from then on. Signing keys built into hardware are the slowest to replace.

### The standards

| Standard | Name | Job | Built on | Status |
| --- | --- | --- | --- | --- |
| FIPS 203 | ML-KEM (Kyber) | Key exchange | Module lattices | Final, Aug 2024 |
| FIPS 204 | ML-DSA (Dilithium) | Signatures | Module lattices | Final, Aug 2024 |
| FIPS 205 | SLH-DSA (SPHINCS+) | Signatures | Hash functions | Final, Aug 2024 |
| FIPS 206 | FN-DSA (Falcon) | Compact signatures | NTRU lattices | In development |
| Planned | HQC | Key exchange backup | Error-correcting codes | Selected Mar 2025 |

Two of the three final standards are built on lattices, so a practical lattice attack would hit both. SLH-DSA and HQC are the alternatives on other math, and CIRG asks NIST to standardize more of those[^cirg].

Most deployments today are hybrid. They combine a classical algorithm with a post-quantum one, such as X25519 with ML-KEM-768 in TLS 1.3, and an attacker has to break both.

![Hybrid key exchange combines X25519 and ML-KEM-768 into one session key](/images/posts/2026/12/08/hybrid.svg)

That also covers the case where the classical half is the weak one. If X25519 turns out to be affected by the undisclosed findings, the session key is still safe as long as ML-KEM holds.

PQC is also not quantum key distribution. QKD needs its own hardware and fiber, and the NSA does not recommend it for National Security Systems[^nsa-qkd].

## What the NSA and NIST now advise
No official deadline has moved yet. The urgency has, and the agencies now name AI next to quantum computers as a reason to migrate.

These were the rules before last week:

- NIST IR 8547 (final, October 2026): RSA, ECDSA and EdDSA are deprecated after 2030 and disallowed after 2035[^ir8547].
- Executive Order 14412 (June 2026): federal high value assets and high-impact systems use PQC for key establishment by the end of 2030 and for signatures by the end of 2031[^eo14412].
- CNSA 2.0: the NSA's list of post-quantum algorithms for National Security Systems[^nsa-csa].

### The NSA advisory
The advisory is seven pages and lists six actions[^nsa-csa]:

1. Inventory where cryptography is used: TLS, IPsec, SSH, PKI, code signing, Wi-Fi, identity credentials.
2. Move TLS to 1.3 and enable post-quantum hybrids. Remove weak curves and old Diffie-Hellman groups.
3. Set up post-quantum CAs and roots of trust. Classical roots in the meantime use RSA-3072 or P-384.
4. Replace certificates and re-sign software, firmware and update packages.
5. Apply vendor updates that enable PQC.
6. Isolate and monitor what cannot be upgraded, and plan its replacement.

What to watch out for:

- The advisory asks teams to flag elliptic curves other than P-384 and P-521, plus EdDSA. RSA of 3072 bits or more is not on that list[^nsa-csa].
- It sets no new dates, and the CNSA 2.0 algorithms are unchanged.
- It is written for National Security Systems. For everyone else it is advice.

The joint statement from ONCD, NSA and CISA adds no technical requirements. It does expect these AI capabilities to spread, also to criminals and adversaries[^oncd].

### NIST
NIST stands by FIPS 203, 204 and 205 and asks organizations to speed up, starting with high-risk and critical systems[^nist-statement]. The earlier deprecation timeline is new, and it comes only five weeks after IR 8547 was finalized. As of 8 December there are no new dates.

### The Netherlands
The Dutch NCSC and the Quantumveilige Cryptografie NL programme responded on 3 December[^ncsc-nl]. They advise to follow the European roadmap, replace the cryptography in high-risk systems first and start on the rest now, because the transition takes time. High-risk means systems with data that stays confidential for a long time, such as medical records, and systems for vital processes. The NCSC adds that developments in AI may shorten the time before existing methods become vulnerable. It sets no dates of its own.

For the how, there is the PQC migration handbook by the AIVD, CWI and TNO[^handboek]. It is from December 2024, so it predates all of this, but it is the most practical guide I know of. It is 120 pages and walks through the migration in three steps: find out where you are vulnerable, plan, and migrate. It also lists "no-regret moves" that are useful whatever happens: map what your suppliers do for you, keep an inventory of your cryptography, review your cryptography policy, do a risk assessment, estimate the costs and keep track of regulation.

I checked the advice in this post against the handbook, and added what it does differently to the end of this post.

### What vendors are doing
Chrome's date is the first of several. Anthropic and OpenAI want to be done in the first half of 2027[^joint], and Cloudflare moved its deadline for all products and internal infrastructure from 2029 to the end of 2027[^cloudflare].

![The dates to plan around, from Chrome in March 2027 to NIST after 2035](/images/posts/2026/12/08/deadlines.svg)

{{< callout type="warning" >}}
Chrome plans to stop trusting P-256 CA keys on **15 March 2027**, long before the federal dates in 2030. That is the date I would plan around.
{{< /callout >}}

## What I don't know yet
Very little is public about the finding that matters most. The labs and the agencies have said what I described above. The rest is reporting and guesswork.

Reported, but not confirmed:

- The findings do not compromise RSA-2048, according to two unnamed sources of the Financial Times[^ft].
- The NSA asked the labs to pause cryptography research, according to the New York Times[^nyt], and is considering broader limits on AI cryptography research, according to Reuters[^reuters].
- The CTO of the UK NCSC said on the record that the discovery is new, valid and unrelated to the lattice papers[^record]. It is the only confirmation from another government.
- Bruce Schneier wrote on 3 December that a reliable source told him P-256 "was broken"[^schneier].

Then the guesses. Filippo Valsorda noticed that the curves missing from the NSA list are P-256 and the Curve25519 family, and concludes that the finding is probably a classical attack on the 256-bit curves[^valsorda]. He says himself that he wrote the post quickly and that the NSA has not confirmed it. I think it is a reasonable guess, but no official source names an algorithm, and the joint statement says neither "quantum" nor "classical". There are also rumors about a much bigger breakthrough. I have seen nothing that supports them.

Schneier makes a different point: the post-quantum algorithms are newer and less studied, so they could be more exposed to AI cryptanalysis than the old ones[^schneier]. That is fair. It is also why I would use hybrids, where an attacker has to break both.

The questions I would most like answered:

1. Which algorithms, curves and key sizes are affected?
2. Did both labs find the same thing? If so, other labs will probably find it too, including ones that will not report it.
3. Does the attack need a quantum computer, and what does it cost? For SHA-1 it took from 2005 to 2017 to get from weakened to broken in practice.
4. When were the weaknesses found? That decides how much recorded traffic is at risk.
5. Who has verified it? The lattice papers went through CIRG. No independent cryptographer has been named for the undisclosed findings.
6. What are NIST's new dates?
7. How well do P-384 and RSA-3072 hold up against the undisclosed methods?

The migration is a risk too. New post-quantum code will have new bugs and side channels, and doing it in a hurry does not help.

I will update this post when NIST publishes its dates or when someone names an algorithm.

## What to do now
I would not wait for the details. They may never be published, and everyone who has seen them gives the same advice.

1. **Check what your servers negotiate.** Hybrid key exchange is the cheapest fix for harvest now, decrypt later. With OpenSSL 3.5 or newer:
   ```bash
   # Does the server accept the hybrid post-quantum group?
   openssl s_client -connect example.com:443 \
     -groups X25519MLKEM768 </dev/null 2>/dev/null \
     | grep -i "group"
   ```
   Then measure what real clients get. Silent fallback to classical-only is common.
2. **Find the P-256 keys in your certificate chains.**
   ```bash
   # Print the key type and curve of every cert the server sends
   openssl s_client -connect example.com:443 -showcerts </dev/null 2>/dev/null \
     | awk '/BEGIN CERT/,/END CERT/' \
     | openssl crl2pkcs7 -nocrl -certfile /dev/stdin \
     | openssl pkcs7 -print_certs -text -noout \
     | grep -E "Subject:|Public Key Algorithm|ASN1 OID|Public-Key"
   ```
   `prime256v1` on an intermediate is the thing to replace. Servers usually do not send the root, so check that one in your trust store.
3. **Check SSH too.** OpenSSH 9.9 and newer have a hybrid ML-KEM key exchange.
   ```bash
   ssh -Q kex | grep -i mlkem
   ```
4. **Inventory the rest.** TLS, VPN, SSH, PKI, code and firmware signing, identity credentials. Write down algorithm, key size, product, version and owner.
5. **Start with the keys that sign other keys.** CAs, code signing and firmware roots of trust take the longest.
6. **Ask your vendors for dates in writing.**
7. **Put PQC in your procurement requirements.** Anything that will still be in service after 2030 needs it, especially hardware with a fixed root of trust.

And as a bonus: make swapping an algorithm a configuration change. Then the next disclosure is much less work.

The AIVD handbook adds a few things to this list[^handboek]:

- An attacker can force the fallback to classical-only by pretending not to support the hybrid. Make the hybrid mandatory on internal systems, where you control both ends.
- `X25519MLKEM768` is security level 3. The handbook recommends level 5 where possible and calls level 3 acceptable.
- For the inventory it points to the CBOM, a bill of materials for cryptography that CycloneDX supports since version 1.6.
- For planning it uses Mosca's inequality: the time your data has to stay secret plus the time the migration takes has to be shorter than the time until the cryptography breaks.
- It calls the bonus tip crypto-agility and has a whole section on it.

### The checklist
The same advice as a checklist, ordered by when it has to be done.

This week:

- [ ] Public servers accept `X25519MLKEM768`.
- [ ] I know which share of real client connections uses the hybrid.
- [ ] `ssh -Q kex` shows an ML-KEM key exchange on servers and clients.
- [ ] TLS libraries, SSH, browsers and operating systems are up to date.

Before 15 March 2027:

- [ ] No certificate chain we serve has a CA key on P-256, the root included.
- [ ] Internal CAs are checked as well.
- [ ] Replacement certificates are ordered and tested.

In the first half of 2027:

- [ ] There is an inventory of our cryptography, with an owner for every entry.
- [ ] Systems with data that has to stay secret for years are marked and go first.
- [ ] The hybrid is mandatory on internal systems.
- [ ] There is a plan for CAs, code signing and firmware roots of trust.
- [ ] Every vendor has given post-quantum dates in writing.
- [ ] Post-quantum support is a requirement in procurement.
- [ ] Someone owns the migration and reports on it.

If you do not run infrastructure yourself, keep your browser, operating system and apps updated. That is how post-quantum protection reaches you.

The cryptography we rely on today turned out to be weaker than we thought. The replacement is already standardized, and a lot of web traffic already uses it.

[^joint]: Anthropic and OpenAI, "Joint statement from Anthropic and OpenAI on recent advances in cryptography", 5 December 2026: https://www.anthropic.com/news/joint-statement-cryptography and https://openai.com/index/joint-statement-recent-advances-cryptography/.
[^nsa-press]: NSA, "NSA Advises Immediate Transition to Post-Quantum Cryptography to Protect National Security Systems", press release, 2 December 2026: https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/.
[^oncd]: ONCD, NSA and CISA, "Joint Statement on Recent Advances in Cryptographic and Cybersecurity Capabilities", 2 December 2026: https://www.cisa.gov/news-events/news/joint-statement-recent-advances-cryptographic-and-cybersecurity-capabilities.
[^nist-statement]: NIST, "NIST Statement on Implications of Recent Research on Cryptographic Security", 3 December 2026: https://www.nist.gov/pqc/nist-statement-implications-recent-research-cryptographic-security.
[^cirg]: Cryptography Incident Review Group, "Initial assessment of Anthropic's findings on lattice cryptography", 30 November 2026: https://cirg.org/statements/1/.
[^ibm]: Vadim Lyubashevsky, post on Anthropic's findings and post-quantum security, IBM Research, December 2026: https://research.ibm.com/blog/anthropic-pqc-security.
[^ncsc-uk]: Ollie Whitehouse, "NCSC statement on recent post-quantum cryptography research", UK NCSC, 1 December 2026: https://www.ncsc.gov.uk/news/ncsc-statement-on-recent-post-quantum-cryptography-research.
[^record]: The Record, report on the UK NCSC and the cryptography discovery, December 2026: https://therecord.media/uk-cryptography-cyber-encryption.
[^cloudflare]: Cloudflare, "Cloudflare will be fully post-quantum in 2027", 3 December 2026: https://blog.cloudflare.com/project-quantum-leap/.
[^ft]: Financial Times, 3 December 2026: https://www.ft.com/content/319cf763-44ce-4597-bfd6-518d73038f39.
[^eo14412]: The White House, "Securing the Nation Against Advanced Cryptographic Attacks", Executive Order 14412, 22 June 2026: https://www.whitehouse.gov/presidential-actions/2026/06/securing-the-nation-against-advanced-cryptographic-attacks/.
[^reuters]: Reuters, 6 December 2026: https://www.reuters.com/world/us-nsa-weighing-restrictions-ai-powered-cryptography-work-2026-12-06/.
[^chrome]: Google, "Keeping HTTPS Connections Safe in Chrome", 3 December 2026: https://blog.google/security/keeping-https-connections-safe-in-chrome/.
[^anthropic-lattices]: Anthropic, the four lattice papers and their Lean proofs in the formal-math repository, 30 November 2026: https://github.com/anthropics/formal-math/tree/main/lattices.
[^green]: Matthew Green, "Some notes about Anthropic's new results", A Few Thoughts on Cryptographic Engineering, 29 July 2026: https://blog.cryptographyengineering.com/2026/07/29/some-notes-about-anthropics-new-results/.
[^gidney]: Craig Gidney, "How to factor 2048 bit RSA integers with less than a million noisy qubits", arXiv:2505.15917, May 2025: https://arxiv.org/abs/2505.15917.
[^ir8547]: NIST, "Transition to Post-Quantum Cryptography Standards", NIST IR 8547, October 2026: https://csrc.nist.gov/pubs/ir/8547/final.
[^ncsc-nl]: NCSC and Quantumveilige Cryptografie NL, "Ga aan de slag met de migratie naar post-quantumcryptografie", 3 December 2026: https://www.ncsc.nl/nieuws/ga-aan-de-slag-met-de-migratie-naar-post-quantumcryptografie.
[^handboek]: AIVD, CWI and TNO, "Het PQC-migratiehandboek: richtlijnen voor het migreren naar post-quantumcryptografie", second edition, December 2024: https://www.aivd.nl/documenten/2024/12/3/het-pqc-migratie-handboek.
[^nsa-csa]: NSA, "Immediate Actions to Push Toward Post-Quantum", Cybersecurity Advisory PP-26-4956, December 2026: https://media.defense.gov/2026/Dec/01/2004039413/-1/-1/0/CSA_Immediate_Actions_Push_Toward_PQC.PDF.
[^schneier]: Bruce Schneier, "NSA Urging Rapid Transition to Post-Quantum Cryptography", Schneier on Security, 3 December 2026: https://www.schneier.com/blog/archives/2026/12/nsa-urging-transition-to-post-quantum-cryptography.html.
[^nyt]: The New York Times, 3 December 2026: https://www.nytimes.com/2026/12/03/us/cybersecurity-encryption-ai-nsa.html.
[^valsorda]: Filippo Valsorda, "What to Make of the NSA Advisory", 2 December 2026: https://words.filippo.io/nsa-advisory/.
[^nsa-qkd]: NSA, "Quantum Cryptographic Solutions are Limited Compared to Post-Quantum Algorithms", June 2026: https://www.nsa.gov/Cybersecurity/Post-Quantum-Cryptography-Resource-Hub/Article-Display/Article/4616320/quantum-cryptographic-solutions-are-limited-compared-to-post-quantum-algorithms/.
[^mozilla]: Dennis Jackson and John Schanck, "Accelerating our post-quantum transition", Mozilla, 3 December 2026: https://blog.mozilla.org/en/mozilla/post-quantum-transition/.
