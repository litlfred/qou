import QOU.Transcendental.Nuclear.DilogTheoryArchimedean.BlochWignerAnharmonic
import QOU.Nuclear.DilogTheory
import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum
import QOU.Transcendental.MassTheory.BlochRigidity.Reflection

/-!
# `DilogTheoryArchimedean`, step 3 of 3: `SuslinDilogTheory.reflection_of_continuous`

Split from `QOU.Transcendental.Nuclear.DilogTheoryArchimedean` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 SuslinDilogTheory.reflection_of_continuous
-/


namespace QOU.QBeta.DilogTheory


open QOU.Archimedean in
/-- **Reflection for every continuous archimedean instance.** Off `{0,1}` it follows from
rigidity: such an instance is `c · D`, and `D` is reflection-odd. -/
theorem SuslinDilogTheory.reflection_of_continuous (T : SuslinDilogTheory ℂ ℝ)
    (hc : ContinuousOn T.D {0, 1}ᶜ) (hconj : ∀ z, T.D ((starRingEnd ℂ) z) = -T.D z)
    {z : ℂ} (hz0 : z ≠ 0) (hz1 : z ≠ 1) : T.D (1 - z) = -T.D z := by
  obtain ⟨c, hcD⟩ := T.eq_mul_blochWigner hc hconj
  have h0 : (1 : ℂ) - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
  have h1 : (1 : ℂ) - z ≠ 1 := fun h => hz0 (by linear_combination -h)
  rw [hcD _ h0 h1, hcD _ hz0 hz1, FiveTermProof.blochD_one_sub]
  ring


end QOU.QBeta.DilogTheory
