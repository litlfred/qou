import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.RestrictIocEqIoo

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `lintegral_affine`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 lintegral_affine
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]

/-- The integral of `F(c, c')` along the curve `c` on `[0, 1]`, with the velocity in the chart `k`.
-/
def lineL (k : OpenPartialHomeomorph M R3) (F : M → R3 → ℝ≥0∞) (c : ℝ → M) : ℝ≥0∞ :=
  ∫⁻ t in Icc (0 : ℝ) 1, F (c t) (deriv (fun t => k (c t)) t)

/-- `F` is homogeneous of degree one in the velocity. -/
def Homog (F : M → R3 → ℝ≥0∞) : Prop :=
  ∀ (x : M) (r : ℝ) (v : R3), F x (r • v) = ENNReal.ofReal |r| * F x v

variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

/-- The integral along a curve that is run through at another speed. -/
lemma lintegral_affine (hF : Homog F) (c : ℝ → M) {α β : ℝ} (hα : α ≠ 0) (A : Set ℝ) :
    ∫⁻ t in (fun t => α * t + β) ⁻¹' A, F (c (α * t + β)) (deriv (fun t => k (c (α * t + β))) t) =
      ∫⁻ t in A, F (c t) (deriv (fun t => k (c t)) t) := by
  let φ : ℝ ≃ᵐ ℝ := (MeasurableEquiv.mulLeft₀ α hα).trans (MeasurableEquiv.addRight β)
  have hφ : ∀ t, φ t = α * t + β := fun t => rfl
  have h1 : ∀ t, deriv (fun t => k (c (α * t + β))) t = α • deriv (fun t => k (c t)) (φ t) :=
    fun t => by
      have h3 := deriv_comp_mul_left α (fun x => k (c (x + β))) t
      rw [deriv_comp_add_const (fun x => k (c x))] at h3
      exact h3
  have h2 : (volume : Measure ℝ).map φ = ENNReal.ofReal |α⁻¹| • volume := by
    have h3 : (φ : ℝ → ℝ) = (fun t => t + β) ∘ fun t => α * t := rfl
    rw [h3, ← Measure.map_map (by fun_prop) (by fun_prop), Real.map_volume_mul_left hα,
      Measure.map_smul _ (by fun_prop), (measurePreserving_add_right volume β).map_eq]
  have h4 : (volume : Measure ℝ) = ENNReal.ofReal |α| • (volume : Measure ℝ).map φ := by
    rw [h2, smul_smul, ← ENNReal.ofReal_mul (abs_nonneg _), ← abs_mul, mul_inv_cancel₀ hα, abs_one,
      ENNReal.ofReal_one, one_smul]
  conv_rhs => rw [h4]
  rw [Measure.restrict_smul, lintegral_smul_measure, φ.measurableEmbedding.restrict_map,
    lintegral_map_equiv, smul_eq_mul]
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_congr fun t => ?_
  rw [h1, hF]
  rfl

end

end MathlibExt.KhesinClosed
