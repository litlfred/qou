import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign

/-!
# Gauges: ways to measure the speed of a curve: `nrm_le`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 nrm_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A function on the tangent vectors. -/
abbrev Gauge (I : ModelWithCorners ℝ KhesinCorrected.E3 H) (M : Type*) [TopologicalSpace M]
    [ChartedSpace H M] := ∀ x : M, TangentSpace I x → ℝ

/-- `ℓ` is a gauge. -/
structure IsGauge (ℓ : Gauge I M) : Prop where
  nonneg : ∀ x v, 0 ≤ ℓ x v
  smul : ∀ (x : M) (c : ℝ) (v : TangentSpace I x), ℓ x (c • v) = |c| * ℓ x v
  bound : ∀ k : OpenPartialHomeomorph M R3, SmoothChart I k → ∀ z₀ : R3, ∃ C : ℝ, 0 ≤ C ∧
    ∀ᶠ z in 𝓝 z₀, ∀ v : R3, ℓ (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) ≤ C * nrm v

omit [TopologicalSpace H] in
lemma nrm_le (z : R3) : nrm z ≤ 3 * ‖z‖ := by
  have h : ∀ i, |z i| ≤ ‖z‖ := fun i => norm_le_pi_norm z i
  refine (pow_le_pow_iff_left₀ (nrm_nonneg _) (by positivity) two_ne_zero).1 ?_
  rw [nrm_sq, dotProduct, Fin.sum_univ_three]
  have a := fun i => abs_le.1 (h i)
  have b := norm_nonneg z
  nlinarith [mul_self_le_mul_self (abs_nonneg _) (h 0), mul_self_le_mul_self (abs_nonneg _) (h 1),
    mul_self_le_mul_self (abs_nonneg _) (h 2), abs_mul_abs_self (z 0), abs_mul_abs_self (z 1),
    abs_mul_abs_self (z 2)]

end

end MathlibExt.KhesinClosed
