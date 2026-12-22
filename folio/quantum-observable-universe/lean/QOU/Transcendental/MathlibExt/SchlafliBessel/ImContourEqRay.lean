/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ExistsPrimitive
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegralLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayEnd
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `im_contour_eq_ray`

Part of the proof of Johansson's Lemma 3.9: bending the contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `im_contour_eq_ray`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem im_contour_eq_ray {f : ℂ → ℂ} (hf : Differentiable ℂ f)
    (hr : ∀ x : ℝ, (f x).im = 0)
    (hi : IntegrableOn (fun x : ℝ => f (x + Real.pi * I)) (Ioi 0)) {x : ℝ} (hx : 0 ≤ x) :
    (contour f).im = ((∫ u in (0 : ℝ)..rayLen, f (x + u * rayDir) * rayDir) +
      ∫ y in Ioi (x + rayLen / 2), f (y + Real.pi * I)).im := by
  obtain ⟨G, hG⟩ := exists_primitive hf
  have hc := hf.continuous
  have h1 : ∫ θ in (0 : ℝ)..Real.pi, f (θ * I) * I = G (Real.pi * I) - G 0 := by
    simpa using integral_line hG hc 0 I 0 Real.pi
  have h2 := integral_line hG hc x rayDir 0 rayLen
  rw [ray_end, Complex.ofReal_zero, zero_mul, add_zero] at h2
  have h3 : ∫ y in (0 : ℝ)..(x + rayLen / 2), f (y + Real.pi * I) =
      G ((x + rayLen / 2 : ℝ) + Real.pi * I) - G (Real.pi * I) := by
    simpa [add_comm] using integral_line hG hc (Real.pi * I) 1 0 (x + rayLen / 2)
  have h4 : (G x - G 0).im = 0 := by
    have h := integral_line hG hc 0 1 0 x
    simp only [zero_add, mul_one, Complex.ofReal_zero] at h
    have e : ∀ y : ℝ, f y = ((f y).re : ℂ) := fun y => Complex.ext rfl (hr y)
    rw [← h, intervalIntegral.integral_congr fun y _ => e y, intervalIntegral.integral_ofReal,
      Complex.ofReal_im]
  have h5 : ∫ y in Ioi (0 : ℝ), f (y + Real.pi * I) =
      (∫ y in (0 : ℝ)..(x + rayLen / 2), f (y + Real.pi * I)) +
        ∫ y in Ioi (x + rayLen / 2), f (y + Real.pi * I) := by
    have h0 : 0 ≤ x + rayLen / 2 := by linarith [rayLen_pos]
    rw [intervalIntegral.integral_of_le h0, ← setIntegral_union Ioc_disjoint_Ioi_same
      measurableSet_Ioi (hi.mono_set Ioc_subset_Ioi_self) (hi.mono_set (Ioi_subset_Ioi h0)),
      Ioc_union_Ioi_eq_Ioi h0]
  rw [contour, h1, h5, h2, h3]
  simp only [Complex.add_im, Complex.sub_im] at h4 ⊢
  linarith

end MathlibExt.BesselAiry
