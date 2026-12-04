import QOU.Transcendental.MassTheory.ChainTraceFactorReal
import BraidKnotOctonion.BorromeanMarkovTrace
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.IntraOrderingInvariance

/-!
# The intra-nucleon ordering: what it moves, and what it provably cannot: the archimedean step

The algebraic part of this module lives in `QOU.Core.IntraOrderingInvariance` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `L_chain_eq_sum_of_intra` (kept with it, because their statements or proofs are analytic or use it: `L_chain_indep_of_intra`, `chainDiff_scales`, `borromeanConfinement_eq_one_sub`, `borromeanConfinement_le_one`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 L_chain_eq_sum_of_intra
-/

namespace QOU.Mass.IntraOrdering

open QOU.Mass.ChainTraceFactor QOU.BraidsAndKnots

/-- **`L` is the interface sum whatever the intra ordering is.** For an arbitrary
nonzero intra factor `F`, the bond constant read off the chain ratio is the sum of
`-log(z + dᵢ)` over the interfaces. This is `ChainTraceFactor.neg_log_prod` transported
through the cancellation above. -/
theorem L_chain_eq_sum_of_intra {ι : Type*} (s : Finset ι) (q : ℝ) (d : ι → ℝ)
    (hpos : ∀ i ∈ s, 0 < markovZ q + d i) {F : ℝ} (hF : F ≠ 0) :
    -Real.log ((F * ∏ i ∈ s, (markovZ q + d i)) / F)
      = ∑ i ∈ s, -Real.log (markovZ q + d i) := by
  rw [chainRatio_eq_interfaceProd hF]
  exact neg_log_prod s _ hpos

/-- Two orderings give the same `L`, for the same reason. -/
theorem L_chain_indep_of_intra {ι : Type*} (s : Finset ι) (q : ℝ) (d : ι → ℝ)
    {F₁ F₂ : ℝ} (h₁ : F₁ ≠ 0) (h₂ : F₂ ≠ 0) :
    -Real.log ((F₁ * ∏ i ∈ s, (markovZ q + d i)) / F₁)
      = -Real.log ((F₂ * ∏ i ∈ s, (markovZ q + d i)) / F₂) := by
  rw [chainRatio_eq_of_intra h₁ h₂]

/-- **`binding_canonical`'s `Δtr` is proportional to the intra factor.** Its
`tr_M(W_free) − tr_M(W_atom)` equals `F (1 − P)`, so changing the ordering multiplies it
by `F₁/F₂` — the same `3.785 … 14.325` the probe measures on the traces themselves. -/
theorem chainDiff_scales {F₁ F₂ P : ℝ} (h₂ : F₂ ≠ 0) :
    F₁ - F₁ * P = (F₁ / F₂) * (F₂ - F₂ * P) := by
  field_simp

/-- The Borromean factor in the form that makes its size obvious:
`1 − (3h⁴ + h⁶)/(h² + 4)`, so it is at most `1` and falls away from `1` at order `h⁴`.
(At `q₀`, `h = 0.209…` and this is `0.998562…`.) -/
theorem borromeanConfinement_eq_one_sub (q : ℝ) :
    borromeanConfinement q
      = 1 - (3 * (heckeH q) ^ 4 + (heckeH q) ^ 6) / ((heckeH q) ^ 2 + 4) := by
  unfold borromeanConfinement trM_borromean_num trM_borromean_den
  have hden : ((heckeH q) ^ 2 + 4 : ℝ) ≠ 0 := by positivity
  field_simp
  ring

theorem borromeanConfinement_le_one (q : ℝ) : borromeanConfinement q ≤ 1 := by
  rw [borromeanConfinement_eq_one_sub]
  have hden : (0 : ℝ) < (heckeH q) ^ 2 + 4 := by positivity
  have hnum : (0 : ℝ) ≤ 3 * (heckeH q) ^ 4 + (heckeH q) ^ 6 := by positivity
  have : (0 : ℝ) ≤ (3 * (heckeH q) ^ 4 + (heckeH q) ^ 6) / ((heckeH q) ^ 2 + 4) :=
    div_nonneg hnum hden.le
  linarith

end QOU.Mass.IntraOrdering
