import QOU.Nuclear.DilogTheory
import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum
import QOU.Transcendental.MassTheory.BlochRigidity.Reflection

/-!
# The Rogers instance of `RogersDilogTheory` (archimedean half of `DilogTheory`, split per §7c)

The analysis is exactly Euler reflection (`rogersL_reflection`) and Abel's relation
(`rogersL_fiveTerm`). Everything downstream is `RogersDilogTheory.numerators`.

Part B: the Bloch–Wigner function `blochD` of PR #7946 is a `SuslinDilogTheory ℂ ℝ`, and by
#7946's rigidity theorem every continuous, conjugation-odd instance over `ℂ` is a real multiple
of it. So the class has a one-dimensional space of "archimedean" instances.

Archimedean step: T1 `SuslinDilogTheory.reflection_of_continuous` (T1: analyticity in a continuous variable; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.

Archimedean step: T3 `SuslinDilogTheory.eq_mul_blochWigner`. The remaining 2 statement(s) of this file are one per module in the `DilogTheoryArchimedean/` chain; import `QOU.Transcendental.Nuclear.DilogTheoryArchimedean.SuslinDilogTheoryReflectionOfContinuous` for all of them.

-/

namespace QOU.QBeta.DilogTheory

open FiveTwoRogersReflection FiveTwoAbelFiveTerm in
/-- **The real instance.** Rogers' `L` on `(0,1)`. The analysis is exactly
`rogersL_reflection` (Euler reflection) and `rogersL_fiveTerm` (Abel). -/
noncomputable def rogers : RogersDilogTheory ℝ where
  L := rogersL
  L1 := Real.pi ^ 2 / 6
  reflection _ h0 h1 := rogersL_reflection h0 h1
  abel _ _ hx0 hx1 hy0 hy1 := rogersL_fiveTerm hx0 hx1 hy0 hy1

/-- `FiveTwoAbelFiveTerm.numerators_of_root` is the `rogers` instance of
`RogersDilogTheory.numerators`. -/
example {x : ℝ} (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0) (hlo : 1 / 2 < x) (hhi : x < 1) :=
  rogers.numerators hx hlo hhi

open QOU.Archimedean in
/-- **The Bloch–Wigner instance.** The analysis is `blochD_inv` and the five-term relation
`blochWignerFiveTerm_blochD` (PR #7946). -/
noncomputable def blochWigner : SuslinDilogTheory ℂ ℝ :=
  SuslinDilogTheory.ofField FiveTermProof.blochD
    (fun z _ => by rw [one_div]; exact FiveTermProof.blochD_inv)
    blochWignerFiveTerm_blochD.five_term

open QOU.Archimedean in
/-- **Rigidity of the archimedean instances.** A `SuslinDilogTheory ℂ ℝ` that is continuous
off `{0,1}` and odd under conjugation is a real multiple of Bloch–Wigner. This is PR #7946's
`BlochSuslinRigidity` instance, read as a statement about the class. -/
theorem SuslinDilogTheory.eq_mul_blochWigner (T : SuslinDilogTheory ℂ ℝ)
    (hc : ContinuousOn T.D {0, 1}ᶜ) (hconj : ∀ z, T.D ((starRingEnd ℂ) z) = -T.D z) :
    ∃ c : ℝ, ∀ z : ℂ, z ≠ 0 → z ≠ 1 → T.D z = c * FiveTermProof.blochD z :=
  BlochSuslinRigidity.uniqueness (D := FiveTermProof.blochD) T.D hc
    ⟨fun z h0 _ => by rw [← one_div]; exact T.inv_odd z h0, hconj⟩ T.five


end QOU.QBeta.DilogTheory
