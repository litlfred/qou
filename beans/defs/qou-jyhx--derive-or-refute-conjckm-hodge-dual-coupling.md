---
# qou-jyhx
$schema: bean/1.0.0
title: 'Derive or refute conj:ckm-hodge-dual-coupling (up coupling = Hodge dual of down coupling on Bring)'
status: in-progress
type: task
priority: normal
tags:
    - conjecture
    - result-completeness
    - sm-26
    - ckm
created_at: 2026-12-18T18:50:00Z
updated_at: 2026-12-25T14:30:00Z
parent: qou-8lxd
targets:
    - 'conj:ckm-hodge-dual-coupling'
    - 'conj:common-scale-skew-cayley-ckm-texture'
---

Tracking bean for conj:ckm-hodge-dual-coupling (folio/quantum-observable-universe/appendix-standard-model/ckm-hodge-dual-coupling.ts), added on PR #15461 after owner card 2026-12-18 18:36Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMXcU61QyDe8vsAcKaoXoAKu, verbatim option "Name both, keep attacking"). Premise: each sector's nearest-neighbour hops are real Clebsch coefficients times one sector spurion; the down spurion is real positive; the up spurion is the Hodge dual (Bring's H^1 Hodge star J, J^2 = -1, commuting with S5) of the down spurion, so its H^{1,0} component is i times the down one. Lean: class `QOU.StandardModel.CkmCyclicSelectionRuleTexture.HodgeDualSpurionBridge` (zero instances); consequences `hodge_dual_spurion_gives_phase_shape`, `real_spurions_no_cp`. Dossier: /mnt/project-files/sm-conditionals-s2-2026-12-18/B-ckm.md §6b-§6c; audit docs/audits/2026-12-18-sm-conditional-ckm.md.

## Done when

A Bring reason for the up/down coupling to differ by the Hodge star is proved (narrative + Lean, no sorry), or a sharp no-go is proved, or the owner retires the premise to fsh-guts. A proof would derive the phase w12 = i a_u (and w23 = i c_u) of conj:common-scale-skew-cayley-ckm-texture from Bring data.

## 2026-12-19 note (PR 15808)

Cross-link from qou-juqp: the double transposition (colour transposition × weak-strand swap) normalises C5 and acts by -1 on the lines; swapping the weak strands and reversing orientation both send the coupling line d to -d, so together they fix it, consistent with κ = sign(J)·sign(Y) being orientation-invariant. Audit docs/audits/2026-12-19-ckm-coupling-line-stabiliser.md. No change to the open steps here.

## 2026-12-20 — cross-link from qou-cfkj / qou-89sw (EW lane drain)
On the multiplicity plane M of H¹(B;R) ≅ 4' ⊗ M, Bring's isometries act only as 1 (holomorphic) or σ = c*|_M (antiholomorphic), and neither is orientation-odd (Lean `isometry_images_not_orientation_odd`, branch claude/project-thread-5saads-89sw, QOU/StandardModel/BringMultiplicityPlane.lean, sorry-free; owner card pending). So the up/down coupling cannot come from an isometry acting through H¹; holomorphic + orientation-odd already forces X = rJ (`holomorphic_definite_cp_parity`). This bean's question is therefore exactly: why does the up/down coupling act by the Hodge star (a Kähler datum on M), not by any isometry. The isometry data ((34), C5 lines) lives in the 4' factor.

## 2026-12-25 — claimed (thread "Derive generations, chirality and mixing")
Lead: Alev–Chamarie for the linear part of the quantum plane. For q ≠ ±1 and invertible X, X carries Vac(V) onto its mirror iff X exchanges the two weight lines (antidiagonal in the basis where E_s = (0,1;−s,0)); X preserves Vac(V) iff X is diagonal. With PR #15733 (mirror = deck) and #17140 (bridge 2, the weight lines are the σ-eigenlines = the copies [2,1,1,1]^±), the mirror half of the premise becomes "the coupling exchanges the two copies"; holomorphy then gives X = rJ. Branch claude/ckm-mirror-weight-lines-2026-12-25.
