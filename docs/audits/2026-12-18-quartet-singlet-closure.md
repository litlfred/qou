# Why bond loops close only in a complete quartet (bean qou-h1e0)

Date 2026-12-18. Owner tap 16:04Z ("Both, quartets first") and Carl 16:05Z: "can we see in Vacuum ring?".
Lean `QOU/Nuclear/QuartetSingletClosure.lean` (no sorry, no axiom).

## Literature
- Wigner, Phys. Rev. 51 (1937) 106: SU(4) spin–isospin; four states as the fundamental.
- Gelaki and Nikshych, Adv. Math. 217 (2008) 1053: the universal grading group of Rep G is the dual of the centre
  (ℤ/4 for SU(4)).
- Etingof, Gelaki, Nikshych, Ostrik, Tensor Categories (AMS 2015) §4.14: universal grading.
- Corpus: `cor:vacuum-ring` (`QOU/PreTranscription/T2VacuumRing.lean`), End(𝟙) as the ring of closed diagrams.

## Result
- Weight count (`subset_weight_zero_iff`): a set of distinct spin–isospin states has zero SU(4) weight only if it is
  empty or all four.
- Vacuum ring (`centre_intertwiner_zero`): the centre generator i (i² = −1) acts on Λ^k V by i^k and on 𝟙 by 1, so
  every intertwiner 𝟙 → Λ^k V is zero for k = 1, 2, 3. So no closed diagram (element of End 𝟙) passes through a cell of
  1–3 distinct states; only the complete quartet (k = 4) reaches the vacuum ring (`vacuum_closure_needs_quartet`).

## What remains assumed
That a cell's bond loops are closed diagrams routed through the cell's own antisymmetric object Λ^k V
(`ClosesOnlyOnZeroWeight` / `CentreGradedVacuum`, no instance). Given that identification, the restriction of the
closed-loop reading to complete quartets is proved.
