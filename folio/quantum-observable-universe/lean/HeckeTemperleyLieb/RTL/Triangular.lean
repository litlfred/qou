/-
F16t: all-n injectivity of TL_n → End(V^{⊗n}), the encoding-independent parts
(pre-registration `f16t_tl_alln_preregistration.md`).

* (A) `linearIndependent_of_triangular`: a finite family of functions v d : P → 𝕜, with picks
  p d ∈ P and a key κ : ι → ℕ, such that v d (p d) ≠ 0 and v d' (p d) ≠ 0 → d' = d ∨ κ d' < κ d,
  is linearly independent.
* (B1) `cups_le_zeros`: if each cup in a family of pairwise-disjoint cups contains exactly one zero
  of a labelling, then #cups ≤ #zeros.
* (B2) `left_sum_le` / `left_eq_of_sum_eq`: if moreover #cups = #zeros, then
  Σ left ends ≤ Σ zeros, and equality forces every cup's zero to be its left end, so the left-end
  set equals the zero set.

Together with (C), the diagram glue that is OPEN until F18's `TLDiagram` and F20's ρ land, these
give: the ρ(d) are linearly independent for every n and every q ≠ 0. The glue is
"a half-diagram is determined by its left ends" and "ρ(d)[x,y] is the cup/cap/through product".
-/
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic

namespace F16tTL

open Finset

/-! ## (A) triangular ⇒ linearly independent -/

theorem linearIndependent_of_triangular {ι P 𝕜 : Type*} [Fintype ι] [CommRing 𝕜] [NoZeroDivisors 𝕜]
    (v : ι → P → 𝕜) (p : ι → P) (κ : ι → ℕ) (hdiag : ∀ d, v d (p d) ≠ 0)
    (htri : ∀ d d', v d' (p d) ≠ 0 → d' = d ∨ κ d' < κ d) : LinearIndependent 𝕜 v := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro g hg
  by_contra hne
  push_neg at hne
  -- a support element of minimal key
  have hS : (univ.filter fun d => g d ≠ 0).Nonempty := by
    obtain ⟨d, hd⟩ := hne; exact ⟨d, by simpa using hd⟩
  obtain ⟨d, hdS, hmin⟩ := (univ.filter fun d => g d ≠ 0).exists_min_image κ hS
  have hgd : g d ≠ 0 := by simpa using hdS
  have hval := congrFun hg (p d)
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hval
  rw [Finset.sum_eq_single d] at hval
  · exact mul_ne_zero hgd (hdiag d) hval
  · intro d' _ hd'
    by_cases hg' : g d' = 0
    · simp [hg']
    · by_cases hv : v d' (p d) = 0
      · simp [hv]
      · rcases htri d d' hv with h | h
        · exact absurd h hd'
        · have := hmin d' (by simpa using hg')
          omega
  · intro h; exact absurd (mem_univ d) h

/-! ## (B) cups and zeros -/

variable {n : ℕ}

/-- The endpoint of cup c that carries the zero (Z = zero set of the labelling). -/
def zeroEnd (Z : Finset (Fin n)) (c : Fin n × Fin n) : Fin n := if c.1 ∈ Z then c.1 else c.2

/-- Cups are pairwise disjoint (no shared endpoint). -/
def Disjoint (C : Finset (Fin n × Fin n)) : Prop :=
  ∀ c ∈ C, ∀ c' ∈ C, c ≠ c' → c.1 ≠ c'.1 ∧ c.1 ≠ c'.2 ∧ c.2 ≠ c'.1 ∧ c.2 ≠ c'.2

/-- Each cup contains exactly one zero: X and E vanish on equal labels. -/
def OneZero (Z : Finset (Fin n)) (C : Finset (Fin n × Fin n)) : Prop :=
  ∀ c ∈ C, (c.1 ∈ Z ∧ c.2 ∉ Z) ∨ (c.1 ∉ Z ∧ c.2 ∈ Z)

theorem zeroEnd_mem (Z : Finset (Fin n)) (C : Finset (Fin n × Fin n)) (h : OneZero Z C)
    (c : Fin n × Fin n) (hc : c ∈ C) : zeroEnd Z c ∈ Z := by
  unfold zeroEnd
  rcases h c hc with ⟨h1, _⟩ | ⟨h1, h2⟩
  · simp [h1]
  · simp [h1, h2]

