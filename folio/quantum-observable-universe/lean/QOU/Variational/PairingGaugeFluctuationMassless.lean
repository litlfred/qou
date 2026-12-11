import TwistedFrobeniusHopf.PairingGaugeFluctuation

/-!
# `prop:pairing-gauge-fluctuation-massless`, all three identities in one statement

`TwistedFrobeniusHopf.PairingGaugeFluctuation` proves the content of the
proposition in pieces: `coevaluation_contractionAction_massless` gives the first
two identities (`S(δ_f λ) = 0` and `δS/δT (δ_f λ) = 0`),
`contractionAction_isInvariantAlong` the third (`S(T + δ_f λ) = S(T)`),
`QuadraticAction.isInvariantAlong_iff` and `QuadraticAction.invariantSubmodule`
the general criterion, and `braided_contractionAction_massless` the braided
(Frobenius-handedness) case.  This file states each case with the three
displayed identities together, so that the block's `lean.ref` names one
declaration whose type is the whole display.

Generic `{R : Type*} [CommRing R]`; no hypothesis on `2`.
-/

namespace QOU.Variational

open CategoryTheory MonoidalCategory QOU.FrobeniusHopfData

universe v u

variable {R : Type*} [CommRing R]
variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C] [Linear R C]
variable (d : FrobeniusPairingData C)

/-- **`prop:pairing-gauge-fluctuation-massless`, rigid case.**  For the coevaluation
`η` of an exact pairing `A^∨ ⊣ A`, every scalar reading `ε`, every
`f ∈ End(A^∨)`, every background pairing `λ` and every field `T`, the pure-gauge
fluctuation `δ_f λ = (f ▷ A − A^∨ ◁ f^∨) ≫ λ` satisfies
`S(δ_f λ) = 0`, `δS/δT (δ_f λ) = 0` and `S(T + δ_f λ) = S(T)`. -/
theorem pairing_gauge_fluctuation_massless [ExactPairing d.dual d.obj]
    (ε : (𝟙_ C ⟶ 𝟙_ C) →ₗ[R] R) (f : d.dual ⟶ d.dual) (lam T : fieldSpace d) :
    (contractionAction (R := R) d (η_ d.dual d.obj) ε).value (mateGenerator d f ≫ lam) = 0 ∧
    (contractionAction (R := R) d (η_ d.dual d.obj) ε).variation T
        (mateGenerator d f ≫ lam) = 0 ∧
    (contractionAction (R := R) d (η_ d.dual d.obj) ε).value (T + mateGenerator d f ≫ lam) =
        (contractionAction (R := R) d (η_ d.dual d.obj) ε).value T :=
  ⟨(coevaluation_contractionAction_massless d ε f lam).1,
    (coevaluation_contractionAction_massless d ε f lam).2 T,
    contractionAction_isInvariantAlong d _ ε _ (coevaluation_comp_mateGenerator d f) lam T⟩

/-- **`prop:pairing-gauge-fluctuation-massless`, braided (Frobenius-handedness) case.**
For the co-pairing `β ∘ η̃` of an exact pairing `A ⊣ A^∨` in a braided category,
the fluctuation `(f ▷ A − A^∨ ◁ ᘁf) ≫ λ` built from the left mate satisfies the
same three identities. -/
theorem pairing_gauge_fluctuation_massless_braided [BraidedCategory C]
    [ExactPairing d.obj d.dual]
    (ε : (𝟙_ C ⟶ 𝟙_ C) →ₗ[R] R) (f : d.dual ⟶ d.dual) (lam T : fieldSpace d) :
    (contractionAction (R := R) d (braidedCoevaluation d) ε).value
        (leftMateGenerator d f ≫ lam) = 0 ∧
    (contractionAction (R := R) d (braidedCoevaluation d) ε).variation T
        (leftMateGenerator d f ≫ lam) = 0 ∧
    (contractionAction (R := R) d (braidedCoevaluation d) ε).value
        (T + leftMateGenerator d f ≫ lam) =
      (contractionAction (R := R) d (braidedCoevaluation d) ε).value T :=
  ⟨(braided_contractionAction_massless d ε f lam).1,
    (braided_contractionAction_massless d ε f lam).2 T,
    contractionAction_isInvariantAlong d _ ε _
      (braidedCoevaluation_comp_leftMateGenerator d f) lam T⟩

end QOU.Variational
