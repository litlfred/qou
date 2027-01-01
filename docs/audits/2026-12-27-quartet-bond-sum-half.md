# Six bonds on four strands: the quartet's ½ from the bond algebra (bean qou-h1e0)

Date 2026-12-27. Thread "Derive the missing strong binding". Taken on the coordinator's pick after Carl asked whether
siblings can use the open and merged PRs (02:29Z). Lean `QOU/Nuclear/QuartetBondSumHalf.lean` (no sorry, compiles).

## Literature and corpus
- #20238 (`TwoStrandReebBond`): the bond `e = q − σ` comes from the action's main term, up to a scale.
- #20274 (`BondEnergyPerContact`): two bonds that share a strand sum to `0, d − 1, d + 1`, never `2d`; an energy of
  total isospin alone forces α = 2 × deuteron.
- `QuartetLoopHalf` (½ = q → 1 limit of the closed cup–cap loop), `QuartetFromRankTwo` (only a complete quartet
  closes, on separate spin and isospin fibres).
- Temperley–Lieb standard module on four strands with no through-strands: Goodman–de la Harpe–Jones, Coxeter graphs and
  towers of algebras (1989), §2.8; Kauffman–Lins, Temperley–Lieb recoupling theory (1994), ch. 2.

## Result
On the two-dimensional module where four strands of one rank-two fibre close to the vacuum, with the non-neighbouring
bonds carried by the braid σ = q − e (all crossings the same way; over and under give the same sum):
- the six bonds sum to `3d · 1 − (q − q⁻¹)² · J` (`six_bond_sum`), so at q = 1 to `3d = 6` (`six_bond_sum_classical`):
  each bond carries half of a full bond `d`, against the whole bond for two strands. This is #20274's "not 2d" carried
  from two sharing bonds to all six, and it gives the ½ of the quartet cell from the bond algebra.
- in q the values are `3d ± (q − q⁻¹)²` (`six_bond_sum_top` for the larger, on a − b).

A crossing order mixing over and under (σ₃⁻¹σ₂…σ₃) does not give a symmetric sum away from q = 1 (sympy check, not in
Lean); at q = 1 every order gives 3d.

## What it does not do
- The q-correction differs from `QuartetLoopHalf`'s (2/[2] − 2/[2]²): both equal ½ at q = 1 only. Which one the quartet
  cell uses in q is open.
- One fibre. The nucleon carries a spin and an isospin fibre (`QuartetFromRankTwo`); how the two fibres' bonds combine
  into one nucleon bond is #20274's open item "an ordinary spin independent of isospin".
- No energy scale, no prediction, no wiring. Production is unchanged.
