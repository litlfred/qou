/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.SkInjInterior
import QOU.Transcendental.MathlibExt.Rado.Assembly.PiZeroNeOne

/-!
# From a cell structure to a triangulation: `π_eq_of_sk`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `π_eq_of_sk`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- **Claim B.** Equal weights give the same point. -/
theorem π_eq_of_sk {σ σ' : C.S} {t t' : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (ht' : t' ∈ Icc (0 : ℝ) 1)
    (h : ∀ x ∈ ({C.π σ 0, C.π σ 1, C.π σ' 0, C.π σ' 1} : Set X), C.sk σ t x = C.sk σ' t' x) :
    C.π σ t = C.π σ' t' := by
  by_cases hti : t ∈ Ioo (0 : ℝ) 1
  · obtain ⟨rfl, rfl⟩ := C.sk_inj_interior hti fun x hx => h x (by
      rcases hx with rfl | rfl <;> simp)
    rfl
  by_cases hti' : t' ∈ Ioo (0 : ℝ) 1
  · obtain ⟨rfl, rfl⟩ := C.sk_inj_interior hti' fun x hx => (h x (by
      rcases hx with rfl | rfl <;> simp)).symm
    rfl
  have he : t = 0 ∨ t = 1 := by
    simp only [mem_Ioo, not_and_or, not_lt] at hti
    rcases hti with h1 | h1
    · exact Or.inl (le_antisymm h1 ht.1)
    · exact Or.inr (le_antisymm ht.2 h1)
  have he' : t' = 0 ∨ t' = 1 := by
    simp only [mem_Ioo, not_and_or, not_lt] at hti'
    rcases hti' with h1 | h1
    · exact Or.inl (le_antisymm h1 ht'.1)
    · exact Or.inr (le_antisymm ht'.2 h1)
  have hmem : C.π σ t ∈ ({C.π σ 0, C.π σ 1, C.π σ' 0, C.π σ' 1} : Set X) := by
    rcases he with rfl | rfl <;> simp
  have := h _ hmem
  rw [C.sk_of_end σ he, C.sk_of_end σ' he', if_pos rfl] at this
  by_contra hne
  rw [if_neg hne] at this
  exact one_ne_zero this

end CellStructure

end MathlibExt.Rado
