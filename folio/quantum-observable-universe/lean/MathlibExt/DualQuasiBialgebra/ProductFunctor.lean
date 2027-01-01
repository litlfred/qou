import MathlibExt.DualQuasiBialgebra.LineProduct
import MathlibExt.LabelledDiagram

/-!
# Diagrams labelled by comodules of a product

`H` and `K` are bialgebras over a commutative ring `R`, each with crossing and turn.

* `Comod.boxFunctor`: `(X, Y) ↦ X ⊠ Y` is a monoidal functor from pairs of comodules to comodules of `H ⊗ K`.
* `Comod.boxFunctor_respects`: it carries the two crossings and the two turns to the crossing and the turn.
* `Comod.eval_box`: **the value of a diagram with labels `X ⊠ Y` is the product of its value with the labels `X` and its
  value with the labels `Y`.** The labels may differ from strand to strand and either one may be the trivial comodule.
* `Comod.closed_box`: for a closed diagram the two values are scalars, and **they multiply**. The trace of a diagram, and
  the closure of a coloured braid word, are such closed diagrams.

No hypothesis on `R`, `H`, `K` is needed, so no field, no semisimplicity and no rigidity.

Reference: V. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Chapter I.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory
open scoped Prod

namespace DualQuasiBialgebra

section Linear

variable {R : Type*} [CommRing R]

/-- A map that covers `g` is covariant for the coaction pushed along `g`. -/
theorem Coaction.Covariant.push_id {C D V W : Type*} [AddCommGroup C] [Module R C] [Coalgebra R C] [AddCommGroup D]
    [Module R D] [Coalgebra R D] [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W] {A : Coaction R C V}
    {B : Coaction R D W} {f : V →ₗ[R] W} {g : C →ₗc[R] D} (h : A.Covariant B f g) :
    (A.push g).Covariant B f (CoalgHom.id R D) := fun v => by
  refine (h v).trans ?_
  change _ = TensorProduct.map _ _ (TensorProduct.map LinearMap.id g.toLinearMap (A.ρ v))
  rw [map_map_apply]
  rfl

