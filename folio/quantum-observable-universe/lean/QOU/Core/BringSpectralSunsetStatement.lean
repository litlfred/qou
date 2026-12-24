import QOU.Core.BringSpectralSunset

/-!
# The typed spectral sunset: the statement, with its hypothesis named

The selection rule `(S)` of `prop:bring-spectral-sunset-selection` is a hypothesis here: in a
type-adapted eigenbasis, `C_{abc} = 0` unless `N(ρ_a, ρ_b, ρ_c) ≠ 0` and an even number of the
three modes are reflection-odd. In Lean `(S)` is the field `TypedCut.selection`; it is derived
from isometry invariance of the integral and Schur's lemma in `QOU/Core/BringSunsetSchur.lean`
(`bring_selection`), and for the integral itself in
`QOU/Transcendental/BringsSurface/BringSunsetIntegral.lean`, which holds the block's `lean.ref`. Under `(S)`, the sunset on every
finite cut is the sum over allowed typed triples, the forbidden part and every forbidden
partial sunset vanish, and the counts are those of `BringTripleSelection.lean`. Weights and triple products live in any commutative ring.
-/

namespace QOU.Transcendental.Brings.SpectralSunset

open QOU.Brings.TripleSelection

/-- **`prop:bring-spectral-sunset-selection`.** -/
theorem spectral_sunset_statement {Λ K : Type*} [CommRing K] [DecidableEq Λ] :
    (∀ D : TypedCut Λ K,
      D.sunset = ∑ a ∈ D.cut, ∑ b ∈ D.cut, ∑ c ∈ D.cut,
          (if D.allowed a b c then D.term a b c else 0)
      ∧ D.sunset = ∑ ta : Fin 7 × Bool, ∑ tb : Fin 7 × Bool, ∑ tc : Fin 7 × Bool,
          D.partial ta.1 tb.1 tc.1 ta.2 tb.2 tc.2
      ∧ ∀ (ta tb tc : Fin 7) (pa pb pc : Bool), allowedParity ta tb tc pa pb pc = false →
          D.partial ta tb tc pa pb pc = 0)
    ∧ ((triples.flatMap fun t => [false, true].flatMap fun pa => [false, true].flatMap fun pb =>
        [false, true].map fun pc => allowedParity t.1 t.2.1 t.2.2 pa pb pc).filter id).length = 572
    ∧ ((triples.filter (fun t => tripleMult t.1 t.2.1 t.2.2 = 0)).length = 200
        ∧ triples.length = 343)
    ∧ (∀ a b c : Fin 7, 0 ≤ tripleMult a b c ∧ tripleMult a b c ≤ 2)
    ∧ tripleMult 3 3 3 = 0 :=
  ⟨fun D => ⟨sunset_eq_allowed D, sunset_by_type D, partial_forbidden D⟩,
    allowed_parity_count, forbidden_count, tripleMult_nonneg_le_two, holomorphic_cubic_forbidden⟩

end QOU.Transcendental.Brings.SpectralSunset
