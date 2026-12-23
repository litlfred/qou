import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.LinkingIntegral

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand

In the upper half-space let `r = |x - y|` and let `R` be the distance of `x` to the mirror image of `y`. The integrand of the linking
integral in hyperbolic space and Gauss's integrand differ by derivatives along the two curves of the explicit function `hf`
(`parIntegrand_sub_gauss`).

The function comes from the unit vector at `y` that points away from `x`, once for each geometry: both have the same azimuth `φ`, so the
difference of the two area forms is the differential of `(cos θ₁ - cos θ₀) dφ`; the connection form of the frame gives a further term.

Archimedean step: T3 the integrand of the linking integral in hyperbolic space

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

/-- The distance of two points. -/
noncomputable def hr (x y : Fin 3 → ℝ) : ℝ := √((x 0 - y 0) ^ 2 + (x 1 - y 1) ^ 2 + (x 2 - y 2) ^ 2)

/-- The distance of a point to the mirror image of another. -/
noncomputable def hR (x y : Fin 3 → ℝ) : ℝ := √((x 0 - y 0) ^ 2 + (x 1 - y 1) ^ 2 + (x 2 + y 2) ^ 2)

/-- The function of a point `x` and of a point `y` with a velocity `b`. -/
noncomputable def hf (x y b : Fin 3 → ℝ) : ℝ :=
  (hR x y + 2 * x 2) / (hr x y * hR x y * (hR x y + x 2 + y 2)) * ((y 0 - x 0) * b 1 - (y 1 - x 1) * b 0)

/-- The derivative of `hf` when `x` moves with the velocity `a`. -/
noncomputable def dhf (x y a b : Fin 3 → ℝ) : ℝ :=
  let r := hr x y
  let R := hR x y
  let r' := ((x 0 - y 0) * a 0 + (x 1 - y 1) * a 1 + (x 2 - y 2) * a 2) / r
  let R' := ((x 0 - y 0) * a 0 + (x 1 - y 1) * a 1 + (x 2 + y 2) * a 2) / R
  ((R' + 2 * a 2) * (r * R * (R + x 2 + y 2)) - (R + 2 * x 2) * ((r' * R + r * R') * (R + x 2 + y 2) + r * R * (R' + a 2))) /
      (r * R * (R + x 2 + y 2)) ^ 2 * ((y 0 - x 0) * b 1 - (y 1 - x 1) * b 0) +
    (R + 2 * x 2) / (r * R * (R + x 2 + y 2)) * (a 1 * b 0 - a 0 * b 1)

lemma hr_symm (x y : Fin 3 → ℝ) : hr y x = hr x y := by unfold hr; congr 1; ring

lemma hR_symm (x y : Fin 3 → ℝ) : hR y x = hR x y := by unfold hR; congr 1; ring

lemma hr_sq (x y : Fin 3 → ℝ) : hr x y ^ 2 = (x 0 - y 0) ^ 2 + (x 1 - y 1) ^ 2 + (x 2 - y 2) ^ 2 := sq_sqrt (by positivity)

lemma hR_sq (x y : Fin 3 → ℝ) : hR x y ^ 2 = (x 0 - y 0) ^ 2 + (x 1 - y 1) ^ 2 + (x 2 + y 2) ^ 2 := sq_sqrt (by positivity)

lemma hr_pos {x y : Fin 3 → ℝ} (h : x ≠ y) : 0 < hr x y := by
  refine lt_of_le_of_ne (sqrt_nonneg _) fun e => h ?_
  have h1 := hr_sq x y
  rw [← e] at h1
  have a0 : x 0 - y 0 = 0 := by nlinarith [sq_nonneg (x 0 - y 0), sq_nonneg (x 1 - y 1), sq_nonneg (x 2 - y 2)]
  have a1 : x 1 - y 1 = 0 := by nlinarith [sq_nonneg (x 0 - y 0), sq_nonneg (x 1 - y 1), sq_nonneg (x 2 - y 2)]
  have a2 : x 2 - y 2 = 0 := by nlinarith [sq_nonneg (x 0 - y 0), sq_nonneg (x 1 - y 1), sq_nonneg (x 2 - y 2)]
  ext i
  fin_cases i
  · exact sub_eq_zero.1 a0
  · exact sub_eq_zero.1 a1
  · exact sub_eq_zero.1 a2

