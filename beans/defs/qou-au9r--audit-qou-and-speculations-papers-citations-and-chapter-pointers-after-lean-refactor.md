---
# qou-au9r
$schema: bean/1.0.0
title: 'Audit the QOU and Speculations papers: citations right, and each relevant section points to its library chapters'
status: in-progress
type: task
priority: normal
tags:
    - lean-hierarchy
    - citations
created_at: 2026-12-28T04:30:00Z
updated_at: 2026-12-28T04:30:00Z
parent: qou-tcvs
# unblocked 2026-12-29 (core #1028, sci #386, qou #21091 merged)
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

## 2026-12-29 10:3xZ claimed (part)
Thread "Drain work items on epics" (session_01VQDpPgC7vfZYWKm3GpA2b3). Unblocked: qou #21091 merged 09:29Z. Item 3 done in PR litlfred/qou#21526 (16 references). Items 1 (citation round-trip QA of both papers) and 2 (section pointers to library chapters) are next; item 2 changes paper text, so it needs an owner card before a PR.

## 2026-12-29 11:0xZ
Item 2: only the Electrical Networks volume exists; 13 QOU blocks (networks section, Bring Ihara run, colour-tower-ladder) have Lean in it, none in Speculations. Proposal /mnt/project-files/citation-audit-2026-12-29/section-pointers-proposal.md, owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMGbyRMKnqF6h1d6hMXbY2sT.
Item 1: 4,453 \cite uses in the two papers; check-citation-keys.py finds no dangling key in either paper. Sample 1 (60 uses, sha256 order): 4 doubtful attributions, all in physics blocks (/mnt/project-files/citation-audit-2026-12-29/sample-1.md). Scope card cmsg_01CLiYvjTLE97k3bqmy2GDQMJmrcHNrmu6S2EC9mf75JWv.
