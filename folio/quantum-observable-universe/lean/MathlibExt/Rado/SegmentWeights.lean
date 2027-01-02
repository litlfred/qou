/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.ZeroLEOne
import Mathlib.Data.Set.Function
import Mathlib.Data.Set.Insert
import Mathlib.Order.Interval.Set.Basic

/-!
# Barycentric weights on a family of segments

The steps of `QOU.Transcendental.MathlibExt.Rado.Assembly` that use no analysis. A family
`p : ι → R → X` of paths, each with distinct ends `p σ 0 ≠ p σ 1`, gives the weights
`segWeight p σ t` of the point at parameter `t` of path `σ`: `1 - t` at its start, `t` at its
end and `0` elsewhere. These lemmas compute the weights and show that, on paths that meet only
at their ends and with at most one path between two points, equal weights and equal points are
the same thing (Claims B and C of the assembly).

The coefficients lie in any ring `R`; the comparison lemmas ask for an order on `R` only to
speak of the parameter interval `[0, 1]`. `Assembly` uses them with `R = ℝ` and
`p = CellStructure.π`.

TODO upstream: none planned; this is the combinatorial core of the Radó assembly.
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {ι X R : Type*}

/-- A map injective on `[0, 1]` separates `0` and `1`. -/
theorem apply_zero_ne_apply_one_of_injOn [Zero R] [One R] [Preorder R] [ZeroLEOneClass R]
    [NeZero (1 : R)] {f : R → X} (hf : InjOn f (Icc 0 1)) : f 0 ≠ f 1 := fun h =>
  zero_ne_one (hf ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ h)

variable [DecidableEq X]

section Ring

variable [Ring R] (p : ι → R → X)

/-- The barycentric weights of the point at parameter `t` of the path `σ` of the family `p`, as a
function on points: `1 - t` at the start `p σ 0`, `t` at the end `p σ 1`. -/
def segWeight (σ : ι) (t : R) (x : X) : R :=
  (if x = p σ 0 then 1 - t else 0) + (if x = p σ 1 then t else 0)

variable {p}

/-- Away from the two ends of a path its weights vanish. -/
theorem segWeight_eq_zero (σ : ι) (t : R) {x : X} (h0 : x ≠ p σ 0) (h1 : x ≠ p σ 1) :
    segWeight p σ t x = 0 := by simp [segWeight, h0, h1]

/-- The weight of the start of a path is `1 - t`. -/
theorem segWeight_start {σ : ι} (hp : p σ 0 ≠ p σ 1) (t : R) :
    segWeight p σ t (p σ 0) = 1 - t := by
  simp [segWeight, hp]

/-- The weight of the end of a path is `t`. -/
theorem segWeight_end {σ : ι} (hp : p σ 0 ≠ p σ 1) (t : R) : segWeight p σ t (p σ 1) = t := by
  simp [segWeight, hp.symm]

/-- At an end the weights are those of a single vertex. -/
theorem segWeight_of_end {σ : ι} (hp : p σ 0 ≠ p σ 1) {t : R} (ht : t = 0 ∨ t = 1) (x : X) :
    segWeight p σ t x = if x = p σ t then 1 else 0 := by
  rcases ht with rfl | rfl
  · by_cases h : x = p σ 0
    · subst h; simp [segWeight, hp]
    · by_cases h' : x = p σ 1 <;> simp [segWeight, h, h']
  · by_cases h : x = p σ 1
    · subst h; simp [segWeight, hp.symm]
    · by_cases h' : x = p σ 0 <;> simp [segWeight, h, h']

