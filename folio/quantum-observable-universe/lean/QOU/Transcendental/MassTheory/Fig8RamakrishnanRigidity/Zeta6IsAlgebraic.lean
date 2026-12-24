import QOU.Transcendental.MassTheory.Fig8RamakrishnanRigidity.IsOfFinAddOrderRegulatorEqZero

/-!
# `Fig8RamakrishnanRigidity`, step 2 of 5: `zeta6_isAlgebraic`

Split from `QOU.Transcendental.MassTheory.Fig8RamakrishnanRigidity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8RamakrishnanRigidity.lean`.

Archimedean step: T1 zeta6_isAlgebraic
-/

namespace QOU.Archimedean.Fig8Motive

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator
open QOU.Archimedean.Fig8WeightTwoPrimitive

theorem zeta6_isAlgebraic : IsAlgebraic ℚ zeta6 := by
  refine ⟨Polynomial.X ^ 2 - Polynomial.X + 1, ?_, ?_⟩
  · intro h
    have := congrArg (Polynomial.eval 0) h
    simp at this
  · have h := zeta6_phi6
    simp only [map_add, map_sub, map_pow, Polynomial.aeval_X, map_one]
    simpa [zeta6] using h

end QOU.Archimedean.Fig8Motive
