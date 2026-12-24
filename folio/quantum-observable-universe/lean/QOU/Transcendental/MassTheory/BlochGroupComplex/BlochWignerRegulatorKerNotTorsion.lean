import QOU.Transcendental.MassTheory.BlochGroupComplex.ExistsSeparatingAdditive

/-!
# `BlochGroupComplex`, step 11 of 12: `blochWignerRegulator_ker_not_torsion`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T3 blochWignerRegulator_ker_not_torsion
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof
noncomputable section

/-! ## The kernel of the Bloch–Wigner regulator is not torsion -/

/-- `[3]` lies in the kernel of the Bloch–Wigner regulator and has infinite order in
`P(ℂ)`. -/
theorem blochWignerRegulator_ker_not_torsion :
    ∃ v ∈ blochWignerRegulator.ker, ∀ k : ℕ, 0 < k → k • v ≠ 0 := by
  have h30 : (3 : ℂ) ≠ 0 := by norm_num
  have h31 : (3 : ℂ) ≠ 1 := by norm_num
  refine ⟨QuotientAddGroup.mk (gen 3), ?_, ?_⟩
  · rw [AddMonoidHom.mem_ker, blochWignerRegulator_mk_gen h30 h31,
      show (3 : ℂ) = ((3 : ℝ) : ℂ) by norm_num, blochD_ofReal]
  · intro k hk hv
    obtain ⟨ℓ, h2, h3⟩ := exists_separating_additive
    have hval : descend (deltaL_fiveTerm ℓ) (QuotientAddGroup.mk (gen 3)) = -Real.log 2 := by
      rw [descend_mk_gen _ h30 h31, deltaL]
      have n3 : ‖(3 : ℂ)‖ = 3 := by simp
      have n2 : ‖(1 : ℂ) - 3‖ = 2 := by norm_num
      rw [n3, n2, h2, h3]; ring
    have := congrArg (descend (deltaL_fiveTerm ℓ)) hv
    rw [map_nsmul, hval, map_zero, nsmul_eq_mul] at this
    have hl : Real.log 2 ≠ 0 := by positivity
    have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
    exact hl (by simpa [hk'] using this)

end
end QOU.Archimedean.BlochGroupComplex
