import MathlibExt.ChannelClosure
import MathlibExt.DualQuasiBialgebra.ProductFunctor

/-!
# A channel in one factor of a product

`H` and `K` are bialgebras over a commutative ring `R`, each with crossing and turn, and `H ⊗ K` has the product crossing
and turn.

* `Comod.channelScalar`: the scalar of a word on the channel given by `s : 𝟙 ⟶ X` and `p : X ⟶ 𝟙`.
* `Comod.closure_box_channel`: take a word on strands labelled `X_i ⊠ Y_i`, and insert the channel `p ≫ s` of the first
  side and the identity of the second side. The closure is the scalar of the word of the `X_i` on the channel times the
  closure of the word of the `Y_i`.

The proof uses that the cups and caps of the labels `X_i` straighten. Nothing is used of `s` and `p`, not even
`s ≫ p = 𝟙`, and nothing is used of the second side.

Reference: V. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Chapter I.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt MathlibExt.LabelledDiagram

namespace DualQuasiBialgebra.Comod

universe u w

variable {R : Type u} {H K : Type w} [CommRing R] [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]
  {T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)} {U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K)}
  (Θ : Balancing T) (Ω : Balancing U) {I : Type*} {J : Ends I → Ends I → Type*}
  {S : Strands I (Comod (DualQuasiBialgebra.ofBialgebra R H))}
  {S' : Strands I (Comod (DualQuasiBialgebra.ofBialgebra R K))} (c : Colouring J S) (d : Colouring J S')

/-- The scalar of a word on the channel given by `s` and `p`. -/
noncomputable def channelScalar {L : List I} (f : Diagram J (strands L) (strands L))
    (s : 𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R H)) ⟶ obj S (strands L))
    (p : obj S (strands L) ⟶ 𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R H))) : R :=
  (s ≫ Comod.value Θ c f ≫ p).lin (1 : R)

/-- **The closure with a colour channel inserted is the scalar on the channel times the closure of the other side.** -/
theorem closure_box_channel (hc : c.Straight) {L : List I} (f : Diagram J (strands L) (strands L))
    (j : J (strands L) (strands L)) (s : 𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R H)) ⟶ obj S (strands L))
    (p : obj S (strands L) ⟶ 𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R H))) (hj : c.coupon j = p ≫ s)
    (hj' : d.coupon j = 𝟙 _) :
    Comod.scalar (Θ.prod Ω) (c.box (Comod.boxFunctor R H K) d) (f.comp (.coupon j)).closure =
      channelScalar Θ c f s p * Comod.scalar Ω d f.closure := by
  rw [Comod.closure_box]
  congr 1
  · let _ := Comod.braided T
    let _ := Comod.balanced Θ
    exact congrArg (fun g => g.lin (1 : R)) (closure_coupon c hc f j s p hj)
  · let _ := Comod.braided U
    let _ := Comod.balanced Ω
    have h : (f.comp (.coupon j)).eval d = f.eval d := by
      change f.eval d ≫ d.coupon j = f.eval d
      rw [hj', Category.comp_id]
    have h' : (f.comp (.coupon j)).closure.eval d = f.closure.eval d := by
      change _ ≫ (((((f.comp (.coupon j)).eval d) ≫ _) ▷ _) ≫ _) ≫ _ = _ ≫ (((f.eval d ≫ _) ▷ _) ≫ _) ≫ _
      rw [h]
    exact congrArg (fun g => g.lin (1 : R)) h'

end DualQuasiBialgebra.Comod
