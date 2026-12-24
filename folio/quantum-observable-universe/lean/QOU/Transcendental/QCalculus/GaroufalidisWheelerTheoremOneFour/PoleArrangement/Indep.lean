/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleArrangement.LatticeNear

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `indep`

The hyperplanes on which the residue series may be singular.

Archimedean step: T3 `indep`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the forms other than `A_i - B_j` are independent of all the others -/
theorem indep [Nonempty ι] (f : {q : ι × ι // q.1 < q.2} ⊕ Bool) (f' : LinForm ι) (h : f' ≠ .inl f) : ∃ v, linForm (.inl f) v = 0 ∧ linForm f' v ≠ 0 := by
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  rcases f with ⟨⟨i, j⟩, hij⟩ | _ | _ <;> rcases f' with (⟨⟨i', j'⟩, hij'⟩ | _ | _) | ⟨i', j'⟩
  · simp only at hij hij'
    have hne : ¬ (i' = i ∧ j' = j) := by rintro ⟨rfl, rfl⟩; exact h rfl
    by_cases h1 : i' = i ∨ i' = j
    · have h2 : j' ≠ i ∧ j' ≠ j := by
        constructor
        · rintro rfl; rcases h1 with rfl | rfl
          · exact lt_irrefl _ hij'
          · exact lt_asymm hij hij'
        · rintro rfl; rcases h1 with rfl | rfl
          · exact hne ⟨rfl, rfl⟩
          · exact lt_irrefl _ hij'
      exact ⟨(0, 0, Pi.single j' 1), by simp [linForm, h2.1.symm, h2.2.symm], by simp [linForm, hij'.ne]⟩
    · push_neg at h1
      exact ⟨(0, 0, Pi.single i' 1), by simp [linForm, h1.1.symm, h1.2.symm], by simp [linForm, hij'.ne']⟩
  · exact ⟨(1, 0, 0), by simp [linForm], by simp [linForm]⟩
  · exact ⟨(1, 0, 0), by simp [linForm], by simp [linForm]⟩
  · exact ⟨(0, Pi.single i' 1, 0), by simp [linForm], by simp [linForm]⟩
  · exact ⟨(0, 0, Pi.single i' 1), by simp [linForm], by simp only at hij'; simp [linForm, hij'.ne']⟩
  · exact absurd rfl h
  · exact ⟨(0, Pi.single i₀ 1, 0), by simp [linForm], by simp [linForm]⟩
  · exact ⟨(0, Pi.single i' 1, 0), by simp [linForm], by simp [linForm]⟩
  · exact ⟨(1, 0, Pi.single i' 1), by simp [linForm], by simp only at hij'; simp [linForm, hij'.ne']⟩
  · exact ⟨(1, Pi.single i₀ (-1), 0), by simp [linForm], by simp [linForm]⟩
  · exact absurd rfl h
  · exact ⟨(-1, Pi.single i' 1, 0), by simp [linForm], by simp [linForm]⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
