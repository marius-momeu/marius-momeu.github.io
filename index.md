---
layout: default
home: true
---

<section class="intro">
  <picture class="portrait">
    <source type="image/webp" srcset="/assets/img/marius-320.webp 1x, /assets/img/marius-640.webp 2x">
    <img src="/assets/img/marius-320.jpg" width="160" height="160" alt="Portrait of Marius Momeu">
  </picture>
  <div>
    <h1>Marius Momeu</h1>
    <p class="tagline">{{ site.tagline }}</p>
    <p class="intro-actions">
      <a class="button" href="{{ site.cv }}">CV (PDF)</a>
      <a class="button button-quiet" href="mailto:{{ site.email }}">{{ site.email }}</a>
    </p>
  </div>
</section>

<div class="prose" markdown="1">

I'm a postdoc researcher working on AI for software security in the
[Sky Computing Lab](https://sky.cs.berkeley.edu/people/) at UC Berkeley, advised by [Koushik Sen](https://people.eecs.berkeley.edu/~ksen/). I build AI agents that
write more secure and correct software, and that find and fix memory-safety and correctness bugs in critical systems.

My main project is **[Crustify](https://github.com/crustify-rs/crustify)**, an
open-source agent harness for automating Rust tasks on real-world targets, at
scale. It uses AI discovery along multiple objectives and adversarial review to
migrate projects to safe Rust, with empirical evidence for correctness.
More specifically, Crustify:

- migrates C codebases to Rust,
- generates safe Rust bindings for C libraries ([paper](https://arxiv.org/abs/2611.10394)),
- audits Rust code for undefined behavior ([paper](https://arxiv.org/abs/2611.31813)).

Crustify has found 224 distinct undefined-behavior bugs: 213 in 16 widely used Rust
bindings to C and C++ libraries and three crates that use them, and 11 in the Linux
kernel's Rust abstractions. We have reported 88 of them so far, and 30 are already
fixed (see [Disclosures](/disclosures/)).

I also worked on [Revelio](https://github.com/m1-llie/Revelio), which finds and
reproduces memory-safety bugs in C, and [KISS Sorcar](https://github.com/ksenxx/kiss_ai),
a general-purpose agent for AI discovery and recursive self-improvement.

Before Berkeley, I did my Ph.D. (_summa cum laude_) at
[TU Munich](https://www.sec.in.tum.de/i20/people) with
[Claudia Eckert](https://en.wikipedia.org/wiki/Claudia_Eckert_(computer_scientist)),
and worked closely with [Vasileios Kemerlis](https://cs.brown.edu/people/vpk/)'s
group at Brown. I hardened OS kernels with commodity hardware features
([xMP](/publications/#proskurin2020xmp), [ISLAB](/publications/#momeu2024islab),
[Safeslab](/publications/#momeu2024safeslab), [IUBIK](/publications/#momeu2025iubik))
and fuzzed hypervisors ([HyperMirage](/publications/#andreas2026hypermirage)).

</div>

<section>
  <h2 class="section-label">News</h2>
  <ul class="news">
    {%- assign news = site.news | sort: "date" | reverse -%}
    {%- for item in news limit: 6 %}
    <li>
      <time datetime="{{ item.date | date_to_xmlschema }}">{{ item.date | date: "%b %Y" }}</time>
      <div>{{ item.content | markdownify | remove: "<p>" | remove: "</p>" }}</div>
    </li>
    {%- endfor %}
  </ul>
  {%- if news.size > 6 %}
  <details class="more-news">
    <summary>Earlier news</summary>
    <ul class="news">
      {%- for item in news offset: 6 %}
      <li>
        <time datetime="{{ item.date | date_to_xmlschema }}">{{ item.date | date: "%b %Y" }}</time>
        <div>{{ item.content | markdownify | remove: "<p>" | remove: "</p>" }}</div>
      </li>
      {%- endfor %}
    </ul>
  </details>
  {%- endif %}
</section>

<section>
  <h2 class="section-label">Selected publications</h2>
  <div class="selected">
  {% bibliography --group_by selected_order --group_order ascending -q @*[selected=true]* %}
  </div>
  <p><a class="more" href="/publications/">All publications →</a></p>
</section>
