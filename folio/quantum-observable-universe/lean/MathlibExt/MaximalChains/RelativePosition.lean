import Mathlib.Order.ModularLattice
import Mathlib.Order.Cover
import Mathlib.Data.Nat.Lattice
import Mathlib.Order.ConditionallyCompleteLattice.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# The relative position of two maximal chains of a modular lattice

A maximal chain of length `N` in a bounded lattice is a sequence `⊥ = c 0 ⋖ c 1 ⋖ … ⋖ c N = ⊤`. For
the lattice of subspaces of a vector space of dimension `N` these are the complete flags.

In a modular lattice two maximal chains `c`, `d` have a relative position, a permutation `w` of
`Fin N`: `w i ≤ k` exactly when `d (i+1) ≤ d i ⊔ c (k+1)`. This file proves that it is a permutation
(`posFun_injective`), that it is the identity exactly when `c = d` (`pos_eq_one_iff`), and the rule
for a change of `d` at one place (`exists_gate`): among the elements `x` with
`d i ⋖ x ⋖ d (i+2)` there is one, the gate, for which the two values of the position increase, and
for all the others the same two values occur in the other order.
-/

namespace MaximalChains

variable {Λ : Type*} [Lattice Λ] [BoundedOrder Λ] {N : ℕ}

variable (Λ N) in
/-- A maximal chain of length `N`, continued by `⊤`. -/
structure Chain where
  /-- The elements of the chain. -/
  at' : ℕ → Λ
  zero' : at' 0 = ⊥
  covBy' : ∀ i < N, at' i ⋖ at' (i + 1)
  top' : ∀ i, N ≤ i → at' i = ⊤

namespace Chain

instance : CoeFun (Chain Λ N) fun _ => ℕ → Λ := ⟨Chain.at'⟩

variable (c d : Chain Λ N)

@[ext] theorem ext {c d : Chain Λ N} (h : ∀ i, c i = d i) : c = d := by
  cases c; cases d; congr; exact funext h

theorem zero : c 0 = ⊥ := c.zero'
theorem covBy {i : ℕ} (h : i < N) : c i ⋖ c (i + 1) := c.covBy' i h
theorem top {i : ℕ} (h : N ≤ i) : c i = ⊤ := c.top' i h

theorem mono : Monotone c := monotone_nat_of_le_succ fun i => by
  rcases lt_or_ge i N with h | h
  · exact (c.covBy h).le
  · rw [c.top h, c.top (h.trans i.le_succ)]

/-- The least `k` with `b ≤ a ⊔ c (k+1)`. -/
noncomputable def jump (a b : Λ) : ℕ := sInf {k | b ≤ a ⊔ c (k + 1)}

theorem jump_le_iff {a b : Λ} {k : ℕ} : c.jump a b ≤ k ↔ b ≤ a ⊔ c (k + 1) := by
  have hne : {k | b ≤ a ⊔ c (k + 1)}.Nonempty := ⟨N, by
    show b ≤ a ⊔ c (N + 1)
    rw [c.top N.le_succ]; simp⟩
  refine ⟨fun h => ?_, fun h => Nat.sInf_le h⟩
  have h1 : b ≤ a ⊔ c (c.jump a b + 1) := Nat.sInf_mem hne
  exact h1.trans (sup_le_sup_left (c.mono (by omega)) a)

theorem jump_eq_iff {a b a' b' : Λ} :
    c.jump a b = c.jump a' b' ↔ ∀ k, (b ≤ a ⊔ c (k + 1) ↔ b' ≤ a' ⊔ c (k + 1)) := by
  constructor
  · intro h k; rw [← jump_le_iff, ← jump_le_iff, h]
  · intro h
    exact le_antisymm (c.jump_le_iff.2 ((h _).2 (c.jump_le_iff.1 le_rfl)))
      (c.jump_le_iff.2 ((h _).1 (c.jump_le_iff.1 le_rfl)))

theorem jump_lt {a b : Λ} (h : a < b) : c.jump a b < N := by
  rcases Nat.eq_zero_or_pos N with h0 | h0
  · subst h0
    have h1 : (⊥ : Λ) = ⊤ := by rw [← c.zero, c.top le_rfl]
    exact absurd (h.trans_le (le_top.trans (h1.symm.le.trans bot_le))) (lt_irrefl _)
  · refine lt_of_le_of_lt (c.jump_le_iff.2 ?_) (Nat.sub_lt h0 Nat.one_pos)
    rw [Nat.sub_add_cancel h0, c.top le_rfl]; simp

variable [IsModularLattice Λ]

