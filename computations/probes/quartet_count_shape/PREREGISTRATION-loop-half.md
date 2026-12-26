# Why the quartet cell is half its bond energy: the closed cup–cap loop (preregistration)

Date 2026-12-18. Owner tap 15:57Z, "Both, half first". Committed before the rows below are scored.
Follows RESULTS-quartet-weight.md and `QOU/Nuclear/QuartetK4Share.lean` (W4 is not a port share).

## Candidate (corpus structure only; no free number)
- A bond is the cup–cap e = q − σ = [2]·P₀ (owner ruling 2026-12-07). A bulk bond end sees the projector P₀,
  occupancy tr P₀ = 1/[2]² (`BondShareIsProjectorTrace`), and the bond counts both ends, u_b = 2/[2]²
  (`BondEnergyCountsBothEnds`; classical limit ½).
- In a complete quartet the four spin–isospin strands are all present, so the cup–caps of its six bonds close into
  loops inside the quartet. A closed cup–cap gives the loop value [2] (`BondWordReadingsTrace.close_factor_E`). Reading
  L: a quartet bond end sees e instead of P₀, occupancy tr e = 1/[2], so the quartet bond share is u_Q = 2/[2] = [2]·u_b.
- The quartet increment per bond is Δ = u_Q − u_b = 2([2] − 1)/[2]². Ring identity (to be proved in Lean):
  (q²+1)²·Δ = 2q(q² − q + 1) and (q²+1)²·(1 − 2Δ) = (q − 1)⁴, so Δ ≤ ½ with equality exactly at q = 1. At q = 1 this is
  W4's ½ exactly. Nothing is chosen: [2] is the corpus loop value and the four-strand closure is Wigner's quartet.

## Rows (2542 nuclides; production components from rows_cache; Coulomb E_C ∝ 1/c)
- QL-H: production with the bulk share ½ replaced by u_b = 2/[2]² on every contact, plus n_q·Δ·(4 + 2w)·b, law-H Coulomb.
- QL-L2: the same with the L2 Coulomb radius.
- Reference (not new): H4 2.582 %, L4 2.087 % (classical ½ and W4).

## Predictions (before the run)
1. At q₀, Δ differs from ½ by less than 0.1 % of ½ (the q-correction to the cell is tiny).
2. Both rows have mean |error| within 1 percentage point of H4 and L4 respectively, and signed median within ±3 %
   in every band from A = 41.
3. Light band A ≤ 20: report only.

## Interpretation
- 1 is a structural check of reading L. 2 checks that the q-form keeps the classical result.
- If they hold, the ½ in the quartet cell is the classical limit of the closed-loop factor [2], and the cell term is
  the loop that a complete quartet closes. The reason the loop closes only in complete quartets (four strands) is part of
  reading L, not derived.
