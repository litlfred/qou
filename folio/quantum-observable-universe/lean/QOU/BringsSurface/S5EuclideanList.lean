import QOU.BringsSurface.S5EuclideanSignatures

/-!
# `QOU.BringsSurface.S5EuclideanList` — from a product-one list to a Euclidean generating vector

Thread "Close the Bring surface gaps", stage 3 of the hypermap port (bean `qou-gu23`).

`MathlibExt.VoltageGenusZero.genus0_product_one` turns a genus-0 voltage system into a list of
monodromy values whose product is `1` and which generate the holonomy group. The hypothesis
`hMono` of `S5EuclideanSignatures.s5_least_genus_four_of_monodromy` asks for a generating vector
in one of the four Euclidean signatures. This file does the group-theoretic bookkeeping between
the two: drop the trivial values, then rotate (and, for `(2,3,6)`, reverse and invert) the list
so that the orders appear in the order the signature lists them.

* `egv_of_list`: a product-one list of `S₅` that generates `S₅`, whose non-trivial values have
  orders `{2,2,2,2}`, `{3,3,3}`, `{2,4,4}` or `{2,3,6}` as a multiset, is a Euclidean generating
  vector.
* `not_euclidean_list`: so no such list exists (by `no_euclidean_generating_vector`).

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.S5EuclideanList

open Equiv QOU.BringsSurface.S5EuclideanSignatures

section General
variable {G : Type*} [Group G]

theorem prod_filter_ne_one [DecidableEq G] (L : List G) : (L.filter (· ≠ 1)).prod = L.prod := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    by_cases hx : x = 1
    · subst hx; rw [List.filter_cons_of_neg (by simp), List.prod_cons, one_mul, ih]
    · rw [List.filter_cons_of_pos (by simpa using hx), List.prod_cons, List.prod_cons, ih]

theorem closure_filter_ne_one [DecidableEq G] (L : List G) :
    Subgroup.closure {g | g ∈ L.filter (· ≠ 1)} = Subgroup.closure {g | g ∈ L} := by
  apply le_antisymm
  · exact Subgroup.closure_mono fun g hg => List.mem_of_mem_filter hg
  · rw [Subgroup.closure_le]
    intro g hg
    by_cases h1 : g = 1
    · subst h1; exact one_mem _
    · exact Subgroup.subset_closure (List.mem_filter.2 ⟨hg, by simpa using h1⟩)

theorem rot {a b c : G} (h : a * b * c = 1) : b * c * a = 1 := by
  have : b * c = a⁻¹ := by rw [mul_assoc] at h; exact eq_inv_of_mul_eq_one_right h
  rw [this, inv_mul_cancel]

theorem rev {a b c : G} (h : a * b * c = 1) (ha : a * a = 1) : a * c⁻¹ * b⁻¹ = 1 := by
  have h' : (b * c * a)⁻¹ = 1 := by rw [rot h, inv_one]
  simp only [mul_inv_rev] at h'
  rw [inv_eq_of_mul_eq_one_right ha, ← mul_assoc] at h'
  exact h'

theorem closure_rot (a b c : G) :
    Subgroup.closure ({b, c, a} : Set G) = Subgroup.closure {a, b, c} := by
  congr 1; ext g; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto

theorem closure_rev (a b c : G) :
    Subgroup.closure ({a, c⁻¹, b⁻¹} : Set G) = Subgroup.closure {a, b, c} := by
  apply le_antisymm <;> rw [Subgroup.closure_le]
  · rintro g (rfl | rfl | rfl)
    · exact Subgroup.subset_closure (by simp)
    · exact inv_mem (Subgroup.subset_closure (by simp))
    · exact inv_mem (Subgroup.subset_closure (by simp))
  · rintro g (rfl | rfl | rfl)
    · exact Subgroup.subset_closure (by simp)
    · simpa using inv_mem (Subgroup.subset_closure
        (show g⁻¹ ∈ ({a, c⁻¹, g⁻¹} : Set G) by simp))
    · simpa using inv_mem (Subgroup.subset_closure
        (show g⁻¹ ∈ ({a, g⁻¹, b⁻¹} : Set G) by simp))

theorem pow_of_orderOf {x : G} {n : ℕ} (h : orderOf x = n) : x ^ n = 1 :=
  h ▸ pow_orderOf_eq_one x

theorem sq_of_orderOf {x : G} (h : orderOf x = 2) : x * x = 1 := by
  rw [← pow_two]; exact pow_of_orderOf h

end General

local notation "S5" => Perm (Fin 5)

theorem egv_333 {a b c : S5} (hp : a * b * c = 1)
    (ht : Subgroup.closure ({a, b, c} : Set S5) = ⊤)
    (ha : orderOf a = 3) (hb : orderOf b = 3) (hc : orderOf c = 3) : EuclideanGeneratingVector :=
  Or.inr (Or.inl ⟨a, b, c, pow_of_orderOf ha, pow_of_orderOf hb, pow_of_orderOf hc, hp, ht⟩)

theorem egv_244 {a b c : S5} (hp : a * b * c = 1)
    (ht : Subgroup.closure ({a, b, c} : Set S5) = ⊤)
    (ha : orderOf a = 2) (hb : orderOf b = 4) (hc : orderOf c = 4) : EuclideanGeneratingVector :=
  Or.inr (Or.inr (Or.inl
    ⟨a, b, c, sq_of_orderOf ha, pow_of_orderOf hb, pow_of_orderOf hc, hp, ht⟩))

theorem egv_236 {a b c : S5} (hp : a * b * c = 1)
    (ht : Subgroup.closure ({a, b, c} : Set S5) = ⊤)
    (ha : orderOf a = 2) (hb : orderOf b = 3) (hc : orderOf c = 6) : EuclideanGeneratingVector :=
  Or.inr (Or.inr (Or.inr
    ⟨a, b, c, sq_of_orderOf ha, pow_of_orderOf hb, pow_of_orderOf hc, hp, ht⟩))