/-- Two steps of a chain have different jumps. -/
theorem jump_ne {a b a' b' : Λ} (h : a < b) (hb : b ≤ a') (h' : a' < b') : c.jump a b ≠ c.jump a' b' := by
  intro hk
  set k := c.jump a b with hkd
  have h1 : b ≤ a ⊔ c (k + 1) := c.jump_le_iff.1 le_rfl
  have h1' : b' ≤ a' ⊔ c (k + 1) := c.jump_le_iff.1 hk.ge
  have h2 : ¬ b ≤ a ⊔ c k := by
    intro h3
    rcases Nat.eq_zero_or_pos k with h0 | h0
    · rw [h0, c.zero, sup_bot_eq] at h3; exact h.not_ge h3
    · have h4 : c.jump a b ≤ k - 1 := c.jump_le_iff.2 (by rwa [Nat.sub_add_cancel h0])
      omega
  have h2' : ¬ b' ≤ a' ⊔ c k := by
    intro h3
    rcases Nat.eq_zero_or_pos k with h0 | h0
    · rw [h0, c.zero, sup_bot_eq] at h3; exact h'.not_ge h3
    · have h4 : c.jump a' b' ≤ k - 1 := c.jump_le_iff.2 (by rwa [Nat.sub_add_cancel h0])
      omega
  have hkN : k < N := c.jump_lt h
  -- `c (k+1)` is spanned by `c k` and its part in `b`
  have h5 : c k ⊔ c (k + 1) ⊓ b = c (k + 1) := by
    refine ((c.covBy hkN).eq_or_eq le_sup_left (sup_le (c.covBy hkN).le inf_le_left)).resolve_left ?_
    intro h6
    refine h2 ?_
    have h7 : c (k + 1) ⊓ b ≤ c k := h6 ▸ le_sup_right
    have h8 : b = a ⊔ c (k + 1) ⊓ b := by
      rw [← sup_inf_assoc_of_le _ h.le, inf_eq_right.2 h1]
    rw [h8]
    exact sup_le_sup_left h7 a
  refine h2' ?_
  calc b' ≤ a' ⊔ c (k + 1) := h1'
    _ = a' ⊔ (c k ⊔ c (k + 1) ⊓ b) := by rw [h5]
    _ ≤ a' ⊔ c k := sup_le le_sup_left (sup_le le_sup_right ((inf_le_right.trans hb).trans le_sup_left))

/-- The values of the relative position. -/
noncomputable def posFun (i : Fin N) : Fin N := ⟨c.jump (d i) (d (i + 1)), c.jump_lt (d.covBy i.2).lt⟩

theorem posFun_injective : Function.Injective (c.posFun d) := by
  intro i j hij
  have h := Fin.ext_iff.1 hij
  rcases lt_trichotomy i j with hl | hl | hl
  · exact absurd h (c.jump_ne (d.covBy i.2).lt (d.mono hl) (d.covBy j.2).lt)
  · exact hl
  · exact absurd h.symm (c.jump_ne (d.covBy j.2).lt (d.mono hl) (d.covBy i.2).lt)

/-- **The relative position of two maximal chains**, a permutation. -/
noncomputable def pos : Equiv.Perm (Fin N) :=
  Equiv.ofBijective (c.posFun d) (Finite.injective_iff_bijective.1 (c.posFun_injective d))

theorem pos_val (i : Fin N) : (c.pos d i : ℕ) = c.jump (d i) (d (i + 1)) := rfl

theorem pos_le_iff (i : Fin N) (k : ℕ) : (c.pos d i : ℕ) ≤ k ↔ d (i + 1) ≤ d i ⊔ c (k + 1) := c.jump_le_iff

theorem pos_self : c.pos c = 1 := by
  refine Equiv.ext fun i => Fin.ext (le_antisymm ((c.pos_le_iff c i i).2 le_sup_right) ?_)
  by_contra h
  rw [not_le] at h
  have h1 := (c.pos_le_iff c i _).1 le_rfl
  exact (c.covBy i.2).lt.not_ge (h1.trans (sup_le le_rfl (c.mono h)))

/-- The position is the identity only for equal chains. -/
theorem pos_eq_one_iff : c.pos d = 1 ↔ c = d := by
  refine ⟨fun h => ?_, fun h => h ▸ c.pos_self⟩
  have h1 : ∀ i, d i ≤ c i := by
    intro i
    induction i with
    | zero => rw [d.zero]; exact bot_le
    | succ i ih =>
      rcases lt_or_ge i N with hi | hi
      · have h2 := (c.pos_le_iff d ⟨i, hi⟩ i).1 (by rw [h]; exact le_rfl)
        exact h2.trans (sup_le (ih.trans (c.covBy hi).le) le_rfl)
      · rw [c.top (hi.trans i.le_succ)]; exact le_top
  -- equality, from the top downwards
  have h3 : ∀ j ≤ N, c (N - j) = d (N - j) := by
    intro j
    induction j with
    | zero => intro _; rw [Nat.sub_zero, c.top le_rfl, d.top le_rfl]
    | succ j ih =>
      intro hj
      have hi : N - (j + 1) < N := by omega
      have he : N - (j + 1) + 1 = N - j := by omega
      have h4 := c.covBy hi
      have h5 := d.covBy hi
      rw [he] at h4 h5
      rw [ih (by omega)] at h4
      exact ((h5.eq_or_eq (h1 _) h4.le).resolve_right h4.ne)
  refine Chain.ext fun i => ?_
  rcases le_total i N with hi | hi
  · simpa [Nat.sub_sub_self hi] using h3 (N - i) (Nat.sub_le _ _)
  · rw [c.top hi, d.top hi]

