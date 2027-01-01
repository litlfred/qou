import QOU.StandardModel.TermAddresses
import QOU.StandardModel.IsospinFromStrands
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.LinearCombination

/-!
# Lists of terms for masses, binding, alpha decay and the fine-structure constant

An observable `O` of clusters is the sum of its cell terms, and the cell terms are unique. Each part below
starts from what is assumed about one observable and lists the clusters that can carry a term.

* `elementary_mass_list`: the pairs of matter positions that can carry a mass term with no Higgs doublet,
  with one, and the pairs of two doublets with two.
* `link_two`, `link_three`: a mass read from a link that adds up over split parts.
* `binding_list`: a sum over cells, each seeing only its own neighbourhood.
* `cap_term`, `cap_term_four`: the terms that a cap on the bonds of one site makes.
* `release_list`: the energy released when a nucleus breaks into two parts.
* `odd_loop`: a charge loop with an odd number of photons gives nothing.
* `term_lists`: the bundled statement.
-/

set_option autoImplicit false

open Finset

namespace QOU.StandardModel.TermLists

open QOU.Core.CellExpansion QOU.StandardModel.StrandGrid QOU.StandardModel.IsospinFromStrands

/-! ## Masses -/

/-- **The elementary mass terms.** Without a Higgs doublet only the position `(0, 0)` pairs with itself.
With one doublet there are four pairs: up quark, down quark, electron, neutrino. Two weak doublets that need
two Higgs doublets: only the lepton doublet with itself. -/
theorem elementary_mass_list :
    (∀ p p' : Position, Matter p → Matter p' →
      ((ColourFree p p' ∧ ¬ Doublet p p' ∧ y6 p + y6 p' = 0) ↔ p = (0, 0) ∧ p' = (0, 0))) ∧
    (∀ p p' : Position, Matter p → Matter p' → p.2 = 1 → p'.2 ≠ 1 →
      ((ColourFree p p' ∧ (y6 p + y6 p' = 3 ∨ y6 p + y6 p' = -3)) ↔
        (p = (1, 1) ∧ p' = (2, 0)) ∨ (p = (1, 1) ∧ p' = (2, 2)) ∨
          (p = (3, 1) ∧ p' = (0, 0)) ∨ (p = (3, 1) ∧ p' = (0, 2)))) ∧
    (∀ p p' : Position, Matter p → Matter p' → p.2 = 1 → p'.2 = 1 →
      ((ColourFree p p' ∧ (y6 p + y6 p' = 6 ∨ y6 p + y6 p' = 0 ∨ y6 p + y6 p' = -6)) ↔
        p = (3, 1) ∧ p' = (3, 1))) := by
  set_option synthInstance.maxSize 512 in
  set_option synthInstance.maxHeartbeats 200000 in
  exact ⟨by decide, by decide, by decide⟩

section Links

variable {ι : Type*} [DecidableEq ι] {M : Type*} [AddCommGroup M]

/-- **A link of two components**: one term for each component and one for the pair. -/
theorem link_two (O : Finset ι → M) (h0 : O ∅ = 0) {a b : ι} (hab : a ≠ b) :
    O {a, b} = O {a} + O {b} + cellTerm O {a, b} := by
  have h := sum_cellTerm O {a, b}
  have hs : ∀ x, cellTerm O {x} = O {x} := fun x => by
    have := sum_cellTerm O {x}
    rw [show ({x} : Finset ι) = insert x ∅ from rfl, sum_powerset_insert (notMem_empty x)] at this
    simpa [cellTerm_empty, h0] using this
  rw [show ({a, b} : Finset ι) = insert a {b} from rfl, sum_powerset_insert (by simpa using hab),
    show ({b} : Finset ι) = insert b ∅ from rfl, sum_powerset_insert (notMem_empty b),
    sum_powerset_insert (notMem_empty b)] at h
  simp only [powerset_empty, sum_singleton, cellTerm_empty, h0, zero_add, insert_empty_eq, hs] at h
  rw [← h]; abel

/-- **Three components, unlinked in pairs**: one term for each component and one for all three, and no
term for a pair. The hypothesis is that the quantity adds up over two unlinked components. -/
theorem link_three (O : Finset ι → M) (h0 : O ∅ = 0) {a b c : ι} (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) (sab : O {a, b} = O {a} + O {b}) (sac : O {a, c} = O {a} + O {c})
    (sbc : O {b, c} = O {b} + O {c}) :
    O {a, b, c} = O {a} + O {b} + O {c} + cellTerm O {a, b, c} ∧
      cellTerm O {a, b} = 0 ∧ cellTerm O {a, c} = 0 ∧ cellTerm O {b, c} = 0 := by
  have p : ∀ {x y : ι}, x ≠ y → O {x, y} = O {x} + O {y} → cellTerm O {x, y} = 0 := fun hxy h => by
    have := link_two O h0 hxy
    rw [h] at this
    simpa using this
  have s : ∀ x, cellTerm O {x} = O {x} := fun x => by
    have := sum_cellTerm O {x}
    rw [show ({x} : Finset ι) = insert x ∅ from rfl, sum_powerset_insert (notMem_empty x)] at this
    simpa [cellTerm_empty, h0] using this
  refine ⟨?_, p hab sab, p hac sac, p hbc sbc⟩
  have h := sum_cellTerm O {a, b, c}
  rw [show ({a, b, c} : Finset ι) = insert a (insert b (insert c ∅)) from rfl,
    sum_powerset_insert (by simp [hab, hac])] at h
  simp only [sum_powerset_insert (show b ∉ insert c ∅ by simp [hbc]),
    sum_powerset_insert (notMem_empty c)] at h
  simp only [powerset_empty, sum_singleton, cellTerm_empty, h0, zero_add, insert_empty_eq, s,
    p hab sab, p hac sac, p hbc sbc, add_zero] at h
  rw [show ({a, b, c} : Finset ι) = insert a (insert b {c}) from rfl, ← h]; abel

end Links

/-! ## Binding -/

section Binding

variable {ι : Type*} [DecidableEq ι] {M : Type*} [AddCommGroup M]

/-- A sum over cells: the cell `c` counts when all its sites are present, and its weight may depend on the
sites present in its neighbourhood `N c`. -/
def localSum (C : Finset (Finset ι)) (N : Finset ι → Finset ι) (g : Finset ι → Finset ι → M)
    (X : Finset ι) : M := ∑ c ∈ C, if c ⊆ X then g c (X ∩ N c) else 0

/-- The term that one cell puts on `T`. -/
theorem cell_part (N : Finset ι → Finset ι) (g : Finset ι → Finset ι → M) {c : Finset ι}
    (hc : c ⊆ N c) (T : Finset ι) :
    cellTerm (fun X => if c ⊆ X then g c (X ∩ N c) else 0) T =
      if c ⊆ T ∧ T ⊆ N c then ∑ U ∈ T.powerset.filter (c ⊆ ·), ((-1 : ℤ) ^ #(T \ U)) • g c U else 0 := by
  have e : (fun X => if c ⊆ X then g c (X ∩ N c) else 0) =
      fun X => (fun Y => if c ⊆ Y then g c Y else 0) (X ∩ N c) := by
    funext X
    have : c ⊆ X ∩ N c ↔ c ⊆ X := by rw [subset_inter_iff]; exact ⟨fun h => h.1, fun h => ⟨h, hc⟩⟩
    simp only [this]
  by_cases hT : T ⊆ N c
  · by_cases hcT : c ⊆ T
    · rw [if_pos ⟨hcT, hT⟩, cellTerm, sum_filter]
      refine sum_congr rfl fun U hU => ?_
      rw [inter_eq_left.2 ((mem_powerset.1 hU).trans hT)]
      split_ifs <;> simp
    · rw [if_neg fun h => hcT h.1, cellTerm]
      refine sum_eq_zero fun U hU => ?_
      rw [if_neg fun h => hcT (h.trans (mem_powerset.1 hU)), smul_zero]
  · rw [e, if_neg fun h => hT h.2]
    exact cellTerm_restrict_eq_zero (fun Y => if c ⊆ Y then g c Y else 0) _ hT

/-- **The complete list for a sum over cells.** The observable is the sum of its terms over clusters, and
the term of a cluster `T` is a finite sum over the cells `c` with `c ⊆ T ⊆ N c`. So a cluster that lies in no
neighbourhood `N c` has no term. If the weight of every cell stays the same on the sites of `T`, the term is
that weight when `T` is a cell, and zero otherwise. -/
theorem binding_list (C : Finset (Finset ι)) (N : Finset ι → Finset ι) (g : Finset ι → Finset ι → M)
    (hN : ∀ c ∈ C, c ⊆ N c) :
    (∀ X, localSum C N g X = ∑ T ∈ X.powerset, cellTerm (localSum C N g) T) ∧
    (∀ T, cellTerm (localSum C N g) T = ∑ c ∈ C.filter (fun c => c ⊆ T ∧ T ⊆ N c),
      ∑ U ∈ T.powerset.filter (c ⊆ ·), ((-1 : ℤ) ^ #(T \ U)) • g c U) ∧
    (∀ T, (∀ c ∈ C, ¬ T ⊆ N c) → cellTerm (localSum C N g) T = 0) ∧
    (∀ T, (∀ c ∈ C, c ⊆ T → T ⊆ N c → ∀ U, c ⊆ U → U ⊆ T → g c U = g c c) →
      cellTerm (localSum C N g) T = if T ∈ C then g T T else 0) := by
  have h2 : ∀ T, cellTerm (localSum C N g) T = ∑ c ∈ C.filter (fun c => c ⊆ T ∧ T ⊆ N c),
      ∑ U ∈ T.powerset.filter (c ⊆ ·), ((-1 : ℤ) ^ #(T \ U)) • g c U := fun T => by
    unfold localSum
    rw [cellTerm_finset_sum C (fun c X => if c ⊆ X then g c (X ∩ N c) else 0), sum_filter]
    exact sum_congr rfl fun c hc => cell_part N g (hN c hc) T
  refine ⟨fun X => (sum_cellTerm _ X).symm, h2, fun T hT => ?_, fun T hT => ?_⟩
  · rw [h2, filter_eq_empty_iff.2, sum_empty]
    exact fun c hc h => hT c hc h.2
  · rw [h2]
    have : ∀ c ∈ C.filter (fun c => c ⊆ T ∧ T ⊆ N c),
        ∑ U ∈ T.powerset.filter (c ⊆ ·), ((-1 : ℤ) ^ #(T \ U)) • g c U = if c = T then g c c else 0 := by
      intro c hc
      obtain ⟨hC, hcT, hTN⟩ := mem_filter.1 hc
      rw [sum_congr rfl fun U hU => by
        rw [hT c hC hcT hTN U (mem_filter.1 hU).2 (mem_powerset.1 (mem_filter.1 hU).1)], ← sum_smul,
        sum_sign_lower hcT]
      split_ifs <;> simp
    rw [sum_congr rfl this, sum_ite_eq']
    by_cases hTC : T ∈ C
    · rw [if_pos (mem_filter.2 ⟨hTC, Subset.rfl, hN T hTC⟩), if_pos hTC]
    · rw [if_neg fun h => hTC (mem_filter.1 h).1, if_neg hTC]

/-- **One capped site.** Let the value on a centre `v` with `k` neighbours present be `f k`, and zero
without the centre. The term on the centre and a set `B` of neighbours is the alternating binomial sum of
`f`. -/
theorem cap_term (f : ℕ → M) {v : ι} {B : Finset ι} (hv : v ∉ B) :
    cellTerm (fun X => if v ∈ X then f #(X.erase v) else 0) (insert v B) =
      ∑ k ∈ range (#B + 1), (#B).choose k • ((-1 : ℤ) ^ (#B - k)) • f k := by
  rw [cellTerm, sum_powerset_insert hv, ← sum_powerset_apply_card (fun k => ((-1 : ℤ) ^ (#B - k)) • f k)]
  rw [sum_eq_zero (s := B.powerset), zero_add]
  · refine sum_congr rfl fun T hT => ?_
    have hT' := mem_powerset.1 hT
    have hvT : v ∉ T := fun h => hv (hT' h)
    have e : insert v B \ insert v T = B \ T := by
      ext x; simp only [mem_sdiff, mem_insert]
      constructor
      · rintro ⟨h | h, k⟩
        · exact absurd (Or.inl h) k
        · exact ⟨h, fun hx => k (Or.inr hx)⟩
      · rintro ⟨h, k⟩
        exact ⟨Or.inr h, fun hx => hx.elim (fun e => hv (e ▸ h)) k⟩
    rw [if_pos (mem_insert_self v T), erase_insert hvT, e, card_sdiff_of_subset hT']
  · intro T hT
    rw [if_neg fun h => hv (mem_powerset.1 hT h), smul_zero]

/-- **The cap makes terms on five sites.** If up to three neighbours each count fully, `f k = k • w`, the
term on a centre with two or three neighbours is zero, and with four it is the shortfall `f 4 - 4 • w`. -/
theorem cap_term_four (f : ℕ → M) (w : M) (h : ∀ k ≤ 3, f k = k • w) {v : ι} {B : Finset ι}
    (hv : v ∉ B) :
    ((#B = 2 ∨ #B = 3) → cellTerm (fun X => if v ∈ X then f #(X.erase v) else 0) (insert v B) = 0) ∧
    (#B = 4 → cellTerm (fun X => if v ∈ X then f #(X.erase v) else 0) (insert v B) = f 4 - 4 • w) := by
  have h0 : f 0 = 0 := by simpa using h 0 (by norm_num)
  have h1 := h 1 (by norm_num)
  have h2 := h 2 (by norm_num)
  have h3 := h 3 (by norm_num)
  refine ⟨?_, fun hB => ?_⟩
  · rintro (hB | hB)
    all_goals rw [cap_term f hv, hB]
    all_goals
      simp [sum_range_succ, Nat.choose, h1, h2, h3, h0]
      try abel
  · rw [cap_term f hv, hB]
    simp [sum_range_succ, Nat.choose, h1, h2, h3, h0]
    abel

end Binding

/-! ## Alpha decay -/

section Decay

variable {ι : Type*} [DecidableEq ι] {M : Type*} [AddCommGroup M]

/-- **The list for the energy released.** A nucleus `X = A ∪ D` breaks into the alpha particle `A` and the
rest `D`, and the two may settle from their places in `X` to the bindings `a` and `b`. The energy released is
minus the sum of the terms on clusters that meet both parts, plus the energies of settling. -/
theorem release_list (B : Finset ι → M) (h0 : B ∅ = 0) {A D : Finset ι} (hd : Disjoint A D) (a b : M) :
    a + b - B (A ∪ D) =
      -(∑ T ∈ (A ∪ D).powerset.filter (fun T => (T ∩ A).Nonempty ∧ (T ∩ D).Nonempty), cellTerm B T)
        + ((a - B A) + (b - B D)) := by
  have hA := sum_cellTerm B A
  have hD := sum_cellTerm B D
  have hX := sum_cellTerm B (A ∪ D)
  have hE : cellTerm B ∅ = 0 := by rw [cellTerm_empty, h0]
  have split : ∑ T ∈ (A ∪ D).powerset, cellTerm B T =
      ∑ T ∈ (A ∪ D).powerset.filter (fun T => (T ∩ A).Nonempty ∧ (T ∩ D).Nonempty), cellTerm B T +
        (∑ T ∈ A.powerset, cellTerm B T + ∑ T ∈ D.powerset, cellTerm B T) := by
    rw [← sum_filter_add_sum_filter_not (A ∪ D).powerset
      (fun T => (T ∩ A).Nonempty ∧ (T ∩ D).Nonempty)]
    congr 1
    have u : (A ∪ D).powerset.filter (fun T => ¬ ((T ∩ A).Nonempty ∧ (T ∩ D).Nonempty)) =
        A.powerset ∪ D.powerset := by
      ext T
      simp only [mem_filter, mem_powerset, mem_union, not_and_or, not_nonempty_iff_eq_empty]
      constructor
      · rintro ⟨hT, h | h⟩
        · right; intro x hx
          rcases mem_union.1 (hT hx) with k | k
          · exact absurd (mem_inter.2 ⟨hx, k⟩) (by rw [h]; exact notMem_empty x)
          · exact k
        · left; intro x hx
          rcases mem_union.1 (hT hx) with k | k
          · exact k
          · exact absurd (mem_inter.2 ⟨hx, k⟩) (by rw [h]; exact notMem_empty x)
      · rintro (h | h)
        · exact ⟨h.trans subset_union_left, Or.inr
            (disjoint_iff_inter_eq_empty.1 (hd.mono_left h))⟩
        · exact ⟨h.trans subset_union_right, Or.inl
            (disjoint_iff_inter_eq_empty.1 (hd.symm.mono_left h))⟩
    have i : A.powerset ∩ D.powerset = {∅} := by
      ext T
      simp only [mem_inter, mem_powerset, mem_singleton]
      constructor
      · rintro ⟨h, k⟩
        exact subset_empty.1 ((subset_inter h k).trans (disjoint_iff_inter_eq_empty.1 hd).le)
      · rintro rfl; exact ⟨empty_subset _, empty_subset _⟩
    rw [u, ← sum_union_inter, i, sum_singleton, hE, add_zero]
  rw [hA, hD, hX] at split
  rw [split]; abel

/-- The electric part of the list: one pair for each proton of the alpha particle and each of the rest. With
two protons among `Z` this is `2 (Z - 2)`. -/
theorem release_pairs {A D : Finset ι} (hd : Disjoint A D) (hA : #A = 2) :
    #((A ∪ D).powersetCard 2) = #(A.powersetCard 2) + #(D.powersetCard 2) + 2 * (#(A ∪ D) - 2) := by
  simp only [card_powersetCard, card_union_of_disjoint hd, hA]
  have : ∀ n : ℕ, (2 + n).choose 2 = 1 + n.choose 2 + 2 * n := fun n => by
    rw [add_comm, Nat.choose_succ_succ' (n + 1) 1, Nat.choose_succ_succ' n 1]
    simp; ring
  rw [this]; simp

end Decay

/-! ## The fine-structure constant -/

section Loops

variable {ι : Type*} {R : Type*} [CommRing R] [IsAddTorsionFree R]

/-- **A loop with an odd number of photons gives nothing.** Let `c` exchange each state with its
antiparticle: the charge `Q` changes sign and the weight `w` of the loop, which may depend on the mass,
does not. Then the sum of `w Q ^ k` over the states is zero for odd `k`. -/
theorem odd_loop (S : Finset ι) (c : ι → ι) (hc : ∀ s ∈ S, c s ∈ S) (hcc : ∀ s ∈ S, c (c s) = s)
    (Q w : ι → R) (hQ : ∀ s ∈ S, Q (c s) = -Q s) (hw : ∀ s ∈ S, w (c s) = w s) {k : ℕ} (hk : Odd k) :
    ∑ s ∈ S, w s * Q s ^ k = 0 := by
  have h : ∑ s ∈ S, w s * Q s ^ k = ∑ s ∈ S, -(w s * Q s ^ k) :=
    sum_nbij' c c hc hc hcc hcc fun s hs => by rw [hQ s hs, hw s hs, hk.neg_pow]; ring
  rw [sum_neg_distrib] at h
  exact self_eq_neg.1 h

/-- **The list at a given order.** A closed diagram with loops `l` of `k l` photon ends gives a product of
loop sums. It vanishes as soon as one `k l` is odd. -/
theorem loops_even {κ : Type*} (l : Finset κ) (k : κ → ℕ) (S : Finset ι) (c : ι → ι)
    (hc : ∀ s ∈ S, c s ∈ S) (hcc : ∀ s ∈ S, c (c s) = s) (Q : ι → R) (w : κ → ι → R)
    (hQ : ∀ s ∈ S, Q (c s) = -Q s) (hw : ∀ i, ∀ s ∈ S, w i (c s) = w i s) (h : ∃ i ∈ l, Odd (k i)) :
    ∏ i ∈ l, ∑ s ∈ S, w i s * Q s ^ k i = 0 := by
  obtain ⟨i, hi, ho⟩ := h
  exact prod_eq_zero hi (odd_loop S c hc hcc Q (w i) hQ (hw i) ho)

end Loops

/-- The sum of the `k`-th power of six times the charge over the sixteen states of one generation. The
positions `(1, 1)` and `(3, 1)` are doublets, with `t = 1` and `t = -1`. -/
def chargePower (k : ℕ) : ℤ :=
  1 * charge6 (0, 0) 0 ^ k + 1 * charge6 (0, 2) 0 ^ k + 3 * (charge6 (1, 1) 1 ^ k + charge6 (1, 1) (-1) ^ k) +
    3 * charge6 (2, 0) 0 ^ k + 3 * charge6 (2, 2) 0 ^ k +
      1 * (charge6 (3, 1) 1 ^ k + charge6 (3, 1) (-1) ^ k)

/-- **The charge sums of one generation.** Odd powers cancel. The second power gives `192 = 36 · 16/3` and
the fourth `4224 = 6⁴ · 88/27`. -/
theorem charge_sums : (∀ k, Odd k → chargePower k = 0) ∧ chargePower 2 = 192 ∧ chargePower 4 = 4224 := by
  have a : charge6 (0, 0) 0 = 0 := by decide
  have b : charge6 (0, 2) 0 = 6 := by decide
  have c : charge6 (1, 1) 1 = 4 := by decide
  have d : charge6 (1, 1) (-1) = -2 := by decide
  have e : charge6 (2, 0) 0 = -4 := by decide
  have f : charge6 (2, 2) 0 = 2 := by decide
  have g : charge6 (3, 1) 1 = 0 := by decide
  have h : charge6 (3, 1) (-1) = -6 := by decide
  refine ⟨fun k hk => ?_, ?_, ?_⟩
  · rw [chargePower, a, b, c, d, e, f, g, h, hk.neg_pow, hk.neg_pow, hk.neg_pow,
      zero_pow hk.pos.ne']
    ring
  · rw [chargePower, a, b, c, d, e, f, g, h]; norm_num
  · rw [chargePower, a, b, c, d, e, f, g, h]; norm_num

/-- **The lists of terms.** Elementary masses; links of two and of three components; a sum over cells;
the cap on one site; the energy released in a decay into two parts; loops of charge. -/
theorem term_lists {ι : Type*} [DecidableEq ι] {M : Type*} [AddCommGroup M] {R : Type*} [CommRing R]
    [IsAddTorsionFree R] :
    ((∀ p p' : Position, Matter p → Matter p' →
      ((ColourFree p p' ∧ ¬ Doublet p p' ∧ y6 p + y6 p' = 0) ↔ p = (0, 0) ∧ p' = (0, 0))) ∧
    (∀ p p' : Position, Matter p → Matter p' → p.2 = 1 → p'.2 ≠ 1 →
      ((ColourFree p p' ∧ (y6 p + y6 p' = 3 ∨ y6 p + y6 p' = -3)) ↔
        (p = (1, 1) ∧ p' = (2, 0)) ∨ (p = (1, 1) ∧ p' = (2, 2)) ∨
          (p = (3, 1) ∧ p' = (0, 0)) ∨ (p = (3, 1) ∧ p' = (0, 2)))) ∧
    (∀ p p' : Position, Matter p → Matter p' → p.2 = 1 → p'.2 = 1 →
      ((ColourFree p p' ∧ (y6 p + y6 p' = 6 ∨ y6 p + y6 p' = 0 ∨ y6 p + y6 p' = -6)) ↔
        p = (3, 1) ∧ p' = (3, 1)))) ∧
    (∀ (O : Finset ι → M), O ∅ = 0 → ∀ {a b : ι}, a ≠ b →
      O {a, b} = O {a} + O {b} + cellTerm O {a, b} ∧ ∀ {c : ι}, a ≠ c → b ≠ c →
        O {a, b} = O {a} + O {b} → O {a, c} = O {a} + O {c} → O {b, c} = O {b} + O {c} →
          O {a, b, c} = O {a} + O {b} + O {c} + cellTerm O {a, b, c} ∧
            cellTerm O {a, b} = 0 ∧ cellTerm O {a, c} = 0 ∧ cellTerm O {b, c} = 0) ∧
    (∀ (C : Finset (Finset ι)) (N : Finset ι → Finset ι) (g : Finset ι → Finset ι → M),
      (∀ c ∈ C, c ⊆ N c) →
      (∀ X, localSum C N g X = ∑ T ∈ X.powerset, cellTerm (localSum C N g) T) ∧
      (∀ T, cellTerm (localSum C N g) T = ∑ c ∈ C.filter (fun c => c ⊆ T ∧ T ⊆ N c),
        ∑ U ∈ T.powerset.filter (c ⊆ ·), ((-1 : ℤ) ^ #(T \ U)) • g c U) ∧
      (∀ T, (∀ c ∈ C, ¬ T ⊆ N c) → cellTerm (localSum C N g) T = 0) ∧
      (∀ T, (∀ c ∈ C, c ⊆ T → T ⊆ N c → ∀ U, c ⊆ U → U ⊆ T → g c U = g c c) →
        cellTerm (localSum C N g) T = if T ∈ C then g T T else 0)) ∧
    (∀ (f : ℕ → M) (w : M), (∀ k ≤ 3, f k = k • w) → ∀ {v : ι} {B : Finset ι}, v ∉ B →
      ((#B = 2 ∨ #B = 3) → cellTerm (fun X => if v ∈ X then f #(X.erase v) else 0) (insert v B) = 0) ∧
      (#B = 4 → cellTerm (fun X => if v ∈ X then f #(X.erase v) else 0) (insert v B) = f 4 - 4 • w)) ∧
    (∀ (B : Finset ι → M), B ∅ = 0 → ∀ {A D : Finset ι}, Disjoint A D →
      (∀ a b : M, a + b - B (A ∪ D) =
        -(∑ T ∈ (A ∪ D).powerset.filter (fun T => (T ∩ A).Nonempty ∧ (T ∩ D).Nonempty), cellTerm B T)
          + ((a - B A) + (b - B D))) ∧
      (#A = 2 → #((A ∪ D).powersetCard 2) =
        #(A.powersetCard 2) + #(D.powersetCard 2) + 2 * (#(A ∪ D) - 2))) ∧
    (∀ (S : Finset ι) (c : ι → ι), (∀ s ∈ S, c s ∈ S) → (∀ s ∈ S, c (c s) = s) →
      ∀ Q w : ι → R, (∀ s ∈ S, Q (c s) = -Q s) → (∀ s ∈ S, w (c s) = w s) →
        ∀ {k : ℕ}, Odd k → ∑ s ∈ S, w s * Q s ^ k = 0) ∧
    ((∀ k, Odd k → chargePower k = 0) ∧ chargePower 2 = 192 ∧ chargePower 4 = 4224) :=
  ⟨elementary_mass_list,
    fun O h0 _ _ hab => ⟨link_two O h0 hab, fun hac hbc => link_three O h0 hab hac hbc⟩,
    fun C N g hN => binding_list C N g hN,
    fun f w h _ _ hv => cap_term_four f w h hv,
    fun B h0 _ _ hd => ⟨release_list B h0 hd, release_pairs hd⟩,
    fun S c hc hcc Q w hQ hw _ hk => odd_loop S c hc hcc Q w hQ hw hk, charge_sums⟩

end QOU.StandardModel.TermLists
