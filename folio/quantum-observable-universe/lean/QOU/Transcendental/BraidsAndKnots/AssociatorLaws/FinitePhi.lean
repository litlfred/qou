import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.FiniteClass

/-!
# The restricted associator does not depend on the norm

Bean `qou-tnz5`. The identity map between two complete algebra norms on a finite-dimensional algebra is
a continuous algebra map, so naturality identifies the two values of `Φ`.

Archimedean step: T2 toFinite_Φ

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe u

namespace QOU.KZ.AssociatorLaws

open QOU.KZ.FuchsianFormal

/-- On a finite-dimensional algebra with **any** complete algebra norm, the restricted associator
has the same value as the original one. -/
theorem toFinite_Φ (Ψ : Associator normedClass.{u}) (R : Type u) [i₁ : NormedRing R]
    [i₂ : NormedAlgebra ℂ R] [i₃ : CompleteSpace R] [Module.Finite ℂ R] (A B : R)
    (hA : NonResonant A) (hB : NonResonant B) :
    (toFinite Ψ).ΦN (X := ⟨R⟩) A B hA hB = Ψ.ΦN (X := ⟨R⟩) A B hA hB :=
  Ψ.map_ΦN (X := FiniteAlg.toNormed ⟨R⟩) (Y := ⟨R⟩) (RingHom.id R)
    ⟨@continuous_finite R R (finNormedRing R) (finNormedAlgebra R) _ i₁ i₂ (AlgHom.id ℂ R),
      fun _ => rfl⟩ A B hA hB hA hB

end QOU.KZ.AssociatorLaws