omit [BoundedOrder Λ] in
/-- In a modular lattice every element strictly inside an interval of length two is a middle element. -/
theorem covBy_of_lt {x₀ x₁ x₂ m : Λ} (h01 : x₀ ⋖ x₁) (h12 : x₁ ⋖ x₂) (h0 : x₀ < m) (h2 : m < x₂) :
    x₀ ⋖ m ∧ m ⋖ x₂ := by
  by_cases hm : m = x₁
  · subst hm; exact ⟨h01, h12⟩
  have h3 : ¬ m ≤ x₁ := fun h => (h01.eq_or_eq h0.le h).elim (fun e => h0.ne' e) hm
  have h4 : ¬ x₁ ≤ m := fun h => (h12.eq_or_eq h h2.le).elim hm (fun e => h2.ne e)
  have h5 : x₁ ⊔ m = x₂ := (h12.eq_or_eq le_sup_left (sup_le h12.le h2.le)).resolve_left
    fun h => h3 (h ▸ le_sup_right)
  have h6 : x₁ ⊓ m = x₀ := (h01.eq_or_eq (le_inf h01.le h0.le) inf_le_left).resolve_right
    fun h => h4 (h ▸ inf_le_right)
  constructor
  · rw [← h6]; exact inf_covBy_of_covBy_sup_left (h5.symm ▸ h12)
  · rw [← h5]; exact covBy_sup_of_inf_covBy_left (h6.symm ▸ h01)

/-- **The gate.** In an interval of length two there is a middle element `m` such that the jumps of
`x₀ ⋖ m ⋖ x₂` are `k₁ < k₂`, and those of `x₀ ⋖ x ⋖ x₂` are `k₂`, `k₁` for every other `x`. -/
theorem exists_gate {x₀ x₁ x₂ : Λ} (h01 : x₀ ⋖ x₁) (h12 : x₁ ⋖ x₂) :
    ∃ m k₁ k₂, x₀ ⋖ m ∧ m ⋖ x₂ ∧ k₁ < k₂ ∧ c.jump x₀ m = k₁ ∧ c.jump m x₂ = k₂ ∧
      ∀ x, x₀ ⋖ x → x ⋖ x₂ → x ≠ m → c.jump x₀ x = k₂ ∧ c.jump x x₂ = k₁ := by
  have h02 : x₀ < x₂ := h01.lt.trans h12.lt
  set y : ℕ → Λ := fun k => x₀ ⊔ c k ⊓ x₂ with hy
  have hym : Monotone y := fun a b hab => sup_le_sup_left (inf_le_inf_right _ (c.mono hab)) _
  have hy0 : ∀ k, x₀ ≤ y k := fun k => le_sup_left
  have hy2 : ∀ k, y k ≤ x₂ := fun k => sup_le h02.le inf_le_right
  -- the two descriptions of the jumps
  have hA : ∀ x, x ≤ x₂ → ∀ k, x ≤ x₀ ⊔ c k ↔ x ≤ y k := fun x hx k => by
    rw [hy]; simp only
    rw [← sup_inf_assoc_of_le _ h02.le]
    exact ⟨fun h => le_inf h hx, fun h => h.trans inf_le_left⟩
  have hB : ∀ x, x₀ ≤ x → x ≤ x₂ → ∀ k, x₂ ≤ x ⊔ c k ↔ x₂ ≤ x ⊔ y k := fun x h0 hx k => by
    have h1 : x ⊔ y k = (x ⊔ c k) ⊓ x₂ := by
      rw [hy, sup_inf_assoc_of_le _ hx]; simp only
      rw [← sup_assoc, sup_eq_left.2 h0]
    rw [h1]
    exact ⟨fun h => le_inf h le_rfl, fun h => h.trans inf_le_left⟩
  have hy00 : y 0 = x₀ := by rw [hy]; simp only [c.zero]; simp
  set K := c.jump x₀ x₂ with hK
  have hK1 : y (K + 1) = x₂ := le_antisymm (hy2 _) ((hA x₂ le_rfl _).1 (c.jump_le_iff.1 hK.ge))
  have hKn : ∀ k < K, ¬ x₂ ≤ y (k + 1) := fun k hk h =>
    absurd (c.jump_le_iff.2 ((hA x₂ le_rfl _).2 h)) (not_le.2 hk)
  have hK2 : y K ≠ x₂ := by
    intro h
    rcases Nat.eq_zero_or_pos K with h0 | h0
    · rw [h0, hy00] at h; exact h02.ne h
    · exact hKn (K - 1) (Nat.sub_lt h0 Nat.one_pos) (by rw [Nat.sub_add_cancel h0]; exact h.ge)
  have hK0 : y K ≠ x₀ := by
    intro h
    have h1 : c.jump x₀ x₁ = K := by
      refine le_antisymm (c.jump_le_iff.2 ((hA x₁ h12.le _).2 (hK1.symm ▸ h12.le))) (not_lt.1 fun hl => ?_)
      have h2 := (hA x₁ h12.le _).1 (c.jump_le_iff.1 (le_refl (c.jump x₀ x₁)))
      exact h01.lt.not_ge ((h2.trans (hym (Nat.succ_le_of_lt hl))).trans h.le)
    have h3 : c.jump x₁ x₂ = K := by
      refine le_antisymm (c.jump_le_iff.2 ((hB x₁ h01.le h12.le _).2 (hK1.symm ▸ le_sup_right)))
        (not_lt.1 fun hl => ?_)
      have h2 := (hB x₁ h01.le h12.le _).1 (c.jump_le_iff.1 (le_refl (c.jump x₁ x₂)))
      have h4 : y (c.jump x₁ x₂ + 1) ≤ x₁ := ((hym (Nat.succ_le_of_lt hl)).trans h.le).trans h01.le
      exact h12.lt.not_ge (h2.trans (sup_le le_rfl h4))
    exact c.jump_ne h01.lt le_rfl h12.lt (h1.trans h3.symm)
  have hKp : 0 < K := Nat.pos_of_ne_zero fun h => hK0 (by rw [h, hy00])
  obtain ⟨hm0, hm2⟩ := covBy_of_lt h01 h12 (lt_of_le_of_ne (hy0 K) hK0.symm) (lt_of_le_of_ne (hy2 K) hK2)
  refine ⟨y K, c.jump x₀ (y K), K, hm0, hm2, ?_, rfl, ?_, ?_⟩
  · refine lt_of_le_of_lt (c.jump_le_iff.2 ((hA _ (hy2 K) _).2 ?_)) (Nat.sub_lt hKp Nat.one_pos)
    rw [Nat.sub_add_cancel hKp]
  · refine le_antisymm (c.jump_le_iff.2 ((hB _ (hy0 K) (hy2 K) _).2 (hK1.symm ▸ le_sup_right)))
      (not_lt.1 fun hl => ?_)
    have h2 := (hB _ (hy0 K) (hy2 K) _).1 (c.jump_le_iff.1 (le_refl (c.jump (y K) x₂)))
    exact hm2.lt.not_ge (h2.trans (sup_le le_rfl (hym (Nat.succ_le_of_lt hl))))
  · intro x hx0 hx2 hxm
    have hnle : ¬ x ≤ y K := fun h => (hx2.eq_or_eq h hm2.le).elim (fun e => hxm e.symm) hm2.ne
    have hnge : ¬ y K ≤ x := fun h => (hm2.eq_or_eq h hx2.le).elim hxm hx2.ne
    have hsup : x ⊔ y K = x₂ := (hx2.eq_or_eq le_sup_left (sup_le hx2.le hm2.le)).resolve_left
      fun h => hnge (h ▸ le_sup_right)
    constructor
    · refine le_antisymm (c.jump_le_iff.2 ((hA x hx2.le _).2 (hK1.symm ▸ hx2.le))) (not_lt.1 fun hl => ?_)
      have h2 := (hA x hx2.le _).1 (c.jump_le_iff.1 (le_refl (c.jump x₀ x)))
      exact hnle (h2.trans (hym (Nat.succ_le_of_lt hl)))
    · refine c.jump_eq_iff.2 fun k => ?_
      rw [hB x hx0.le hx2.le, hA _ (hy2 K)]
      constructor
      · intro h
        rcases le_total K (k + 1) with hl | hl
        · exact hym hl
        · rcases hm0.eq_or_eq (hy0 (k + 1)) (hym hl) with e | e
          · rw [e, sup_eq_left.2 hx0.le] at h; exact absurd h hx2.lt.not_ge
          · exact e.ge
      · intro h; rw [← hsup]; exact sup_le_sup_left h x

end Chain

end MaximalChains
