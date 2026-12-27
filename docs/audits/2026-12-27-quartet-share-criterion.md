# Which q-correction does the quartet's half-bond carry? Criterion first (bean qou-h1e0)

Date 2026-12-27. Coordinator's brief (06:49Z), after Carl's "Keep draining". This section is committed BEFORE any
comparison of the two candidates; the comparison below it was written afterwards.

## The two candidates (both ½ at q = 1)
- (A) `QuartetLoopHalf`: increment Δ = 2/[2] − 2/[2]² of the closed cup–cap loop, with (q² + 1)²(1 − 2Δ) = (q − 1)⁴;
  shares are normalised Markov traces over all of V ⊗ V.
- (B) `QuartetBondSumHalf`: the six bonds on the four-strand vacuum module have values 3d ± (q − q⁻¹)², share
  ½ ± (q − q⁻¹)²/(6d).

## Criterion (fixed now)
K1. **Closed-braid invariance.** The cell energy of a closed quartet is a value in End(𝟙) (`QuartetSingletClosure`:
only k = 4 reaches End(𝟙)). So the share must be a linear functional of the bond sum on the vacuum module that is
unchanged when the strands are braided (conjugation by σᵢ), normalised so that every pair at a full bond gives 1.
K2. **Crossing independence.** The bond sum must not depend on the choice of crossings used to carry a bond past a
strand (over vs under vs mixed).
K3. **Bar symmetry.** q ↔ q⁻¹ must leave the share unchanged.
A candidate is selected only if it meets K1–K3. If none or several do, that is the result.
