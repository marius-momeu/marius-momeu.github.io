---
layout: about
title: About
permalink: /
subtitle: Postdoc Researcher @ UC Berkeley · AI for Software Engineering and Security

profile:
  align: right
  image: rac-charter-new.png
  image_circular: false # crops the image to make it circular
  more_info: >
    <p>Berkeley, California</p>

selected_papers: true # includes a list of papers marked as "selected={true}"
social: true # includes social icons at the bottom of the page

announcements:
  enabled: true # includes a list of news items
  scrollable: true # adds a vertical scroll bar if there are more than 3 news items
  limit: 5 # leave blank to include all the news in the `_news` folder

latest_posts:
  enabled: false
  scrollable: true # adds a vertical scroll bar if there are more than 3 new posts items
  limit: 3 # leave blank to include all the blog posts
---

I am a postdoc researcher in the [Sky Computing
Lab](https://sky.cs.berkeley.edu/people/) at UC Berkeley, in [Koushik
Sen's](https://people.eecs.berkeley.edu/~ksen/?rnd=1778808524440) group. I
completed my PhD _summa cum laude_ at TU Munich in the [Chair of IT
Security](https://www.sec.in.tum.de/i20/people) under the supervision of
[Claudia
Eckert](<https://en.wikipedia.org/wiki/Claudia_Eckert_(computer_scientist)>). I
was also affiliated with Brown University, where I worked closely with
[Vasileios P. Kemerlis's](https://cs.brown.edu/people/vpk/) group.

My research goal is to make systems software reliable and secure by preventing
and detecting flaws before attackers can exploit them. My current focus is on developing
**[Crustify](https://github.com/crustify-rs/crustify-cli)**, an agent harness that leverages LLMs
to tackle Rust tasks correctly, efficiently, and at scale. Crustify can:

- Migrate production C/C++ codebases to Rust
- Generate safe Rust bindings over unsafe APIs
- Find UB and memory-safety vulnerabilities in Rust code

This work is part of [DARPA's TRACTOR program](https://www.darpa.mil/research/programs/translating-all-c-to-rust), which aims to automate the translation of legacy C codebases into idiomatic, memory-safe Rust.

I am also involved in the following projects for automating software engineering and security tasks using LLMs:

- [Revelio](https://github.com/m1-llie/Revelio) — Agent harness for finding and reproducing security-critical memory-safety vulnerabilities in C code
- [KISS Sorcar](https://github.com/ksenxx/kiss_ai) — General purpose agent framework for long horizon tasks and AI discovery

Previously, I worked on hardware-assisted software hardening and vulnerability fuzzing, developing the following tools:

- [HyperMirage](https://www.ndss-symposium.org/ndss-paper/hypermirage-direct-state-manipulation-in-hybrid-virtual-cpu-fuzzing/) — direct state manipulation for hybrid virtual-CPU fuzzing of hypervisors
- [IUBIK](https://ieeexplore.ieee.org/abstract/document/11023322) — isolating user bytes in commodity OS kernels via ARM MTE
- [SafeSlab](https://dl.acm.org/doi/abs/10.1145/3658644.3670279) — mitigating use-after-free vulnerabilities with Intel MPK
- [ISLAB](https://dl.acm.org/doi/abs/10.1145/3634737.3644994) — protecting security-critical memory management metadata via Intel SMAP
- [xMP](https://ieeexplore.ieee.org/abstract/document/9152671) — selective memory protection for kernel and user space via Intel EPT