/-- **Claim C.** If paths meet only at their ends, the same point gives equal weights. -/
theorem segWeight_eq_of_apply_eq [Preorder R] (hp : ∀ σ, p σ 0 ≠ p σ 1)
    (hmeet : ∀ σ σ' s s', s ∈ Icc (0 : R) 1 → s' ∈ Icc (0 : R) 1 → p σ s = p σ' s' →
      (σ = σ' ∧ s = s') ∨ ((s = 0 ∨ s = 1) ∧ (s' = 0 ∨ s' = 1)))
    {σ σ' : ι} {t t' : R} (ht : t ∈ Icc (0 : R) 1) (ht' : t' ∈ Icc (0 : R) 1)
    (h : p σ t = p σ' t') (x : X) : segWeight p σ t x = segWeight p σ' t' x := by
  rcases hmeet σ σ' t t' ht ht' h with ⟨rfl, rfl⟩ | ⟨he, he'⟩
  · rfl
  · rw [segWeight_of_end (hp σ) he, segWeight_of_end (hp σ') he', h]

/-- Equal weights at an interior parameter: the same path and parameter, when at most one path
joins two points. -/
theorem segWeight_inj_interior [Preorder R] (hp : ∀ σ, p σ 0 ≠ p σ 1)
    (hnomulti : ∀ σ σ', ({p σ 0, p σ 1} : Set X) = {p σ' 0, p σ' 1} → σ = σ')
    {σ σ' : ι} {t t' : R} (ht : t ∈ Ioo (0 : R) 1)
    (h : ∀ x ∈ ({p σ 0, p σ 1} : Set X), segWeight p σ t x = segWeight p σ' t' x) :
    σ = σ' ∧ t = t' := by
  have hu := h _ (Or.inl rfl)
  have hw := h _ (Or.inr rfl)
  rw [segWeight_start (hp σ)] at hu
  rw [segWeight_end (hp σ)] at hw
  have hu' : p σ 0 ∈ ({p σ' 0, p σ' 1} : Set X) := by
    by_contra hn
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
    rw [segWeight_eq_zero σ' t' hn.1 hn.2] at hu
    exact ht.2.ne (sub_eq_zero.1 hu).symm
  have hw' : p σ 1 ∈ ({p σ' 0, p σ' 1} : Set X) := by
    by_contra hn
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
    rw [segWeight_eq_zero σ' t' hn.1 hn.2] at hw
    exact ht.1.ne' hw
  have hne := hp σ
  simp only [mem_insert_iff, mem_singleton_iff] at hu' hw'
  have hset : ({p σ 0, p σ 1} : Set X) = {p σ' 0, p σ' 1} := by
    rcases hu' with h1 | h1 <;> rcases hw' with h2 | h2
    · exact absurd (h1.trans h2.symm) hne
    · rw [h1, h2]
    · rw [h1, h2, pair_comm]
    · exact absurd (h1.trans h2.symm) hne
  have hσ := hnomulti σ σ' hset
  subst hσ
  rw [segWeight_start (hp σ)] at hu
  exact ⟨rfl, sub_right_injective hu⟩

/-- **Claim B.** On paths that meet only at their ends, with at most one path between two points,
equal weights on the four ends give the same point. -/
theorem apply_eq_of_segWeight [LinearOrder R] [Nontrivial R] (hp : ∀ σ, p σ 0 ≠ p σ 1)
    (hnomulti : ∀ σ σ', ({p σ 0, p σ 1} : Set X) = {p σ' 0, p σ' 1} → σ = σ')
    {σ σ' : ι} {t t' : R} (ht : t ∈ Icc (0 : R) 1) (ht' : t' ∈ Icc (0 : R) 1)
    (h : ∀ x ∈ ({p σ 0, p σ 1, p σ' 0, p σ' 1} : Set X),
      segWeight p σ t x = segWeight p σ' t' x) :
    p σ t = p σ' t' := by
  by_cases hti : t ∈ Ioo (0 : R) 1
  · obtain ⟨rfl, rfl⟩ := segWeight_inj_interior hp hnomulti hti fun x hx => h x (by
      rcases hx with rfl | rfl <;> simp)
    rfl
  by_cases hti' : t' ∈ Ioo (0 : R) 1
  · obtain ⟨rfl, rfl⟩ := segWeight_inj_interior hp hnomulti hti' fun x hx => (h x (by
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
  have hmem : p σ t ∈ ({p σ 0, p σ 1, p σ' 0, p σ' 1} : Set X) := by
    rcases he with rfl | rfl <;> simp
  have := h _ hmem
  rw [segWeight_of_end (hp σ) he, segWeight_of_end (hp σ') he', ite_eq_left rfl] at this
  by_contra hne
  rw [ite_eq_right hne] at this
  exact one_ne_zero this

end Ring

end MathlibExt.Rado
