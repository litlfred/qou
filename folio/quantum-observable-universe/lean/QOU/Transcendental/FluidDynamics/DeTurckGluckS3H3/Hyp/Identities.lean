import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# The pointwise identities for the kernel in hyperbolic space

`ker x v = cosh d/(4π sinh³ d) • Y × ∂ᵥY`, with `Y = hy x`. The divergence identities behind Maxwell's equation.

Archimedean step: T2 derivatives of the kernel

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- `1/sinh³` as a function of `cosh`. -/
noncomputable def kq (c : ℝ) : ℝ := (√(c ^ 2 - 1) ^ 3)⁻¹

/-- Its derivative. -/
noncomputable def kq' (c : ℝ) : ℝ := -(3 * c * kq c) / (c ^ 2 - 1)

lemma hasDerivAt_kq {c : ℝ} (hc : 1 < c) : HasDerivAt kq (kq' c) c := by
  have h0 : 0 < c ^ 2 - 1 := by nlinarith
  have hs := (sqrt_pos.2 h0).ne'
  have e := sq_sqrt h0.le
  have h := (((((hasDerivAt_id c).pow 2).sub_const 1).sqrt h0.ne').pow 3).inv (pow_ne_zero 3 hs)
  refine h.congr_deriv ?_
  simp only [id, kq', kq, Pi.pow_apply]
  rw [← e]
  simp only [sqrt_sq (sqrt_nonneg _)]
  field_simp
  norm_num
  ring

lemma kq_cosh {α : ℝ} (h : 0 < α) : kq (cosh α) = (sinh α ^ 3)⁻¹ := by
  rw [kq, show cosh α ^ 2 - 1 = sinh α ^ 2 by rw [cosh_sq]; ring, sqrt_sq (sinh_pos_iff.2 h).le]

/-- `cosh/sinh³` as a function of `cosh`. -/
noncomputable def kp (c : ℝ) : ℝ := c * kq c

/-- Its derivative. -/
noncomputable def kp' (c : ℝ) : ℝ := kq c + c * kq' c

lemma hasDerivAt_kp {c : ℝ} (hc : 1 < c) : HasDerivAt kp (kp' c) c := by
  refine ((hasDerivAt_id c).mul (hasDerivAt_kq hc)).congr_deriv ?_
  simp only [id, kp', one_mul]

/-- The derivative of `hy` along the frame vector `v`. -/
noncomputable def dhy (x : H3) (v : T3) : T3 :=
  !₂[v 0 - hy x 0 * v 2, v 1 - hy x 1 * v 2, x.t * (hy x 0 * v 0 + hy x 1 * v 1 + v 2) - hy x 2 * v 2]

/-- Its derivative along the flows, for `v` with the derivative `w`. -/
noncomputable def dhy' (a : Fin 3) (x : H3) (v w : T3) : T3 :=
  !₂[w 0 - (hy' a x 0 * v 2 + hy x 0 * w 2), w 1 - (hy' a x 1 * v 2 + hy x 1 * w 2),
    (if a = 2 then x.t else 0) * (hy x 0 * v 0 + hy x 1 * v 1 + v 2) +
      x.t * ((hy' a x 0 * v 0 + hy x 0 * w 0) + (hy' a x 1 * v 1 + hy x 1 * w 1) + w 2) - (hy' a x 2 * v 2 + hy x 2 * w 2)]

lemma hasDerivAt_dhy (a : Fin 3) (x : H3) {V : ℝ → T3} {w : T3} (hV : HasDerivAt V w 0) :
    HasDerivAt (fun s => dhy (flow a s * x) (V s)) (dhy' a x (V 0) w) 0 := by
  have hv := hasDerivAt_coord' hV
  have hh := hasDerivAt_coord' (hasDerivAt_hy a x)
  have ht := (hasDerivAt_flow a x).2.2
  refine hasDerivAt_coords fun i => ?_
  fin_cases i
  · refine ((hv 0).sub ((hh 0).mul (hv 2))).congr_deriv ?_
    simp [dhy', flow_zero]
  · refine ((hv 1).sub ((hh 1).mul (hv 2))).congr_deriv ?_
    simp [dhy', flow_zero]
  · refine ((ht.mul ((((hh 0).mul (hv 0)).add ((hh 1).mul (hv 1))).add (hv 2))).sub ((hh 2).mul (hv 2))).congr_deriv ?_
    simp [dhy', flow_zero]

/-- The kernel without the factor `1/(4π)`. -/
noncomputable def ker (x : H3) (v : T3) : T3 := kp (ch x) • cross (hy x) (dhy x v)

/-- Its derivative along the flows. -/
noncomputable def ker' (a : Fin 3) (x : H3) (v w : T3) : T3 :=
  (kp' (ch x) * hy x a) • cross (hy x) (dhy x v) + kp (ch x) • (cross (hy' a x) (dhy x v) + cross (hy x) (dhy' a x v w))

lemma hasDerivAt_comp_ch {f : ℝ → ℝ} {f' : ℝ} (a : Fin 3) {x : H3} (h : HasDerivAt f f' (ch x)) :
    HasDerivAt (fun s => f (ch (flow a s * x))) (f' * hy x a) 0 :=
  HasDerivAt.comp (0 : ℝ) (by rwa [flow_zero]) (hasDerivAt_ch a x)

lemma hasDerivAt_ker (a : Fin 3) {x : H3} (hx : x ≠ 1) {V : ℝ → T3} {w : T3} (hV : HasDerivAt V w 0) :
    HasDerivAt (fun s => ker (flow a s * x) (V s)) (ker' a x (V 0) w) 0 := by
  refine ((hasDerivAt_comp_ch a (hasDerivAt_kp (one_lt_ch hx))).smul
    (hasDerivAt_cross (hasDerivAt_hy a x) (hasDerivAt_dhy a x hV))).congr_deriv ?_
  simp only [flow_zero, ker']
  module

/-- The components of the frame vector `v` along the flows. -/
noncomputable def rot (x : H3) (v : T3) : T3 := !₂[x.t * (v 0 - hy x 0 * v 2), x.t * (v 1 - hy x 1 * v 2), v 2]

/-- Its derivative along the flows. -/
noncomputable def rot' (a : Fin 3) (x : H3) (v w : T3) : T3 :=
  !₂[(if a = 2 then x.t else 0) * (v 0 - hy x 0 * v 2) + x.t * (w 0 - (hy' a x 0 * v 2 + hy x 0 * w 2)),
    (if a = 2 then x.t else 0) * (v 1 - hy x 1 * v 2) + x.t * (w 1 - (hy' a x 1 * v 2 + hy x 1 * w 2)), w 2]

lemma hasDerivAt_rot (a : Fin 3) (x : H3) {V : ℝ → T3} {w : T3} (hV : HasDerivAt V w 0) :
    HasDerivAt (fun s => rot (flow a s * x) (V s)) (rot' a x (V 0) w) 0 := by
  have hv := hasDerivAt_coord' hV
  have hh := hasDerivAt_coord' (hasDerivAt_hy a x)
  have ht := (hasDerivAt_flow a x).2.2
  refine hasDerivAt_coords fun i => ?_
  fin_cases i
  · refine (ht.mul ((hv 0).sub ((hh 0).mul (hv 2)))).congr_deriv ?_
    simp [rot', flow_zero]
  · refine (ht.mul ((hv 1).sub ((hh 1).mul (hv 2)))).congr_deriv ?_
    simp [rot', flow_zero]
  · refine (hv 2).congr_deriv ?_
    simp [rot']

/-- The gradient of `ch` in the frame. -/
noncomputable def gch (x : H3) : T3 := !₂[x.t * hy x 0, x.t * hy x 1, x.t - ch x]

/-- Its derivative along the flows. -/
noncomputable def gch' (a : Fin 3) (x : H3) : T3 :=
  !₂[(if a = 2 then x.t else 0) * hy x 0 + x.t * hy' a x 0, (if a = 2 then x.t else 0) * hy x 1 + x.t * hy' a x 1,
    (if a = 2 then x.t else 0) - hy x a]

lemma hasDerivAt_gch (a : Fin 3) (x : H3) : HasDerivAt (fun s => gch (flow a s * x)) (gch' a x) 0 := by
  have hh := hasDerivAt_coord' (hasDerivAt_hy a x)
  have ht := (hasDerivAt_flow a x).2.2
  refine hasDerivAt_coords fun i => ?_
  fin_cases i
  · refine (ht.mul (hh 0)).congr_deriv ?_
    simp [gch', flow_zero]
  · refine (ht.mul (hh 1)).congr_deriv ?_
    simp [gch', flow_zero]
  · refine (ht.sub (hasDerivAt_ch a x)).congr_deriv ?_
    simp [gch']

variable {x : H3} (hx : x ≠ 1)

include hx

lemma rel_q : kq' (ch x) * (ch x ^ 2 - 1) = -(3 * ch x * kq (ch x)) := by
  have := one_lt_ch hx
  rw [kq', div_mul_cancel₀ _ (by nlinarith)]

/-- **The divergence of the kernel.** -/
lemma sum_ker (w : Fin 3 → T3) (v : T3) : ∑ a, ker' a x v (w a) a = ∑ a, ker x (w a) a - 2 * ker x v 2 := by
  have h1 := rel_q hx
  have h2 := t_mul x
  have h3 := ch_sq x
  simp only [Fin.sum_univ_three, ker', ker, kp, kp', dhy, dhy', hy', PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  simp
  generalize kq' (ch x) = q' at *
  generalize kq (ch x) = q at *
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  grind

/-- **The curl of the kernel.** -/
lemma sum_curl (w : Fin 3 → T3) (v : T3) :
    ∑ a, (cross (bas a) (ker' a x v (w a)) - ((kq' (ch x) * hy x a) * inner ℝ (gch x) v +
        kq (ch x) * (inner ℝ (gch' a x) v + inner ℝ (gch x) (w a))) • bas a) =
      ∑ a, (cross (bas a) (ker x (w a)) - (kq (ch x) * inner ℝ (gch x) (w a)) • bas a) + cross (ker x v) e := by
  have h1 := rel_q hx
  have h2 := t_mul x
  have h3 := ch_sq x
  have key : ∀ i, (∑ a, (cross (bas a) (ker' a x v 0) - ((kq' (ch x) * hy x a) * inner ℝ (gch x) v +
        kq (ch x) * inner ℝ (gch' a x) v) • bas a) : T3) i = cross (ker x v) e i := fun i => by
    simp only [Fin.sum_univ_three, inner3, ker', ker, kp, kp', dhy, dhy', hy', gch, gch', e, PiLp.add_apply, PiLp.sub_apply,
      PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply, PiLp.zero_apply]
    fin_cases i <;> simp <;> generalize kq' (ch x) = q' at * <;> generalize kq (ch x) = q at * <;> generalize ch x = c at * <;>
      generalize hy x = Y at * <;> generalize x.t = t at * <;> grind
  have lin : ∀ a, ker' a x v (w a) = ker' a x v 0 + ker x (w a) := fun a => by
    refine PiLp.ext fun i => ?_
    simp only [ker', ker, dhy, dhy', PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, PiLp.zero_apply]
    fin_cases i <;> simp <;> ring
  rw [← (PiLp.ext key : _ = cross (ker x v) e), ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [lin]
  refine PiLp.ext fun i => ?_
  simp only [PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

omit hx

/-- The rows of `rot`. -/
noncomputable def row (a : Fin 3) (x : H3) : T3 :=
  if a = 0 then !₂[x.t, 0, -(x.t * hy x 0)] else if a = 1 then !₂[0, x.t, -(x.t * hy x 1)] else !₂[0, 0, 1]

/-- Their derivatives along the flows. -/
noncomputable def row' (a b : Fin 3) (x : H3) : T3 :=
  if a = 0 then !₂[if b = 2 then x.t else 0, 0, -((if b = 2 then x.t else 0) * hy x 0 + x.t * hy' b x 0)]
  else if a = 1 then !₂[0, if b = 2 then x.t else 0, -((if b = 2 then x.t else 0) * hy x 1 + x.t * hy' b x 1)] else 0

lemma hasDerivAt_row (a b : Fin 3) (x : H3) : HasDerivAt (fun s => row a (flow b s * x)) (row' a b x) 0 := by
  have hh := hasDerivAt_coord' (hasDerivAt_hy b x)
  have ht := (hasDerivAt_flow b x).2.2
  refine hasDerivAt_coords fun i => ?_
  have h0 := (ht.mul (hh 0)).neg
  have h1 := (ht.mul (hh 1)).neg
  simp only [flow_zero] at h0 h1
  fin_cases a <;> fin_cases i <;> simp [row, row'] <;>
    first
    | exact hasDerivAt_const _ _
    | exact ht
    | exact h0.congr_deriv (by split_ifs <;> ring)
    | exact h1.congr_deriv (by split_ifs <;> ring)

include hx in
/-- **The kernel applied to a gradient.** -/
lemma sum_ker_row : ∑ a, ker' a x (row a x) (row' a a x) = 0 := by
  have h1 := rel_q hx
  have h2 := t_mul x
  have h3 := ch_sq x
  refine PiLp.ext fun i => ?_
  simp only [Fin.sum_univ_three, ker', kp, kp', dhy, dhy', hy', row, row', PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3,
    PiLp.zero_apply]
  fin_cases i <;> simp <;> generalize kq' (ch x) = q' at * <;> generalize kq (ch x) = q at * <;> generalize ch x = c at * <;>
    generalize hy x = Y at * <;> generalize x.t = t at * <;> grind

lemma sum_rot (w : Fin 3 → T3) (v : T3) : ∑ a, rot' a x v (w a) a = ∑ a, rot x (w a) a - 2 * v 2 := by
  have h2 := t_mul x
  simp only [Fin.sum_univ_three, rot, rot', hy']
  simp
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  grind

lemma inner_rot (v : T3) : ∑ a, hy x a * rot x v a = inner ℝ (gch x) v := by
  have h2 := t_mul x
  have h3 := ch_sq x
  simp only [Fin.sum_univ_three, inner3, rot, gch]
  simp
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  grind

end QOU.FluidDynamics.H3
