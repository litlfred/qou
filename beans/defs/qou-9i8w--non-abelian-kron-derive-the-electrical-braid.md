---
# qou-9i8w
$schema: bean/1.0.0
title: 'Non-abelian Kron: derive the electrical braid relation from elimination; TL3(d) bridge'
status: in-progress
type: task
created_at: 2026-11-29T18:40:00Z
updated_at: 2026-12-25T15:30:00Z
parent: qou-tpzf
---

From NonabelianKron.lean (PR #10404) open items: (1) prove `electrical_braid` from `elim_comm` / `elim_star_center` (both sides as Schur complements of one Laplacian); (2) bridge to ElectricalTL.lean's TL3(d) realisation with e' = -e; (3) induction from two eliminations to full Kron over a ring with pivot-unit bookkeeping.
## Done when
(1) and (2) proved, or a precise obstruction recorded.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).

## 2026-12-25 claimed (thread "Plan the Braid interactions chapter in Vol I")

Items 1 and 2 proved, sorry-free, lean-direct exit 0:
- `MathlibExt/Electrical/ElectricalBraidKennelly.lean`, `electrical_braid_params_eq_elim`: the
  Lam–Pylyavskyy parameters `(bc/S, S, ab/S)` are the Kron elimination (`elim` of `lapOf`) of the
  centre of the T-star with arm conductances `a⁻¹, c⁻¹, b`; the pivot inverse is forced to be
  `a c S⁻¹`. Both sides of the relation are therefore one Laplacian before and after one
  Schur-complement step.
- `QOU/GrobnerShirshov/ElectricalTLNilpotent.lean`: `TLPair 0 e f` ⇔ the nilpotent pair of
  `electrical_braid`; `e' = −e` sends `TLPair d` to `TLPair (−d)`; `electrical_starTriangle`
  re-derived from `electrical_braid`.

Item 3 (induction to full Kron with pivot-unit bookkeeping) is still open, so the bean stays open.
