import QOU.Transcendental.Nuclear.DilogTheoryArchimedean
import QOU.Nuclear.DilogTheory
import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum
import QOU.Transcendental.MassTheory.BlochRigidity.Reflection

/-!
# `DilogTheoryArchimedean`, step 2 of 3: `blochWigner_anharmonic`

Split from `QOU.Transcendental.Nuclear.DilogTheoryArchimedean` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 blochWigner_anharmonic
-/


namespace QOU.QBeta.DilogTheory


open QOU.Archimedean in
/-- **The anharmonic orbit of Bloch–Wigner, unconditionally.** Reflection oddness is
`FiveTermProof.blochD_one_sub`; the rest is the algebra of `SuslinDilogTheory.anharmonic`. -/
theorem blochWigner_anharmonic {z : ℂ} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    blochWigner.D (1 / (1 - z)) = blochWigner.D z ∧
      blochWigner.D ((z - 1) / z) = blochWigner.D z ∧
      blochWigner.D (z / (z - 1)) = -blochWigner.D z :=
  blochWigner.anharmonic (fun w => FiveTermProof.blochD_one_sub w) hz0 hz1


end QOU.QBeta.DilogTheory
