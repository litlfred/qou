import QOU.Transcendental.HyperbolicVolume.Cone.SqNormEq

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `idealTet_infty_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `idealTet_infty_eq`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **The tetrahedron with a vertex at `∞`** is the region above the hemisphere through the other
three vertices, over the triangle they span (positively oriented). -/
theorem idealTet_infty_eq {o : ℂ} {R : ℝ} {v1 v2 v3 : ℂ} (h1 : ‖v1 - o‖ = R) (h2 : ‖v2 - o‖ = R)
    (h3 : ‖v3 - o‖ = R) (hor : 0 < cross (v2 - v1) (v3 - v1)) :
    idealTet ![none, some v1, some v2, some v3] = above o R (triangle v1 v2 v3) := by
  have e1 : (v1.re - o.re) ^ 2 + (v1.im - o.im) ^ 2 = R ^ 2 := by
    rw [← h1, sq_norm_eq]; simp
  have e2 : (v2.re - o.re) ^ 2 + (v2.im - o.im) ^ 2 = R ^ 2 := by
    rw [← h2, sq_norm_eq]; simp
  have e3 : (v3.re - o.re) ^ 2 + (v3.im - o.im) ^ 2 = R ^ 2 := by
    rw [← h3, sq_norm_eq]; simp
  have hC : cross (v2 - v1) (v3 - v1) = (v2.re - v1.re) * (v3.im - v1.im)
      - (v2.im - v1.im) * (v3.re - v1.re) := by rw [cross_eq]; simp
  ext p
  rw [mem_idealTet_infty]
  simp only [above, triangle, mem_setOf_eq, cross_eq, sub_re, sub_im, sq_norm_eq]
  rw [hC] at hor
  constructor
  · rintro ⟨μ0, h0, a, ha, b, hb, c, hc, hρ, hz, hs⟩
    have hzr : p.z.re = a * v1.re + b * v2.re + c * v3.re := by rw [hz]; simp
    have hzi : p.z.im = a * v1.im + b * v2.im + c * v3.im := by rw [hz]; simp
    obtain rfl : a = 1 - b - c := by linarith
    rw [hzr, hzi] at hρ ⊢
    refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
    · exact (mul_nonneg hc hor.le).trans_eq (by ring)
    · exact (mul_nonneg ha hor.le).trans_eq (by ring)
    · exact (mul_nonneg hb hor.le).trans_eq (by ring)
    · have key : (b * v2.re + c * v3.re + (1 - b - c) * v1.re - o.re) ^ 2
          + (b * v2.im + c * v3.im + (1 - b - c) * v1.im - o.im) ^ 2 + p.t ^ 2 - R ^ 2 = μ0 := by
        linear_combination hρ + (1 - b - c) * e1 + b * e2 + c * e3
      linarith
  · rintro ⟨⟨t1, t2, t3⟩, hab⟩
    obtain ⟨hs, hre, him, hρ⟩ := cone_aux v1.re v1.im v2.re v2.im v3.re v3.im p.z.re p.z.im p.t
      o.re o.im R e1 e2 e3 hor.ne'
    refine ⟨_, by linarith, _, div_nonneg t2 hor.le, _, div_nonneg t3 hor.le, _,
      div_nonneg t1 hor.le, hρ, ?_, hs⟩
    apply Complex.ext
    · simp only [Complex.add_re, Complex.re_ofReal_mul]; exact hre
    · simp only [Complex.add_im, Complex.im_ofReal_mul]; exact him

end QOU.HyperbolicVolume
