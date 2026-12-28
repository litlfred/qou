import Mathlib.Analysis.Calculus.Deriv.Star
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.Transcendental.MathlibExt.CyclicPoch.BConj
import QOU.Transcendental.MathlibExt.CyclicPoch.InterpDeriv

/-!
# The interpolation and complex conjugation

Archimedean step: T3 interp_conj
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex ComplexConjugate

/-- `interp z = q^{(z² - (N-1) z)/2} · conj (interp (conj z))` on `|Re z| < 1`, because `1 - qᵘ = -qᵘ (1 - q⁻ᵘ)`. -/
theorem interp_conj {N : ℕ} (hN : N ≠ 0) {z : ℂ} (h1 : -1 < z.re) (h2 : z.re < 1) :
    interp N z = cexp (2 * Real.pi * I / N * ((z ^ 2 - (N - 1) * z) / 2)) * conj (interp N (conj z)) := by
  have cS : Convex ℝ {s : ℂ | -1 < s.re ∧ s.re < 1} := (convex_halfSpace_re_gt _).inter (convex_halfSpace_re_lt _)
  have oS : IsOpen {s : ℂ | -1 < s.re ∧ s.re < 1} :=
    (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  let E : ℂ → ℂ := fun z => cexp (2 * Real.pi * I / N * ((z ^ 2 - (N - 1) * z) / 2))
  let R : ℂ → ℂ := fun z => conj (interp N (conj z))
  have nI : ∀ w, interp N w ≠ 0 := fun w => exp_ne_zero _
  have nR : ∀ w, R w ≠ 0 := fun w => (map_ne_zero _).2 (nI _)
  have nE : ∀ w, E w ≠ 0 := fun w => exp_ne_zero _
  have dE : ∀ w, HasDerivAt E (E w * (2 * Real.pi * I / N * (w - (N - 1) / 2))) w := fun w => by
    have := ((((hasDerivAt_id w).pow 2).sub ((hasDerivAt_id w).const_mul ((N : ℂ) - 1))).div_const 2).const_mul (2 * Real.pi * I / N) |>.cexp
    refine this.congr_deriv ?_
    simp only [id, E, Pi.sub_apply, Pi.pow_apply]; push_cast; ring
  have dR : ∀ w : ℂ, -1 < w.re → w.re < 1 → HasDerivAt R (R w * conj (B N (conj w))) w := fun w h1 h2 => by
    have := (hasDerivAt_interp hN (z := conj w) (by simpa using ⟨h1, h2⟩)).star_conj
    rw [conj_conj] at this
    refine this.congr_deriv ?_
    simp [R]
  have hd : ∀ w ∈ {s : ℂ | -1 < s.re ∧ s.re < 1}, HasDerivAt (fun w => interp N w * (E w * R w)⁻¹) 0 w := fun w hw => by
    have h := (hasDerivAt_interp hN hw).mul (((dE w).mul (dR w hw.1 hw.2)).inv (mul_ne_zero (nE w) (nR w)))
    refine h.congr_deriv ?_
    have := B_conj hN hw.1 hw.2
    have a := nE w; have b := nR w
    simp only [Pi.mul_apply, Pi.inv_apply]
    rw [this]; field_simp; ring
  have h := oS.is_const_of_deriv_eq_zero cS.isPreconnected (fun w hw => (hd w hw).differentiableAt.differentiableWithinAt)
    (fun w hw => (hd w hw).deriv) (x := z) (y := 0) ⟨h1, h2⟩ (by simp)
  have e0 : interp N 0 * (E 0 * R 0)⁻¹ = 1 := by simp [interp, E, R]
  simp only [e0] at h
  rwa [← div_eq_mul_inv, div_eq_one_iff_eq (mul_ne_zero (nE z) (nR z))] at h

end QOU.MathlibExt.CyclicPoch
