import FothLeitner2003.OneParameterSubgroup
import FothLeitner2003.QuatrissonAction
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.RingTheory.Finiteness.Subalgebra

/-!
# Theorem 6.1 of [fothleitner2003] for a smooth action of a Lie group

A real Lie group `G` acts differentiably on a manifold `P`, from the left or from the right
(`SmoothAction`, `Side`). We write `act p h` for `h p` or `p h`, and `s.mul g h` for the product
`h g` or `g h`, so that `act p (s.mul g h) = act (act p g) h` on both sides. The tangent
maps of the action satisfy the chain rules that `QuatrissonAction` takes as its input
(`pushforwards`), so for a multiplicative action the formulas of Theorem 6.1 hold for the actual
derivatives.

* `γ X p` is the derivative of the orbit map `h ↦ act p h` at the identity (`gamma`).
* For the one-parameter subgroup `c t = exp (t X)` the curves `t ↦ act p (c t)` are the integral
  curves of the vector field `γ X` (`isMIntegralCurve_orbit`), so `φ_t(p) = act p (c t)` is its
  flow.
* The Lie derivative of a multivector field `ξ` along the flow is the derivative at `t = 0` of
  `(φ_{-t})_* ξ(φ_t(p)) ∈ ⋀ T_p P`. A curve in `⋀ T_p P` is differentiated by testing it on linear
  functionals.
* `dμ` is the intrinsic derivative of `μ`: the derivative at the identity of
  `h ↦ (τ_h)_* μ(h) ∈ ⋀ 𝔤`, tested in the same way (`IsIntrinsicDeriv`). Here `τ_h` is translation by
  `h⁻¹`, on the left for a left action and on the right for a right action. The derivative exists
  when these functions are differentiable at the identity (`exists_isIntrinsicDeriv`).

`theorem_6_1_smooth` is the theorem: `L_{γ(X)} ξ = ⋀γ (dμ X)`, and the value on four covectors is
the `4`-bracket on `𝔤*`.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §6, Theorem 6.1;
-- its proof is said there to be analogous to that of [luweinstein1990, Theorem 2.6].
-/

namespace FothLeitner2003.QuatrissonAction

