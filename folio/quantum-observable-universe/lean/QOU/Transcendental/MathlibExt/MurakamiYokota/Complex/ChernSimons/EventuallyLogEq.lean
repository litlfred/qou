/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ChernSimons.ContinuousAtCosRoot

/-!
# The parameter of the first tetrahedron near the complete structure

Archimedean step: T1 `eventually_log_eq`
-/

set_option autoImplicit false

open Complex Filter Topology

namespace MathlibExt.MurakamiYokota

/-- **The branch of `φ`.** Let `z`, `w` be the parameters of the two tetrahedra, with the holonomy
`u` of the meridian near `0`. The equations give `e^{-φ}` as a root of a quadratic equation, and
`Im z > 0` decides which root. So `log z = -u - φ(u)`. -/
theorem eventually_log_eq : ∀ᶠ u : ℂ in 𝓝 0, ∀ z w : ℂ, 0 < z.im → (1 - z) * w = exp (-u) →
    (1 - w) * z = exp (-u) ^ 2 → log z = -u - phiC u := by
  have h0 : ((Real.pi / 3 : ℝ) * I : ℂ).im = Real.pi / 3 := by simp
  have hr : log (cosRoot 0) = (Real.pi / 3 : ℝ) * I := by
    rw [cosRoot_zero, log_exp] <;> rw [h0] <;> linarith [Real.pi_pos]
  have hs : cosRoot 0 ∈ slitPlane := by
    left
    rw [cosRoot_zero, exp_ofReal_mul_I_re, Real.cos_pi_div_three]; norm_num
  have c1 : ContinuousAt (fun u : ℂ => (-u + log (cosRoot u)).im) 0 :=
    continuous_im.continuousAt.comp (continuousAt_neg.add (continuousAt_cosRoot.clog hs))
  have c2 : ContinuousAt (fun u : ℂ => (exp (-u) * (cosRoot u)⁻¹).im) 0 :=
    continuous_im.continuousAt.comp ((continuous_exp.comp continuous_neg).continuousAt.mul
      (continuousAt_cosRoot.inv₀ (slitPlane_ne_zero hs)))
  have v1 : (-(0:ℂ) + log (cosRoot 0)).im = Real.pi / 3 := by rw [hr]; simp
  have v2 : (exp (-(0:ℂ)) * (cosRoot 0)⁻¹).im < 0 := by
    rw [neg_zero, exp_zero, one_mul, cosRoot_zero, ← Complex.exp_neg, ← neg_mul, ← ofReal_neg,
      exp_ofReal_mul_I_im, Real.sin_neg, Real.sin_pi_div_three]
    have : 0 < √(3:ℝ) := by positivity
    linarith
  filter_upwards [c1.tendsto.eventually_const_lt (show -Real.pi < (-(0:ℂ) + log (cosRoot 0)).im by
      rw [v1]; linarith [Real.pi_pos]),
    c1.tendsto.eventually_lt_const (show (-(0:ℂ) + log (cosRoot 0)).im < Real.pi by
      rw [v1]; linarith [Real.pi_pos]),
    c2.eventually (gt_mem_nhds v2)] with u e1 e2 e3 z w hz h1 h2
  set r := cosRoot u with hrdef
  have hm := cosRoot_mul u
  rw [← hrdef] at hm
  have hr0 : r ≠ 0 := left_ne_zero_of_mul_eq_one hm
  have hsum : r + r⁻¹ = 2 * cosh u - 1 := by
    rw [inv_eq_of_mul_eq_one_right hm, hrdef, cosRoot]; ring
  have he : exp (-u) * exp u = 1 := by rw [← Complex.exp_add]; simp
  -- `z e^u` is a root
  have hq : (z * exp u - r) * (z * exp u - r⁻¹) = 0 := by
    have h3 : z ^ 2 * exp u ^ 2 - z * exp u * (exp u + exp (-u) - 1) + 1 = 0 := by
      linear_combination -exp u ^ 2 * (z * h1 + (1 - z) * h2) +
        (z * (exp (-u) * exp u) - z * exp u - exp (-u) * exp u - 1) * he
    have h4 : r + r⁻¹ = exp u + exp (-u) - 1 := by rw [hsum, cosh]; ring
    have h5 : r * r⁻¹ = 1 := mul_inv_cancel₀ hr0
    linear_combination h3 - z * exp u * h4 + h5
  have hz1 : ∀ s, z * exp u - s = 0 → z = exp (-u) * s := fun s hs => by
    linear_combination exp (-u) * hs - z * he
  rcases mul_eq_zero.1 hq with h | h
  · rw [hz1 _ h, phiC, ← hrdef]
    have : exp (-u) * r = exp (-u + log r) := by rw [Complex.exp_add, exp_log hr0]
    rw [this, log_exp e1 e2.le]; ring
  · rw [hz1 _ h] at hz
    exact absurd hz (not_lt.2 e3.le)

end MathlibExt.MurakamiYokota