/-- A generating `(2,3,6)` triple in either cyclic orientation. -/
theorem egv_236' {a b c : S5} (hp : a * b * c = 1)
    (ht : Subgroup.closure ({a, b, c} : Set S5) = ⊤) (ha : orderOf a = 2)
    (hbc : (orderOf b = 3 ∧ orderOf c = 6) ∨ (orderOf b = 6 ∧ orderOf c = 3)) :
    EuclideanGeneratingVector := by
  rcases hbc with ⟨hb, hc⟩ | ⟨hb, hc⟩
  · exact egv_236 hp ht ha hb hc
  · exact egv_236 (rev hp (sq_of_orderOf ha)) ((closure_rev a b c).trans ht) ha
      (by rw [orderOf_inv]; exact hc) (by rw [orderOf_inv]; exact hb)

/-- **Euclidean bookkeeping.** A product-one generating list of `S₅` whose non-trivial
entries have one of the four Euclidean order multisets is a Euclidean generating vector. -/
theorem egv_of_list (L : List S5) (hp : L.prod = 1)
    (ht : Subgroup.closure {g | g ∈ L} = ⊤)
    (hpat : ((L.filter (· ≠ 1)).map orderOf).Perm [2, 2, 2, 2] ∨
      ((L.filter (· ≠ 1)).map orderOf).Perm [3, 3, 3] ∨
      ((L.filter (· ≠ 1)).map orderOf).Perm [2, 4, 4] ∨
      ((L.filter (· ≠ 1)).map orderOf).Perm [2, 3, 6]) :
    EuclideanGeneratingVector := by
  rw [← prod_filter_ne_one] at hp
  rw [← closure_filter_ne_one] at ht
  generalize L.filter (· ≠ 1) = M at hp ht hpat
  rcases hpat with h | h | h | h
  · have hl := h.length_eq
    simp only [List.length_map, List.length_cons, List.length_nil] at hl
    match M, hl with
    | [a, b, c, d], _ =>
      have ho : ∀ x ∈ [a, b, c, d], orderOf x = 2 := fun x hx => by
        have := h.mem_iff.1 (List.mem_map_of_mem hx); simpa using this
      refine Or.inl ⟨a, b, c, d, sq_of_orderOf (ho a (by simp)), sq_of_orderOf (ho b (by simp)),
        sq_of_orderOf (ho c (by simp)), sq_of_orderOf (ho d (by simp)),
        by simpa [mul_assoc] using hp, by rw [← ht]; congr 1; ext; simp⟩
  all_goals
    have hl := h.length_eq
    simp only [List.length_map, List.length_cons, List.length_nil] at hl
    match M, hl with
    | [a, b, c], _ =>
      have hs := h.sum_eq
      have hma := h.mem_iff.1 (show orderOf a ∈ [a, b, c].map orderOf by simp)
      have hmb := h.mem_iff.1 (show orderOf b ∈ [a, b, c].map orderOf by simp)
      have hmc := h.mem_iff.1 (show orderOf c ∈ [a, b, c].map orderOf by simp)
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons,
        List.not_mem_nil, or_false] at hs hma hmb hmc
      have hp0 : a * b * c = 1 := by simpa [mul_assoc] using hp
      have ht0 : Subgroup.closure ({a, b, c} : Set S5) = ⊤ := by
        rw [← ht]; congr 1; ext; simp
      have hp1 := rot hp0
      have hp2 := rot hp1
      have ht1 : Subgroup.closure ({b, c, a} : Set S5) = ⊤ := (closure_rot a b c).trans ht0
      have ht2 : Subgroup.closure ({c, a, b} : Set S5) = ⊤ := (closure_rot b c a).trans ht1
      first
      | (rcases hma with ha | ha | ha <;> rcases hmb with hb | hb | hb <;>
          rcases hmc with hc | hc | hc <;> first
          | omega
          | exact egv_333 hp0 ht0 ha hb hc)
      | (rcases hma with ha | ha | ha <;> rcases hmb with hb | hb | hb <;>
          rcases hmc with hc | hc | hc <;> first
          | omega
          | exact egv_244 hp0 ht0 ha hb hc
          | exact egv_244 hp1 ht1 hb hc ha
          | exact egv_244 hp2 ht2 hc ha hb)
      | (rcases hma with ha | ha | ha <;> rcases hmb with hb | hb | hb <;>
          rcases hmc with hc | hc | hc <;> first
          | omega
          | exact egv_236' hp0 ht0 ha (by omega)
          | exact egv_236' hp1 ht1 hb (by omega)
          | exact egv_236' hp2 ht2 hc (by omega))

/-- **No Euclidean list.** No product-one list generating `S₅` has non-trivial orders
`{2,2,2,2}`, `{3,3,3}`, `{2,4,4}` or `{2,3,6}`. -/
theorem not_euclidean_list (L : List S5) (hp : L.prod = 1)
    (ht : Subgroup.closure {g | g ∈ L} = ⊤)
    (hpat : ((L.filter (· ≠ 1)).map orderOf).Perm [2, 2, 2, 2] ∨
      ((L.filter (· ≠ 1)).map orderOf).Perm [3, 3, 3] ∨
      ((L.filter (· ≠ 1)).map orderOf).Perm [2, 4, 4] ∨
      ((L.filter (· ≠ 1)).map orderOf).Perm [2, 3, 6]) : False :=
  no_euclidean_generating_vector (egv_of_list L hp ht hpat)

end QOU.BringsSurface.S5EuclideanList
