---
# qou-whlc
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.Core (120 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:27Z
updated_at: 2026-11-28T20:58:27Z
parent: qou-qm2d
targets:
    - 'prop:photon-pair-cubic'
---

Library modules in topic `QOU.Core` with no block in the paper: 120 need a block, 47 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.Core`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26 16:10Z — claimed
Thread "Drain work items on epics". Triage first (helpers vs blocks), then blocks drafted on a branch, card before PR.

## 2026-12-26 17:30Z
QOU.Core is ~880 uncovered modules (not 120). Sharded: S1 = HyperbolicVolume/Cech/MilnorK/TripleLinking/GW/PL/Braid (99 modules), triage /mnt/project-files/kg-backfill-2026-12-25/core-shard1-triage.md (B70 W27->3 blocks H1 I1). Shard plan S2-S6 at the top of that file. S1 drafted+reviewed on claude/core-kg-backfill-2026-12-26 (fae0e2f54a): six-j-growth-truncated-tetrahedron-volume, pontryagin-invariant-twice-milnor, garoufalidis-wheeler-theorem-1-4, relinks R1 (euler doubling edge; qou-e4fb reviewable for closure) and R2. PR card pending. Follow-ups: Li-Wang Thm 3.3 backed only by a remark (owner may promote); prop:connected-sum-links lean.ref names a structure; missing bib Murakami-Yano, Ushijima, Milnor 1994 Schläfli, Pontryagin 1941.

## 2026-12-26 shards 2-3
S1 strangler clean after half-power fix (c3b305de18); card cmsg_01CLiYvjTLE97k3bqmy2GDQMTozfx7waukW9Fy1NVd98xX.
S2 (164 hyperbolic modules, triage core-shard2-triage.md): 5 blocks on claude/core-kg-backfill-s2-2026-12-26 (ff862c0e94), strangler clean; card cmsg_01CLiYvjTLE97k3bqmy2GDQM44sC36hvS2zkDWGx1jWEQp. Held: W6 Riley Bianchi index 12 (flag N). Lean docstring follow-ups: AngledGluingTangent cites Prop 4.3 (should be Lemma 4.5); volume_quadratic_bound docstring claims V(0)=Vol(W) (unproved).
S3 (163 dilog/q-special modules, triage core-shard3-triage.md): 4 blocks on claude/core-kg-backfill-s3-2026-12-26 (19fb0fee1c). Relinks R1-R7 in the triage left for siblings. S4-S6 not started.

## 2026-12-26 shards 4-6
Combined card for S1-S3 PRs: cmsg_01CLiYvjTLE97k3bqmy2GDQMJGjoxcKSJcK3UMvfxoa2dX (coordinator asked to merge the 3 cards). S3 strangler clean.
S4 (121), S5 (178), S6 (276) triaged: core-shard{4,5,6}-triage.md. 7 blocks on claude/core-kg-backfill-s456-2026-12-26 (fa73a041b0): jones-braid-index-from-markov-kernel, biane-approximate-factorisation-concentration, drinfeld-rational-associator, kenyon-critical-laplacian-dirac-factorisation, roth-theorem (full Roth via MvPolynomial.finite_approximations_of_isAlgebraic), garoufalidis-wheeler-theorem-1-7, deturck-gluck-biot-savart-sphere-hyperbolic. New bib roth1955.
Not written: S4 W1 Kohno Thm 1.2.8 — kohnoThm128TypeA declared twice (KohnoThm128TypeAProof.lean and KohnoTypeAFull.lean, both imported by QOU.lean); retire one (consent) then write. S4 W5 Tait/Potts, S6 W3/W4 held.
Follow-ups for siblings: relinks R1-R7 in each triage; N-area lists in S4/S5/S6 triage; photon-term modules (PhotonConeSpeed, HeckeDiracCovarianceObstructions, GammaGammaVertexEigenvalues, prop:photon-pair-cubic) call σ0σ1⁻¹ alone 'the photon'; Lean docstrings stale: not_approximable_of_algebraic ('not done here'), AngledGluingTangent (Prop 4.3→Lemma 4.5), volume_quadratic_bound (V(0)=Vol(W)); retire candidates (placeholder canonical modules, SymmetricIdempotent, AntipodeIndependence) need consent; duplicate bib drinfeld1991-gal-qbar; biane2000 lacks IMRN data.
