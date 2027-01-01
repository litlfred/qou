import MathlibExt.OrbitCount
import Mathlib.Tactic

/-!
# The classical (`q = 1`) cycle count: the combinatorial half

Combinatorial half of `QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount`
(per-theorem strangler, shard S1-nuclear). Same namespace, so every old name still resolves.

At `q = 1` a braid word specialises to a permutation and the trace counts its cycles. This file
holds the counting: `c = n − orbitDefect`; at most `n − 1` merges; one transposition moves the
defect by at most one; every permutation is a product of exactly `orbitDefect` transpositions,
so the Cayley length is subadditive; the γγ vertex is an even 3-cycle, so merges come in pairs;
and the selected γγ deuteron bond `V(2)³` merges nothing while a single vertex merges two. The
log law `B = E₀ log(tr_free/tr_atom)` and everything stated through it stay in the
transcendental file.
-/

namespace QOU.MassTheory.ClassicalLogBindingCycleCount

open Equiv Equiv.Perm QOU.MassTheory _root_.OrbitCount

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- `c = n − orbitDefect`, read in any ring (the `ℕ` subtraction is honest). -/
theorem orbitCount_cast {R : Type*} [Ring R] (σ : Perm α) :
    (orbitCount σ : R) = (Fintype.card α : R) - (orbitDefect σ : R) := by
  have h := orbitDefect_le_card σ
  unfold orbitCount
  rw [Nat.cast_sub h]

/-- A permutation of a nonempty finite set has at least one cycle (fixed points count), so at
most `n − 1` merges are possible. -/
theorem orbitDefect_le_card_sub_one [Nonempty α] (σ : Perm α) :
    orbitDefect σ + 1 ≤ Fintype.card α := by
  unfold orbitDefect
  by_cases hs : σ = 1
  · subst hs
    have := (Fintype.card_pos : 0 < Fintype.card α)
    simp
    omega
  · have hct : 0 < Multiset.card σ.cycleType := by
      rw [Multiset.card_pos]
      intro h
      exact hs (cycleType_eq_zero.mp h)
    have hsupp : σ.support.card ≤ Fintype.card α := Finset.card_le_univ _
    have hle := card_cycleType_le_card_support σ
    omega

/-- One transposition changes the defect by at most one. -/
theorem orbitDefect_swap_mul_le (σ : Perm α) (a b : α) :
    orbitDefect (swap a b * σ) ≤ orbitDefect σ + 1 := by
  by_cases hab : a = b
  · subst hab; rw [swap_self, ← Equiv.Perm.one_def, one_mul]; omega
  · by_cases hc : σ.SameCycle a b
    · have := orbitDefect_swap_mul_of_sameCycle hab hc; omega
    · have := orbitDefect_swap_mul_of_not_sameCycle hab hc; omega

/-- The product of the transpositions of a list of pairs. -/
def swapProd : List (α × α) → Perm α
  | [] => 1
  | p :: l => swap p.1 p.2 * swapProd l

theorem orbitDefect_swapProd_mul_le (l : List (α × α)) (σ : Perm α) :
    orbitDefect (swapProd l * σ) ≤ orbitDefect σ + l.length := by
  induction l with
  | nil => simp [swapProd]
  | cons p l ih =>
      simp only [swapProd, List.length_cons, mul_assoc]
      have := orbitDefect_swap_mul_le (swapProd l * σ) p.1 p.2
      omega

