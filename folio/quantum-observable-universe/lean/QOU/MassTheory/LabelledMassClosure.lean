import QOU.MassTheory.LabelledMassTrace
import MathlibExt.ChannelClosure
import MathlibExt.DualQuasiBialgebra.ProductFunctor

/-!
# QOU.MassTheory.LabelledMassClosure

The labelled mass as a closure (block `def:labelled-mass-trace`). `H` is the symmetry of colour and `K` the symmetry of
the second label. Both are any bialgebras over a commutative ring `R` with crossing and turn, and `H ⊗ K` has the product
crossing and turn.

* `closure_box_channel`: take a word on strands labelled `X_i ⊠ Y_i`, and insert the channel `p ≫ s` of the colour side
  and the identity of the other side. The closure is the scalar of the colour word on the channel times the closure of
  the word with the labels `Y_i`.
* `labelledMass_eq_closure`: so the labelled mass `colour factor · weak mass` is a closure in the product.
* `closure_box_full`: without the channel, the first factor is the closure of the colour word instead.

The proof uses that the cups and caps of the colour labels straighten. Nothing is used of `s` and `p`, not even
`s ≫ p = 𝟙`, and nothing is used of the second side. That `H` is the special linear symmetry of degree three, and that the
channel is the colour singlet, are not used.

-- Ref: [turaev1994] V. G. Turaev, Quantum Invariants of Knots and 3-Manifolds (1994), Ch. I.
**Ground ring**: a commutative ring `R`.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt MathlibExt.LabelledDiagram DualQuasiBialgebra

namespace QOU.MassTheory.LabelledMassClosure

open LabelledMassTrace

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

/-- **The labelled mass is a closure in the product**: the closure of the labelled word with the colour channel
inserted. The colour factor is the scalar on the channel, and the weak mass is the closure with the second labels. -/
theorem labelledMass_eq_closure (hc : c.Straight) {L : List I} (f : Diagram J (strands L) (strands L))
    (j : J (strands L) (strands L)) (s : 𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R H)) ⟶ obj S (strands L))
    (p : obj S (strands L) ⟶ 𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R H))) (hj : c.coupon j = p ≫ s)
    (hj' : d.coupon j = 𝟙 _) :
    labelledMass (channelScalar Θ c f s p) (Comod.scalar Ω d f.closure) =
      Comod.scalar (Θ.prod Ω) (c.box (Comod.boxFunctor R H K) d) (f.comp (.coupon j)).closure :=
  (closure_box_channel Θ Ω c d hc f j s p hj hj').symm

/-- Without a channel, the first factor is the closure of the colour word. -/
theorem closure_box_full {L : List I} (f : Diagram J (strands L) (strands L)) :
    Comod.scalar (Θ.prod Ω) (c.box (Comod.boxFunctor R H K) d) f.closure =
      labelledMass (Comod.scalar Θ c f.closure) (Comod.scalar Ω d f.closure) :=
  Comod.closure_box Θ Ω c d f

end QOU.MassTheory.LabelledMassClosure
