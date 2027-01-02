import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.ComputeDegree

/-!
# QOU.LeastAction.PositiveWordDegree — `prop:positive-word-degree`

For every positive braid word `w` in the two generators of the three-strand Hecke
algebra `H₃(q)` (`T² = (q − q⁻¹)T + 1`, the corpus normal-form basis), the Markov
trace with `z = q³/(q² + 1)` has `q`-degree equal to the length of `w`, the crossing
count. Proved on the scaled data `nf w = q^ℓ T_w` (coefficients in `ℤ[q]`) and
`tau = q(q² + 1)² tr_M(T_u)`, where everything is a polynomial with positive leading
coefficient, so no cancellation can occur and the degree is a best path.

Mathlib-only, standalone. LaTeX label: `prop:positive-word-degree`.
-/

open Polynomial

namespace QOU.LeastAction.PositiveWordDegree

/-- Lengths of the six permutations of `S₃` in the corpus normal-form order
`1, s₀, s₁, s₁s₀, s₀s₁, s₀s₁s₀`. -/
def len : Fin 6 → ℕ
  | 0 => 0 | 1 => 1 | 2 => 1 | 3 => 2 | 4 => 2 | 5 => 3

/-- Right multiplication by the scaled generator `q·T_s` on the normal-form basis of
`H₃(q)` (relation `T² = (q − q⁻¹)T + 1`): entry `(u, v)` is the coefficient of `T_v`
in `T_u · qT_s`. An ascent `u ↦ us` has coefficient `q`; a descent keeps `u` with
coefficient `q² − 1` and sends `q` to `us`. -/
noncomputable def gen : Fin 2 → Fin 6 → Fin 6 → ℤ[X]
  | 0, 0, 1 => X
  | 0, 1, 0 => X
  | 0, 1, 1 => X ^ 2 - 1
  | 0, 2, 3 => X
  | 0, 3, 2 => X
  | 0, 3, 3 => X ^ 2 - 1
  | 0, 4, 5 => X
  | 0, 5, 4 => X
  | 0, 5, 5 => X ^ 2 - 1
  | 1, 0, 2 => X
  | 1, 1, 4 => X
  | 1, 2, 0 => X
  | 1, 2, 2 => X ^ 2 - 1
  | 1, 3, 5 => X
  | 1, 4, 1 => X
  | 1, 4, 4 => X ^ 2 - 1
  | 1, 5, 3 => X
  | 1, 5, 5 => X ^ 2 - 1
  | _, _, _ => 0

/-- One step: `v ↦ v · (q T_s)`. -/
noncomputable def step (s : Fin 2) (v : Fin 6 → ℤ[X]) : Fin 6 → ℤ[X] :=
  fun j => ∑ i, v i * gen s i j

/-- The normal-form coefficients of `q^L T_{rev w}` for a positive word `w` (the head
letter multiplies last; reversal does not change the length). -/
noncomputable def nf : List (Fin 2) → Fin 6 → ℤ[X]
  | [] => Pi.single 0 1
  | s :: w => step s (nf w)


/-- Zero or positive leading coefficient. -/
def PosOrZero (p : ℤ[X]) : Prop := p = 0 ∨ 0 < p.leadingCoeff

