import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereChart
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-!
# A field on `S³` with a potential extends to a divergence-free field on `ℝ⁴`

`μ` is the volume form `ρ det(x, ·, ·, ·)` on `S³`, `α` the `1`-form `u ↦ a(x) · u`, and `ξ` a
tangent field with `i_ξ μ = dα` (`IsPotential`). Then `ρ ξ` is the restriction of the field
`Zf a = *(x ∧ da)` on `ℝ⁴` (`IsPotential.eq_Zf`). For every `a` of class `C²`, `Zf a` is tangent to
all spheres about the origin and `div (Zf a) = 0` (`divE_Zf`), because `d(x ∧ da) = 0`.

Archimedean step: T2 symmetry of second derivatives
-/

open Filter Topology Set
open scoped NNReal RealInnerProductSpace

namespace MathlibExt.ArnoldSphere

variable {a : Eu4 → Eu4}

/-- The exterior derivative of the `1`-form `u ↦ a(x) · u`, on `(u, v)`. -/
noncomputable def dal (a : Eu4 → Eu4) (x u v : Eu4) : ℝ :=
  ⟪fderiv ℝ a x u, v⟫ - ⟪fderiv ℝ a x v, u⟫

/-- The components of `da`. -/
noncomputable def om (a : Eu4 → Eu4) (k l : Fin 4) (x : Eu4) : ℝ :=
  fderiv ℝ a x (ee k) l - fderiv ℝ a x (ee l) k

lemma clm_apply4 (L : Eu4 →L[ℝ] Eu4) (u : Eu4) (l : Fin 4) :
    L u l = u 0 * L (ee 0) l + u 1 * L (ee 1) l + u 2 * L (ee 2) l + u 3 * L (ee 3) l := by
  conv_lhs => rw [eq_sum_ee u, map_sum, Fin.sum_univ_four]
  simp

/-- The field `*(x ∧ da)`. -/
noncomputable def Zf (a : Eu4 → Eu4) (x : Eu4) : Eu4 :=
  WithLp.toLp 2 ![-(x 1 * om a 2 3 x - x 2 * om a 1 3 x + x 3 * om a 1 2 x),
    x 0 * om a 2 3 x - x 2 * om a 0 3 x + x 3 * om a 0 2 x,
    -(x 0 * om a 1 3 x - x 1 * om a 0 3 x + x 3 * om a 0 1 x),
    x 0 * om a 1 2 x - x 1 * om a 0 2 x + x 2 * om a 0 1 x]

lemma Zf_0 (x : Eu4) :
    Zf a x 0 = -(x 1 * om a 2 3 x - x 2 * om a 1 3 x + x 3 * om a 1 2 x) := rfl
lemma Zf_1 (x : Eu4) : Zf a x 1 = x 0 * om a 2 3 x - x 2 * om a 0 3 x + x 3 * om a 0 2 x := rfl
lemma Zf_2 (x : Eu4) :
    Zf a x 2 = -(x 0 * om a 1 3 x - x 1 * om a 0 3 x + x 3 * om a 0 1 x) := rfl
lemma Zf_3 (x : Eu4) : Zf a x 3 = x 0 * om a 1 2 x - x 1 * om a 0 2 x + x 2 * om a 0 1 x := rfl

lemma inner_Zf (x : Eu4) : ⟪x, Zf a x⟫ = 0 := by
  rw [inner_eq4, Zf_0, Zf_1, Zf_2, Zf_3]; ring

lemma vol4_Zf (x u v : Eu4) : vol4 x (Zf a x) u v =
    ⟪x, x⟫ * dal a x u v - ⟪x, u⟫ * dal a x x v - ⟪x, v⟫ * dal a x u x := by
  simp only [dal, inner_eq4, clm_apply4 (fderiv ℝ a x) u, clm_apply4 (fderiv ℝ a x) v,
    clm_apply4 (fderiv ℝ a x) x]
  rw [vol4_eq, Zf_0, Zf_1, Zf_2, Zf_3]
  simp only [om]
  ring