variable (M N M' N' M'' N'' : Type*) [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [AddCommGroup M']
  [Module R M'] [AddCommGroup N'] [Module R N'] [AddCommGroup M''] [Module R M''] [AddCommGroup N''] [Module R N'']

theorem interchange_assoc :
    (TensorProduct.map (TensorProduct.assoc R M M' M'').toLinearMap (TensorProduct.assoc R N N' N'').toLinearMap ∘ₗ
      (TensorProduct.tensorTensorTensorComm R (M ⊗[R] M') (N ⊗[R] N') M'' N'').toLinearMap) ∘ₗ
        TensorProduct.map (TensorProduct.tensorTensorTensorComm R M N M' N').toLinearMap LinearMap.id =
      ((TensorProduct.tensorTensorTensorComm R M N (M' ⊗[R] M'') (N' ⊗[R] N'')).toLinearMap ∘ₗ
        TensorProduct.map LinearMap.id (TensorProduct.tensorTensorTensorComm R M' N' M'' N'').toLinearMap) ∘ₗ
          (TensorProduct.assoc R (M ⊗[R] N) (M' ⊗[R] N') (M'' ⊗[R] N'')).toLinearMap := by
  ext a b c d e f
  rfl

theorem interchange_lid : (TensorProduct.lid R (M ⊗[R] N)).toLinearMap =
    (TensorProduct.map (TensorProduct.lid R M).toLinearMap (TensorProduct.lid R N).toLinearMap ∘ₗ
      (TensorProduct.tensorTensorTensorComm R R R M N).toLinearMap) ∘ₗ
        TensorProduct.map (TensorProduct.lid R R).symm.toLinearMap LinearMap.id := by
  ext a b
  simp

theorem interchange_rid : (TensorProduct.rid R (M ⊗[R] N)).toLinearMap =
    (TensorProduct.map (TensorProduct.rid R M).toLinearMap (TensorProduct.rid R N).toLinearMap ∘ₗ
      (TensorProduct.tensorTensorTensorComm R M N R R).toLinearMap) ∘ₗ
        TensorProduct.map LinearMap.id (TensorProduct.lid R R).symm.toLinearMap := by
  ext a b
  simp

end Linear

namespace Comod

universe u w

variable {R : Type u} {H : Type w} {K : Type w} [CommRing R] [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]

/-- The associator of comodules of a bialgebra is the associator of modules. -/
theorem associator_lin (X Y Z : Comod (DualQuasiBialgebra.ofBialgebra R H)) :
    (α_ X Y Z).hom.lin = (TensorProduct.assoc R X.carrier Y.carrier Z.carrier).toLinearMap :=
  LinearMap.ext fun _ => Coaction.act_one _ _

/-- The interchange of `(X ⊠ Y) ⊗ (X' ⊠ Y')` is covariant. -/
theorem covariant_boxTensor (X X' : Comod (DualQuasiBialgebra.ofBialgebra R H))
    (Y Y' : Comod (DualQuasiBialgebra.ofBialgebra R K)) :
    (box X Y ⊗ box X' Y').coaction.Covariant (box (X ⊗ X') (Y ⊗ Y')).coaction
      (TensorProduct.tensorTensorTensorComm R X.carrier Y.carrier X'.carrier Y'.carrier).toLinearMap
        (CoalgHom.id R (H ⊗[R] K)) := by
  have h₁ := covariant_interchange X.coaction Y.coaction X'.coaction Y'.coaction
  have h₂ := ((X.coaction.tensor X'.coaction).covariant_push (mulHom R H)).tensor
    ((Y.coaction.tensor Y'.coaction).covariant_push (mulHom R K))
  have e : (tmap (mulHom R H) (mulHom R K)).comp (interchange R H K H K) = mulHom R (H ⊗[R] K) :=
    CoalgHom.linearMapOfClass_injective (by
      ext a b c d
      exact (Algebra.TensorProduct.tmul_mul_tmul a c b d).symm)
  have h := h₂.comp h₁
  rw [e, TensorProduct.map_id, LinearMap.id_comp] at h
  exact h.push_id

/-- `(X ⊠ Y) ⊗ (X' ⊠ Y') ≅ (X ⊗ X') ⊠ (Y ⊗ Y')`. -/
noncomputable def boxTensor (X X' : Comod (DualQuasiBialgebra.ofBialgebra R H))
    (Y Y' : Comod (DualQuasiBialgebra.ofBialgebra R K)) : box X Y ⊗ box X' Y' ≅ box (X ⊗ X') (Y ⊗ Y') :=
  isoMk (TensorProduct.tensorTensorTensorComm R X.carrier Y.carrier X'.carrier Y'.carrier) (covariant_boxTensor X X' Y Y')

/-- `𝟙 ≅ 𝟙 ⊠ 𝟙`. -/
noncomputable def boxUnit : 𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R (H ⊗[R] K))) ≅
    box (𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R H))) (𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R K))) :=
  isoMk (TensorProduct.lid R R).symm (fun r => by
    change ((1 : R) ⊗ₜ[R] r) ⊗ₜ[R] ((1 : H) ⊗ₜ[R] (1 : K)) = _
    rfl)

/-- `(X, Y) ↦ X ⊠ Y`. -/
noncomputable def boxFunctor (R : Type u) (H : Type w) (K : Type w) [CommRing R] [Ring H] [Bialgebra R H] [Ring K]
    [Bialgebra R K] : Comod (DualQuasiBialgebra.ofBialgebra R H) × Comod (DualQuasiBialgebra.ofBialgebra R K) ⥤
      Comod (DualQuasiBialgebra.ofBialgebra R (H ⊗[R] K)) where
  obj X := box X.1 X.2
  map f := boxMap f.1 f.2
  map_id _ := Hom.ext TensorProduct.map_id
  map_comp _ _ := Hom.ext (TensorProduct.map_comp _ _ _ _)

/-- `(X, Y) ↦ X ⊠ Y` is monoidal. -/
noncomputable def boxFunctorCore : (boxFunctor R H K).CoreMonoidal where
  εIso := boxUnit
  μIso X Y := boxTensor X.1 Y.1 X.2 Y.2
  μIso_hom_natural_left f X' := Hom.ext (by
    refine TensorProduct.ext_fourfold' fun a b c d => ?_
    rfl)
  μIso_hom_natural_right X' f := Hom.ext (by
    refine TensorProduct.ext_fourfold' fun a b c d => ?_
    rfl)
  associativity X Y Z := Hom.ext (by
    have h := interchange_assoc (R := R) X.1.carrier X.2.carrier Y.1.carrier Y.2.carrier Z.1.carrier Z.2.carrier
    rw [← associator_lin X.1 Y.1 Z.1, ← associator_lin X.2 Y.2 Z.2] at h
    refine h.trans ?_
    exact congrArg (_ ∘ₗ ·) (associator_lin (box X.1 X.2) (box Y.1 Y.2) (box Z.1 Z.2)).symm)
  left_unitality X := Hom.ext (interchange_lid X.1.carrier X.2.carrier)
  right_unitality X := Hom.ext (interchange_rid X.1.carrier X.2.carrier)

noncomputable instance : (boxFunctor R H K).Monoidal := boxFunctorCore.toMonoidal

/-! ### Diagrams -/

section Diagrams

open MathlibExt MathlibExt.LabelledDiagram

/-- **`(X, Y) ↦ X ⊠ Y` carries the two crossings and the two turns to the crossing and the turn of `H ⊗ K`.** -/
theorem boxFunctor_respects {T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)}
    {U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K)} (Θ : Balancing T) (Ω : Balancing U) :
    letI := braided T; letI := braided U; letI := braided (T.prod U)
    letI := balanced Θ; letI := balanced Ω; letI := balanced (Θ.prod Ω)
    Respects (boxFunctor R H K) := by
  let _ := braided T; let _ := braided U; let _ := braided (T.prod U)
  let _ := balanced Θ; let _ := balanced Ω; let _ := balanced (Θ.prod Ω)
  exact
    { braid := fun X X' Y Y' => hom_ext fun t =>
        (braidEquiv_box T U X.coaction Y.coaction X'.coaction Y'.coaction t).symm
      twist := fun X Y => (twistHom_box Θ Ω X Y).symm }

variable {I : Type*} {J : Ends I → Ends I → Type*}

/-- The value of a diagram labelled by comodules. -/
noncomputable def value {T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)} (Θ : Balancing T)
    {S : Strands I (Comod (DualQuasiBialgebra.ofBialgebra R H))} (c : Colouring J S) {X Y : Ends I} (f : Diagram J X Y) :
    obj S X ⟶ obj S Y :=
  letI := braided T; letI := balanced Θ
  f.eval c

