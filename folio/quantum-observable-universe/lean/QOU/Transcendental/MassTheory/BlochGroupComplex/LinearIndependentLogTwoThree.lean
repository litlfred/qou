import QOU.Transcendental.MassTheory.BlochGroupComplex.IntRelLogTwoThree

/-!
# `BlochGroupComplex`, step 9 of 12: `linearIndependent_log_two_three`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T1 linearIndependent_log_two_three
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof
noncomputable section

/-- `log 2` and `log 3` are linearly independent over `ℚ`. -/
theorem linearIndependent_log_two_three :
    LinearIndependent ℚ ![Real.log 2, Real.log 3] := by
  rw [LinearIndependent.pair_iff]
  intro s t hst
  have hst' : ((s.num * t.den : ℤ) : ℝ) * Real.log 2 + ((t.num * s.den : ℤ) : ℝ) * Real.log 3
      = 0 := by
    have hs : (s : ℝ) = s.num / s.den := by exact_mod_cast (Rat.num_div_den s).symm
    have ht : (t : ℝ) = t.num / t.den := by exact_mod_cast (Rat.num_div_den t).symm
    have hsd : (s.den : ℝ) ≠ 0 := by exact_mod_cast s.den_nz
    have htd : (t.den : ℝ) ≠ 0 := by exact_mod_cast t.den_nz
    rw [Rat.smul_def, Rat.smul_def] at hst
    rw [hs, ht] at hst
    push_cast
    field_simp at hst
    linear_combination hst
  obtain ⟨h1, h2⟩ := int_rel_log_two_three hst'
  have hs : s.num = 0 := by
    rcases mul_eq_zero.1 h1 with h | h
    · exact h
    · exact absurd h (by exact_mod_cast t.den_nz)
  have ht : t.num = 0 := by
    rcases mul_eq_zero.1 h2 with h | h
    · exact h
    · exact absurd h (by exact_mod_cast s.den_nz)
  exact ⟨Rat.num_eq_zero.1 hs, Rat.num_eq_zero.1 ht⟩

end
end QOU.Archimedean.BlochGroupComplex