lemma vol4_proj (x d u v : Eu4) (r s : ℝ) : vol4 x d (u - r • x) (v - s • x) = vol4 x d u v := by
  rw [vol4_eq, vol4_eq]
  simp only [PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]
  ring

/-- A tangent vector `d` at a point of the sphere is zero if `det(x, d, u, v) = 0` for all tangent
`u`, `v`. -/
lemma eq_zero_of_vol4 {x d : Eu4} (hx : ⟪x, x⟫ = 1) (hd : ⟪x, d⟫ = 0)
    (h : ∀ u v, ⟪x, u⟫ = 0 → ⟪x, v⟫ = 0 → vol4 x d u v = 0) : d = 0 := by
  have h' : ∀ u v, vol4 x d u v = 0 := fun u v => by
    rw [← vol4_proj x d u v ⟪x, u⟫ ⟪x, v⟫]
    refine h _ _ ?_ ?_ <;> rw [inner_sub_right, inner_smul_right, hx, mul_one, sub_self]
  have e : ∀ i j : Fin 4, (ee i : Eu4) j = if j = i then 1 else 0 := fun i j => by
    simp [ee, Pi.single_apply]
  have m01 := h' (ee 2) (ee 3)
  have m02 := h' (ee 1) (ee 3)
  have m03 := h' (ee 1) (ee 2)
  have m12 := h' (ee 0) (ee 3)
  have m13 := h' (ee 0) (ee 2)
  have m23 := h' (ee 0) (ee 1)
  rw [vol4_eq] at m01 m02 m03 m12 m13 m23
  simp [e] at m01 m02 m03 m12 m13 m23
  rw [inner_eq4] at hx hd
  ext j
  fin_cases j
  · change d 0 = 0
    linear_combination (-(d 0)) * hx + x 0 * hd - x 1 * m01 + x 2 * m02 - x 3 * m03
  · change d 1 = 0
    linear_combination (-(d 1)) * hx + x 1 * hd + x 0 * m01 - x 2 * m12 + x 3 * m13
  · change d 2 = 0
    linear_combination (-(d 2)) * hx + x 2 * hd - x 0 * m02 + x 1 * m12 - x 3 * m23
  · change d 3 = 0
    linear_combination (-(d 3)) * hx + x 3 * hd + x 0 * m03 - x 1 * m13 + x 2 * m23

section Smooth

variable (ha : ContDiff ℝ 2 a)
include ha

lemma contDiff_Da (k l : Fin 4) : ContDiff ℝ 1 fun x => fderiv ℝ a x (ee k) l :=
  (contDiff_piLp 2).1 ((ha.fderiv_right (m := 1) (by norm_num)).clm_apply contDiff_const) l

lemma contDiff_om (k l : Fin 4) : ContDiff ℝ 1 (om a k l) :=
  (contDiff_Da ha k l).sub (contDiff_Da ha l k)

lemma contDiff_Zf : ContDiff ℝ 1 (Zf a) := by
  have hx : ∀ i : Fin 4, ContDiff ℝ 1 fun x : Eu4 => x i := fun i =>
    (contDiff_piLp 2).1 contDiff_id i
  have ho := fun k l => contDiff_om ha k l
  refine (contDiff_piLp 2).2 fun i => ?_
  fin_cases i
  · exact ((((hx 1).mul (ho 2 3)).sub ((hx 2).mul (ho 1 3))).add ((hx 3).mul (ho 1 2))).neg
  · exact (((hx 0).mul (ho 2 3)).sub ((hx 2).mul (ho 0 3))).add ((hx 3).mul (ho 0 2))
  · exact ((((hx 0).mul (ho 1 3)).sub ((hx 1).mul (ho 0 3))).add ((hx 3).mul (ho 0 1))).neg
  · exact (((hx 0).mul (ho 1 2)).sub ((hx 1).mul (ho 0 2))).add ((hx 2).mul (ho 0 1))

