import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.NormETau

/-!
# `GaroufalidisWheelerFigureEightDet`, step 14 of 15: `theta_ne_zero`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 theta_ne_zero
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

/-- `θ(t⁻¹; q)` vanishes only on the lattice `ℤ + τℤ`. -/
theorem theta_ne_zero {z τ : ℂ} (hτ : 0 < τ.im) (hz : OffLattice z τ) :
    jacobiTheta (e z)⁻¹ (e τ) ≠ 0 := by
  intro h
  obtain ⟨n, hn⟩ := theta_zero (e_ne_zero τ) (norm_e_tau hτ) (inv_ne_zero (e_ne_zero z)) h
  have h1 : e (z + n * τ) = 1 := by
    have h2 : e (n * τ) = e τ ^ n := by
      unfold e; rw [← Complex.exp_int_mul]; congr 1; ring
    rw [e_add, h2, ← hn, mul_inv_cancel₀ (e_ne_zero z)]
  unfold e at h1
  obtain ⟨m, hm⟩ := Complex.exp_eq_one_iff.1 h1
  have hm' : z + n * τ = m := by
    have h2 : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
    apply mul_left_cancel₀ h2; rw [hm]; ring
  exact hz m (-n) (by push_cast; linear_combination hm')

end QOU.QCalculus.GaroufalidisWheelerFigureEight
