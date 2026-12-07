import QOU.Transcendental.MassTheory.Fig8RamakrishnanRigidity.Zeta6IsAlgebraic

/-!
# `Fig8RamakrishnanRigidity`, step 3 of 5: `fig8Class_mem_algBloch`

Split from `QOU.Transcendental.MassTheory.Fig8RamakrishnanRigidity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8RamakrishnanRigidity.lean`.

Archimedean step: T1 fig8Class_mem_algBloch
-/

namespace QOU.Archimedean.Fig8Motive

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator
open QOU.Archimedean.Fig8WeightTwoPrimitive

/-- The 4₁ class lies in the algebraic Bloch group. -/
theorem fig8Class_mem_algBloch : fig8Class zeta6 ∈ algBloch := by
  refine ⟨fig8Class_mem_blochGroup ?_, ?_⟩
  · simpa [zeta6] using zeta6_phi6
  · unfold fig8Class
    have hg : (QuotientAddGroup.mk (gen zeta6) : PreBloch ℂ) ∈ algGens :=
      ⟨zeta6, zeta6_isAlgebraic, rfl⟩
    exact AddSubgroup.nsmul_mem _ (AddSubgroup.subset_closure hg) 2

end QOU.Archimedean.Fig8Motive