omit ha in
lemma fderiv_comp4 {V : Eu4 → Eu4} {x : Eu4} (hV : DifferentiableAt ℝ V x) (v : Eu4) (i : Fin 4) :
    fderiv ℝ (fun y => V y i) x v = fderiv ℝ V x v i := by
  have h := ((EuclideanSpace.proj i : Eu4 →L[ℝ] ℝ).hasFDerivAt.comp x hV.hasFDerivAt).fderiv
  exact congrArg (fun T => T v) h

/-- The second derivatives of `a`. -/
lemma fderiv_om (k l : Fin 4) (x v : Eu4) : fderiv ℝ (om a k l) x v =
    fderiv ℝ (fderiv ℝ a) x v (ee k) l - fderiv ℝ (fderiv ℝ a) x v (ee l) k := by
  have hD : Differentiable ℝ (fderiv ℝ a) :=
    (ha.fderiv_right (m := 1) (by norm_num)).differentiable le_rfl
  have h : ∀ k l : Fin 4, fderiv ℝ (fun x => fderiv ℝ a x (ee k) l) x v =
      fderiv ℝ (fderiv ℝ a) x v (ee k) l := by
    intro k l
    have h1 : DifferentiableAt ℝ (fun x => fderiv ℝ a x (ee k)) x :=
      (hD x).clm_apply (differentiableAt_const _)
    rw [fderiv_comp4 h1, fderiv_clm_apply (hD x) (differentiableAt_const _)]
    simp
  have h2 : ∀ k l : Fin 4, DifferentiableAt ℝ (fun x => fderiv ℝ a x (ee k) l) x := fun k l =>
    (contDiff_Da ha k l).differentiable le_rfl x
  unfold om
  rw [fderiv_fun_sub (h2 k l) (h2 l k), ContinuousLinearMap.sub_apply, h, h]

lemma fderiv_term (j k l : Fin 4) (x v : Eu4) : fderiv ℝ (fun y => y j * om a k l y) x v =
    v j * om a k l x + x j * fderiv ℝ (om a k l) x v := by
  have h1 : HasFDerivAt (fun y : Eu4 => y j) (EuclideanSpace.proj j : Eu4 →L[ℝ] ℝ) x :=
    (EuclideanSpace.proj j : Eu4 →L[ℝ] ℝ).hasFDerivAt
  have h2 := ((contDiff_om ha k l).differentiable le_rfl x).hasFDerivAt
  have h3 : HasFDerivAt (fun y => y j * om a k l y) _ x := h1.mul h2
  rw [h3.fderiv]
  simp
  ring

lemma diff_term (j k l : Fin 4) (x : Eu4) : DifferentiableAt ℝ (fun y => y j * om a k l y) x := by
  have h1 : HasFDerivAt (fun y : Eu4 => y j) (EuclideanSpace.proj j : Eu4 →L[ℝ] ℝ) x :=
    (EuclideanSpace.proj j : Eu4 →L[ℝ] ℝ).hasFDerivAt
  exact h1.differentiableAt.mul ((contDiff_om ha k l).differentiable le_rfl x)