theorem natDegree_sum_of_pos {ι : Type*} (s : Finset ι) (hs : s.Nonempty) (f : ι → ℤ[X])
    (hf : ∀ i ∈ s, 0 < (f i).leadingCoeff) :
    (∑ i ∈ s, f i).natDegree = s.sup' hs (fun i => (f i).natDegree) ∧
      0 < (∑ i ∈ s, f i).leadingCoeff := by
  induction hs using Finset.Nonempty.cons_induction with
  | singleton a => simpa using hf a (by simp)
  | cons a t ha ht ih =>
    have ih' := ih (fun i hi => hf i (Finset.mem_cons_of_mem hi))
    have hfa := hf a (Finset.mem_cons_self a t)
    rw [Finset.sum_cons, Finset.sup'_cons ht]
    set S := ∑ i ∈ t, f i
    have hS := ih'.2
    rcases lt_trichotomy (f a).natDegree S.natDegree with h | h | h
    · rw [natDegree_add_eq_right_of_natDegree_lt h,
        leadingCoeff_add_of_degree_lt (degree_lt_degree h)]
      exact ⟨by rw [ih'.1]; exact (max_eq_right (by rw [← ih'.1]; exact h.le)).symm, hS⟩
    · have hc : (f a).leadingCoeff + S.leadingCoeff ≠ 0 := (add_pos hfa hS).ne'
      have hdeg : (f a).degree = S.degree := by
        rw [degree_eq_natDegree (leadingCoeff_ne_zero.mp hfa.ne'),
          degree_eq_natDegree (leadingCoeff_ne_zero.mp hS.ne'), h]
      refine ⟨?_, ?_⟩
      · have := degree_add_eq_of_leadingCoeff_add_ne_zero hc
        rw [hdeg, max_self] at this
        rw [natDegree_eq_of_degree_eq this, ← ih'.1, h, max_self]
      · rw [leadingCoeff_add_of_degree_eq hdeg hc]; exact add_pos hfa hS
    · rw [natDegree_add_eq_left_of_natDegree_lt h,
        leadingCoeff_add_of_degree_lt' (degree_lt_degree h)]
      exact ⟨by rw [← ih'.1]; exact (max_eq_left h.le).symm, hfa⟩

theorem hX2 : (X ^ 2 - 1 : ℤ[X]).natDegree = 2 ∧ (X ^ 2 - 1 : ℤ[X]).leadingCoeff = 1 := by
  have h : (X ^ 2 - 1 : ℤ[X]) = X ^ 2 - C 1 := by simp
  rw [h]
  exact ⟨natDegree_X_pow_sub_C, leadingCoeff_X_pow_sub_C (by norm_num)⟩

/-- Every entry of `gen s` is zero or has positive leading coefficient, and its degree
raises `len` by at most `2`. -/
theorem gen_entry (s : Fin 2) (i j : Fin 6) :
    gen s i j = 0 ∨
      (0 < (gen s i j).leadingCoeff ∧ (gen s i j).natDegree + len j ≤ len i + 2) := by
  fin_cases s <;> fin_cases i <;> fin_cases j <;>
    simp [gen, len, hX2.1, hX2.2]

theorem hX2ne : (X ^ 2 - 1 : ℤ[X]) ≠ 0 := by
  intro h; have := congrArg natDegree h; rw [hX2.1] at this; simp at this

/-- The step that raises `deg + len` by exactly `2`: the ascent, or the descent's self term. -/
def reachJ : Fin 2 → Fin 6 → Fin 6
  | 0, 0 => 1 | 0, 1 => 1 | 0, 2 => 3 | 0, 3 => 3 | 0, 4 => 5 | 0, 5 => 5
  | 1, 0 => 2 | 1, 1 => 4 | 1, 2 => 2 | 1, 3 => 5 | 1, 4 => 4 | 1, 5 => 5

/-- From every basis element some step raises `deg + len` by exactly `2`. -/
theorem gen_reach (s : Fin 2) (i : Fin 6) :
    gen s i (reachJ s i) ≠ 0 ∧ (gen s i (reachJ s i)).natDegree + len (reachJ s i) = len i + 2 := by
  fin_cases s <;> fin_cases i <;> simp [reachJ, gen, len, hX2.1, hX2ne]

/-- The invariant: entries are zero or positive-leading, `deg + len ≤ 2L`, with equality
somewhere. -/
def Good (v : Fin 6 → ℤ[X]) (L : ℕ) : Prop :=
  (∀ i, PosOrZero (v i)) ∧ (∀ i, v i ≠ 0 → (v i).natDegree + len i ≤ 2 * L) ∧
    ∃ i, v i ≠ 0 ∧ (v i).natDegree + len i = 2 * L

theorem len_le (j : Fin 6) : len j ≤ 3 := by fin_cases j <;> simp [len]

theorem term_facts {v : Fin 6 → ℤ[X]} {L : ℕ} (hv : Good v L) (s : Fin 2) (i j : Fin 6)
    (h : v i * gen s i j ≠ 0) :
    0 < (v i * gen s i j).leadingCoeff ∧
      (v i * gen s i j).natDegree + len j ≤ 2 * L + 2 := by
  have hvi : v i ≠ 0 := fun h0 => h (by rw [h0, zero_mul])
  have hgi : gen s i j ≠ 0 := fun h0 => h (by rw [h0, mul_zero])
  have p1 := (hv.1 i).resolve_left hvi
  rcases gen_entry s i j with h0 | ⟨p2, hd⟩
  · exact absurd h0 hgi
  have hm : (v i).leadingCoeff * (gen s i j).leadingCoeff ≠ 0 := (mul_pos p1 p2).ne'
  refine ⟨by rw [leadingCoeff_mul' hm]; exact mul_pos p1 p2, ?_⟩
  rw [natDegree_mul' hm]
  have := hv.2.1 i hvi
  omega

theorem good_step {v : Fin 6 → ℤ[X]} {L : ℕ} (hv : Good v L) (s : Fin 2) :
    Good (step s v) (L + 1) := by
  have hsum : ∀ j, step s v j =
      ∑ i ∈ Finset.univ.filter (fun i => v i * gen s i j ≠ 0), v i * gen s i j := by
    intro j
    rw [step, Finset.sum_filter]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    by_cases h : v i * gen s i j ≠ 0
    · rw [if_pos h]
    · rw [if_neg h]; exact not_not.mp h
  have hpos : ∀ j, ∀ i ∈ Finset.univ.filter (fun i => v i * gen s i j ≠ 0),
      0 < (v i * gen s i j).leadingCoeff := by
    intro j i hi
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
    exact (term_facts hv s i j hi).1
  refine ⟨?_, ?_, ?_⟩
  · intro j
    rcases (Finset.univ.filter (fun i => v i * gen s i j ≠ 0)).eq_empty_or_nonempty with he | hne
    · left; rw [hsum j, he, Finset.sum_empty]
    · right; rw [hsum j]; exact (natDegree_sum_of_pos _ hne _ (hpos j)).2
  · intro j hj
    rcases (Finset.univ.filter (fun i => v i * gen s i j ≠ 0)).eq_empty_or_nonempty with he | hne
    · exact absurd (by rw [hsum j, he, Finset.sum_empty]) hj
    · rw [hsum j, (natDegree_sum_of_pos _ hne _ (hpos j)).1]
      have key : ∀ i ∈ Finset.univ.filter (fun i => v i * gen s i j ≠ 0),
          (v i * gen s i j).natDegree ≤ 2 * (L + 1) - len j := by
        intro i hi
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
        have := (term_facts hv s i j hi).2
        omega
      have hle := Finset.sup'_le hne _ key
      obtain ⟨i0, hi0⟩ := hne
      have hi0' := hi0
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi0'
      have hlen := (term_facts hv s i0 j hi0').2
      omega
  · obtain ⟨i, hvi, heq⟩ := hv.2.2
    obtain ⟨hg, hgd⟩ := gen_reach s i
    generalize reachJ s i = j at hg hgd
    have p1 := (hv.1 i).resolve_left hvi
    have p2 : 0 < (gen s i j).leadingCoeff :=
      ((gen_entry s i j).resolve_left hg).1
    have hm : (v i).leadingCoeff * (gen s i j).leadingCoeff ≠ 0 := (mul_pos p1 p2).ne'
    have hterm : v i * gen s i j ≠ 0 := by
      intro h0; have := congrArg leadingCoeff h0
      rw [leadingCoeff_mul' hm, leadingCoeff_zero] at this; exact hm this
    have hin : i ∈ Finset.univ.filter (fun i => v i * gen s i j ≠ 0) :=
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, hterm⟩
    have hne : (Finset.univ.filter (fun i => v i * gen s i j ≠ 0)).Nonempty := ⟨i, hin⟩
    obtain ⟨hdeg, hlc⟩ := natDegree_sum_of_pos _ hne _ (hpos j)
    have hge := Finset.le_sup' (fun k => (v k * gen s k j).natDegree) hin
    have hnz : step s v j ≠ 0 := by
      rw [hsum j]; intro h0; rw [h0, leadingCoeff_zero] at hlc; exact lt_irrefl _ hlc
    refine ⟨j, hnz, ?_⟩
    have hupper : (step s v j).natDegree + len j ≤ 2 * (L + 1) := by
      rw [hsum j, hdeg]
      have key : ∀ k ∈ Finset.univ.filter (fun i => v i * gen s i j ≠ 0),
          (v k * gen s k j).natDegree ≤ 2 * (L + 1) - len j := by
        intro k hk
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
        have := (term_facts hv s k j hk).2
        omega
      have hle := Finset.sup'_le hne _ key
      obtain ⟨i0, hi0⟩ := hne
      have hi0' := hi0
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi0'
      have hlen := (term_facts hv s i0 j hi0').2
      omega
    have hlow : 2 * (L + 1) ≤ (step s v j).natDegree + len j := by
      rw [hsum j, hdeg]
      try simp only at hge
      rw [natDegree_mul' hm] at hge
      omega
    omega

theorem good_nf (w : List (Fin 2)) : Good (nf w) w.length := by
  induction w with
  | nil =>
    refine ⟨fun i => ?_, fun i hi => ?_, ⟨0, by simp [nf], by simp [nf, len]⟩⟩
    · by_cases h : i = 0
      · subst h; right; simp [nf]
      · left; simp [nf, h]
    · by_cases h : i = 0
      · subst h; simp [nf, len]
      · exact absurd (by simp [nf, h]) hi
  | cons s w ih =>
    have := good_step ih s
    simpa [nf, List.length_cons, Nat.mul_succ] using this

/-- The Markov trace `tr_M(T_u)` (`z = q³/(q²+1)`) scaled by `q(q²+1)²`:
`1 ↦ q(q²+1)²`, `s ↦ q⁴(q²+1)`, length-two ↦ `q⁷`, `s₀s₁s₀ ↦ q⁸ + q⁴`. -/
noncomputable def tau : Fin 6 → ℤ[X]
  | 0 => X ^ 5 + 2 * X ^ 3 + X | 1 => X ^ 6 + X ^ 4 | 2 => X ^ 6 + X ^ 4
  | 3 => X ^ 7 | 4 => X ^ 7 | 5 => X ^ 8 + X ^ 4

theorem tau_deg (u : Fin 6) : (tau u).natDegree = len u + 5 := by
  fin_cases u <;> simp only [tau, len, Nat.reduceAdd] <;>
    refine natDegree_eq_of_le_of_coeff_ne_zero (by compute_degree) ?_ <;>
    simp [coeff_X_pow, coeff_X]

theorem tau_monic (u : Fin 6) : (tau u).Monic := by
  rw [Monic, leadingCoeff, tau_deg]
  fin_cases u <;> simp [tau, len, coeff_X_pow, coeff_X]

/-- **Degree of the trace of a positive word.** For every positive word `w` in the two
generators of `H₃(q)`, the scaled Markov trace `∑ᵤ nf w u · tau u`
(`= q^(ℓ+1)(q²+1)² tr_M(T_w)`) has positive leading coefficient and degree
`2 ℓ(w) + 5`; equivalently `deg_q tr_M(T_w) = ℓ(w)`, the crossing count. -/
theorem trace_degree (w : List (Fin 2)) :
    0 < (∑ u, nf w u * tau u).leadingCoeff ∧
      (∑ u, nf w u * tau u).natDegree = 2 * w.length + 5 := by
  have hv := good_nf w
  set L := w.length
  have hsum : (∑ u, nf w u * tau u) =
      ∑ u ∈ Finset.univ.filter (fun u => nf w u ≠ 0), nf w u * tau u := by
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl (fun u _ => ?_)
    by_cases h : nf w u ≠ 0
    · rw [if_pos h]
    · rw [if_neg h, not_not.mp h, zero_mul]
  have hfacts : ∀ u, nf w u ≠ 0 → 0 < (nf w u * tau u).leadingCoeff ∧
      (nf w u * tau u).natDegree = (nf w u).natDegree + len u + 5 := by
    intro u hu
    have p1 := (hv.1 u).resolve_left hu
    have p2 : (tau u).leadingCoeff = 1 := tau_monic u
    have hm : (nf w u).leadingCoeff * (tau u).leadingCoeff ≠ 0 := by
      rw [p2, mul_one]; exact p1.ne'
    refine ⟨by rw [leadingCoeff_mul' hm, p2, mul_one]; exact p1, ?_⟩
    rw [natDegree_mul' hm, tau_deg]; omega
  have hpos : ∀ u ∈ Finset.univ.filter (fun u => nf w u ≠ 0),
      0 < (nf w u * tau u).leadingCoeff := by
    intro u hu
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hu
    exact (hfacts u hu).1
  obtain ⟨i, hi, heq⟩ := hv.2.2
  have hin : i ∈ Finset.univ.filter (fun u => nf w u ≠ 0) :=
    Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩
  have hne : (Finset.univ.filter (fun u => nf w u ≠ 0)).Nonempty := ⟨i, hin⟩
  obtain ⟨hdeg, hlc⟩ := natDegree_sum_of_pos _ hne _ hpos
  rw [hsum]
  refine ⟨hlc, ?_⟩
  rw [hdeg]
  apply le_antisymm
  · apply Finset.sup'_le
    intro u hu
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hu
    rw [(hfacts u hu).2]
    have := hv.2.1 u hu
    omega
  · have hge := Finset.le_sup' (fun u => (nf w u * tau u).natDegree) hin
    try simp only at hge
    rw [(hfacts i hi).2] at hge
    omega

end QOU.LeastAction.PositiveWordDegree
