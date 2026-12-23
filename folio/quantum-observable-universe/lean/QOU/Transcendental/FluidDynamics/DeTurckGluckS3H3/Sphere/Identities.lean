import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities

Up to the factor `1/(4π²)`, the kernel at `y = 1` is `v ↦ kP c • (c • Z × v + Z × (Z × v))` with `c = re z`, `Z = im z` (`ker`). The
identities say that the integrands for the divergence, for a gradient, for the curl and for the comparison with left translation are sums of
derivatives along the flows.

Archimedean step: T2 the identities behind the integrations by parts

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

/-- The kernel without its factor, for `e = 1`. For `e = -1` the rotation about `Z` has the opposite sense. -/
noncomputable def ker (e : ℝ) (z : S3) (v : T3) : T3 := kP (re z) • (re z • cross (im z) v + e • cross (im z) (cross (im z) v))

/-- The derivative of `ker z v` along the flow, for `v` with the derivative `w`. -/
noncomputable def ker' (e : ℝ) (a : Fin 3) (z : S3) (v w : T3) : T3 :=
  (kP' (re z) * -im z a) • (re z • cross (im z) v + e • cross (im z) (cross (im z) v)) +
    kP (re z) • (-im z a • cross (im z) v + re z • (cross (im' a z) v + cross (im z) w) +
      e • (cross (im' a z) (cross (im z) v) + cross (im z) (cross (im' a z) v + cross (im z) w)))

lemma hasDerivAt_ker (e : ℝ) (a : Fin 3) {z : S3} (hz : z ≠ 1) {V : ℝ → T3} {w : T3} (hV : HasDerivAt V w 0) :
    HasDerivAt (fun s => ker e (flow a s * z) (V s)) (ker' e a z (V 0) w) 0 := by
  have hp := hasDerivAt_comp_re a (hasDerivAt_kP (re_lt hz))
  have hc := hasDerivAt_re a z
  have hi := hasDerivAt_im a z
  have h1 := hasDerivAt_cross hi hV
  refine (hp.smul ((hc.smul h1).add ((hasDerivAt_cross hi h1).const_smul e))).congr_deriv ?_
  simp only [flow_zero, ker', Pi.add_apply, Pi.smul_apply', Pi.smul_apply]
  module

/-- The function `Q` with `Q s³ = c s + π - α`. -/
noncomputable def kQ (c : ℝ) : ℝ := c * kP c + kJ c

lemma hasDerivAt_kQ {c : ℝ} (hc : c < 1) : HasDerivAt kQ (2 * kP c + c * kP' c) c := by
  refine (((hasDerivAt_id c).mul (hasDerivAt_kP hc)).add (hasDerivAt_kJ hc)).congr_deriv ?_
  simp only [id]; ring

variable {z : S3} (hz : z ≠ 1)

include hz

lemma rel_p : kP (re z) * (1 - re z ^ 2) = re z * kJ (re z) + 1 := kP_rel (neg_one_le_re z) (re_lt hz)

lemma rel_p' : kP' (re z) * (1 - re z ^ 2) = 3 * re z * kP (re z) + kJ (re z) := kP'_rel (neg_one_le_re z) (re_lt hz)

/-- **The divergence of the kernel.** -/
lemma sum_ker (w : Fin 3 → T3) (v : T3) :
    ∑ a, inner ℝ (bas a) (ker' 1 a z v (w a)) = ∑ a, inner ℝ (bas a) (ker 1 z (w a)) := by
  have h1 := rel_p hz
  have h2 := rel_p' hz
  have h3 := re_im z
  simp only [Fin.sum_univ_three, inner3, ker', ker, im', cross_eq, bas]
  simp
  generalize im z 0 = x at *
  generalize im z 1 = y at *
  generalize im z 2 = t at *
  generalize kP' (re z) = p' at *
  generalize kP (re z) = p at *
  generalize kJ (re z) = j at *
  generalize re z = c at *
  grind

omit hz in
lemma cross_apply3 (u v : T3) (i : Fin 3) : cross u v i = u (i + 1) * v (i + 2) - u (i + 2) * v (i + 1) := by
  rw [cross_eq]; fin_cases i <;> simp

omit hz in
lemma bas_apply (a i : Fin 3) : bas a i = if i = a then 1 else 0 := by simp [bas]

/-- **The curl of the kernel.** -/
lemma sum_curl (w : Fin 3 → T3) (v : T3) :
    ∑ a, (cross (bas a) (ker' 1 a z v (w a)) - (((2 * kP (re z) + re z * kP' (re z)) * -im z a) * inner ℝ (im z) v +
        kQ (re z) * (inner ℝ (im' a z) v + inner ℝ (im z) (w a))) • bas a) =
      ∑ a, (cross (bas a) (ker 1 z (w a)) - (kQ (re z) * inner ℝ (im z) (w a)) • bas a) - (2 : ℝ) • ker 1 z v := by
  have h1 := rel_p hz
  have h2 := rel_p' hz
  have h3 := re_im z
  have key : ∀ i, (∑ a, (cross (bas a) (ker' 1 a z v 0) - (((2 * kP (re z) + re z * kP' (re z)) * -im z a) * inner ℝ (im z) v +
        kQ (re z) * inner ℝ (im' a z) v) • bas a) : T3) i = (-(2 : ℝ) • ker 1 z v) i := fun i => by
    simp only [Fin.sum_univ_three, inner3, ker', ker, im', kQ, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply,
      smul_eq_mul, cross_apply3, bas_apply, PiLp.zero_apply]
    generalize kP' (re z) = p' at *
    generalize kP (re z) = p at *
    generalize kJ (re z) = j at *
    generalize re z = c at *
    generalize im z = Z at *
    fin_cases i <;> simp <;> grind
  have lin : ∀ a, ker' 1 a z v (w a) = ker' 1 a z v 0 + ker 1 z (w a) := fun a => by
    ext i
    simp only [ker', ker, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, PiLp.zero_apply]
    ring
  have key' := (PiLp.ext key : _ = -(2 : ℝ) • ker 1 z v)
  rw [sub_eq_add_neg, ← neg_smul, ← key', ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [lin]
  ext i
  simp only [PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

/-- **The kernel applied to a gradient.** -/
lemma sum_ker_bas : ∑ a, ker' (-1) a z (bas a) 0 = 0 := by
  have h1 := rel_p hz
  have h2 := rel_p' hz
  have h3 := re_im z
  refine PiLp.ext fun i => ?_
  simp only [Fin.sum_univ_three, ker', im', PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply, PiLp.zero_apply]
  generalize kP' (re z) = p' at *
  generalize kP (re z) = p at *
  generalize kJ (re z) = j at *
  generalize re z = c at *
  generalize im z = Z at *
  fin_cases i <;> simp <;> grind

/-- **The comparison with left translation.** -/
lemma sum_left (v : T3) :
    ∑ a, (kP (re z) * -im z a * inner ℝ (im z) v + kJ (re z) * inner ℝ (im' a z) v) • bas a =
      kQ (re z) • cross (im z) v - v - ker 1 z v := by
  have h1 := rel_p hz
  have h3 := re_im z
  refine PiLp.ext fun i => ?_
  simp only [Fin.sum_univ_three, inner3, ker, im', kQ, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3,
    bas_apply]
  generalize kP (re z) = p at *
  generalize kJ (re z) = j at *
  generalize re z = c at *
  generalize im z = Z at *
  fin_cases i <;> simp <;> grind

omit hz

/-- The imaginary part of `z v z⁻¹`. -/
noncomputable def rot (z : S3) (v : T3) : T3 :=
  (2 * re z ^ 2 - 1) • v + (2 * re z) • cross (im z) v + (2 * inner ℝ (im z) v) • im z

/-- The derivative of `rot z v` along the flow, for `v` with the derivative `w`. -/
noncomputable def rot' (a : Fin 3) (z : S3) (v w : T3) : T3 :=
  (-(4 * re z * im z a)) • v + (2 * re z ^ 2 - 1) • w + (2 * -im z a) • cross (im z) v +
    (2 * re z) • (cross (im' a z) v + cross (im z) w) +
    (2 * (inner ℝ (im' a z) v + inner ℝ (im z) w)) • im z + (2 * inner ℝ (im z) v) • im' a z

lemma hasDerivAt_rot (a : Fin 3) (z : S3) {V : ℝ → T3} {w : T3} (hV : HasDerivAt V w 0) :
    HasDerivAt (fun s => rot (flow a s * z) (V s)) (rot' a z (V 0) w) 0 := by
  have hc := hasDerivAt_re a z
  have hi := hasDerivAt_im a z
  refine ((((((hc.pow 2).const_mul 2).sub_const 1).smul hV).add ((hc.const_mul 2).smul (hasDerivAt_cross hi hV))).add
    (((hi.inner ℝ hV).const_mul 2).smul hi)).congr_deriv ?_
  simp only [flow_zero, rot', Pi.pow_apply]
  module

lemma sum_rot (w : Fin 3 → T3) (v : T3) : ∑ a, rot' a z v (w a) a = ∑ a, rot z (w a) a := by
  have h3 := re_im z
  simp only [Fin.sum_univ_three, inner3, rot, rot', im', PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply]
  generalize re z = c at *
  generalize im z = Z at *
  simp
  grind

lemma inner_rot (v : T3) : ∑ a, im z a * rot z v a = inner ℝ (im z) v := by
  have h3 := re_im z
  simp only [Fin.sum_univ_three, inner3, rot, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  generalize re z = c at *
  generalize im z = Z at *
  simp
  grind

end QOU.FluidDynamics.S3