/-- Every permutation is a product of exactly `orbitDefect` transpositions. -/
theorem exists_swapProd (τ : Perm α) :
    ∃ l : List (α × α), l.length = orbitDefect τ ∧ swapProd l = τ := by
  induction hd : orbitDefect τ generalizing τ with
  | zero =>
      refine ⟨[], rfl, ?_⟩
      by_contra hne
      obtain ⟨x, hx⟩ : ∃ x, τ x ≠ x := by
        by_contra hall
        push_neg at hall
        exact hne (by ext x; simp [swapProd, hall x])
      have := orbitDefect_swap_apply_mul hx
      omega
  | succ d ih =>
      obtain ⟨x, hx⟩ : ∃ x, τ x ≠ x := by
        by_contra hall
        push_neg at hall
        have : τ = 1 := by ext x; simp [hall x]
        subst this
        rw [orbitDefect_one] at hd
        omega
      have hstep := orbitDefect_swap_apply_mul hx
      obtain ⟨l, hl, hp⟩ := ih (swap x (τ x) * τ) (by omega)
      refine ⟨(x, τ x) :: l, by simp [hl], ?_⟩
      simp only [swapProd, hp, ← mul_assoc, swap_mul_self, one_mul]

/-- **4a. The Cayley length is subadditive.** -/
theorem orbitDefect_mul_le (τ σ : Perm α) :
    orbitDefect (τ * σ) ≤ orbitDefect τ + orbitDefect σ := by
  obtain ⟨l, hl, hp⟩ := exists_swapProd τ
  have := orbitDefect_swapProd_mul_le l σ
  rw [hp] at this
  omega

/-- The classical image of the chiral vertex `V(s) = σ_s σ_{s+1}⁻¹`: both letters specialise
to their transposition at `q = 1`. -/
def vertex {n : ℕ} (s : ℕ) (h : s + 2 < n) : Perm (Fin n) :=
  swap ⟨s, by omega⟩ ⟨s + 1, by omega⟩ * swap ⟨s + 1, by omega⟩ ⟨s + 2, by omega⟩

/-- **6a. The γγ nucleon `V³` is classically the identity** (a 3-cycle cubed). -/
theorem nucleon_V3_classically_trivial : (vertex 0 (by omega) : Perm (Fin 3)) ^ 3 = 1 := by
  decide

/-- The six-strand free deuteron: `V³ ⊗ V³`. -/
def freeDeuteron : Perm (Fin 6) := vertex 0 (by omega) ^ 3 * vertex 3 (by omega) ^ 3

theorem freeDeuteron_eq_one : freeDeuteron = 1 := by decide

/-- **6b. The selected γγ bond `V(2)³` merges no components.** -/
theorem selected_bond_merges_none :
    orbitDefect ((vertex 2 (by omega) : Perm (Fin 6)) ^ 3 * freeDeuteron) = 0 := by decide

/-- …and neither does `V(1)³`, the other selected-cheapest site. -/
theorem selected_bond_V1_merges_none :
    orbitDefect ((vertex 1 (by omega) : Perm (Fin 6)) ^ 3 * freeDeuteron) = 0 := by decide

/-- **6c. A single vertex `V(1)` (or `V(2)`) merges two components.** These are the bonds that
bind by MeV at `q₀` and fail reading 3. -/
theorem single_vertex_bond_merges_two :
    orbitDefect ((vertex 1 (by omega) : Perm (Fin 6)) * freeDeuteron) = 2 ∧
    orbitDefect ((vertex 2 (by omega) : Perm (Fin 6)) * freeDeuteron) = 2 := by decide

/-- **6e. Merges by an even permutation come in pairs.** Every vertex is a 3-cycle, so every
pure-junction bond word is an even permutation and merges an even number of components: its
classical binding is a multiple of `2 E₀ log 2`, never `E₀ log 2`. -/
theorem merges_even_of_sign_one (σ : Perm α) (h : sign σ = 1) : Even (orbitDefect σ) := by
  rw [sign_eq_neg_one_pow_orbitDefect] at h
  exact (neg_one_pow_eq_one_iff_even (by decide)).mp h

theorem vertex_sign {n : ℕ} (s : ℕ) (h : s + 2 < n) : sign (vertex s h : Perm (Fin n)) = 1 := by
  unfold vertex
  rw [map_mul, sign_swap (by simp [Fin.ext_iff]), sign_swap (by simp [Fin.ext_iff])]
  decide


end QOU.MassTheory.ClassicalLogBindingCycleCount