theorem zeroEnd_injOn (Z : Finset (Fin n)) (C : Finset (Fin n × Fin n)) (hd : Disjoint C) :
    Set.InjOn (zeroEnd Z) C := by
  intro c hc c' hc' heq
  by_contra hne
  obtain ⟨a, b, e, f⟩ := hd c hc c' hc' hne
  unfold zeroEnd at heq
  split_ifs at heq <;> simp_all

/-- **B1.** #cups ≤ #zeros. -/
theorem cups_le_zeros (Z : Finset (Fin n)) (C : Finset (Fin n × Fin n)) (hd : Disjoint C)
    (h : OneZero Z C) : C.card ≤ Z.card :=
  Finset.card_le_card_of_injOn (zeroEnd Z) (fun c hc => zeroEnd_mem Z C h c hc)
    (zeroEnd_injOn Z C hd)

/-- **B2a.** For cups (i < j), Σ left ends ≤ Σ zero ends ≤ Σ zeros. -/
theorem left_sum_le (Z : Finset (Fin n)) (C : Finset (Fin n × Fin n)) (hd : Disjoint C)
    (h : OneZero Z C) (hlt : ∀ c ∈ C, c.1 < c.2) :
    ∑ c ∈ C, (c.1 : ℕ) ≤ ∑ z ∈ Z, (z : ℕ) := by
  calc ∑ c ∈ C, (c.1 : ℕ) ≤ ∑ c ∈ C, (zeroEnd Z c : ℕ) := by
        refine Finset.sum_le_sum fun c hc => ?_
        unfold zeroEnd; split_ifs
        · exact le_rfl
        · exact (hlt c hc).le
    _ = ∑ z ∈ C.image (zeroEnd Z), (z : ℕ) := (Finset.sum_image (zeroEnd_injOn Z C hd)).symm
    _ ≤ ∑ z ∈ Z, (z : ℕ) := by
        refine Finset.sum_le_sum_of_subset ?_
        intro z hz
        obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp hz
        exact zeroEnd_mem Z C h c hc

/-- **B2b.** If #cups = #zeros and the sums agree, every cup's zero is its left end; so the
left-end set is exactly Z. -/
theorem left_eq_of_sum_eq (Z : Finset (Fin n)) (C : Finset (Fin n × Fin n)) (hd : Disjoint C)
    (h : OneZero Z C) (hlt : ∀ c ∈ C, c.1 < c.2) (hcard : C.card = Z.card)
    (hsum : ∑ c ∈ C, (c.1 : ℕ) = ∑ z ∈ Z, (z : ℕ)) : C.image Prod.fst = Z := by
  classical
  have himg : C.image (zeroEnd Z) = Z := by
    refine Finset.eq_of_subset_of_card_le ?_ ?_
    · intro z hz
      obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp hz
      exact zeroEnd_mem Z C h c hc
    · rw [Finset.card_image_of_injOn (zeroEnd_injOn Z C hd), hcard]
  have hsum2 : ∑ c ∈ C, (zeroEnd Z c : ℕ) = ∑ z ∈ Z, (z : ℕ) := by
    calc ∑ c ∈ C, (zeroEnd Z c : ℕ) = ∑ z ∈ C.image (zeroEnd Z), (z : ℕ) :=
          (Finset.sum_image (zeroEnd_injOn Z C hd)).symm
      _ = ∑ z ∈ Z, (z : ℕ) := by rw [himg]
  -- termwise c.1 ≤ zeroEnd c, with equal sums, forces equality termwise
  have hle : ∀ c ∈ C, (c.1 : ℕ) ≤ (zeroEnd Z c : ℕ) := by
    intro c hc; unfold zeroEnd; split_ifs
    · exact le_rfl
    · exact (hlt c hc).le
  have heq : ∀ c ∈ C, (c.1 : ℕ) = (zeroEnd Z c : ℕ) :=
    (Finset.sum_eq_sum_iff_of_le hle).mp (hsum.trans hsum2.symm)
  conv_rhs => rw [← himg]
  refine Finset.image_congr ?_
  intro c hc
  exact Fin.ext (heq c hc)

end F16tTL
