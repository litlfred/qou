/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.TangentGroupSemidirect

/-!
# The tangent group as a functor of coefficients, and averages of tangent vectors

`A` is a commutative Hopf algebra over a commutative ring `R`, the coordinate algebra of an affine
group `G`, and `T(A)` its tangent algebra, the coordinate algebra of `TG`.

* `Pts.comap`: a map of bialgebras `A → A'` gives a homomorphism from the points of `A'` to the points
  of `A`, natural in the coefficients. For `ℓ : A → T(A)` this is the projection `TG → G`, for
  `r : T(A) → A` the zero section `G → TG`.
* `TangentGroup.lieIncl`: the inclusion `Lie(G)(B) → TG(B)`, with image the kernel of the projection
  (`comap_inclHom_eq_one_iff`).
* `TangentGroup.lieIncl_central_iff`: that kernel is central exactly when the adjoint action is trivial.
* `TangentGroup.average`: let `ρᵢ : B → Bᵢ` be algebra maps and `P : ∏ᵢ Bᵢ → B` an additive map with
  `P(ρᵢ(b) fᵢ) = b P(f)`, such as a sum weighted by a partition of unity. Then `P` sends a family of
  tangent vectors `vᵢ ∈ Lie(G)(Bᵢ)` to a tangent vector in `Lie(G)(B)`.
* `TangentGroup.lieIncl_average`: this commutes with conjugation by `TG(B)`. The reason is that the
  adjoint action is linear over `B`.
-/

open TensorProduct Coalgebra

namespace MathlibExt.AffineGroupPoints.Pts

