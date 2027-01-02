/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.SkEqZero
import QOU.Transcendental.MathlibExt.Rado.Assembly.PiZeroNeOne

/-!
# From a cell structure to a triangulation: `sk_inj_interior`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `sk_inj_interior`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- Equal weights at an interior parameter: the same segment and parameter. -/
theorem sk_inj_interior {σ σ' : C.S} {t t' : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1)
    (h : ∀ x ∈ ({C.π σ 0, C.π σ 1} : Set X), C.sk σ t x = C.sk σ' t' x) :
    σ = σ' ∧ t = t' := by
  have hu := h _ (Or.inl rfl)
  have hw := h _ (Or.inr rfl)
  rw [sk_zero_end] at hu
  rw [sk_one_end] at hw
  have hu' : C.π σ 0 ∈ ({C.π σ' 0, C.π σ' 1} : Set X) := by
    by_contra hn
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
    rw [C.sk_eq_zero σ' t' hn.1 hn.2] at hu; linarith [ht.2]
  have hw' : C.π σ 1 ∈ ({C.π σ' 0, C.π σ' 1} : Set X) := by
    by_contra hn
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
    rw [C.sk_eq_zero σ' t' hn.1 hn.2] at hw; linarith [ht.1]
  have hne := C.π_zero_ne_one σ
  simp only [mem_insert_iff, mem_singleton_iff] at hu' hw'
  have hset : ({C.π σ 0, C.π σ 1} : Set X) = {C.π σ' 0, C.π σ' 1} := by
    rcases hu' with h1 | h1 <;> rcases hw' with h2 | h2
    · exact absurd (h1.trans h2.symm) hne
    · rw [h1, h2]
    · rw [h1, h2, pair_comm]
    · exact absurd (h1.trans h2.symm) hne
  have hσ := C.nomulti σ σ' hset
  subst hσ
  rw [sk_zero_end] at hu
  exact ⟨rfl, by linarith⟩

end CellStructure

end MathlibExt.Rado
