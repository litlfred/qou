import MathlibExt.DualQuasiBialgebra.ProductFunctor
import MathlibExt.TrivialLabels

/-!
# The trace on a word of comodules, and the closure of a finite family

* `Comod.trace`: the closure with a morphism `g` of the word `X₁ ⊗ … ⊗ Xₙ` inserted, as a scalar.
* `Comod.trace_sum`: it is linear in `g`.
* `Comod.trace_box`, `Comod.trace_box_sum`: on a word of `X_i ⊠ Y_i` the trace of `p ⊠ q` is the product of the two traces,
  and the trace of `∑ r_i (p_i ⊠ q_i)` is `∑ r_i tr(p_i) tr(q_i)`.
* `Crossed.scalar_total`: **the scalar of a closed diagram labelled by a finite family is the product of the scalars of
  the factors.** The empty family is the case of trivial labels, where the scalar is one.

No hypothesis on the commutative ring `R` is needed, and it is not used that the cups and caps straighten.

Reference: V. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Chapter I.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory
open scoped Prod
open MathlibExt MathlibExt.LabelledDiagram

namespace MathlibExt.LabelledDiagram

/-- One coupon, from `A` to `B`. -/
inductive OneCoupon {I : Type*} (A B : Ends I) : Ends I → Ends I → Type
  | mk : OneCoupon A B A B

universe v u

/-- The colouring with the cups and caps of `c` and one coupon `g`. -/
def Colouring.single {I : Type*} {J : Ends I → Ends I → Type*} {C : Type u} [Category.{v} C] [MonoidalCategory C]
    {S : Strands I C} (c : Colouring J S) {A B : Ends I} (g : obj S A ⟶ obj S B) : Colouring (OneCoupon A B) S where
  cup := c.cup
  cap := c.cap
  coupon | .mk => g

