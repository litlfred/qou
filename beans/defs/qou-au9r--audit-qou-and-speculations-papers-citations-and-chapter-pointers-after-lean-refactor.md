---
# qou-au9r
$schema: bean/1.0.0
title: 'Audit the QOU and Speculations papers: citations right, and each relevant section points to its library chapters'
status: todo
type: task
priority: normal
tags:
    - lean-hierarchy
    - citations
created_at: 2026-12-28T04:30:00Z
updated_at: 2026-12-28T04:30:00Z
parent: qou-tcvs
blocked_by:
    - "merge of core #1028, sci #386, qou #21091"
---

Owner, verbatim (2026-12-28T04:24:46Z): "after lean refactor completes, then the QOU and
spectulations papers need audits to make sure citations are right and that in the begining of each
relevenat section the reader is referred to the requiste chapters."

Start only after the refactor trio has merged (core #1028, then sci #386, then qou #21091).

Done when:
- every citation in the QOU and Speculations papers resolves to a `folio/references` entry and
  supports the sentence it is attached to (blind round-trip QA);
- each section whose results use a moved library (ElectricalNetworks, MathlibContrib, the theme
  packages) opens by pointing the reader to the library chapter(s) it needs, for example
  `folio/lean-electrical-networks/chapter-NN-*.md`;
- the sixteen citation keys the Electrical Networks volume still lacks are added (listed in qou
  commits 4661444691 and 3822988433).
