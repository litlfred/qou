import QOU.Transcendental.MassTheory.BlochGroupComplex.DeltaLFiveTerm

/-!
# `BlochGroupComplex`, step 8 of 12: `int_rel_log_two_three`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T1 int_rel_log_two_three
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof
noncomputable section

/-! ## `log 2` and `log 3` are linearly independent over `ℚ` -/

/-! `2^a 3^b = 2^c 3^d` in `ℕ` forces `a = c` and `b = d`: `two_three_pow_inj` of
`QOU.Core.BlochWignerArgumentAlgebra`, kept here by `export`. -/
export QOU.Core.BlochWignerArgumentAlgebra (two_three_pow_inj)

/-- An integer relation `m log 2 + n log 3 = 0` is trivial. -/
theorem int_rel_log_two_three {m n : ℤ}
    (h : (m : ℝ) * Real.log 2 + n * Real.log 3 = 0) : m = 0 ∧ n = 0 := by
  -- move negative coefficients across and exponentiate
  have key : ((2 : ℝ) ^ m.toNat * 3 ^ n.toNat) = 2 ^ (-m).toNat * 3 ^ (-n).toNat := by
    have hlog : Real.log ((2 : ℝ) ^ m.toNat * 3 ^ n.toNat) =
        Real.log ((2 : ℝ) ^ (-m).toNat * 3 ^ (-n).toNat) := by
      rw [Real.log_mul (by positivity) (by positivity),
        Real.log_mul (by positivity) (by positivity),
        Real.log_pow, Real.log_pow, Real.log_pow, Real.log_pow]
      have hm : ((m.toNat : ℤ) : ℝ) - (((-m).toNat : ℤ) : ℝ) = m := by
        rw [← Int.cast_sub, Int.toNat_sub_toNat_neg]
      have hn : ((n.toNat : ℤ) : ℝ) - (((-n).toNat : ℤ) : ℝ) = n := by
        rw [← Int.cast_sub, Int.toNat_sub_toNat_neg]
      push_cast at hm hn
      linear_combination h + Real.log 2 * hm + Real.log 3 * hn
    exact Real.log_injOn_pos (Set.mem_Ioi.2 (by positivity)) (Set.mem_Ioi.2 (by positivity)) hlog
  have keyN : 2 ^ m.toNat * 3 ^ n.toNat = 2 ^ (-m).toNat * 3 ^ (-n).toNat := by
    exact_mod_cast key
  obtain ⟨ha, hb⟩ := two_three_pow_inj keyN
  constructor <;> omega

end
end QOU.Archimedean.BlochGroupComplex
