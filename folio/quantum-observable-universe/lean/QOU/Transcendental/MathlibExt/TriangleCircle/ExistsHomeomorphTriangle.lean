import QOU.Transcendental.MathlibExt.TriangleCircle.FrontierSolidTriangle

/-!
# A triangle is a round circle: `exists_homeomorph_triangle`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.TriangleCircle`.

Archimedean step: T3 `exists_homeomorph_triangle`
-/

set_option autoImplicit false

open Metric Set Topology
open QOU.MathlibExt.PL

namespace MathlibExt.SphereChart

/-- A homeomorphism of the plane carries the triangle to the unit circle. -/
theorem exists_homeomorph_triangle : ∃ h : ℂ ≃ₜ ℂ, h '' frontier solidTriangle = sphere 0 1 := by
  have hcv : Convex ℝ solidTriangle := by
    intro x hx y hy a b ha hb hab
    refine ⟨?_, ?_, ?_⟩ <;> simp only [Complex.add_re, Complex.add_im, Complex.real_smul, Complex.mul_re, Complex.mul_im,
      Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, add_zero]
    · exact add_nonneg (mul_nonneg ha hx.1) (mul_nonneg hb hy.1)
    · exact add_nonneg (mul_nonneg ha hx.2.1) (mul_nonneg hb hy.2.1)
    · nlinarith [hx.2.2, hy.2.2]
  have hb : Bornology.IsBounded solidTriangle := (isBounded_closedBall (x := (0 : ℂ)) (r := 2)).subset fun z hz => by
    obtain ⟨h1, h2, h3⟩ := hz
    rw [mem_closedBall_zero_iff]
    refine (Complex.norm_le_abs_re_add_abs_im z).trans ?_
    rw [abs_of_nonneg h1, abs_of_nonneg h2]
    linarith
  have hne : (interior solidTriangle).Nonempty := by
    refine ⟨⟨1 / 4, 1 / 4⟩, mem_interior.2 ⟨{z | 0 < z.re ∧ 0 < z.im ∧ z.re + z.im < 1},
      fun z hz => ⟨hz.1.le, hz.2.1.le, hz.2.2.le⟩,
      (isOpen_lt continuous_const Complex.continuous_re).inter ((isOpen_lt continuous_const Complex.continuous_im).inter
        (isOpen_lt (Complex.continuous_re.add Complex.continuous_im) continuous_const)), by
      refine ⟨?_, ?_, ?_⟩ <;> norm_num⟩⟩
  obtain ⟨h, -, -, h3⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall hcv hne hb
  exact ⟨h, h3⟩

end MathlibExt.SphereChart