lemma fderiv_three (j k l j' k' l' j'' k'' l'' : Fin 4) (x v : Eu4) :
    fderiv ℝ (fun y => y j * om a k l y - y j' * om a k' l' y + y j'' * om a k'' l'' y) x v =
      (v j * om a k l x + x j * fderiv ℝ (om a k l) x v)
      - (v j' * om a k' l' x + x j' * fderiv ℝ (om a k' l') x v)
      + (v j'' * om a k'' l'' x + x j'' * fderiv ℝ (om a k'' l'') x v) := by
  rw [fderiv_fun_add ((diff_term ha j k l x).fun_sub (diff_term ha j' k' l' x))
    (diff_term ha j'' k'' l'' x), fderiv_fun_sub (diff_term ha j k l x) (diff_term ha j' k' l' x)]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.sub_apply, fderiv_term ha]

/-- **`div (*(x ∧ da)) = 0`.** -/
theorem divE_Zf (x : Eu4) : divE (Zf a) x = 0 := by
  have hd : DifferentiableAt ℝ (Zf a) x := (contDiff_Zf ha).differentiable le_rfl x
  have hs : ∀ u v : Eu4, fderiv ℝ (fderiv ℝ a) x u v = fderiv ℝ (fderiv ℝ a) x v u :=
    (ha.contDiffAt.isSymmSndFDerivAt (by simp)).eq
  rw [divE, Fin.sum_univ_four, ← fderiv_comp4 hd, ← fderiv_comp4 hd, ← fderiv_comp4 hd,
    ← fderiv_comp4 hd]
  simp only [Zf_0, Zf_1, Zf_2, Zf_3]
  rw [fderiv_fun_neg, fderiv_fun_neg]
  simp only [ContinuousLinearMap.neg_apply, fderiv_three ha, fderiv_om ha]
  rw [hs (ee 0) (ee 1), hs (ee 0) (ee 2), hs (ee 0) (ee 3), hs (ee 1) (ee 2), hs (ee 1) (ee 3),
    hs (ee 2) (ee 3)]
  simp
  ring

end Smooth

/-! ### The cut-off extension -/

/-- `1` for `|x|² ≤ 2` and `0` for `|x|² ≥ 3`. -/
noncomputable def chi (x : Eu4) : ℝ := Real.smoothTransition (3 - ‖x‖ ^ 2)

lemma chi_eq_one {x : Eu4} (hx : ‖x‖ = 1) : chi x = 1 := by
  rw [chi, hx]; exact Real.smoothTransition.one_of_one_le (by norm_num)

lemma contDiff_chi : ContDiff ℝ 1 chi :=
  Real.smoothTransition.contDiff.comp (contDiff_const.sub (contDiff_norm_sq ℝ))

/-- The derivative of `chi` vanishes in directions tangent to the spheres. -/
lemma fderiv_chi {x v : Eu4} (h : ⟪x, v⟫ = 0) : fderiv ℝ chi x v = 0 := by
  have h1 : HasDerivAt Real.smoothTransition (deriv Real.smoothTransition (3 - ‖x‖ ^ 2))
      (3 - ‖x‖ ^ 2) :=
    ((Real.smoothTransition.contDiff (n := 1)).differentiable le_rfl _).hasDerivAt
  have h2 : HasFDerivAt (fun y : Eu4 => 3 - ‖y‖ ^ 2) (-(2 • innerSL ℝ x)) x :=
    ((hasStrictFDerivAt_norm_sq x).hasFDerivAt).const_sub 3
  have h3 : HasFDerivAt chi _ x := h1.comp_hasFDerivAt x h2
  rw [h3.fderiv]
  simp [h]

variable {ρ : Eu4 → ℝ}

/-- The field on `ℝ⁴` with compact support that extends `ρ⁻¹ *(x ∧ da)`. -/
noncomputable def fld (ρ : Eu4 → ℝ) (a : Eu4 → Eu4) (x : Eu4) : Eu4 :=
  (chi x * (ρ x)⁻¹) • Zf a x

lemma inner_fld (x : Eu4) : ⟪x, fld ρ a x⟫ = 0 := by
  rw [fld, inner_smul_right, inner_Zf, mul_zero]

lemma compact_fld : HasCompactSupport (fld ρ a) := by
  refine HasCompactSupport.intro (isCompact_closedBall (0 : Eu4) 2) fun x hx => ?_
  rw [mem_closedBall_zero_iff, not_le] at hx
  rw [fld, chi, Real.smoothTransition.zero_of_nonpos (by nlinarith), zero_mul, zero_smul]

lemma smul_fld (hρ : ∀ x, 0 < ρ x) : (fun x => ρ x • fld ρ a x) = fun x => chi x • Zf a x := by
  funext x
  rw [fld, smul_smul]
  congr 1
  have := (hρ x).ne'
  field_simp

lemma contDiff_fld (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ) (hρ : ∀ x, 0 < ρ x) :
    ContDiff ℝ 1 (fld ρ a) :=
  (contDiff_chi.mul (hρc.inv fun x => (hρ x).ne')).smul (contDiff_Zf ha)

lemma divE_smul_fld (ha : ContDiff ℝ 2 a) (hρ : ∀ x, 0 < ρ x) (x : Eu4) :
    divE (fun x => ρ x • fld ρ a x) x = 0 := by
  have h1 : DifferentiableAt ℝ chi x := contDiff_chi.differentiable le_rfl x
  have h2 : DifferentiableAt ℝ (Zf a) x := (contDiff_Zf ha).differentiable le_rfl x
  rw [smul_fld hρ, divE, fderiv_fun_smul h1 h2]
  have h3 := fderiv_chi (inner_Zf (a := a) x)
  rw [eq_sum_ee (Zf a x), map_sum] at h3
  have h4 := divE_Zf ha x
  rw [divE] at h4
  calc ∑ i, (chi x • fderiv ℝ (Zf a) x + (fderiv ℝ chi x).smulRight (Zf a x)) (ee i) i
      = chi x * ∑ i, fderiv ℝ (Zf a) x (ee i) i +
        ∑ i, fderiv ℝ chi x (Zf a x i • ee i) := by
        rw [Finset.mul_sum, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [map_smul]
        simp
        ring
    _ = 0 := by rw [h4, h3, mul_zero, add_zero]

/-- `ξ` is tangent to `S³` and `i_ξ μ = dα`, for `μ = ρ det(x, ·, ·, ·)` and `α = a(x) · dx`. -/
structure IsPotential (ρ : Eu4 → ℝ) (a ξ : Eu4 → Eu4) : Prop where
  tan : ∀ x, ‖x‖ = 1 → ⟪x, ξ x⟫ = 0
  eq : ∀ x u v, ‖x‖ = 1 → ⟪x, u⟫ = 0 → ⟪x, v⟫ = 0 → ρ x * vol4 x (ξ x) u v = dal a x u v

/-- On `S³`, `ξ` is the restriction of `fld ρ a`. -/
theorem IsPotential.eq_fld {ξ : Eu4 → Eu4} (h : IsPotential ρ a ξ) (hρ : ∀ x, 0 < ρ x) {x : Eu4}
    (hx : ‖x‖ = 1) : ξ x = fld ρ a x := by
  have hxx : ⟪x, x⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hx, one_pow]
  have h0 := (hρ x).ne'
  have key : ρ x • ξ x - Zf a x = 0 := by
    refine eq_zero_of_vol4 hxx ?_ fun u v hu hv => ?_
    · rw [inner_sub_right, inner_smul_right, h.tan x hx, inner_Zf, mul_zero, sub_zero]
    · have e1 := h.eq x u v hx hu hv
      have e2 := vol4_Zf (a := a) x u v
      rw [hxx, hu, hv, one_mul, zero_mul, zero_mul, sub_zero, sub_zero] at e2
      have e3 : vol4 x (ρ x • ξ x - Zf a x) u v = ρ x * vol4 x (ξ x) u v - vol4 x (Zf a x) u v := by
        rw [vol4_eq, vol4_eq, vol4_eq]
        simp only [PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]
        ring
      rw [e3, e1, e2, sub_self]
  rw [fld, chi_eq_one hx, one_mul, ← sub_eq_zero.1 key, smul_smul, inv_mul_cancel₀ h0, one_smul]

end MathlibExt.ArnoldSphere
