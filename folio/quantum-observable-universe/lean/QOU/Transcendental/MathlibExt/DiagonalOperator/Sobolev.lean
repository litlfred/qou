import QOU.Transcendental.MathlibExt.DiagonalOperator.Spectrum
import Mathlib.Analysis.Fourier.AddCircle

/-!
# The weighted Sobolev bound for Fourier series

`sobolev_fourier`: let `w` be positive weights on `ℤ` with `Σ 1/w k` finite, and let `v ∈ ℓ²(ℤ)` have
`Σ w k ‖v k‖²` finite. The function in `L²` of the circle with Fourier coefficients `v` is given by a continuous
function, the sum of its Fourier series at every point, and that function is bounded by
`√(Σ 1/w k) · √(Σ w k ‖v k‖²)`.
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator

open AddCircle MeasureTheory

/-- **Weighted Sobolev embedding on the circle.** -/
theorem sobolev_fourier {L : ℝ} [Fact (0 < L)] {w : ℤ → ℝ} (hw : ∀ k, 0 < w k) (hs : Summable fun k => (w k)⁻¹)
    (v : L2 ℤ) (hv : Summable fun k => w k * ‖v k‖ ^ 2) :
    ∃ g : C(AddCircle L, ℂ), ContinuousMap.toLp 2 haarAddCircle ℂ g = (fourierBasis (T := L)).repr.symm v ∧
      (∀ x, HasSum (fun k => v k * fourier k x) (g x)) ∧
      ∀ x, ‖g x‖ ≤ √(∑' k, (w k)⁻¹) * √(∑' k, w k * ‖v k‖ ^ 2) := by
  have fin : ∀ s : Finset ℤ, ∑ k ∈ s, ‖v k‖ ≤ √(∑' k, (w k)⁻¹) * √(∑' k, w k * ‖v k‖ ^ 2) := fun s => by
    rw [← Real.sqrt_mul (tsum_nonneg fun k => (inv_pos.mpr (hw k)).le)]
    refine Real.le_sqrt_of_sq_le ?_
    refine (Finset.sum_sq_le_sum_mul_sum_of_sq_eq_mul s (f := fun k => (w k)⁻¹) (g := fun k => w k * ‖v k‖ ^ 2)
      (fun k _ => (inv_pos.mpr (hw k)).le) (fun k _ => mul_nonneg (hw k).le (sq_nonneg _))
      (fun k _ => by rw [← mul_assoc, inv_mul_cancel₀ (hw k).ne', one_mul])).trans ?_
    exact mul_le_mul (hs.sum_le_tsum s fun k _ => (inv_pos.mpr (hw k)).le)
      (hv.sum_le_tsum s fun k _ => mul_nonneg (hw k).le (sq_nonneg _))
      (Finset.sum_nonneg fun k _ => mul_nonneg (hw k).le (sq_nonneg _))
      (tsum_nonneg fun k => (inv_pos.mpr (hw k)).le)
  have sv : Summable fun k => ‖v k‖ := summable_of_sum_le (fun k => norm_nonneg _) fin
  have nt : ∀ k, ‖v k • (fourier k : C(AddCircle L, ℂ))‖ = ‖v k‖ := fun k => by
    rw [norm_smul, fourier_norm, mul_one]
  have sc : Summable fun k => v k • (fourier k : C(AddCircle L, ℂ)) :=
    Summable.of_norm (sv.congr fun k => (nt k).symm)
  refine ⟨∑' k, v k • (fourier k : C(AddCircle L, ℂ)), ?_, fun x => ?_, fun x => ?_⟩
  · have e : ∀ k, ContinuousMap.toLp 2 haarAddCircle ℂ (v k • (fourier k : C(AddCircle L, ℂ))) =
        v k • fourierBasis (T := L) k := fun k => by rw [map_smul, coe_fourierBasis]
    have h1 : HasSum (fun k => v k • fourierBasis (T := L) k) (ContinuousMap.toLp 2 haarAddCircle ℂ
        (∑' k, v k • (fourier k : C(AddCircle L, ℂ)))) := by
      have := sc.hasSum.mapL (ContinuousMap.toLp (E := ℂ) 2 haarAddCircle ℂ)
      simpa only [e] using this
    exact h1.unique ((fourierBasis (T := L)).hasSum_repr_symm v)
  · exact ContinuousMap.hasSum_apply sc.hasSum x
  · refine (ContinuousMap.norm_coe_le_norm _ x).trans ((norm_tsum_le_tsum_norm (sv.congr fun k => (nt k).symm)).trans ?_)
    rw [tsum_congr nt]
    exact sv.tsum_le_of_sum_le fin

end MathlibExt.DiagonalOperator