variable {R A A' B B' : Type*} [CommRing R] [CommRing A] [CommRing A'] [HopfAlgebra R A]
  [HopfAlgebra R A'] [CommRing B] [Algebra R B] [CommRing B'] [Algebra R B']

/-- The homomorphism of groups of points given by a map of bialgebras. -/
noncomputable def comap (φ : A →ₐc[R] A') : Pts R A' B →* Pts R A B where
  toFun F := F.toAlgHom.comp (φ : A →ₐ[R] A')
  map_one' := AlgHom.ext fun a => by
    change algebraMap R B (counit (φ a)) = algebraMap R B (counit a)
    rw [CoalgHomClass.counit_comp_apply]
  map_mul' F G := AlgHom.ext fun a => by
    change Algebra.TensorProduct.productMap F.toAlgHom G.toAlgHom (comul (φ a)) =
      Algebra.TensorProduct.productMap _ _ (comul a)
    rw [← CoalgHomClass.map_comp_comul_apply]
    generalize comul (R := R) a = t
    induction t with
    | zero => simp only [map_zero]
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x y => rfl

theorem comap_apply (φ : A →ₐc[R] A') (F : Pts R A' B) (a : A) :
    (comap φ F).toAlgHom a = F.toAlgHom (φ a) := rfl

theorem comap_map (φ : A →ₐc[R] A') (ψ : B →ₐ[R] B') (F : Pts R A' B) :
    comap φ (map ψ F) = map ψ (comap φ F) := rfl

end MathlibExt.AffineGroupPoints.Pts

namespace TangentGroup

open MathlibExt.AffineGroupPoints HopfPoint TangentAlgebra

universe u v w

variable {R : Type u} {A : Type v} {B : Type w} [CommRing R] [CommRing A] [CommRing B]
  [HopfAlgebra R A] [Algebra R B]

theorem lie_ext {v w : lie R A B} (h : ∀ a, v.1 a = w.1 a) : v = w :=
  Subtype.ext (LinearMap.ext h)

theorem comap_inclHom_comap_retrHom (g : Pts R A B) :
    Pts.comap (inclHom R A) (Pts.comap (retrHom R A) g) = g :=
  AlgHom.ext fun a => congrArg g.toAlgHom (retr_incl R a)

/-- The projection `TG → G`, through the description of `TG` by dual numbers. -/
theorem proj_pointsEquiv (F : Pts R (TangentAlgebra R A) B) :
    proj R A B (pointsEquiv R A B F) = Pts.comap (inclHom R A) F := fst_pointsEquiv F

variable (R A B) in
/-- The inclusion `v ↦ 1 + ε v` of `Lie(G)(B)` in `TG(B)`. -/
noncomputable def lieIncl : Multiplicative (lie R A B) →* Pts R (TangentAlgebra R A) B :=
  (pointsEquiv R A B).symm.toMonoidHom.comp (expo R A B)

theorem pointsEquiv_lieIncl (v) : pointsEquiv R A B (lieIncl R A B v) = expo R A B v :=
  (pointsEquiv R A B).apply_symm_apply _

theorem lieIncl_injective : Function.Injective (lieIncl R A B) :=
  (pointsEquiv R A B).symm.injective.comp expo_injective

theorem proj_eq_one_iff (E : Pts R A (DualNumber B)) :
    proj R A B E = 1 ↔ ∃ v, expo R A B v = E :=
  (SetLike.ext_iff.1 (extension R A B).range_inl_eq_ker_rightHom E).symm

/-- The image of `Lie(G)(B)` is the kernel of `TG(B) → G(B)`. -/
theorem comap_inclHom_eq_one_iff (F : Pts R (TangentAlgebra R A) B) :
    Pts.comap (inclHom R A) F = 1 ↔ ∃ v, lieIncl R A B v = F := by
  rw [← proj_pointsEquiv, proj_eq_one_iff]
  exact exists_congr fun v => by
    rw [← pointsEquiv_lieIncl]
    exact (pointsEquiv R A B).injective.eq_iff

theorem lieIncl_natural {B' : Type*} [CommRing B'] [Algebra R B'] (φ : B →ₐ[R] B') (v : lie R A B) :
    lieIncl R A B' (Multiplicative.ofAdd (lieMap φ v)) =
      Pts.map φ (lieIncl R A B (Multiplicative.ofAdd v)) := by
  apply (pointsEquiv R A B').injective
  rw [pointsEquiv_lieIncl, pointsEquiv_natural, pointsEquiv_lieIncl, expo_natural]

/-- Conjugation by a point of `TG` is the adjoint action of its image in `G`. -/
theorem lieIncl_conj (F : Pts R (TangentAlgebra R A) B) (v : Multiplicative (lie R A B)) :
    F * lieIncl R A B v * F⁻¹ =
      lieIncl R A B ((splitting R A B).conjAct (Pts.comap (inclHom R A) F) v) := by
  apply (pointsEquiv R A B).injective
  rw [map_mul, map_mul, map_inv, pointsEquiv_lieIncl, pointsEquiv_lieIncl, ← proj_pointsEquiv]
  set E := pointsEquiv R A B F
  have h : expo R A B ((splitting R A B).conjAct (proj R A B E) v) =
      zero R A B (proj R A B E) * expo R A B v * (zero R A B (proj R A B E))⁻¹ :=
    (extension R A B).inl_conjAct_comm
  obtain ⟨u, hu⟩ : ∃ u, expo R A B u = E * (zero R A B (proj R A B E))⁻¹ := by
    refine (proj_eq_one_iff _).1 ?_
    rw [map_mul, map_inv, proj_zero, mul_inv_cancel]
  have hE : E = expo R A B u * zero R A B (proj R A B E) := by rw [hu, inv_mul_cancel_right]
  have hc : ∀ x, expo R A B u * expo R A B x * (expo R A B u)⁻¹ = expo R A B x := fun x => by
    rw [← map_mul, mul_comm u x, map_mul, mul_inv_cancel_right]
  rw [← hc ((splitting R A B).conjAct _ v), h]
  conv_lhs => rw [hE]
  group

/-- **`Lie(G)(B)` is central in `TG(B)` exactly when the adjoint action of `G(B)` is trivial.** -/
theorem lieIncl_central_iff :
    (∀ (F : Pts R (TangentAlgebra R A) B) v, F * lieIncl R A B v = lieIncl R A B v * F) ↔
      ∀ (g : Pts R A B) v, (splitting R A B).conjAct g v = v := by
  constructor
  · intro h g v
    apply lieIncl_injective
    have h1 := lieIncl_conj (Pts.comap (retrHom R A) g) v
    rw [comap_inclHom_comap_retrHom] at h1
    rw [← h1, h, mul_inv_cancel_right]
  · intro h F v
    rw [← mul_inv_eq_iff_eq_mul, lieIncl_conj, h]

section Average

variable {I : Type*} {C : I → Type*} [∀ i, CommRing (C i)] [∀ i, Algebra R (C i)]
  (ρ : ∀ i, B →ₐ[R] C i) (P : (∀ i, C i) →+ B) (hP : ∀ b f, P (fun i => ρ i b * f i) = b * P f)

include hP in
theorem average_smul (r : R) (f : ∀ i, C i) : P (r • f) = r • P f := by
  refine Eq.trans ?_ ((hP (algebraMap R B r) f).trans (Algebra.smul_def r _).symm)
  exact congrArg P (funext fun i => by
    rw [AlgHom.commutes, ← Algebra.smul_def, Pi.smul_apply])

/-- The average of a family of linear maps. -/
def averageL (f : ∀ i, A →ₗ[R] C i) : A →ₗ[R] B where
  toFun a := P fun i => f i a
  map_add' a b := by rw [← map_add]; exact congrArg P (funext fun i => map_add _ _ _)
  map_smul' r a := by
    rw [RingHom.id_apply, ← average_smul ρ P hP]
    exact congrArg P (funext fun i => map_smul _ _ _)

theorem convL_averageL (g : A →ₐ[R] B) (f : ∀ i, A →ₗ[R] C i) :
    convL g.toLinearMap (averageL ρ P hP f) =
      averageL ρ P hP fun i => convL ((ρ i).comp g).toLinearMap (f i) := by
  ext a
  change _ = P fun i => convL ((ρ i).comp g).toLinearMap (f i) a
  simp only [convL, LinearMap.comp_apply]
  generalize comul (R := R) a = t
  induction t with
  | zero => simp only [map_zero]; exact (map_zero P).symm
  | add x y hx hy => simp only [map_add, hx, hy]; exact (map_add P _ _).symm
  | tmul x y => exact (hP _ _).symm

theorem averageL_convL (g : A →ₐ[R] B) (f : ∀ i, A →ₗ[R] C i) :
    convL (averageL ρ P hP f) g.toLinearMap =
      averageL ρ P hP fun i => convL (f i) ((ρ i).comp g).toLinearMap := by
  ext a
  change _ = P fun i => convL (f i) ((ρ i).comp g).toLinearMap a
  simp only [convL, LinearMap.comp_apply]
  generalize comul (R := R) a = t
  induction t with
  | zero => simp only [map_zero]; exact (map_zero P).symm
  | add x y hx hy => simp only [map_add, hx, hy]; exact (map_add P _ _).symm
  | tmul x y =>
    refine (mul_comm _ _).trans ((hP _ _).symm.trans (congrArg P (funext fun i => mul_comm _ _)))

/-- **The average of a family of tangent vectors** at the identity. -/
def average (v : ∀ i, lie R A (C i)) : lie R A B :=
  ⟨averageL ρ P hP fun i => (v i).1, fun a b => by
    change P (fun i => (v i).1 (a * b)) = _ * P (fun i => (v i).1 b) + _ * P (fun i => (v i).1 a)
    rw [← hP, ← hP, ← map_add]
    exact congrArg P (funext fun i => by
      rw [Pi.add_apply, lie_mul, AlgHom.commutes, AlgHom.commutes])⟩

theorem average_apply (v : ∀ i, lie R A (C i)) (a : A) :
    (average ρ P hP v).1 a = P fun i => (v i).1 a := rfl

/-- The average commutes with the adjoint action. -/
theorem conjAct_average (g : Pts R A B) (v : ∀ i, lie R A (C i)) :
    ((splitting R A B).conjAct g (Multiplicative.ofAdd (average ρ P hP v))).toAdd =
      average ρ P hP fun i =>
        ((splitting R A (C i)).conjAct (Pts.map (ρ i) g) (Multiplicative.ofAdd (v i))).toAdd := by
  refine Subtype.ext ?_
  rw [conjAct_apply]
  change convL (convL _ (averageL ρ P hP _)) _ = averageL ρ P hP _
  rw [convL_averageL, averageL_convL]
  refine congrArg _ (funext fun i => ?_)
  rw [conjAct_apply, ← map_inv]
  rfl

/-- **The average commutes with conjugation in `TG`.** -/
theorem lieIncl_average (F : Pts R (TangentAlgebra R A) B) (v v' : ∀ i, lie R A (C i))
    (h : ∀ i, lieIncl R A (C i) (Multiplicative.ofAdd (v' i)) = Pts.map (ρ i) F *
      lieIncl R A (C i) (Multiplicative.ofAdd (v i)) * (Pts.map (ρ i) F)⁻¹) :
    lieIncl R A B (Multiplicative.ofAdd (average ρ P hP v')) =
      F * lieIncl R A B (Multiplicative.ofAdd (average ρ P hP v)) * F⁻¹ := by
  rw [lieIncl_conj]
  refine congrArg _ (Multiplicative.toAdd.injective ?_)
  refine Eq.trans ?_ (conjAct_average ρ P hP _ v).symm
  refine congrArg (average ρ P hP) (funext fun i => ?_)
  have h1 := h i
  rw [lieIncl_conj] at h1
  exact congrArg Multiplicative.toAdd (lieIncl_injective h1)

end Average

end TangentGroup
