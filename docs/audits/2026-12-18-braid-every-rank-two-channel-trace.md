# Braid relation at every fibre rank; two-channel strand trace (2026-12-18)

Owner card taps, thread "Find what is tractable in the N table": "Lean the product trace first" (18:46Z), "Braid relation from overlaps" (18:55Z), "Open the PR" (19:01Z). Owner 18:59Z: "lean prove all assertions above."

## 1. `QOU/BraidsAndKnots/SnakeBraidEveryRank.lean`
- `e121`, `e212`: the transcribed coform `E` and volume form `F` (index families over `Fin n`) satisfy the two snake identities. Then the cup–caps on three strands satisfy `e₁e₂e₁ = e₁` and `e₂e₁e₂ = e₂` at every rank `n`. Ring-first, with index sums and no `Matrix`.
- `braid_of_tl`: in any algebra over a commutative ring, `σ = a + b e` gives `σ₁σ₂σ₁ − σ₂σ₁σ₂ = b(a² + abδ + b²)(e₁ − e₂)`.
- **Reading.** The braid relation, the R-matrix and the transfer matrices built from it sit on the every-model side of the Noetherian cleave (`docs/audits/2026-12-18-noetherian-cleave.md`). They need rigidity only, not condition 3(b).
- **Correction.** An earlier suggestion in the thread said the braid relation would come out of the vacuum ring's overlap condition. That is not needed: the snake identities already give it at every rank.

## 2. `QOU/MassTheory/TwoChannelStrandTrace.lean`
- `cellFactor_row_eq_zero_iff`: the first cell of row `N+1` has zero Ocneanu numerator iff `z·q·(q^{2N}−1) = q^{2N}(q²−1)`, the level-`N` parameter. `cellFactor_weak` (z₂ = convention D) and `cellFactor_colour` (z₃ = q⁵/(q⁴+q²+1)) are unit-hypothesis instances.
- `ProductMarkov.mul`: the product of Markov functionals with parameters z₁ and z₂ is Markov with z₁z₂, normalised and tracial. `ProductMarkov.comap` pulls both back to the braid monoid of the diagonal strand `W ⊗ V`.
- `blockWeight_mul`: block weights factorise, `y⁽²⁾_λ · y⁽³⁾_μ`.
- `product_weight_eq_zero_of_three_rows`: the weak truncation of convention D survives on the two-channel strand.
- **Context.** PR 13837 found that the N34 / convention D clash is the unstated premise that one trace serves both channels. With 3A strands of `W ⊗ V` (N26) and the product trace, the colour singlet has positive weight (probe output of PR 13837, scope (a)). Nothing is wired.

Checks: both files compile with lean-direct (Lean v4.24.0), no `sorry`. Axioms: propext, Quot.sound, Classical.choice.
