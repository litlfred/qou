import QOU.MassTheory.LabelledMassTrace
import MathlibExt.DualQuasiBialgebra.ProductChannel

/-!
# QOU.MassTheory.LabelledMassClosure

The labelled mass as a closure (block `def:labelled-mass-trace`). `H` is the symmetry of colour and `K` the symmetry of
the second label. Both are any bialgebras over a commutative ring `R` with crossing and turn.

* `labelledMass_eq_closure`: the labelled mass `colour factor · weak mass` is the closure of the labelled word in the
  product, with the colour channel inserted. The colour factor is the scalar of the word on the channel.
* `labelledMass_closure_eq`: without the channel, the first factor is the closure of the colour word instead.

That `H` is the special linear symmetry of degree three, and that the channel is the colour singlet, are not used.

-- Ref: [turaev1994] V. G. Turaev, Quantum Invariants of Knots and 3-Manifolds (1994), Ch. I.
**Ground ring**: a commutative ring `R`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt MathlibExt.LabelledDiagram DualQuasiBialgebra

namespace QOU.MassTheory.LabelledMassClosure

open LabelledMassTrace

universe u w

variable {R : Type u} {H K : Type w} [CommRing R] [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]
  {T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)} {U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K)}
  (Θ : Balancing T) (Ω : Balancing U) {I : Type*} {J : Ends I → Ends I → Type*}
  {S : Strands I (Comod (DualQuasiBialgebra.ofBialgebra R H))}
  {S' : Strands I (Comod (DualQuasiBialgebra.ofBialgebra R K))} (c : Colouring J S) (d : Colouring J S')

/-- **The labelled mass is a closure in the product**: the closure of the labelled word with the colour channel
inserted. The colour factor is the scalar on the channel, and the weak mass is the closure with the second labels. -/
theorem labelledMass_eq_closure (hc : c.Straight) {L : List I} (f : Diagram J (strands L) (strands L))
    (j : J (strands L) (strands L)) (s : 𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R H)) ⟶ obj S (strands L))
    (p : obj S (strands L) ⟶ 𝟙_ (Comod (DualQuasiBialgebra.ofBialgebra R H))) (hj : c.coupon j = p ≫ s)
    (hj' : d.coupon j = 𝟙 _) :
    labelledMass (Comod.channelScalar Θ c f s p) (Comod.scalar Ω d f.closure) =
      Comod.scalar (Θ.prod Ω) (c.box (Comod.boxFunctor R H K) d) (f.comp (.coupon j)).closure :=
  (Comod.closure_box_channel Θ Ω c d hc f j s p hj hj').symm

/-- Without a channel, the first factor is the closure of the colour word. -/
theorem labelledMass_closure_eq {L : List I} (f : Diagram J (strands L) (strands L)) :
    Comod.scalar (Θ.prod Ω) (c.box (Comod.boxFunctor R H K) d) f.closure =
      labelledMass (Comod.scalar Θ c f.closure) (Comod.scalar Ω d f.closure) :=
  Comod.closure_box Θ Ω c d f

end QOU.MassTheory.LabelledMassClosure