/-- The value of a closed diagram, as a scalar. -/
noncomputable def scalar {T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)} (Θ : Balancing T)
    {S : Strands I (Comod (DualQuasiBialgebra.ofBialgebra R H))} (c : Colouring J S) (f : Diagram J .unit .unit) : R :=
  (value Θ c f).lin (1 : R)

variable {T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)}
  {U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K)} (Θ : Balancing T) (Ω : Balancing U)
  {S : Strands I (Comod (DualQuasiBialgebra.ofBialgebra R H))}
  {S' : Strands I (Comod (DualQuasiBialgebra.ofBialgebra R K))} (c : Colouring J S) (d : Colouring J S')

/-- **The value of a diagram with labels `X ⊠ Y` is the product of its two values.** -/
theorem eval_box {X Y : Ends I} (f : Diagram J X Y) :
    value (Θ.prod Ω) (c.box (boxFunctor R H K) d) f ≫ (objBox (boxFunctor R H K) S S' Y).hom =
      (objBox (boxFunctor R H K) S S' X).hom ≫ boxMap (value Θ c f) (value Ω d f) := by
  let _ := braided T; let _ := braided U; let _ := braided (T.prod U)
  let _ := balanced Θ; let _ := balanced Ω; let _ := balanced (Θ.prod Ω)
  exact LabelledDiagram.eval_box (boxFunctor_respects Θ Ω) c d f

/-- **The scalar of a closed diagram with labels `X ⊠ Y` is the product of its two scalars.** -/
theorem closed_box (f : Diagram J .unit .unit) :
    scalar (Θ.prod Ω) (c.box (boxFunctor R H K) d) f = scalar Θ c f * scalar Ω d f := by
  have h := congrArg (fun g => g.lin (1 : R)) (eval_box Θ Ω c d f)
  have h' := congrArg (TensorProduct.lid R R) h
  have e₁ : ∀ r : R, TensorProduct.lid R R ((TensorProduct.lid R R).symm r) = r := (TensorProduct.lid R R).apply_symm_apply
  exact (e₁ _).symm.trans h'

/-- **The closure of a word with labels `X ⊠ Y` is the product of its two closures.** -/
theorem closure_box {L : List I} (f : Diagram J (strands L) (strands L)) :
    scalar (Θ.prod Ω) (c.box (boxFunctor R H K) d) f.closure = scalar Θ c f.closure * scalar Ω d f.closure :=
  closed_box Θ Ω c d _

end Diagrams

end Comod

end DualQuasiBialgebra
