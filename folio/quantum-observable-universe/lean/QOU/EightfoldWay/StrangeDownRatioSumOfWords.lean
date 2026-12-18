import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Ring

/-!
# A quark as the subword sum of its word does not give `μ_s/μ_d = 2[3][4] − 1`

Preregistered in `computations/eightfold_way/PREREGISTRATION_strange_down_sum_of_words.md`
before evaluation. A particle with word `w = g₁⋯g_L` is assigned the subword sum `∏ᵢ (1 + gᵢ)`
with unit coefficients, the photon's pattern with every field set to `1`; its mass is the trace
mass of `def:mass-identity`, extended linearly. Generation `k` has word part `σ₁^{2k}` on two
strands (corpus quark reading, descending from `T(2,2k)`); `d` is generation 1, `s` generation 2.

On two strands the trace mass of `σ₁ᵏ` is `3 + (−1)ᵏ` at `q = 1`
(`StrangeDownRatioFromGenerationWords.ringNum_eval_one`; the closure has two components for even
`k` and one for odd `k`). The subword sum of `σ₁ᴸ` is `(1 + σ₁)ᴸ`; tracking its even and odd parts, its
mass at `q = 1` is `3·2ᴸ + [L = 0]`
(`subwordMassAtOne_eq`). That is `4` or `3·2ᴸ`, and the prime `23` divides none of these.
So no two such sums stand in ratio `23` (`subwordMass_ratio_ne_target`). In particular
`m_s/m_d = 48/12 = 4` at `q = 1` (`strange_down_subword_ratio`).

Scope (a): rule R1 does not derive `μ_s/μ_d = 2[3][4] − 1`. Only the value at `q = 1` is used;
no measured number enters.
-/

namespace QOU.EightfoldWay.StrangeDownRatioSumOfWords

/-- Coefficient sums of `(1 + σ₁)ᴸ` on even and on odd powers of `σ₁`: multiplying by `1 + σ₁`
sends `(E, O)` to `(E + O, O + E)`. -/
def parity : ℕ → ℤ × ℤ
  | 0 => (1, 0)
  | L + 1 => ((parity L).1 + (parity L).2, (parity L).2 + (parity L).1)

/-- Mass at `q = 1` of the subword sum `(1 + σ₁)ᴸ` on two strands: an even power of `σ₁`
contributes `4`, an odd power `2`. -/
def subwordMassAtOne (L : ℕ) : ℤ := 4 * (parity L).1 + 2 * (parity L).2

theorem parity_succ (L : ℕ) : parity (L + 1) = (2 ^ L, 2 ^ L) := by
  induction L with
  | zero => simp [parity]
  | succ n ih =>
      rw [parity, ih]; simp only [Prod.mk.injEq]; constructor <;> ring

theorem subwordMassAtOne_eq (L : ℕ) :
    subwordMassAtOne L = 3 * 2 ^ L + (if L = 0 then 1 else 0) := by
  cases L with
  | zero => simp [subwordMassAtOne, parity]
  | succ n => simp only [subwordMassAtOne, parity_succ, if_neg (Nat.succ_ne_zero n)]; ring

/-- `23` divides no subword mass at `q = 1`. -/
theorem twentythree_not_dvd (L : ℕ) : ¬ (23 : ℤ) ∣ subwordMassAtOne L := by
  rw [subwordMassAtOne_eq]
  rcases Nat.eq_zero_or_pos L with rfl | hL
  · decide
  · rw [if_neg (Nat.pos_iff_ne_zero.mp hL), add_zero]
    intro h
    have h' : (23 : ℕ) ∣ 3 * 2 ^ L := by exact_mod_cast h
    have hp : Nat.Prime 23 := by norm_num
    rcases (Nat.Prime.dvd_mul hp).mp h' with h | h
    · have := Nat.le_of_dvd (by norm_num) h; omega
    · have := Nat.le_of_dvd (by norm_num) (hp.dvd_of_dvd_pow h); omega

/-- **No ratio of subword sums is `2[3][4] − 1` at `q = 1`.** -/
theorem subwordMass_ratio_ne_target (a b : ℕ) :
    subwordMassAtOne a ≠ 23 * subwordMassAtOne b := by
  intro h
  exact twentythree_not_dvd a ⟨_, h⟩

/-- The preregistered evaluation: `d = σ₁²`, `s = σ₁⁴` give masses `12` and `48`, ratio `4`. -/
theorem strange_down_subword_ratio :
    subwordMassAtOne 2 = 12 ∧ subwordMassAtOne 4 = 48 ∧
      subwordMassAtOne 4 = 4 * subwordMassAtOne 2 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [subwordMassAtOne_eq]

end QOU.EightfoldWay.StrangeDownRatioSumOfWords
