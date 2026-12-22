import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Convex.Star
import Mathlib.Analysis.NormedSpace.Alternating.Curry
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Transcendental.MathlibExt.ParametricIntegralSmooth

/-!
# The Poincaré lemma on an open star-shaped set

Let `U` be an open subset of a real normed space `E`, star-shaped about `p`, and let `ω` be a
differential form on `U` with values in a Banach space.  The cone operator is

`(P ω)(x) = ∫₀¹ tⁿ ω(p + t(x - p))(x - p, ·) dt`,

for `ω` of degree `n + 1`.  This file proves the homotopy formula `d(P ω) + P(d ω) = ω` on `U`
for forms of class `C¹`, and that `P` preserves smoothness.  So a closed form of positive degree
on `U` is exact, and a closed form of degree zero is constant.  No bound on the dimension of `E`
is used.

* `Poincare.contraction_alternatize`: contraction of an alternatisation.
* `Poincare.cone`: the cone operator.
* `Poincare.extDeriv_cone_add`: the homotopy formula.
* `Poincare.exists_extDeriv_eq`: the Poincaré lemma.

Archimedean step: T3 `Poincare.extDeriv_cone_add`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- Contraction is a bounded bilinear map in the form and the vector. -/
theorem isBoundedBilinearMap_curryLeft : IsBoundedBilinearMap ℝ
    (fun q : (E [⋀^Fin (n + 1)]→L[ℝ] F) × E => q.1.curryLeft q.2) where
  add_left f g e := by rw [curryLeft_add]; rfl
  smul_left c f e := by rw [curryLeft_smul]; rfl
  add_right f e e' := map_add _ _ _
  smul_right c f e := map_smul _ _ _
  bound := ⟨1, one_pos, fun f e => by
    rw [one_mul, ← norm_curryLeft f]
    exact f.curryLeft.le_opNorm e⟩

