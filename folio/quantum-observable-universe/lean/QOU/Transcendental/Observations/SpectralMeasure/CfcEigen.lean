import QOU.Transcendental.Observations.SpectralMeasure.TendstoAtom

/-!
# SpectralMeasure: `cfc_eigen`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 cfc_eigen
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.SpectralMeasure

open MeasureTheory Filter Topology Set InnerProductSpace
open scoped CompactlySupported
open QOU.Observations.CoulombFormAlgebra

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  {K : V →L[ℂ] V} {x : V} {ν : Measure ℝ}

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (hK : IsSelfAdjoint K)
include hK

/-- On an eigenvector `f(K)` is multiplication by `f(t)`. -/
theorem cfc_eigen {e : V} {t : ℝ} (he : K e = t • e) {f : ℝ → ℝ} (hf : Continuous f) :
    cfc f K e = f t • e := by
  obtain ⟨ρ, hρ⟩ := exists_isSpectral hK e
  have hl : Continuous fun s : ℝ => -t + 1 * s := by fun_prop
  have h1 := norm_cfc_sq hρ hl
  have h0 : cfc (fun s : ℝ => -t + 1 * s) K e = 0 := by rw [cfc_linear hK, he]; simp
  rw [h0, norm_zero, zero_pow two_ne_zero] at h1
  have h2 := ae_zero_of_integral hρ (hl.pow 2) (fun s => sq_nonneg _) h1.ge
  have h3 := cfc_eq_zero hρ (f := fun s => -f t + f s) (by fun_prop) (by
    filter_upwards [h2] with s hs
    have : -t + 1 * s = 0 := pow_eq_zero_iff two_ne_zero |>.1 hs
    have : s = t := by linarith
    rw [this]; ring)
  rw [cfc_const_add (-f t) f K hf.continuousOn] at h3
  simp only [Algebra.algebraMap_eq_smul_one, ContinuousLinearMap.add_apply,
    neg_smul] at h3
  exact (neg_add_eq_zero.1 h3).symm

end QOU.Transcendental.Observations.SpectralMeasure
