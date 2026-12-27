---
# qou-ihvf
$schema: bean/1.0.0
title: Rank two of the fibre rests on a hypothesis in neither the axioms nor the N-table
status: completed
type: task
priority: critical
tags:
    - structural-gap-audit-2026-12-07
created_at: 2026-12-07T21:10:00Z
updated_at: 2026-12-09T14:24:21Z
parent: qou-nt00
---

Gap 1 (structural, undeclared). Axiom 5 gives Λ²V ≅ 1 but rank V = 2 needs rank Λ²V = C(n,2): `conj:fibre-rank-naturality`, equivalently the q→1 swap-specialisation hypothesis of `prop:transcription-fibre-rank-two`. Owner 2026-12-06: the axioms hold nothing fibre-level; the N-table still says "Rank two is derived". KG: 585 of 890 provable blocks sit downstream (via thm:su2-emergence); N9, N13, N16 rest on it. `lem:volume-from-rigidity` takes C(rank V,2)=1 as a field of SymplecticSelfDualContext. Issue litlfred/qou#12554.

Done when: either (a) rank naturality is derived from how the aether category is built, or (b) the owner rules it an axiom or a named choice (card), and the N-table wording and the 585-block cone are labelled accordingly. Note the N-table ratchet only goes down: adding a row needs the owner's card.

Source: structural gap audit 2026-12-07 (thread "Audit QOU for remaining structural gaps"; doc https://claude.ai/artifact/P1Ajfn69jUYY4i5jsLomqk), read on main afc93dfbd. Owner 2026-12-07 21:02Z: "Make sure there's an agent dispatch to try to address these gaps and that they are in a milestone, one of the existing ones".

Closed post-merge: landed on origin/main in PR #13313 (1741ba3f1d7).

2026-12-27: option (a) holds now: rank two is derived for a free fibre of finite rank (thm:channel-ranks), and conj:fibre-rank-naturality is in the recycle bin (PR #20331).
