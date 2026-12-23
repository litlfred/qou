import QOU.Transcendental.MathlibExt.AsymptoticLinking.BiotSavartPotential
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# Vector potentials of `r / |r|³`

For a unit vector `N` the field `W_N(r) = N × r / (|r| (|r| + N · r))` is smooth away from the ray
`-ℝ≥0 N` (`U N`) and has curl `r / |r|³` there (`curl_monoField`). For two unit vectors `N`, `M`
with `N ≠ -M` the difference `W_N - W_M` is twice the differential of the argument of the complex
function `trans N M r = |r|(1 + N·M) + (N + M)·r + i r·(N × M)`, which has no zero on `U N ∩ U M`
(`trans_ne_zero`, `trans_im_deriv`).

Archimedean step: T2 derivative of the monopole potential
-/

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.GaussLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The complement of the ray `-ℝ≥0 N`, for a unit vector `N`. -/
def U (N : E3) : Set E3 := {r | 0 < nrm r + N ⬝ᵥ r}

lemma isOpen_U (N : E3) : IsOpen (U N) :=
  isOpen_lt continuous_const (continuous_nrm.add (continuous_const.dotProduct continuous_id))

lemma nrm_zero : nrm 0 = 0 := by simp [nrm]

lemma nrm_pos_of_ne {r : E3} (h : r ≠ 0) : 0 < nrm r := by
  refine (nrm_nonneg r).lt_of_ne' fun h0 => h ?_
  have := norm_eq_zero.1 (show ‖WithLp.toLp 2 r‖ = 0 from h0)
  exact (WithLp.toLp_injective 2) (this.trans rfl)

lemma ne_zero_of_mem {N r : E3} (h : r ∈ U N) : r ≠ 0 := by
  rintro rfl
  have : (0 : ℝ) < nrm 0 + N ⬝ᵥ 0 := h
  rw [nrm_zero, dotProduct_zero, add_zero] at this
  exact lt_irrefl _ this

lemma contDiffAt_nrm {r : E3} (h : r ≠ 0) : ContDiffAt ℝ 1 nrm r := by
  have h1 : ContDiffAt ℝ 1 (fun x : EuclideanSpace ℝ (Fin 3) => ‖x‖) (WithLp.toLp 2 r) :=
    contDiffAt_norm ℝ fun h0 => h ((WithLp.toLp_injective 2) (h0.trans rfl))
  exact h1.comp r (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 3 => ℝ).symm.contDiff.contDiffAt

