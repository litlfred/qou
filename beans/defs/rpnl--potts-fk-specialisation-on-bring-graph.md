---
# rpnl
$schema: bean/1.0.0
title: 'Potts / Fortuin-Kasteleyn and Tutte specialisations on the Bring graph'
status: completed
type: task
priority: normal
created_at: 2026-11-29T16:49:28Z
updated_at: 2026-12-15T12:40:00Z
parent: qou-tpzf
---

Fourth Gemini piece, item 4 (verdicts U6-U8 in the tau-critique report). The FK identity Z_Potts = Σ_F Q^k(F) v^|F| on Γ, the Q → 0 limit giving spanning trees and resistances (not Q = 1, which is trivial), and the 4^g = 256 Pfaffian count for Ising on genus 4. The '120 odd thetas ↔ 120 darts' claim is numerology unless S5 is shown to act freely and transitively on the odd theta characteristics of Bring's curve; check that separately. Done when: exact Tutte polynomial of Γ (or its needed specialisations) computed and cited, with any Lean statements decidable.


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `tpzf` named no bean (dangling). The only bean whose id ends in `tpzf` is `qou-tpzf` (graph theory on the Bring map), which matches this bean's Bring-graph subject. Re-pointed to `qou-tpzf`.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-15 — completed with evidence (owner card "Both of those", thread "Derive the binding slope across the α step"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
"Done when" allows the needed specialisations instead of the full Tutte polynomial. Every one is on main 13a638a0c2:
- U7 (Q → 0, spanning trees): `brings-surface/bring-tree-cotree.md` line 9, "τ(Γ) = (1/30) 2¹¹ 4⁵ 5⁴ 6⁵ 7⁴ = 2²⁵ 3⁴ 5³ 7⁴"; dual count `dual_tree_count_arith` in `BringDualLaplacianSpectrum.lean` (2²⁵ 3⁴ 5⁷), `decide +kernel`.
- U7 (resistances): `bring_effRes_edge` in `BringElectricalNetwork.lean`, "effective resistance … equals 29/60 across every edge".
- U9 (120 odd thetas ↔ 120 darts): REFUTED. `odd_orbit_partition_bdh` in `lean/BraidKnotOctonion/BringThetaCharacteristicsSymplectic.lean` certifies by kernel `decide` that S₅ has odd orbits [20, 20, 20, 60] (Braden–Disney-Hogg 2024, Cor. 5.7), so S₅ does not act freely and transitively on the odd thetas and no equivariant bijection with the darts (a free transitive S₅-set) exists. Witness `computations/probes/batch8-bring-theta-and-hecke-mtc-audit.witness.json`, `odd_S5_orbits`.
- U6 and U8 were "correct, standard" in the critique and need no computation.
The full bivariate Tutte polynomial is not computed: the graph has treewidth ≤ 11 (min-fill-in heuristic, measured here), and nothing in the corpus needs more than the specialisations above. Reopen if a later result needs it.