/-- The contraction of a form of class `Cᵐ` with a vector field of class `Cᵐ` is of class
`Cᵐ`. -/
theorem contDiffOn_curryLeft {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {m : WithTop ℕ∞} {S : Set X} {g : X → E [⋀^Fin (n + 1)]→L[ℝ] F} {e : X → E}
    (hg : ContDiffOn ℝ m g S) (he : ContDiffOn ℝ m e S) :
    ContDiffOn ℝ m (fun x => (g x).curryLeft (e x)) S :=
  ContDiff.comp_contDiffOn (g := fun q : (E [⋀^Fin (n + 1)]→L[ℝ] F) × E => q.1.curryLeft q.2)
    (f := fun x => (g x, e x)) isBoundedBilinearMap_curryLeft.contDiff (hg.prodMk he)

/-- Contraction with a fixed vector, as a continuous linear map on forms. -/
noncomputable def contract (e : E) :
    (E [⋀^Fin (n + 1)]→L[ℝ] F) →L[ℝ] E [⋀^Fin n]→L[ℝ] F :=
  isBoundedBilinearMap_curryLeft.isBoundedLinearMap_left e |>.toContinuousLinearMap

theorem contract_apply (f : E [⋀^Fin (n + 1)]→L[ℝ] F) (e : E) :
    contract e f = f.curryLeft e := rfl

/-- Contracting an alternatised map: `ι_e (alt f) = f(e) - alt (v ↦ ι_e f(v))`. -/
theorem contraction_alternatize (f : E →L[ℝ] E [⋀^Fin (n + 1)]→L[ℝ] F) (e : E) :
    (alternatizeUncurryFin f).curryLeft e =
      f e - alternatizeUncurryFin ((contract e).comp f) := by
  ext v
  rw [curryLeft_apply_apply, alternatizeUncurryFin_apply, Fin.sum_univ_succ]
  have h (i : Fin (n + 1)) : i.succ.removeNth (Matrix.vecCons e v) =
      (Matrix.vecCons e (i.removeNth v) : Fin (n + 1) → E) := by
    funext j
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [Fin.removeNth, Matrix.vecCons]
    · simp [Fin.removeNth, Matrix.vecCons]
  have h₀ : Fin.tail (Matrix.vecCons e v) = v := rfl
  simp [alternatizeUncurryFin_apply, contract_apply, h, h₀, pow_succ, sub_eq_add_neg]

/-- The point `p + t (x - p)`. -/
def ray (p : E) (z : E × ℝ) : E := p + z.2 • (z.1 - p)

theorem contDiff_ray (p : E) {m : WithTop ℕ∞} : ContDiff ℝ m (ray p) :=
  contDiff_const.add (contDiff_snd.smul (contDiff_fst.sub contDiff_const))

/-- The integrand of the cone operator. -/
noncomputable def coneIntegrand (p : E) (η : E → E [⋀^Fin (n + 1)]→L[ℝ] F) (z : E × ℝ) :
    E [⋀^Fin n]→L[ℝ] F :=
  z.2 ^ n • (η (ray p z)).curryLeft (z.1 - p)

/-- The cone operator on forms of degree `n + 1`. -/
noncomputable def cone (p : E) (η : E → E [⋀^Fin (n + 1)]→L[ℝ] F) (x : E) :
    E [⋀^Fin n]→L[ℝ] F :=
  ∫ t in (0 : ℝ)..1, coneIntegrand p η (x, t)

variable {U : Set E} {p : E}

theorem ray_mem (hp : StarConvex ℝ p U) {x : E} (hx : x ∈ U) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    (x, t) ∈ ray p ⁻¹' U := hp.add_smul_sub_mem hx ht.1 ht.2

theorem contDiffOn_coneIntegrand {m : WithTop ℕ∞} {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F}
    (hη : ContDiffOn ℝ m η U) : ContDiffOn ℝ m (coneIntegrand p η) (ray p ⁻¹' U) := by
  have h : ContDiffOn ℝ m (fun z => η (ray p z)) (ray p ⁻¹' U) :=
    hη.comp (contDiff_ray p).contDiffOn fun _ h => h
  have h₂ : ContDiff ℝ m (fun z : E × ℝ => z.1 - p) := contDiff_fst.sub contDiff_const
  have h₃ : ContDiff ℝ m (fun z : E × ℝ => z.2 ^ n) := contDiff_snd.pow n
  exact h₃.contDiffOn.smul (contDiffOn_curryLeft h h₂.contDiffOn)

/-- The cone operator preserves smoothness. -/
theorem contDiffOn_cone (hU : IsOpen U) (hp : StarConvex ℝ p U) {m : ℕ∞}
    {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F} (hη : ContDiffOn ℝ m η U) :
    ContDiffOn ℝ m (cone p η) U :=
  contDiffOn_integral_unitInterval (hU.preimage (contDiff_ray p (m := 0)).continuous) hU
    (fun _ hx _ ht => ray_mem hp hx ht) (contDiffOn_coneIntegrand hη)

theorem hasFDerivAt_ray (p x : E) (t : ℝ) :
    HasFDerivAt (fun y => ray p (y, t)) (t • ContinuousLinearMap.id ℝ E) x :=
  (((hasFDerivAt_id x).sub_const p).const_smul t).const_add p

theorem hasDerivAt_ray (p x : E) (t : ℝ) :
    HasDerivAt (fun s => ray p (x, s)) (x - p) t := by
  simpa [ray] using ((hasDerivAt_id t).smul_const (x - p)).const_add p

/-- The derivative of the integrand of the cone operator in the variable `x`. -/
theorem fderivFst_coneIntegrand (hU : IsOpen U) {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F}
    (hη : ContDiffOn ℝ 1 η U) {x : E} {t : ℝ} (h : ray p (x, t) ∈ U) :
    fderivFst (coneIntegrand p η) (x, t) =
      t ^ n • ((η (ray p (x, t))).curryLeft +
        t • (contract (x - p)).comp (fderiv ℝ η (ray p (x, t)))) := by
  have hd : HasFDerivAt η (fderiv ℝ η (ray p (x, t))) (ray p (x, t)) :=
    ((hη.differentiableOn le_rfl).differentiableAt (hU.mem_nhds h)).hasFDerivAt
  have h₁ := hasFDerivAt_slice (hU.preimage (contDiff_ray p (m := 0)).continuous)
    (contDiffOn_coneIntegrand (p := p) hη) h
  have h₀ : HasFDerivAt (fun y => η (ray p (y, t))) ((fderiv ℝ η (ray p (x, t))).comp
      (t • ContinuousLinearMap.id ℝ E)) x :=
    HasFDerivAt.comp (g := η) (f := fun y => ray p (y, t)) x hd (hasFDerivAt_ray p x t)
  have h₄ : HasFDerivAt (fun y : E => y - p) (ContinuousLinearMap.id ℝ E) x :=
    (hasFDerivAt_id x).sub_const p
  have h₂ := ((isBoundedBilinearMap_curryLeft.hasFDerivAt (η (ray p (x, t)), x - p)).comp x
    (h₀.prodMk h₄)).const_smul (t ^ n)
  refine h₁.unique (h₂.congr_fderiv (congrArg (t ^ n • ·) ?_))
  refine ContinuousLinearMap.ext fun v => ?_
  change (η (ray p (x, t))).curryLeft v +
    (fderiv ℝ η (ray p (x, t)) (t • v)).curryLeft (x - p) = _
  rw [map_smul, curryLeft_smul]
  rfl

/-- The derivative in `t` of `tⁿ⁺¹ η(p + t(x - p))`. -/
theorem hasDerivAt_pow_smul (hU : IsOpen U) {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F}
    (hη : ContDiffOn ℝ 1 η U) {x : E} {t : ℝ} (h : ray p (x, t) ∈ U) :
    HasDerivAt (fun s => s ^ (n + 1) • η (ray p (x, s)))
      (t ^ (n + 1) • fderiv ℝ η (ray p (x, t)) (x - p) +
        (((n + 1 : ℕ) : ℝ) * t ^ n) • η (ray p (x, t))) t := by
  have hd : HasFDerivAt η (fderiv ℝ η (ray p (x, t))) (ray p (x, t)) :=
    ((hη.differentiableOn le_rfl).differentiableAt (hU.mem_nhds h)).hasFDerivAt
  exact (hasDerivAt_pow (n + 1) t).smul (hd.comp_hasDerivAt t (hasDerivAt_ray p x t))

/-- The pointwise identity behind the homotopy formula. -/
theorem integrand_identity (hU : IsOpen U) {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F}
    (hη : ContDiffOn ℝ 1 η U) {x : E} {t : ℝ} (h : ray p (x, t) ∈ U) :
    alternatizeUncurryFinCLM ℝ E F (fderivFst (coneIntegrand p η) (x, t)) +
        coneIntegrand p (extDeriv η) (x, t) =
      t ^ (n + 1) • fderiv ℝ η (ray p (x, t)) (x - p) +
        (((n + 1 : ℕ) : ℝ) * t ^ n) • η (ray p (x, t)) := by
  rw [fderivFst_coneIntegrand hU hη h, map_smul, map_add, map_smul]
  simp only [alternatizeUncurryFinCLM_apply, coneIntegrand, extDeriv]
  rw [contraction_alternatize]
  have h' : alternatizeUncurryFin (η (ray p (x, t))).curryLeft =
      ((n + 1 : ℕ) : ℝ) • η (ray p (x, t)) := by
    rw [Nat.cast_smul_eq_nsmul]
    exact alternatizeUncurryFin_curryLeft _
  rw [h']
  module

/-- The exterior derivative of a form of class `Cᵐ` is of class `Cᵐ⁻¹`. -/
theorem contDiffOn_extDeriv (hU : IsOpen U) {m m' : WithTop ℕ∞} {k : ℕ}
    {η : E → E [⋀^Fin k]→L[ℝ] F} (hη : ContDiffOn ℝ m η U) (h : m' + 1 ≤ m) :
    ContDiffOn ℝ m' (extDeriv η) U := by
  change ContDiffOn ℝ m' (fun x => alternatizeUncurryFinCLM ℝ E F (fderiv ℝ η x)) U
  exact (alternatizeUncurryFinCLM ℝ E F).contDiff.comp_contDiffOn (hη.fderiv_of_isOpen hU h)

omit [NormedSpace ℝ E] in
theorem intervalIntegrable_slice {V : Type*} [NormedAddCommGroup V] {W : Set (E × ℝ)}
    {g : E × ℝ → V} (hg : ContinuousOn g W) {x : E} (hx : ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) :
    IntervalIntegrable (fun t => g (x, t)) volume 0 1 := by
  refine ContinuousOn.intervalIntegrable ?_
  rw [uIcc_of_le zero_le_one]
  exact continuousOn_slice hg hx

variable [CompleteSpace F]

/-- The homotopy formula `d(P η) + P(d η) = η` in positive degree. -/
theorem extDeriv_cone_add (hU : IsOpen U) (hp : StarConvex ℝ p U)
    {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F} (hη : ContDiffOn ℝ 1 η U) {x : E} (hx : x ∈ U) :
    extDeriv (cone p η) x + cone p (extDeriv η) x = η x := by
  have hW : IsOpen (ray p ⁻¹' U) := hU.preimage (contDiff_ray p (m := 0)).continuous
  have hxW (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) := ray_mem hp hx ht
  have hc : ContinuousOn (coneIntegrand p η) (ray p ⁻¹' U) :=
    (contDiffOn_coneIntegrand hη).continuousOn
  have hc₁ : ContinuousOn (fderivFst (coneIntegrand p η)) (ray p ⁻¹' U) :=
    ((contDiffOn_coneIntegrand hη).continuousOn_fderiv_of_isOpen hW le_rfl).clm_comp
      continuousOn_const
  have hd : ContDiffOn ℝ 0 (extDeriv η) U :=
    contDiffOn_extDeriv hU hη (by simp)
  have hc₂ : ContinuousOn (coneIntegrand p (extDeriv η)) (ray p ⁻¹' U) :=
    (contDiffOn_coneIntegrand hd).continuousOn
  have hi₁ := intervalIntegrable_slice hc₁ hxW
  have hi₂ := intervalIntegrable_slice hc₂ hxW
  have hi₃ := intervalIntegrable_slice
    ((alternatizeUncurryFinCLM ℝ E F).continuous.comp_continuousOn hc₁) hxW
  have hD := hasFDerivAt_integral_unitInterval hW (contDiffOn_coneIntegrand hη) hxW
  have h₁ : extDeriv (cone p η) x = ∫ t in (0 : ℝ)..1,
      alternatizeUncurryFinCLM ℝ E F (fderivFst (coneIntegrand p η) (x, t)) := by
    refine (congrArg alternatizeUncurryFin hD.fderiv).trans ?_
    exact ((alternatizeUncurryFinCLM ℝ E F).intervalIntegral_comp_comm hi₁).symm
  rw [h₁]
  refine (intervalIntegral.integral_add hi₃ hi₂).symm.trans ?_
  have hG (t : ℝ) (ht : t ∈ uIcc (0 : ℝ) 1) := by
    rw [uIcc_of_le zero_le_one] at ht
    exact (hasDerivAt_pow_smul hU hη (hxW t ht)).congr_deriv
      (integrand_identity hU hη (hxW t ht)).symm
  refine (intervalIntegral.integral_eq_sub_of_hasDerivAt hG (hi₃.add hi₂)).trans ?_
  simp [ray]

/-- The homotopy formula in degree zero: `P(d f) = f - f(p)`. -/
theorem cone_extDeriv_zero (hU : IsOpen U) (hp : StarConvex ℝ p U)
    {η : E → E [⋀^Fin 0]→L[ℝ] F} (hη : ContDiffOn ℝ 1 η U) {x : E} (hx : x ∈ U) :
    cone p (extDeriv η) x = η x - η p := by
  have hxW (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) := ray_mem hp hx ht
  have hd : ContDiffOn ℝ 0 (extDeriv η) U :=
    contDiffOn_extDeriv hU hη (by simp)
  have hi := intervalIntegrable_slice (contDiffOn_coneIntegrand (p := p) hd).continuousOn hxW
  have hG (t : ℝ) (ht : t ∈ uIcc (0 : ℝ) 1) :
      HasDerivAt (fun s => η (ray p (x, s))) (coneIntegrand p (extDeriv η) (x, t)) t := by
    rw [uIcc_of_le zero_le_one] at ht
    have h₁ : HasFDerivAt η (fderiv ℝ η (ray p (x, t))) (ray p (x, t)) :=
      ((hη.differentiableOn le_rfl).differentiableAt (hU.mem_nhds (hxW t ht))).hasFDerivAt
    refine (h₁.comp_hasDerivAt t (hasDerivAt_ray p x t)).congr_deriv ?_
    ext v
    have hv (e : E) : Fin.tail (Matrix.vecCons e v) = v := rfl
    simp [coneIntegrand, extDeriv, alternatizeUncurryFin_apply, hv]
  refine (intervalIntegral.integral_eq_sub_of_hasDerivAt hG hi).trans ?_
  simp [ray]

/-- **Poincaré lemma.** On an open star-shaped set, a closed form of class `Cᵐ`, `m ≥ 1`, of
positive degree is the exterior derivative of a form of class `Cᵐ`. -/
theorem exists_extDeriv_eq (hU : IsOpen U) (hp : StarConvex ℝ p U) {m : ℕ∞} (hm : 1 ≤ m)
    {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F} (hη : ContDiffOn ℝ m η U)
    (hd : ∀ x ∈ U, extDeriv η x = 0) :
    ∃ ζ : E → E [⋀^Fin n]→L[ℝ] F, ContDiffOn ℝ m ζ U ∧ ∀ x ∈ U, extDeriv ζ x = η x := by
  refine ⟨cone p η, contDiffOn_cone hU hp hη, fun x hx => ?_⟩
  have h := extDeriv_cone_add hU hp (hη.of_le (by exact_mod_cast hm)) hx
  have h₀ : cone p (extDeriv η) x = 0 := by
    refine (intervalIntegral.integral_congr (g := fun _ => 0) fun t ht => ?_).trans
      intervalIntegral.integral_zero
    rw [uIcc_of_le zero_le_one] at ht
    simp only [coneIntegrand]
    rw [hd _ (ray_mem hp hx ht)]
    simp
  rwa [h₀, add_zero] at h

/-- On an open star-shaped set, a closed form of degree zero is constant. -/
theorem eq_of_extDeriv_eq_zero (hU : IsOpen U) (hp : StarConvex ℝ p U)
    {η : E → E [⋀^Fin 0]→L[ℝ] F} (hη : ContDiffOn ℝ 1 η U) (hd : ∀ x ∈ U, extDeriv η x = 0)
    {x : E} (hx : x ∈ U) : η x = η p := by
  rw [← sub_eq_zero, ← cone_extDeriv_zero hU hp hη hx]
  refine (intervalIntegral.integral_congr (g := fun _ => 0) fun t ht => ?_).trans
    intervalIntegral.integral_zero
  rw [uIcc_of_le zero_le_one] at ht
  simp only [coneIntegrand]
  rw [hd _ (ray_mem hp hx ht)]
  simp

end MathlibExt.Poincare
