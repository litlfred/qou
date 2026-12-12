---
# qou-oef2
$schema: bean/1.0.0
title: 'Result-completeness drain: knots-particles-confinement (32 items)'
status: completed
type: task
priority: high
tags:
    - result-completeness
created_at: 2026-12-07T23:42:53Z
updated_at: 2026-12-12T16:05:00Z
---

Claimed by project thread 'Drain knots-particles-confinement proofs' (session https://claude.ai/code/session_01Qmmkt8BNWL6F6U7Bz92CVU), 2026-12-07. Items from scripts/result-completeness-ratchet.py on main dff81ab (32; baseline had 36, 4 already drained):
- [ ] agreement atom-knot-exists disagree
- [ ] agreement atom-knot-unique disagree
- [ ] agreement brunnian-property-of-borromean unreviewed
- [ ] agreement c-equals-bar-iff-all-1dim stale
- [ ] agreement collision-augmented-dirichlet-separation unreviewed
- [ ] agreement collision-fusion-bond-gaps unreviewed
- [ ] agreement collision-gap-threshold unreviewed
- [ ] agreement collision-no-metastability unreviewed
- [ ] agreement colour-factor-nucleon-blind unreviewed
- [ ] agreement confinement-level-exists stale
- [ ] agreement confinement-level-unique stale
- [ ] agreement electron-higgs-conjugation unreviewed
- [ ] agreement electroweak-triplet-bring-embedding stale
- [ ] agreement electroweak-triplet-charge-spin-from-involution stale
- [ ] agreement electroweak-triplet-far-commuting-minimal disagree
- [ ] agreement ew-slot-far-commutation-obstruction disagree
- [ ] agreement fermion-boson-knot-link stale
- [ ] agreement gamma-gamma-endpoint-selection unreviewed
- [ ] agreement hadron-exists stale
- [ ] agreement hadron-unique stale
- [ ] agreement higgs-vacuum-residual-idempotent unreviewed
- [ ] agreement hoefsmit-ew-cell-content stale
- [ ] agreement isotope-knot-equivalence stale
- [ ] agreement knot-particle-correspondence stale
- [ ] agreement lepton-ladder-relation unreviewed
- [ ] agreement meson-scale-independence stale
- [ ] agreement nucleon-block-spectral-coordinates unreviewed
- [ ] agreement pairwise-interaction-decomposition stale
- [ ] agreement photon-pair-cubic unreviewed
- [ ] agreement q-normal-perpendicular unreviewed
- [ ] agreement shell-schur-weyl-self-duality disagree
- [ ] agreement stable-atom-decidable stale


2026-12-07 23:58Z: independent agreement review done (agent:kpc-review-A..E), PR #13199 (QA sidecars + baseline only), handed to merge steward. 11 pass; 21 fail with evidence + proposed fix in each .qa.json.
Lean-backing fixes (statement unchanged): higgs-vacuum-residual-idempotent, isotope-knot-equivalence, electron-higgs-conjugation, lepton-ladder-relation, photon-pair-cubic, gamma-gamma-endpoint-selection, shell-schur-weyl-self-duality, atom-knot-unique, c-equals-bar-iff-all-1dim, collision-augmented-dirichlet-separation, hadron-exists, confinement-level-exists.
Statement narrowing likely needed: atom-knot-exists, collision-gap-threshold (item 5 false as worded: d(a,a)=ht(a)), collision-no-metastability, knot-particle-correspondence, stable-atom-decidable, meson-scale-independence (Lean hard-codes 7.32772: empirical-looking decimal), electroweak-triplet-bring-embedding, hadron-unique, nucleon-block-spectral-coordinates.
Waiting on owner card before any math PR.


2026-12-08: all 21 fixed (owner card 'Lean and wording together'), independent re-review R1..R8 all pass; chapter result-completeness 32 -> 0. Math PR #13240 (head ac9e060ba4c8af17983c9a8c58f9b9ca5276fef5) handed to merge steward. Follow-ups not proved (in remarks): H3 Wedderburn decomposition; #e_lambda=e_lambda*; Specht trace identity; T(2,k) distinctness; K -> stability datum (qou-ja3t); Hecke-ratio meson claim; Groebner-Shirshov normal form for hadron-unique.

2026-12-12: merged. #13199 (QA verdicts), #13248 (manifest fix), #13240 (21 fixes; landed via consolidation #13261 on main 64c1332e1ca6).
