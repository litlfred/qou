import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSBounds
import QOU.Core.BorromeanFidelityAlgebra
import QOU.Transcendental.Realisation.BorromeanFidelityRootRealisation

/-!
# Attack on N18 and N25: two scope-limited results on the colour–fidelity chart

Everything is over `ℝ` because the slot functional `slotF` uses `Real.log`; no measured input.

## N18 (piece-locality): no chart-level law can supply it

`no_additive_slot_law`. The mass of a word is `Σ_k w_k (f(x_k) − f(1))` with `f = slotF`. Suppose
a connected-sum (or split-union) law on the argument `x` made `g(x) = f(x) − f(1)` additive,
`g(x y) = g(x) + g(y)` for `x, y ∈ (0, 1]`. Then no such law exists, because `0 ≤ f ≤ x` and
`f(1) > 0`: `g(t³) = 3 g(t) ≤ −3c/2` for `t = c/2`, while `g ≥ −c`. So piece-locality cannot be
obtained from multiplicativity of the chart argument; it has to be a rule on the link, a definition
of the mass of a non-prime link as the sum over its prime pieces. The register's N18 is therefore
not derivable by any law on `x_k` (scope: the colour–fidelity form with the derived slot `f`).

## N25 (orientation): totality in `q`

The chart argument is `x_k = 1/R̂_k = ω̂(W)² / ω̂(E_Z(W)†E_Z(W))`. For the production Borromean core
`(σ₀σ₁⁻¹)³ ∈ B₃` at colour `1` the Markov-state numerator `omegaNum` has a real zero at some
`q ∈ (1, 2)`, so `R̂_1` does not exist there, while the denominator `energyNum` is positive for every
`q > 0`, so `x_1` exists (and is `0`). The slot functional is unbounded in its argument
(`slotF_unbounded`), so the opposite orientation `f(R̂)` is infinite at that `q`. Hence: *if* the mass
of a fixed word is required to be finite at every `q > 1` (totality in `q`), the orientation
`x = 1/R̂` is forced and N25 is not an independent choice. Conditional on that totality principle.

The two-dimensional Hecke representation of `B₃` used is `σ₁ ↦ [[q,1],[0,-q⁻¹]]`,
`σ₂⁻¹ ↦ [[-q,0],[1,q⁻¹]]` (eigenvalues `q`, `-q⁻¹`; Hecke relation, base ring `ℝ` here only because
the file imports the archimedean slot).

Archimedean step: T3 slotF_one_pos

The other archimedean statements of this file are one per module in the `NamedChoiceAttackN18N25Real/` chain; import `QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real.SlotFUnbounded` for all of them.
-/

set_option autoImplicit false
namespace QOU.MTower.NamedChoiceAttack
open QOU.MTower.ColourFidelity

/-! ## N18 -/

theorem slotF_one_pos {q : ℝ} (hq : 1 < q) : 0 < slotF q 1 := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hs := slotF_summable hq (zero_le_one' ℝ)
  have h0 : Real.log (1 + 1 * (q ^ (2 * 0 + 1))⁻¹) ≤
      ∑' m : ℕ, Real.log (1 + 1 * (q ^ (2 * m + 1))⁻¹) :=
    hs.le_tsum 0 (fun j _ => Real.log_nonneg (by
      have : 0 ≤ 1 * (q ^ (2 * j + 1))⁻¹ := by positivity
      linarith))
  have hlog : 0 < Real.log (1 + 1 * (q ^ (2 * 0 + 1))⁻¹) := by
    apply Real.log_pos
    have : 0 < 1 * (q ^ (2 * 0 + 1))⁻¹ := by positivity
    linarith
  unfold slotF
  exact mul_pos hh (lt_of_lt_of_le hlog h0)

/-! ## N25
The 2D Hecke trace algebra (`hs1`, `hs2inv`, `borA`, `borTrace`, `borTrace_eq`, `qi2`, `qi4`,
`omegaNum`, `energyNum`, `P12`, `omegaNum_eq`, `energyNum_pos`) lives in
`QOU.Core.BorromeanFidelityAlgebra` and its real-root realisation (`exists_omegaNum_zero`,
`fidelity_ratio_undefined_x_defined`) in
`QOU.Transcendental.Realisation.BorromeanFidelityRootRealisation`, re-exported here. -/

end QOU.MTower.NamedChoiceAttack