/-- `d|r| = r · dr / |r|`. -/
lemma hasDerivAt_nrm {c : ℝ → E3} {c' : E3} {t : ℝ} (hc : HasDerivAt c c' t) (h : c t ≠ 0) :
    HasDerivAt (fun s => nrm (c s)) (c t ⬝ᵥ c' / nrm (c t)) t := by
  have h1 := ((contDiffAt_nrm h).differentiableAt le_rfl).hasFDerivAt.comp_hasDerivAt t hc
  have h2 : HasDerivAt (fun s => c s ⬝ᵥ c s) (c' ⬝ᵥ c t + c t ⬝ᵥ c') t := by
    have hi := hasDerivAt_pi.1 hc
    simp only [dotProduct, Fin.sum_univ_three]
    exact ((((hi 0).mul (hi 0)).add ((hi 1).mul (hi 1))).add ((hi 2).mul (hi 2))).congr_deriv
      (by ring)
  have h3 := (h1.pow 2).unique (h2.congr_of_eventuallyEq
    (Eventually.of_forall fun s => nrm_sq (c s)))
  have hp := nrm_pos_of_ne h
  refine h1.congr_deriv ?_
  rw [eq_div_iff hp.ne']
  rw [dotProduct_comm c'] at h3
  norm_num at h3
  linarith

/-- The vector potential `N × r / (|r| (|r| + N · r))`. -/
noncomputable def monoField (N r : E3) : E3 := (nrm r * (nrm r + N ⬝ᵥ r))⁻¹ • (N ⨯₃ r)

lemma contDiffAt_monoField {N r : E3} (h : r ∈ U N) : ContDiffAt ℝ 1 (monoField N) r := by
  have hr := ne_zero_of_mem h
  have h1 := contDiffAt_nrm hr
  have h2 : ContDiffAt ℝ 1 (fun r : E3 => N ⬝ᵥ r) r := by
    simp only [dotProduct]; fun_prop
  have h3 : ContDiffAt ℝ 1 (fun r : E3 => N ⨯₃ r) r :=
    (LinearMap.toContinuousLinearMap (crossProduct N)).contDiff.contDiffAt
  exact ((h1.mul (h1.add h2)).inv (mul_pos (nrm_pos_of_ne hr) h).ne').smul h3

/-- The derivative of `W_N` in the direction `a`, paired with `b`. -/
noncomputable def dmono (N r a b : E3) : ℝ :=
  (N ⨯₃ a) ⬝ᵥ b / (nrm r * (nrm r + N ⬝ᵥ r)) -
    (N ⨯₃ r) ⬝ᵥ b * (2 * (r ⬝ᵥ a) + r ⬝ᵥ a / nrm r * (N ⬝ᵥ r) + nrm r * (N ⬝ᵥ a)) /
      (nrm r * (nrm r + N ⬝ᵥ r)) ^ 2

lemma hasDerivAt_dot (N : E3) {c : ℝ → E3} {c' : E3} {t : ℝ} (hc : HasDerivAt c c' t) :
    HasDerivAt (fun s => N ⬝ᵥ c s) (N ⬝ᵥ c') t := by
  have hi := hasDerivAt_pi.1 hc
  simp only [dotProduct]
  exact HasDerivAt.fun_sum fun i _ => (hi i).const_mul (N i)

lemma hasDerivAt_cross_dot (N b : E3) {c : ℝ → E3} {c' : E3} {t : ℝ} (hc : HasDerivAt c c' t) :
    HasDerivAt (fun s => (N ⨯₃ c s) ⬝ᵥ b) ((N ⨯₃ c') ⬝ᵥ b) t := by
  have h := hasDerivAt_dot (b ⨯₃ N) hc
  have e : ∀ v : E3, (b ⨯₃ N) ⬝ᵥ v = (N ⨯₃ v) ⬝ᵥ b := fun v => by
    simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val]
    ring
  simpa only [e] using h

lemma hasDerivAt_monoField_dot {N : E3} (b : E3) {c : ℝ → E3} {c' : E3} {t : ℝ}
    (hc : HasDerivAt c c' t) (h : c t ∈ U N) :
    HasDerivAt (fun s => monoField N (c s) ⬝ᵥ b) (dmono N (c t) c' b) t := by
  have hr := ne_zero_of_mem h
  have hp := nrm_pos_of_ne hr
  have hD : 0 < nrm (c t) + N ⬝ᵥ c t := h
  have h1 := hasDerivAt_nrm hc hr
  have h2 := hasDerivAt_dot N hc
  have h3 := (hasDerivAt_cross_dot N b hc).div (h1.mul (h1.add h2)) (mul_pos hp hD).ne'
  have e : (fun s => monoField N (c s) ⬝ᵥ b) = fun s => (N ⨯₃ c s) ⬝ᵥ b /
      (nrm (c s) * (nrm (c s) + N ⬝ᵥ c s)) := funext fun s => by
    rw [monoField, smul_dotProduct, smul_eq_mul, div_eq_inv_mul]
  rw [e]
  refine h3.congr_deriv ?_
  rw [dmono]
  simp only [Pi.mul_apply, Pi.add_apply]
  field_simp
  ring

lemma fderiv_monoField {N r : E3} (h : r ∈ U N) (a b : E3) :
    fderiv ℝ (monoField N) r a ⬝ᵥ b = dmono N r a b := by
  have hc : HasDerivAt (fun s : ℝ => r + s • a) a 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const a).const_add r
  have h0 : r + (0 : ℝ) • a = r := by simp
  have h1 := hasDerivAt_monoField_dot (N := N) b hc (by rw [h0]; exact h)
  have h2 : HasFDerivAt (monoField N) (fderiv ℝ (monoField N) r) (r + (0 : ℝ) • a) := by
    rw [h0]; exact ((contDiffAt_monoField h).differentiableAt le_rfl).hasFDerivAt
  have h3 := hasDerivAt_dot b (h2.comp_hasDerivAt (0 : ℝ) hc)
  have h4 := h1.unique (h3.congr_of_eventuallyEq
    (Eventually.of_forall fun s => dotProduct_comm _ _))
  rw [h0] at h4
  rw [h4, dotProduct_comm]

/-- **`curl W_N = r / |r|³`.** -/
theorem curl_monoField {N r : E3} (hN : N ⬝ᵥ N = 1) (h : r ∈ U N) (a b : E3) :
    dmono N r a b - dmono N r b a = r ⬝ᵥ (a ⨯₃ b) * (nrm r)⁻¹ ^ 3 := by
  have hp := nrm_pos_of_ne (ne_zero_of_mem h)
  have hD : 0 < nrm r + N ⬝ᵥ r := h
  have hs := nrm_sq r
  rw [dmono, dmono]
  set p := nrm r
  simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val] at *
  generalize N 0 = n0 at *; generalize N 1 = n1 at *; generalize N 2 = n2 at *
  generalize r 0 = r0 at *; generalize r 1 = r1 at *; generalize r 2 = r2 at *
  generalize a 0 = a0; generalize a 1 = a1; generalize a 2 = a2
  generalize b 0 = b0; generalize b 1 = b1; generalize b 2 = b2
  field_simp
  linear_combination (a0*b1*n0^2*r2 + a0*b1*n0*n2*r0 + a0*b1*n1^2*r2 + a0*b1*n1*n2*r1 + 2*a0*b1*n2^2*r2 +
      2*a0*b1*n2*p - a0*b1*r2 - a0*b2*n0^2*r1 - a0*b2*n0*n1*r0 - 2*a0*b2*n1^2*r1 -
      a0*b2*n1*n2*r2 - 2*a0*b2*n1*p - a0*b2*n2^2*r1 + a0*b2*r1 - a1*b0*n0^2*r2 -
      a1*b0*n0*n2*r0 - a1*b0*n1^2*r2 - a1*b0*n1*n2*r1 - 2*a1*b0*n2^2*r2 - 2*a1*b0*n2*p +
      a1*b0*r2 + 2*a1*b2*n0^2*r0 + a1*b2*n0*n1*r1 + a1*b2*n0*n2*r2 + 2*a1*b2*n0*p +
      a1*b2*n1^2*r0 + a1*b2*n2^2*r0 - a1*b2*r0 + a2*b0*n0^2*r1 + a2*b0*n0*n1*r0 +
      2*a2*b0*n1^2*r1 + a2*b0*n1*n2*r2 + 2*a2*b0*n1*p + a2*b0*n2^2*r1 - a2*b0*r1 -
      2*a2*b1*n0^2*r0 - a2*b1*n0*n1*r1 - a2*b1*n0*n2*r2 - 2*a2*b1*n0*p - a2*b1*n1^2*r0 -
      a2*b1*n2^2*r0 + a2*b1*r0) * hs + ((r0^2 + r1^2 + r2^2)*(a0*b1*r2 - a0*b2*r1 - a1*b0*r2 + a1*b2*r0 + a2*b0*r1 - a2*b1*r0)) * hN

/-! ### The transition function -/

/-- The real part of the transition function. -/
noncomputable def transRe (N M r : E3) : ℝ := nrm r * (1 + N ⬝ᵥ M) + N ⬝ᵥ r + M ⬝ᵥ r

/-- The imaginary part of the transition function. -/
noncomputable def transIm (N M r : E3) : ℝ := (N ⨯₃ M) ⬝ᵥ r

/-- `|trans|² = 2 (1 + N·M)(|r| + N·r)(|r| + M·r)`. -/
lemma trans_sq {N M : E3} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (r : E3) :
    transRe N M r ^ 2 + transIm N M r ^ 2 =
      2 * (1 + N ⬝ᵥ M) * ((nrm r + N ⬝ᵥ r) * (nrm r + M ⬝ᵥ r)) := by
  have hs := nrm_sq r
  rw [transRe, transIm]
  set p := nrm r
  simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val] at *
  generalize N 0 = n0 at *; generalize N 1 = n1 at *; generalize N 2 = n2 at *
  generalize M 0 = m0 at *; generalize M 1 = m1 at *; generalize M 2 = m2 at *
  generalize r 0 = r0 at *; generalize r 1 = r1 at *; generalize r 2 = r2 at *
  linear_combination ((m0*n0 + m1*n1 + m2*n2 - 1)*(m0*n0 + m1*n1 + m2*n2 + 1)) * hs + (-m0^2*r0^2 + m0^2*r1^2 + m0^2*r2^2 - 2*m0*m1*r0*r1 - 2*m0*m2*r0*r2 + m1^2*r2^2 -
      2*m1*m2*r1*r2 + m2^2*r1^2 + r0^2) * hN + (-2*n0*n1*r0*r1 - 2*n0*n2*r0*r2 + n1^2*r0^2 - n1^2*r1^2 - 2*n1*n2*r1*r2 + n2^2*r0^2 -
      n2^2*r2^2 + r1^2 + r2^2) * hM

/-- The derivative of the argument of the transition function is `(W_N - W_M) · dr / 2`. -/
lemma trans_arg {N M r : E3} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (h1 : r ∈ U N) (h2 : r ∈ U M)
    (hNM : 0 < 1 + N ⬝ᵥ M) (a : E3) :
    (transIm N M a * transRe N M r -
        transIm N M r * (r ⬝ᵥ a / nrm r * (1 + N ⬝ᵥ M) + N ⬝ᵥ a + M ⬝ᵥ a)) /
      (transRe N M r ^ 2 + transIm N M r ^ 2) =
      (monoField N r ⬝ᵥ a - monoField M r ⬝ᵥ a) / 2 := by
  have hp := nrm_pos_of_ne (ne_zero_of_mem h1)
  have hD1 : 0 < nrm r + N ⬝ᵥ r := h1
  have hD2 : 0 < nrm r + M ⬝ᵥ r := h2
  have hs := nrm_sq r
  have key : (transIm N M a * transRe N M r * nrm r -
      transIm N M r * (r ⬝ᵥ a * (1 + N ⬝ᵥ M) + nrm r * (N ⬝ᵥ a + M ⬝ᵥ a))) =
      (1 + N ⬝ᵥ M) * ((N ⨯₃ r) ⬝ᵥ a * (nrm r + M ⬝ᵥ r) - (M ⨯₃ r) ⬝ᵥ a * (nrm r + N ⬝ᵥ r)) := by
    rw [transRe, transIm, transIm]
    set p := nrm r
    simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val] at *
    generalize N 0 = n0 at *; generalize N 1 = n1 at *; generalize N 2 = n2 at *
    generalize M 0 = m0 at *; generalize M 1 = m1 at *; generalize M 2 = m2 at *
    generalize r 0 = r0 at *; generalize r 1 = r1 at *; generalize r 2 = r2 at *
    generalize a 0 = a0; generalize a 1 = a1; generalize a 2 = a2
    linear_combination (-(m0*n0 + m1*n1 + m2*n2 + 1)*(a0*m1*n2 - a0*m2*n1 - a1*m0*n2 + a1*m2*n0 + a2*m0*n1 -
      a2*m1*n0)) * hs + (-p*(a0*m1*r2 - a0*m2*r1 - a1*m0*r2 + a1*m2*r0 + a2*m0*r1 - a2*m1*r0)) * hN + (p*(a0*n1*r2 - a0*n2*r1 - a1*n0*r2 + a1*n2*r0 + a2*n0*r1 - a2*n1*r0)) * hM
  rw [trans_sq hN hM, monoField, monoField, smul_dotProduct, smul_dotProduct, smul_eq_mul,
    smul_eq_mul]
  generalize transIm N M a = ya at *
  generalize transIm N M r = y at *
  generalize transRe N M r = x at *
  generalize (N ⨯₃ r) ⬝ᵥ a = Z1 at *
  generalize (M ⨯₃ r) ⬝ᵥ a = Z2 at *
  generalize N ⬝ᵥ M = c at *
  generalize N ⬝ᵥ r = u at *
  generalize M ⬝ᵥ r = v at *
  field_simp
  linear_combination key

end MathlibExt.GaussLinking