lemma hR_pos {x y : Fin 3 → ℝ} (hx : 0 < x 2) (hy : 0 < y 2) : 0 < hR x y := sqrt_pos.2 (by positivity)

lemma hasDerivAt_hf {x : ℝ → Fin 3 → ℝ} {a : Fin 3 → ℝ} {s : ℝ} (h : HasDerivAt x a s) {y : Fin 3 → ℝ} (b : Fin 3 → ℝ) (hne : x s ≠ y)
    (hx : 0 < x s 2) (hy : 0 < y 2) : HasDerivAt (fun s => hf (x s) y b) (dhf (x s) y a b) s := by
  have c := fun i => hasDerivAt_pi.1 h i
  have p1 := hr_pos hne
  have p2 := hR_pos hx hy
  have k := ((((c 0).sub_const (y 0)).pow 2).add (((c 1).sub_const (y 1)).pow 2))
  have d1 : HasDerivAt (fun s => hr (x s) y)
      (((x s 0 - y 0) * a 0 + (x s 1 - y 1) * a 1 + (x s 2 - y 2) * a 2) / hr (x s) y) s := by
    refine ((k.add (((c 2).sub_const (y 2)).pow 2)).sqrt (sqrt_pos.1 p1).ne').congr_deriv ?_
    change _ / (2 * hr (x s) y) = _
    field_simp
    ring
  have d2 : HasDerivAt (fun s => hR (x s) y)
      (((x s 0 - y 0) * a 0 + (x s 1 - y 1) * a 1 + (x s 2 + y 2) * a 2) / hR (x s) y) s := by
    refine ((k.add (((c 2).add_const (y 2)).pow 2)).sqrt (sqrt_pos.1 p2).ne').congr_deriv ?_
    change _ / (2 * hR (x s) y) = _
    field_simp
    ring
  have d3 := (d2.add ((c 2).const_mul 2)).div ((d1.mul d2).mul ((d2.add (c 2)).add_const (y 2)))
    (mul_pos (mul_pos p1 p2) (add_pos (add_pos p2 hx) hy)).ne'
  refine (d3.mul ((((c 0).const_sub (y 0)).mul_const (b 1)).sub (((c 1).const_sub (y 1)).mul_const (b 0)))).congr_deriv ?_
  simp only [dhf, Pi.add_apply, Pi.mul_apply, Pi.div_apply, Pi.sub_apply]
  ring

/-- **The sum of the two derivatives** is the difference of Gauss's integrand and the integrand in hyperbolic space, in coordinates. -/
lemma dhf_add {x y : Fin 3 → ℝ} (h : x ≠ y) (hx : 0 < x 2) (hy : 0 < y 2) (a b : Fin 3 → ℝ) :
    dhf x y a b + dhf y x b a =
      (hr x y ^ 2 + hR x y ^ 2) / (hr x y ^ 3 * hR x y ^ 3) *
        (((y 0 - x 0) * a 0 + (y 1 - x 1) * a 1) * ((y 0 - x 0) * b 1 - (y 1 - x 1) * b 0) +
          ((y 0 - x 0) * b 0 + (y 1 - x 1) * b 1) * ((y 0 - x 0) * a 1 - (y 1 - x 1) * a 0) +
          (y 2 ^ 2 - x 2 ^ 2) * (a 0 * b 1 - a 1 * b 0) + 2 * y 2 * (b 2 * ((y 0 - x 0) * a 1 - (y 1 - x 1) * a 0)) -
          2 * x 2 * (a 2 * ((y 0 - x 0) * b 1 - (y 1 - x 1) * b 0))) +
      ((x 0 - y 0) * (a 1 * b 2 - a 2 * b 1) + (x 1 - y 1) * (a 2 * b 0 - a 0 * b 2) + (x 2 - y 2) * (a 0 * b 1 - a 1 * b 0)) /
        hr x y ^ 3 := by
  have p1 := (hr_pos h).ne'
  have p2 := (hR_pos hx hy).ne'
  have p3 : hR x y + x 2 + y 2 ≠ 0 := by have := hR_pos hx hy; positivity
  have p4 : hR x y + y 2 + x 2 ≠ 0 := by rw [add_right_comm]; exact p3
  have e1 : hR x y ^ 2 = hr x y ^ 2 + 4 * x 2 * y 2 := by rw [hr_sq, hR_sq]; ring
  have e2 : (y 0 - x 0) ^ 2 + (y 1 - x 1) ^ 2 = hr x y ^ 2 - (x 2 - y 2) ^ 2 := by rw [hr_sq]; ring
  simp only [dhf, hr_symm x y, hR_symm x y]
  generalize hr x y = r at *
  generalize hR x y = R at *
  generalize x 2 = h at *
  generalize y 2 = k at *
  rw [show x 0 - y 0 = -(y 0 - x 0) by ring, show x 1 - y 1 = -(y 1 - x 1) by ring]
  generalize y 0 - x 0 = w at *
  generalize y 1 - x 1 = v at *
  rw [show R + k + h = R + h + k by ring] at *
  field_simp
  linear_combination ((R + h + k) * R ^ 2 * (b 2 * (w * a 1 - v * a 0) - a 2 * (w * b 1 - v * b 0)) -
      (h - k) * (R ^ 3 + R ^ 2 * (h + k) + 2 * R * r ^ 2 + (h + k) * r ^ 2) * (a 0 * b 1 - a 1 * b 0)) * e1 +
    (h - k) * (R ^ 3 + R ^ 2 * (h + k) + 2 * R * r ^ 2 + (h + k) * r ^ 2) * (a 0 * b 1 - a 1 * b 0) * e2

/-- The integrand in coordinates, with the gradient of `cosh d`. -/
lemma triple_gradCosh (x y : H3) (a b : T3) :
    triple (transport y x (x.t⁻¹ • a)) (y.t⁻¹ • b) (gradCosh x y) =
      (((coord y 0 - coord x 0) * a 0 + (coord y 1 - coord x 1) * a 1) * ((coord y 0 - coord x 0) * b 1 - (coord y 1 - coord x 1) * b 0) +
          ((coord y 0 - coord x 0) * b 0 + (coord y 1 - coord x 1) * b 1) *
            ((coord y 0 - coord x 0) * a 1 - (coord y 1 - coord x 1) * a 0) +
          (coord y 2 ^ 2 - coord x 2 ^ 2) * (a 0 * b 1 - a 1 * b 0) +
          2 * coord y 2 * (b 2 * ((coord y 0 - coord x 0) * a 1 - (coord y 1 - coord x 1) * a 0)) -
          2 * coord x 2 * (a 2 * ((coord y 0 - coord x 0) * b 1 - (coord y 1 - coord x 1) * b 0))) / (2 * x.t ^ 2 * y.t ^ 2) := by
  have hx := x.pos.ne'
  have hy := y.pos.ne'
  have hD : ‖axis x y‖ ^ 2 = (y.z.re - x.z.re) ^ 2 + (y.z.im - x.z.im) ^ 2 + (x.t + y.t) ^ 2 := by
    rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]
    simp [axis, pos', e]; ring
  have h0 : (y.z.re - x.z.re) ^ 2 + (y.z.im - x.z.im) ^ 2 + (x.t + y.t) ^ 2 ≠ 0 := by
    have := add_pos x.pos y.pos; positivity
  rw [transport_apply, gradCosh, hD]
  simp only [flip, S3.inner3]
  simp [triple, axis, pos', e, coord]
  field_simp
  ring

/-- **The integrand of the linking integral in hyperbolic space** is Gauss's integrand and two derivatives. -/
theorem parIntegrand_sub_gauss {x y : H3} (h : x ≠ y) (a b : T3) :
    triple (transport y x (x.t⁻¹ • a)) (y.t⁻¹ • b) (deriv (fun α => (sinh α)⁻¹) (dist x y) • gradDist x y) =
      4 * π * gauss (coord x) (coord y) a b - (dhf (coord x) (coord y) a b + dhf (coord y) (coord x) b a) := by
  have hx := x.pos
  have hy := y.pos
  have hs : 0 < sinh (dist x y) := sinh_pos_iff.2 (dist_pos.2 h)
  have hne : coord x ≠ coord y := fun e => h (by
    have e0 := congrFun e 0
    have e1 := congrFun e 1
    have e2 := congrFun e 2
    simp only [coord] at e0 e1 e2
    exact H3.ext (Complex.ext e0 e1) e2)
  have pr := hr_pos hne
  have pR : 0 < hR (coord x) (coord y) := hR_pos hx hy
  have er := hr_sq (coord x) (coord y)
  have eR := hR_sq (coord x) (coord y)
  have er' : hr (coord x) (coord y) ^ 2 = ‖x.z - y.z‖ ^ 2 + (x.t - y.t) ^ 2 := by
    rw [er, Complex.sq_norm, Complex.normSq_apply]; simp [coord]; ring
  have eR' : hR (coord x) (coord y) ^ 2 = hr (coord x) (coord y) ^ 2 + 4 * x.t * y.t := by
    rw [er, eR]; simp [coord]; ring
  have hc : cosh (dist x y) = (hr (coord x) (coord y) ^ 2 + hR (coord x) (coord y) ^ 2) / (4 * x.t * y.t) := by
    rw [cosh_dist, eR', ← er']; field_simp; ring
  have hsh : sinh (dist x y) = hr (coord x) (coord y) * hR (coord x) (coord y) / (2 * x.t * y.t) := by
    refine (pow_left_inj₀ hs.le (by positivity) two_ne_zero).1 ?_
    rw [sinh_sq, hc, div_pow, mul_pow, eR']; field_simp; linear_combination (-16) * hr (coord x) (coord y) ^ 2 * eR'
  have hd : deriv (fun α => (sinh α)⁻¹) (dist x y) = -cosh (dist x y) / sinh (dist x y) ^ 2 :=
    ((hasDerivAt_sinh _).inv hs.ne').deriv
  have hg : gauss (coord x) (coord y) a b = (4 * π)⁻¹ * (((coord x 0 - coord y 0) * (a 1 * b 2 - a 2 * b 1) +
      (coord x 1 - coord y 1) * (a 2 * b 0 - a 0 * b 2) + (coord x 2 - coord y 2) * (a 0 * b 1 - a 1 * b 0)) / hr (coord x) (coord y) ^ 3) := by
    have en : nrm (coord x - coord y) = hr (coord x) (coord y) := by
      rw [nrm, EuclideanSpace.norm_eq, hr, Fin.sum_univ_three]; simp
    simp only [gauss, bsK, smul_dotProduct, smul_eq_mul, en]
    simp only [cross_apply, dotProduct, Fin.sum_univ_three]
    simp
    ring
  have t1 : ∀ (k : ℝ) (u v w : T3), triple u v (k • w) = k * triple u v w := fun k u v w => by simp [triple]; ring
  rw [dhf_add hne hx hy, gradDist, norm_gradCosh, t1, t1, triple_gradCosh, hd, hc, hsh, hg]
  generalize hr (coord x) (coord y) = r at *
  generalize hR (coord x) (coord y) = R at *
  field_simp
  ring

end QOU.FluidDynamics.H3