open ExteriorAlgebra
open scoped Manifold

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  {J : ModelWithCorners ℝ E HG} {G : Type*} [TopologicalSpace G] [ChartedSpace HG G] [Group G]
  {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {HP : Type*} [TopologicalSpace HP]
  {I : ModelWithCorners ℝ V HP} {P : Type*} [TopologicalSpace P] [ChartedSpace HP P]

/-- The side on which a group acts. -/
inductive Side
  | left
  | right

/-- The product for which `act p (s.mul g h) = act (act p g) h`: it is `h g` for a left action and
`g h` for a right action. -/
def Side.mul : Side → G → G → G
  | .left, g, h => h * g
  | .right, g, h => g * h

omit [TopologicalSpace G] in
lemma Side.mul_inv (s : Side) (h : G) : s.mul h h⁻¹ = 1 := by
  cases s
  exacts [inv_mul_cancel h, mul_inv_cancel h]

omit [TopologicalSpace G] in
lemma Side.mul_oneParam (s : Side) {c : ℝ → G} (hc : ∀ s t, c (s + t) = c s * c t) (t r : ℝ) :
    s.mul (c t) (c r) = c (t + r) := by
  cases s
  · rw [add_comm]; exact (hc r t).symm
  · exact (hc t r).symm

lemma Side.mdiff [LieGroup J (minSmoothness ℝ 3) G] (s : Side) (g h : G) :
    MDifferentiableAt J J (s.mul · g) h := by
  cases s
  exacts [mdiff_mul_left g h, mdiff_mul_right g h]

/-- A differentiable action of `G` on `P`, `act p h = h p` on the left or `act p h = p h` on the
right. -/
structure SmoothAction (J : ModelWithCorners ℝ E HG) (I : ModelWithCorners ℝ V HP) (s : Side)
    (act : P → G → P) : Prop where
  one : ∀ p, act p 1 = p
  mul : ∀ p g h, act p (s.mul g h) = act (act p g) h
  mdiff : MDifferentiable (I.prod J) I fun x : P × G => act x.1 x.2

namespace SmoothAction

variable {s : Side} {act : P → G → P} (ha : SmoothAction J I s act)
include ha

lemma mdiff_left (h : G) (p : P) : MDifferentiableAt I I (act · h) p :=
  (ha.mdiff (p, h)).comp p (mdifferentiableAt_id.prodMk mdifferentiableAt_const)

lemma mdiff_right (p : P) (h : G) : MDifferentiableAt J I (act p) h :=
  (ha.mdiff (p, h)).comp h (mdifferentiableAt_const.prodMk mdifferentiableAt_id)

lemma act_inv (p : P) (h : G) : act (act p h) h⁻¹ = p := by
  rw [← ha.mul, s.mul_inv, ha.one]

end SmoothAction

/-- `γ(X)(p)`: the derivative of the orbit map of `p` at the identity. -/
noncomputable def gamma (J : ModelWithCorners ℝ E HG) (I : ModelWithCorners ℝ V HP)
    (act : P → G → P) (p : P) : GroupLieAlgebra J G →ₗ[ℝ] TangentSpace I p :=
  (show E →L[ℝ] V from mfderiv J I (act p) (1 : G)).toLinearMap

variable [LieGroup J (minSmoothness ℝ 3) G]

/-- The tangent maps of a differentiable action, with their chain rules. -/
noncomputable def pushforwards {s : Side} {act : P → G → P} (ha : SmoothAction J I s act) :
    Pushforwards (K := ℝ) act (TangentSpace I : P → Type _) (TangentSpace J : G → Type _)
      (GroupLieAlgebra J G) where
  dσ p h := (mfderiv I I (act · h) p).toLinearMap
  dO p h := (mfderiv J I (act p) h).toLinearMap
  back p h := (show V →L[ℝ] V from mfderiv I I (act · h⁻¹) (act p h)).toLinearMap
  rt h := (show E →L[ℝ] E from mfderiv J J (s.mul · h⁻¹) h).toLinearMap
  γ p := gamma J I act p
  back_dσ p h := by
    have h1 := mfderiv_comp (I := I) (I' := I) (I'' := I) p
      (ha.mdiff_left h⁻¹ (act p h)) (ha.mdiff_left h p)
    have h2 : (act · h⁻¹) ∘ (act · h) = (id : P → P) := funext fun x => ha.act_inv x h
    rw [h2, mfderiv_id] at h1
    exact LinearMap.ext fun v => (DFunLike.congr_fun h1 v).symm
  back_dO p h := by
    have h1 := mfderiv_comp (I := J) (I' := I) (I'' := I) h
      (ha.mdiff_left h⁻¹ (act p h)) (ha.mdiff_right p h)
    have h2 := mfderiv_comp (I := J) (I' := J) (I'' := I) h
      (ha.mdiff_right p (s.mul h h⁻¹)) (s.mdiff (J := J) h⁻¹ h)
    have h3 : (act · h⁻¹) ∘ act p = act p ∘ (s.mul · h⁻¹) := funext fun x => (ha.mul p x h⁻¹).symm
    have h4 : ∀ k : G, k = 1 → (show E →L[ℝ] V from mfderiv J I (act p) k) =
      (show E →L[ℝ] V from mfderiv J I (act p) (1 : G)) := by rintro _ rfl; rfl
    rw [h3] at h1
    have h5 := h1.symm.trans h2
    refine LinearMap.ext fun v => (DFunLike.congr_fun h5 v).trans ?_
    exact DFunLike.congr_fun (h4 _ (s.mul_inv h)) _

/-- `dμ` is the intrinsic derivative of `μ` at the identity: the derivative of
`h ↦ (τ_h)_* μ(h)`, `τ_h` the translation by `h⁻¹` on the side `s`, tested on linear functionals. -/
def IsIntrinsicDeriv (J : ModelWithCorners ℝ E HG) (s : Side)
    (μ : ∀ h : G, ExteriorAlgebra ℝ (TangentSpace J h))
    (dμ : GroupLieAlgebra J G →ₗ[ℝ] ExteriorAlgebra ℝ (GroupLieAlgebra J G)) : Prop :=
  ∀ Φ : Module.Dual ℝ (ExteriorAlgebra ℝ (GroupLieAlgebra J G)),
    let f : G → ℝ := fun h =>
      Φ (map (show E →L[ℝ] E from mfderiv J J (s.mul · h⁻¹) h).toLinearMap (μ h))
    MDifferentiableAt J 𝓘(ℝ, ℝ) f 1 ∧ ∀ X, mfderiv J 𝓘(ℝ, ℝ) f 1 X = Φ (dμ X)

section Existence

/-- A linear map `T` out of a dual space, applied at `Φ`, in terms of its values on a dual basis. -/
theorem dual_apply_eq_apply_sum {ι N V : Type*} [Fintype ι] [AddCommGroup N] [Module ℝ N]
    [NormedAddCommGroup V] [NormedSpace ℝ V] (b : Module.Basis ι ℝ N)
    (T : Module.Dual ℝ N →ₗ[ℝ] V →L[ℝ] ℝ) (Φ : Module.Dual ℝ N) (X : V) :
    T Φ X = Φ ((∑ i, (T (b.coord i)).toLinearMap.smulRight (b i)) X) := by
  conv_lhs => rw [← b.sum_dual_apply_smul_coord Φ]
  rw [map_sum, ContinuousLinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  exact Finset.sum_congr rfl fun i _ => by simp [mul_comm]

/-- The exterior algebra of a finite-dimensional space is finite-dimensional. -/
instance finite_exteriorAlgebra [FiniteDimensional ℝ E] :
    FiniteDimensional ℝ (ExteriorAlgebra ℝ E) := by
  set n := Module.finrank ℝ E
  have h1 : ∀ i, n < i → (⋀[ℝ]^i E) = ⊥ := fun i hi => by
    rw [← ιMulti_span_fixedDegree, Submodule.span_eq_bot]
    rintro _ ⟨v, rfl⟩
    refine AlternatingMap.map_linearDependent _ v fun hv => ?_
    have := hv.fintype_card_le_finrank
    rw [Fintype.card_fin] at this
    omega
  have h2 : (⨆ i : Fin (n + 1), ⋀[ℝ]^(i : ℕ) E) = ⊤ := by
    rw [eq_top_iff, ← (DirectSum.Decomposition.isInternal
      (fun i : ℕ => ⋀[ℝ]^i E)).submodule_iSup_eq_top]
    refine iSup_le fun i => ?_
    by_cases hi : n < i
    · rw [h1 i hi]; exact bot_le
    · exact le_iSup (fun i : Fin (n + 1) => ⋀[ℝ]^(i : ℕ) E) ⟨i, by omega⟩
  refine ⟨h2 ▸ Submodule.fg_iSup _ fun i => ?_⟩
  exact Submodule.FG.pow
    (Module.Finite.iff_fg.1 (Module.Finite.range (ι ℝ : E →ₗ[ℝ] ExteriorAlgebra ℝ E))) _

omit [LieGroup J (minSmoothness ℝ 3) G] in
/-- The intrinsic derivative exists as soon as `h ↦ (τ_h)_* μ(h)` is differentiable at the
identity. -/
theorem exists_isIntrinsicDeriv [FiniteDimensional ℝ E] (s : Side)
    {μ : ∀ h : G, ExteriorAlgebra ℝ (TangentSpace J h)}
    (h : ∀ Φ : Module.Dual ℝ (ExteriorAlgebra ℝ E), MDifferentiableAt J 𝓘(ℝ, ℝ) (fun h : G =>
      Φ (map (show E →L[ℝ] E from mfderiv J J (s.mul · h⁻¹) h).toLinearMap (μ h))) 1) :
    ∃ dμ, IsIntrinsicDeriv J s μ dμ := by
  let b := Module.finBasis ℝ (ExteriorAlgebra ℝ E)
  let F : Module.Dual ℝ (ExteriorAlgebra ℝ E) → G → ℝ := fun Φ h =>
    Φ (map (show E →L[ℝ] E from mfderiv J J (s.mul · h⁻¹) h).toLinearMap (μ h))
  have hadd : ∀ Φ Ψ, mfderiv J 𝓘(ℝ, ℝ) (F (Φ + Ψ)) 1 =
      (show E →L[ℝ] ℝ from mfderiv J 𝓘(ℝ, ℝ) (F Φ) 1) +
        (show E →L[ℝ] ℝ from mfderiv J 𝓘(ℝ, ℝ) (F Ψ) 1) :=
    fun Φ Ψ => ((h Φ).hasMFDerivAt.add (h Ψ).hasMFDerivAt).mfderiv
  have hsmul : ∀ (a : ℝ) Φ, mfderiv J 𝓘(ℝ, ℝ) (F (a • Φ)) 1 =
      a • (show E →L[ℝ] ℝ from mfderiv J 𝓘(ℝ, ℝ) (F Φ) 1) :=
    fun a Φ => ((h Φ).hasMFDerivAt.const_smul a).mfderiv
  let T : Module.Dual ℝ (ExteriorAlgebra ℝ E) →ₗ[ℝ] E →L[ℝ] ℝ :=
    { toFun := fun Φ => mfderiv J 𝓘(ℝ, ℝ) (F Φ) 1, map_add' := hadd, map_smul' := hsmul }
  let dμ : E →ₗ[ℝ] ExteriorAlgebra ℝ E := ∑ i, (T (b.coord i)).toLinearMap.smulRight (b i)
  refine ⟨dμ, fun Φ => ⟨h Φ, fun X => ?_⟩⟩
  change T Φ X = Φ (dμ X)
  exact dual_apply_eq_apply_sum b T Φ X

end Existence

variable {s : Side} {act : P → G → P} (ha : SmoothAction J I s act)
include ha

omit [LieGroup J (minSmoothness ℝ 3) G] in
/-- For a one-parameter subgroup `c` with velocity `X` the curves `t ↦ act p (c t)` are the
integral curves of `γ(X)`. -/
theorem isMIntegralCurve_orbit {X : GroupLieAlgebra J G} {c : ℝ → G} (h0 : c 0 = 1)
    (hc : ∀ s t, c (s + t) = c s * c t)
    (hX : HasMFDerivAt 𝓘(ℝ, ℝ) J c 0 ((1 : ℝ →L[ℝ] ℝ).smulRight X)) (p : P) :
    IsMIntegralCurve (fun t => act p (c t)) (fun p => gamma J I act p X) := by
  have key : ∀ q : P, HasMFDerivAt 𝓘(ℝ, ℝ) I (fun t => act q (c t)) 0
      ((1 : ℝ →L[ℝ] ℝ).smulRight (gamma J I act q X)) := fun q => by
    have h1 : HasMFDerivAt J I (act q) (c 0)
        (show E →L[ℝ] V from mfderiv J I (act q) (1 : G)) := by
      rw [h0]; exact (ha.mdiff_right q 1).hasMFDerivAt
    refine (h1.comp 0 hX).congr_mfderiv (ContinuousLinearMap.ext fun a : ℝ => ?_)
    exact map_smul (show E →L[ℝ] V from mfderiv J I (act q) (1 : G)) a X
  intro t
  have h2 : (fun s => act p (c s)) = (fun s => act (act p (c t)) (c s)) ∘ fun s => s - t := by
    funext r
    rw [Function.comp_apply, ← ha.mul, s.mul_oneParam hc, add_sub_cancel]
  have h3 : HasMFDerivAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s : ℝ => s - t) t (ContinuousLinearMap.id ℝ ℝ) :=
    ((hasFDerivAt_id t).sub_const t).hasMFDerivAt
  have h4 : ∀ r : ℝ, r = 0 → HasMFDerivAt 𝓘(ℝ, ℝ) I (fun s => act (act p (c t)) (c s)) r
      ((1 : ℝ →L[ℝ] ℝ).smulRight (gamma J I act (act p (c t)) X)) := by
    rintro _ rfl; exact key _
  rw [h2]
  have h5 : HasMFDerivAt 𝓘(ℝ, ℝ) I (fun s => act (act p (c t)) (c s)) ((fun s : ℝ => s - t) t)
      ((1 : ℝ →L[ℝ] ℝ).smulRight (gamma J I act (act p (c t)) X)) := h4 _ (sub_self t)
  have h6 := HasMFDerivAt.comp (I := 𝓘(ℝ, ℝ)) (I' := 𝓘(ℝ, ℝ)) (I'' := I)
    (g := fun s => act (act p (c t)) (c s)) (f := fun s : ℝ => s - t) t h5 h3
  have h7 : act (act p (c t)) (c (t - t)) = act p (c t) := by rw [sub_self, h0, ha.one]
  refine h6.congr_mfderiv ((ContinuousLinearMap.comp_id _).trans ?_)
  rw [Function.comp_apply, h7]

/-- The Lie derivative along a curve `c` through the identity with velocity `X`: the curve
`t ↦ (φ_{-t})_* ξ(φ_t(p))`, `φ_t(p) = act p (c t)`, has the derivative `⋀γ (dμ X)`. -/
theorem hasDerivAt_pullback {ξ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)}
    {μ : ∀ h : G, ExteriorAlgebra ℝ (TangentSpace J h)}
    (hm : IsMultiplicative (pushforwards ha) ξ μ)
    {dμ : GroupLieAlgebra J G →ₗ[ℝ] ExteriorAlgebra ℝ (GroupLieAlgebra J G)}
    (hμ : IsIntrinsicDeriv J s μ dμ) {X : GroupLieAlgebra J G} {c : ℝ → G} (h0 : c 0 = 1)
    (hX : HasMFDerivAt 𝓘(ℝ, ℝ) J c 0 ((1 : ℝ →L[ℝ] ℝ).smulRight X)) (p : P)
    (Φ : Module.Dual ℝ (ExteriorAlgebra ℝ (TangentSpace I p))) :
    HasDerivAt (fun t => Φ (map ((pushforwards ha).back p (c t)) (ξ (act p (c t)))))
      (Φ (map (gamma J I act p) (dμ X))) 0 := by
  obtain ⟨h1, h2⟩ := hμ (Φ ∘ₗ (map (gamma J I act p)).toLinearMap)
  set f : G → ℝ := _ with hf
  have h3 : HasMFDerivAt J 𝓘(ℝ, ℝ) f (c 0) (show E →L[ℝ] ℝ from mfderiv J 𝓘(ℝ, ℝ) f (1 : G)) := by
    rw [h0]; exact h1.hasMFDerivAt
  have h4 : HasDerivAt (f ∘ c) (Φ (map (gamma J I act p) (dμ X))) 0 := by
    have h5' : HasFDerivAt (f ∘ c) ((show E →L[ℝ] ℝ from mfderiv J 𝓘(ℝ, ℝ) f (1 : G)).comp
        ((1 : ℝ →L[ℝ] ℝ).smulRight (X : E))) 0 := (h3.comp 0 hX).hasFDerivAt
    have h5 := h5'.hasDerivAt
    refine h5.congr_deriv ?_
    refine Eq.trans ?_ (h2 X)
    exact congrArg (show E →L[ℝ] ℝ from mfderiv J 𝓘(ℝ, ℝ) f (1 : G)) (one_smul ℝ (X : E))
  refine (h4.const_add (Φ (ξ p))).congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => ?_)
  change Φ _ = Φ (ξ p) + f (c t)
  rw [back_ξ (pushforwards ha) hm p (c t), map_add]
  rfl

variable [CompleteSpace E] [BoundarylessManifold J G] [T2Space G]

/-- **Theorem 6.1 of [fothleitner2003].** Let a real Lie group `G` with a multivector field `μ` act
differentiably and multiplicatively on `(P, ξ)`, from the left or from the right, and let `dμ` be the
intrinsic derivative of `μ`. For every `X` in the Lie algebra there is a one-parameter subgroup `c` with
velocity `X`; the maps `φ_t(p) = act p (c t)` are the flow of the vector field `γ(X)`; and the Lie
derivative of `ξ` along this flow is

`L_{γ(X)} ξ = ⋀γ (dμ X)`, and `(L_{γ(X)} ξ)(ω₁ ∧ ω₂ ∧ ω₃ ∧ ω₄) = ⟨[ζ₁, ζ₂, ζ₃, ζ₄], X⟩`

with `⟨ζ_i, Y⟩ = ⟨ω_i, γ(Y)⟩`. The degree of `ξ` and `μ` plays no role in the first formula. -/
theorem theorem_6_1_smooth {ξ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)}
    {μ : ∀ h : G, ExteriorAlgebra ℝ (TangentSpace J h)}
    (hm : IsMultiplicative (pushforwards ha) ξ μ)
    {dμ : GroupLieAlgebra J G →ₗ[ℝ] ExteriorAlgebra ℝ (GroupLieAlgebra J G)}
    (hμ : IsIntrinsicDeriv J s μ dμ) (X : GroupLieAlgebra J G) :
    ∃ c : ℝ → G, c 0 = 1 ∧ (∀ s t, c (s + t) = c s * c t) ∧
      HasMFDerivAt 𝓘(ℝ, ℝ) J c 0 ((1 : ℝ →L[ℝ] ℝ).smulRight X) ∧
      (∀ p, IsMIntegralCurve (fun t => act p (c t)) (fun p => gamma J I act p X)) ∧
      (∀ (p : P) (Φ : Module.Dual ℝ (ExteriorAlgebra ℝ (TangentSpace I p))),
        HasDerivAt (fun t => Φ (map ((pushforwards ha).back p (c t)) (ξ (act p (c t)))))
          (Φ (map (gamma J I act p) (dμ X))) 0) ∧
      ∀ (p : P) (ω : Fin 4 → Module.Dual ℝ (TangentSpace I p)),
        HasDerivAt (fun t => pair ω (map ((pushforwards ha).back p (c t)) (ξ (act p (c t)))))
          (bracket4 dμ (fun i => ω i ∘ₗ gamma J I act p) X) 0 := by
  obtain ⟨c, h0, hc, hX⟩ := exists_oneParameterSubgroup X
  refine ⟨c, h0, hc, hX, isMIntegralCurve_orbit ha h0 hc hX, hasDerivAt_pullback ha hm hμ h0 hX,
    fun p ω => ?_⟩
  refine (hasDerivAt_pullback ha hm hμ h0 hX p (pair ω)).congr_deriv ?_
  rw [pair_map]; rfl

end FothLeitner2003.QuatrissonAction