theorem eval_cups_single {I : Type*} {J : Ends I → Ends I → Type*} {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [BraidedCategory C] [BalancedCategory C] {S : Strands I C} (c : Colouring J S) {A B : Ends I}
    (g : obj S A ⟶ obj S B) : ∀ L : List I, (Diagram.cups L : Diagram (OneCoupon A B) _ _).eval (c.single g) =
      (Diagram.cups L : Diagram J _ _).eval c
  | [] => rfl
  | i :: L => by
    change (c.cup i ≫ S.V i ◁ ((λ_ (S.V' i)).inv ≫ ((Diagram.cups L : Diagram (OneCoupon A B) _ _).eval (c.single g) ▷ S.V' i ≫
      (α_ (obj S (strands L)) (obj S (costrands L)) (S.V' i)).hom))) ≫ (α_ _ _ _).inv = _
    rw [eval_cups_single c g L]
    rfl

theorem eval_caps_single {I : Type*} {J : Ends I → Ends I → Type*} {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [BraidedCategory C] [BalancedCategory C] {S : Strands I C} (c : Colouring J S) {A B : Ends I}
    (g : obj S A ⟶ obj S B) : ∀ L : List I, (Diagram.caps L : Diagram (OneCoupon A B) _ _).eval (c.single g) =
      (Diagram.caps L : Diagram J _ _).eval c
  | [] => rfl
  | i :: L => by
    change ((α_ _ _ _).hom ≫ obj S (costrands L) ◁ (((α_ (S.V' i) (S.V i) (obj S (strands L))).inv ≫
      c.cap i ▷ obj S (strands L)) ≫ (λ_ _).hom)) ≫ (Diagram.caps L : Diagram (OneCoupon A B) _ _).eval (c.single g) = _
    rw [eval_caps_single c g L]
    rfl

theorem single_box {I : Type*} {J : Ends I → Ends I → Type*} {C D E : Type*} [Category C] [MonoidalCategory C]
    [Category D] [MonoidalCategory D] [Category E] [MonoidalCategory E] (F : C × D ⥤ E) [F.Monoidal] {S : Strands I C}
    {S' : Strands I D} (c : Colouring J S) (d : Colouring J S') {A B : Ends I} (p : obj S A ⟶ obj S B)
    (q : obj S' A ⟶ obj S' B) : (c.box F d).single ((objBox F S S' A).hom ≫ F.map (p ×ₘ q) ≫ (objBox F S S' B).inv) =
      (c.single p).box F (d.single q) := by
  unfold Colouring.single Colouring.box
  congr 1
  funext X Y j
  cases j
  rfl

end MathlibExt.LabelledDiagram

namespace DualQuasiBialgebra

universe u w

variable {R : Type u} [CommRing R] {I : Type*} {J : Ends I → Ends I → Type*}

namespace Comod

variable {H K : Type w} [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]
  {T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)} {U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K)}
  (Θ : Balancing T) (Ω : Balancing U) {S : Strands I (Comod (DualQuasiBialgebra.ofBialgebra R H))}
  {S' : Strands I (Comod (DualQuasiBialgebra.ofBialgebra R K))} (c : Colouring J S) (d : Colouring J S')

/-- The closure of a word of comodules with the morphism `g` inserted. -/
noncomputable def trace {L : List I} (g : obj S (strands L) ⟶ obj S (strands L)) : R :=
  scalar Θ (c.single g) (Diagram.coupon (.mk : OneCoupon (strands L) (strands L) _ _)).closure

/-- The trace is a linear form on the linear maps of the word. -/
theorem trace_linear {L : List I} : ∃ φ : ((obj S (strands L)).carrier →ₗ[R] (obj S (strands L)).carrier) →ₗ[R] R,
    ∀ g : obj S (strands L) ⟶ obj S (strands L), trace Θ c g = φ g.lin := by
  let _ := braided T
  let _ := balanced Θ
  let X := obj S (strands L)
  let D := obj S (costrands L)
  let t : X.carrier ⊗[R] D.carrier := ((Diagram.cups L : Diagram J _ _).eval c).lin (1 : R)
  let a : X.carrier ⊗[R] D.carrier →ₗ[R] R := ((β_ X D).hom ≫ (Diagram.caps L : Diagram J _ _).eval c).lin
  let w : X.carrier →ₗ[R] X.carrier := (BalancedCategory.twist X).lin
  refine ⟨{ toFun := fun k => a (LinearMap.rTensor D.carrier (w ∘ₗ k) t), map_add' := fun k k' => ?_,
            map_smul' := fun r k => ?_ }, fun g => ?_⟩
  · rw [LinearMap.comp_add, LinearMap.rTensor_add, LinearMap.add_apply, map_add]
  · rw [LinearMap.comp_smul, LinearMap.rTensor_smul, LinearMap.smul_apply, map_smul, RingHom.id_apply]
  · have h₁ : (Diagram.cups L : Diagram (OneCoupon (strands L) (strands L)) _ _).eval (c.single g) =
        (Diagram.cups L : Diagram J _ _).eval c := eval_cups_single c g L
    have h₂ : (Diagram.caps L : Diagram (OneCoupon (strands L) (strands L)) _ _).eval (c.single g) =
        (Diagram.caps L : Diagram J _ _).eval c := eval_caps_single c g L
    change (((Diagram.cups L : Diagram (OneCoupon (strands L) (strands L)) _ _).eval (c.single g) ≫
      (((g ≫ BalancedCategory.twist X) ▷ D) ≫ (β_ X D).hom) ≫
        (Diagram.caps L : Diagram (OneCoupon (strands L) (strands L)) _ _).eval (c.single g)).lin (1 : R)) = _
    rw [h₁, h₂]
    rfl

/-- **The trace is linear in the inserted morphism.** -/
theorem trace_sum {L : List I} {ι : Type*} (s : Finset ι) (r : ι → R) (g : obj S (strands L) ⟶ obj S (strands L))
    (g' : ι → (obj S (strands L) ⟶ obj S (strands L))) (h : g.lin = ∑ i ∈ s, r i • (g' i).lin) :
    trace Θ c g = ∑ i ∈ s, r i * trace Θ c (g' i) := by
  obtain ⟨φ, hφ⟩ := trace_linear Θ c (L := L)
  rw [hφ, h, map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [map_smul, hφ, smul_eq_mul]

/-- The morphism `p ⊠ q` of a word of `X_i ⊠ Y_i`. -/
noncomputable def boxWord {L : List I} (p : obj S (strands L) ⟶ obj S (strands L))
    (q : obj S' (strands L) ⟶ obj S' (strands L)) :
    obj (S.box (boxFunctor R H K) S') (strands L) ⟶ obj (S.box (boxFunctor R H K) S') (strands L) :=
  (objBox (boxFunctor R H K) S S' (strands L)).hom ≫ boxMap p q ≫ (objBox (boxFunctor R H K) S S' (strands L)).inv

/-- **The trace of `p ⊠ q` is the product of the two traces.** -/
theorem trace_box {L : List I} (p : obj S (strands L) ⟶ obj S (strands L))
    (q : obj S' (strands L) ⟶ obj S' (strands L)) :
    trace (Θ.prod Ω) (c.box (boxFunctor R H K) d) (boxWord p q) = trace Θ c p * trace Ω d q :=
  (congrArg (fun e => scalar (Θ.prod Ω) e _) (single_box (boxFunctor R H K) c d p q)).trans
    (closed_box Θ Ω (c.single p) (d.single q) _)

/-- **The trace of a sum of `p_i ⊠ q_i` is the sum of the products of traces.** -/
theorem trace_box_sum {L : List I} {ι : Type*} (s : Finset ι) (r : ι → R) (p : ι → (obj S (strands L) ⟶ obj S (strands L)))
    (q : ι → (obj S' (strands L) ⟶ obj S' (strands L)))
    (g : obj (S.box (boxFunctor R H K) S') (strands L) ⟶ obj (S.box (boxFunctor R H K) S') (strands L))
    (h : g.lin = ∑ i ∈ s, r i • (boxWord (p i) (q i)).lin) :
    trace (Θ.prod Ω) (c.box (boxFunctor R H K) d) g = ∑ i ∈ s, r i * (trace Θ c (p i) * trace Ω d (q i)) := by
  rw [trace_sum _ _ s r g _ h]
  exact Finset.sum_congr rfl fun i _ => by rw [trace_box]

/-- The scalar of a closed diagram with trivial labels is one. -/
theorem scalar_trivial (f : Diagram J .unit .unit) :
    scalar Θ (trivialColouring J (Comod (DualQuasiBialgebra.ofBialgebra R H))) f = 1 := by
  let _ := braided T
  let _ := balanced Θ
  exact congrArg (fun g : 𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R H)) ⟶ 𝟙_ _ => g.lin (1 : R)) (closed_trivial f)

end Comod

/-! ### Finite families -/

namespace Crossed

variable {R : Type u} [CommRing R] {I : Type*} {J : Ends I → Ends I → Type*}

variable (J) in
/-- A colouring by comodules of each factor of a family. -/
def Colourings : List (Crossed R) → Type _
  | [] => PUnit
  | A :: L => (Σ S : Strands I A.Mod, Colouring J S) × Colourings L

/-- The labels of the product of a family. -/
noncomputable def totalStrands : (L : List (Crossed R)) → Colourings J L → Strands I (total L).Mod
  | [], _ => trivialStrands I (unit R).Mod
  | A :: L, c => c.1.1.box (Comod.boxFunctor R A.carrier (total L).carrier) (totalStrands L c.2)

/-- The colouring by the product of a family. -/
noncomputable def totalColouring : (L : List (Crossed R)) → (c : Colourings J L) → Colouring J (totalStrands L c)
  | [], _ => trivialColouring J (unit R).Mod
  | A :: L, c => c.1.2.box (Comod.boxFunctor R A.carrier (total L).carrier) (totalColouring L c.2)

/-- The product of the scalars of the factors. -/
noncomputable def prodScalar (f : Diagram J .unit .unit) : (L : List (Crossed R)) → Colourings J L → R
  | [], _ => 1
  | A :: L, c => Comod.scalar A.turn c.1.2 f * prodScalar f L c.2

/-- **The scalar of a closed diagram labelled by a finite family is the product of the scalars of the factors.** -/
theorem scalar_total (f : Diagram J .unit .unit) : (L : List (Crossed R)) → (c : Colourings J L) →
    Comod.scalar (total L).turn (totalColouring L c) f = prodScalar f L c
  | [], _ => Comod.scalar_trivial (unit R).turn f
  | A :: L, c => (Comod.closed_box A.turn (total L).turn c.1.2 (totalColouring L c.2) f).trans
      (congrArg (_ * ·) (scalar_total f L c.2))

end Crossed

end DualQuasiBialgebra
