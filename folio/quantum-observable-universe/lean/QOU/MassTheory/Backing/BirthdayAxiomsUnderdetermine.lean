import Mathlib.Analysis.Real.Hyperreal
import Mathlib.SetTheory.Ordinal.NaturalOps

/-!
# Backing for `thm:birthday-axioms-underdetermine`

The two-valued birthday `β(x) = if x = 0 then 0 else 1` on the hyperreals `ℝ*` satisfies all six
birthday axioms of the corpus (`QOU.AppendixSurreals.BirthdayField`: values at `0` and `1`,
negation invariance, the sum bound, the average bound, and `β(r) ≤ ω` on reals), and it is not
Conway's birthday: `β(2) = 1`, and `Hyperreal.omega`, which exceeds every natural number, gets
`β(ω) = 1 < ω`.

Self-contained (Mathlib only): the six axioms are spelled out rather than read off the class, so
the statement is visible and the file does not depend on where the corpus class lives.
-/

namespace QOU.MassTheory.Backing.BirthdayAxiomsUnderdetermine

/-- The two-valued birthday. -/
noncomputable def beta (x : ℝ*) : Ordinal.{0} := if x = 0 then 0 else 1

theorem beta_le_one (x : ℝ*) : beta x ≤ 1 := by
  unfold beta; split_ifs <;> simp

theorem one_le_nadd {x y : ℝ*} (h : x ≠ 0 ∨ y ≠ 0) :
    (1 : Ordinal) ≤ Ordinal.nadd (beta x) (beta y) := by
  rcases h with hx | hy
  · have : beta x = 1 := by simp [beta, hx]
    rw [← this]; exact Ordinal.le_self_nadd
  · have : beta y = 1 := by simp [beta, hy]
    rw [← this, Ordinal.nadd_comm]; exact Ordinal.le_self_nadd

/-- **`thm:birthday-axioms-underdetermine`.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/birthday-axioms-underdetermine.md
theorem birthday_axioms_underdetermine :
    -- the six axioms
    (beta 0 = 0 ∧ beta 1 = 1 ∧
      (∀ x : ℝ*, beta (-x) = beta x) ∧
      (∀ x y : ℝ*, beta (x + y) ≤ Ordinal.nadd (beta x) (beta y)) ∧
      (∀ x y : ℝ*, beta ((x + y) / 2) ≤ Ordinal.nadd (beta x) (beta y) + 1) ∧
      (∀ r : ℝ, beta (r : ℝ*) ≤ Ordinal.omega0)) ∧
    -- and it is not Conway's birthday
    beta 2 = 1 ∧
    (∀ n : ℕ, (n : ℝ*) < Hyperreal.omega) ∧ beta Hyperreal.omega < Ordinal.omega0 := by
  refine ⟨⟨by simp [beta], by simp [beta], fun x => by simp [beta, neg_eq_zero],
    fun x y => ?_, fun x y => ?_, fun r => ?_⟩, by simp [beta], fun n => ?_, ?_⟩
  · by_cases hxy : x + y = 0
    · rw [hxy, show beta 0 = 0 by simp [beta]]; exact Ordinal.zero_le _
    · have hne : x ≠ 0 ∨ y ≠ 0 := by
        by_contra hc; push_neg at hc; apply hxy; rw [hc.1, hc.2, add_zero]
      exact (beta_le_one _).trans (one_le_nadd hne)
  · refine (beta_le_one _).trans ?_
    calc (1 : Ordinal) = 0 + 1 := by simp
      _ ≤ Ordinal.nadd (beta x) (beta y) + 1 := add_le_add_right (Ordinal.zero_le _) 1
  · exact (beta_le_one _).trans Ordinal.one_lt_omega0.le
  · have h : ((n : ℝ) : ℝ*) < Hyperreal.omega := Hyperreal.infinitePos_omega (n : ℝ)
    exact_mod_cast h
  · rw [show beta Hyperreal.omega = 1 by simp [beta, Hyperreal.omega_ne_zero]]
    exact Ordinal.one_lt_omega0

end QOU.MassTheory.Backing.BirthdayAxiomsUnderdetermine
