/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.DominantPermutation
import Mathlib.Algebra.Algebra.Subalgebra.Lattice

set_option autoImplicit false

/-!
# Mixed Jacobi–Trudi determinants span the products

Let `h`, `hs` be sequences in a commutative algebra with value `1` at `0` and `0` at negative integers.
Every product of terms of `h` and of `hs` is a linear combination of the determinants for pairs of
partitions (`prod_mem_span`), with integer coefficients.

The product on the diagonal of the determinant for `lam`, `mu` is the given product. For a
number `K` that is at least the sum of all subscripts, the quantity `∑ u (2 K - u)` over the subscripts
`u` is strictly smaller for every other permutation (`other_term`). So the claim follows by induction.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §3
-/

namespace MathlibExt.MeridianDeterminant

open Finset Equiv

/-- the partition with a given multiset of parts -/
theorem exists_diagram (s : Multiset ℕ) : ∃ lam : YoungDiagram,
    (Multiset.range (lam.colLen 0)).map lam.rowLen = s.filter (0 < ·) := by
  let w := (s.filter (0 < ·)).sort (· ≥ ·)
  have hw : w.Pairwise (· ≥ ·) := Multiset.pairwise_sort _ _
  have hp : ∀ x ∈ w, 0 < x := fun x hx =>
    (Multiset.mem_filter.1 ((Multiset.mem_sort _).1 hx)).2
  refine ⟨YoungDiagram.ofRowLens w (List.sortedGE_iff_pairwise.2 hw), ?_⟩
  have h := YoungDiagram.rowLens_ofRowLens_eq_self (hw := List.sortedGE_iff_pairwise.2 hw) (hpos := hp)
  have h1 := congrArg (fun l : List ℕ => (l : Multiset ℕ)) h
  exact h1.trans (Multiset.sort_eq _ _)

variable {k' k : ℕ}

/-- the subscript in row `i` and column `j` -/
def sub (w : Fin (k' + k) → ℤ) (i : Fin (k' + k)) (j : ℕ) : ℤ :=
  if stars k' k i then w i - j else w i + j

/-- the sum that decreases -/
theorem other_term (lam mu : YoungDiagram) (K : ℤ) (h1 : (lam.rowLen 0 : ℤ) ≤ K)
    (h2 : (mu.rowLen 0 : ℤ) ≤ K) (σ : Perm (Fin (k' + k))) (hσ : σ ≠ 1) :
    ∑ i, (sub (index lam mu k' k) i i ^ 2 - 2 * K * sub (index lam mu k' k) i i) <
      ∑ i, (sub (index lam mu k' k) i (σ i) ^ 2 - 2 * K * sub (index lam mu k' k) i (σ i)) := by
  let w := index lam mu k' k
  let c : Fin (k' + k) → ℤ := fun i => if stars k' k i then 2 * (K - w i) else 2 * (w i - K)
  have hc : StrictAnti c := by
    intro i j hij
    have hij' : (i : ℕ) < j := hij
    simp only [c, w, stars, index, decide_eq_true_eq]
    by_cases hi : (i : ℕ) < k' <;> by_cases hj : (j : ℕ) < k'
    · have := mu.rowLen_anti _ _ (show k' - 1 - (j : ℕ) ≤ k' - 1 - i by omega)
      simp only [hi, hj, if_true]; omega
    · have a := mu.rowLen_anti _ _ (Nat.zero_le (k' - 1 - (i : ℕ)))
      have b := lam.rowLen_anti _ _ (Nat.zero_le ((j : ℕ) - k'))
      simp only [hi, hj, if_true, if_false]; omega
    · omega
    · have := lam.rowLen_anti _ _ (show (i : ℕ) - k' ≤ j - k' by omega)
      simp only [hi, hj, if_false]; omega
  have h := identity_dominates (fun i => w i ^ 2 - 2 * K * w i) c hc σ hσ
  have e : ∀ i (j : ℕ), sub w i j ^ 2 - 2 * K * sub w i j = w i ^ 2 - 2 * K * w i + c i * j + (j : ℤ) ^ 2 := by
    intro i j
    simp only [sub, c]
    split_ifs <;> ring
  exact (sum_congr rfl fun i _ => e i i).trans_lt (h.trans_eq (sum_congr rfl fun i _ => (e i (σ i)).symm))

/-- the sum of the subscripts does not grow -/
theorem other_sum (lam mu : YoungDiagram) (σ : Perm (Fin (k' + k))) :
    ∑ i, sub (index lam mu k' k) i (σ i) ≤ ∑ i, sub (index lam mu k' k) i i := by
  by_cases hσ : σ = 1
  · rw [hσ]; rfl
  by_contra hlt
  let K : ℤ := lam.rowLen 0 + mu.rowLen 0 + ∑ i, sub (index lam mu k' k) i (σ i) ^ 2
  have p : 0 ≤ ∑ i, sub (index lam mu k' k) i (σ i) ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
  have p' : 0 ≤ ∑ i, sub (index lam mu k' k) i i ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
  have h := other_term lam mu K (by omega) (by omega) σ hσ
  rw [sum_sub_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum] at h
  have hK : ∑ i, sub (index lam mu k' k) i (σ i) ^ 2 ≤ K := by omega
  nlinarith

variable {R C : Type*} [CommRing R] [CommRing C] [Algebra R C]

/-- the product of terms of `h` with subscripts in `s` and of terms of `hs` with subscripts in `t` -/
def mon (h hs : ℤ → C) (s t : Multiset ℕ) : C :=
  (s.map fun n : ℕ => h n).prod * (t.map fun n : ℕ => hs n).prod

/-- the determinant for a pair of partitions -/
def pairDet (h hs : ℤ → C) (p : YoungDiagram × YoungDiagram) : C :=
  D (p.2.colLen 0 + p.1.colLen 0) (entry h hs (stars (p.2.colLen 0) (p.1.colLen 0))
    (index p.1 p.2 (p.2.colLen 0) (p.1.colLen 0)))

variable {h hs : ℤ → C}

/-- the zero parts do not matter -/
@[to_additive sum_filter_pos]
theorem fold_filter {M : Type*} [CommMonoid M] {f : ℕ → M} (f0 : f 0 = 1) (s : Multiset ℕ) :
    ((s.filter (0 < ·)).map f).prod = (s.map f).prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    rcases Nat.eq_zero_or_pos a with rfl | ha
    · rw [Multiset.filter_cons_of_neg _ (lt_irrefl 0), ih]; simp [f0]
    · rw [Multiset.filter_cons_of_pos _ (show 0 < a from ha)]; simp [ih]

/-- a product over the rows is a product `mon` -/
theorem prod_rows (star : Fin (k' + k) → Bool) (u : Fin (k' + k) → ℕ) :
    ∏ i, (if star i then hs (u i) else h (u i)) =
      mon h hs ((univ.filter fun i => ¬ star i = true).val.map u) ((univ.filter fun i => star i = true).val.map u) := by
  rw [prod_ite, mul_comm, mon, Multiset.map_map, Multiset.map_map]; rfl

theorem sum_rows (star : Fin (k' + k) → Bool) (u : Fin (k' + k) → ℕ) (f : ℕ → ℤ) :
    (((univ.filter fun i => ¬ star i = true).val.map u + (univ.filter fun i => star i = true).val.map u).map
      f).sum = ∑ i, f (u i) := by
  rw [Multiset.map_add, Multiset.sum_add, Multiset.map_map, Multiset.map_map, add_comm]
  exact sum_filter_add_sum_filter_not univ (fun i => star i = true) fun i => f (u i)

/-- the parts of `lam` and of `mu` on the diagonal -/
def diag (lam mu : YoungDiagram) (i : Fin (k' + k)) : ℕ :=
  if stars k' k i then mu.rowLen (k' - 1 - (i : ℕ)) else lam.rowLen ((i : ℕ) - k')

theorem diag_sub (lam mu : YoungDiagram) (i : Fin (k' + k)) :
    sub (index lam mu k' k) i i = diag lam mu i := by
  simp only [sub, stars, index, diag, decide_eq_true_eq]
  split_ifs <;> simp

/-- a product over the diagonal subscripts -/
@[to_additive diag_fold_add]
theorem diag_fold {M : Type*} [CommMonoid M] {s t : Multiset ℕ} {lam mu : YoungDiagram}
    (hl : (Multiset.range (lam.colLen 0)).map lam.rowLen = s.filter (0 < ·))
    (hu : (Multiset.range (mu.colLen 0)).map mu.rowLen = t.filter (0 < ·)) {f g : ℕ → M}
    (hf : f 0 = 1) (hg : g 0 = 1) :
    ∏ i : Fin (mu.colLen 0 + lam.colLen 0), (if stars (mu.colLen 0) (lam.colLen 0) i then g (diag lam mu i)
      else f (diag lam mu i)) = (s.map f).prod * (t.map g).prod := by
  rw [← fold_filter hf s, ← fold_filter hg t, ← hl, ← hu, Multiset.map_map, Multiset.map_map,
    Fin.prod_univ_add, mul_comm]
  congr 1
  · simp only [diag, stars, decide_eq_true_eq, Fin.coe_natAdd, not_lt.2 (Nat.le_add_right _ _), if_false,
      Nat.add_sub_cancel_left]
    exact Fin.prod_univ_eq_prod_range (fun i => f (lam.rowLen i)) _
  · simp only [diag, stars, decide_eq_true_eq, Fin.coe_castAdd, Fin.is_lt, if_true]
    refine Eq.trans (prod_congr rfl fun i _ => ?_) ((Equiv.prod_comp Fin.revPerm fun i : Fin (mu.colLen 0) =>
      g (mu.rowLen i)).trans (Fin.prod_univ_eq_prod_range (fun i => g (mu.rowLen i)) _))
    rw [Fin.revPerm_apply, Fin.val_rev, Nat.sub_sub, Nat.add_comm 1]

theorem le_sum_cast {r : Multiset ℕ} {n : ℕ} (hn : n ∈ r) : (n : ℤ) ≤ (r.map fun n : ℕ => (n : ℤ)).sum :=
  Multiset.single_le_sum (fun x hx => by
    obtain ⟨n, _, rfl⟩ := Multiset.mem_map.1 hx; exact Int.natCast_nonneg n) _
    (Multiset.mem_map_of_mem _ hn)

theorem mem_of_measure (h0 : h 0 = 1) (hs0 : hs 0 = 1) (hn : ∀ n < 0, h n = 0) (hsn : ∀ n < 0, hs n = 0)
    (K : ℤ) (m : ℕ) : ∀ s t : Multiset ℕ, ((s + t).map fun n : ℕ => (n : ℤ)).sum ≤ K →
      ((s + t).map fun n : ℕ => (n : ℤ) ^ 2 - 2 * K * n).sum = -(m : ℤ) →
        mon h hs s t ∈ Submodule.span R (Set.range (pairDet h hs)) := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro s t hK hm
    obtain ⟨lam, hl⟩ := exists_diagram s
    obtain ⟨mu, hu⟩ := exists_diagram t
    let k' := mu.colLen 0
    let k := lam.colLen 0
    let w := index lam mu k' k
    let T : Perm (Fin (k' + k)) → C := fun σ =>
      ∏ i, if stars k' k i then hs (sub w i (σ i)) else h (sub w i (σ i))
    have hd : ∀ f : ℕ → ℤ, f 0 = 0 → ∑ i : Fin (k' + k), f (diag lam mu i) = ((s + t).map f).sum := by
      intro f f0
      have := diag_fold_add hl hu f0 f0
      simp only [ite_self] at this
      rw [Multiset.map_add, Multiset.sum_add]; exact this
    have hsum : ∑ i, sub w i i ≤ K := by
      simp only [w, diag_sub]; rw [hd (fun n => n) rfl]; exact hK
    have hpar : ∀ i, sub w i i ≤ K := fun i => by
      refine (single_le_sum (f := fun i => sub w i i) (fun j _ => ?_) (mem_univ i)).trans hsum
      simp only [w, diag_sub]; exact Int.natCast_nonneg _
    have hmeas : ∑ i, (sub w i i ^ 2 - 2 * K * sub w i i) = -(m : ℤ) := by
      simp only [w, diag_sub]; rw [hd (fun n => (n : ℤ) ^ 2 - 2 * K * n) (by simp)]; exact hm
    have T1 : T 1 = mon h hs s t := by
      refine Eq.trans ?_ (diag_fold hl hu (f := fun n : ℕ => h n) (g := fun n : ℕ => hs n) h0 hs0)
      refine prod_congr rfl fun i _ => ?_
      simp only [w, Perm.coe_one, id, diag_sub]
      rfl
    have hK0 : (0 : ℤ) ≤ K := le_trans (sum_nonneg fun i _ => by
      simp only [w, diag_sub]; exact Int.natCast_nonneg _) hsum
    have part : ∀ (nu : YoungDiagram) (r : Multiset ℕ), r ≤ s + t →
        (Multiset.range (nu.colLen 0)).map nu.rowLen = r.filter (0 < ·) → (nu.rowLen 0 : ℤ) ≤ K := by
      intro nu r hr hn
      rcases Nat.eq_zero_or_pos (nu.colLen 0) with h | h
      · have : nu.rowLen 0 = 0 := by
          by_contra h1
          have h2 : (0, 0) ∈ nu := YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h1)
          exact absurd (YoungDiagram.mem_iff_lt_colLen.1 h2) (by omega)
        rw [this]; exact hK0
      · have h1 := Multiset.mem_map_of_mem nu.rowLen (Multiset.mem_range.2 h)
        rw [hn] at h1
        exact (le_sum_cast (Multiset.mem_of_le hr (Multiset.mem_filter.1 h1).1)).trans hK
    have hT : ∀ σ ≠ 1, T σ ∈ Submodule.span R (Set.range (pairDet h hs)) := by
      intro σ hσ
      by_cases hneg : ∃ i, sub w i (σ i) < 0
      · obtain ⟨i, hi⟩ := hneg
        have : T σ = 0 := prod_eq_zero (mem_univ i) (by rw [hn _ hi, hsn _ hi, ite_self])
        rw [this]; exact zero_mem _
      · push_neg at hneg
        have e : ∀ i, ((sub w i (σ i)).toNat : ℤ) = sub w i (σ i) := fun i => Int.toNat_of_nonneg (hneg i)
        have e1 : T σ = _ := (prod_congr rfl fun i _ => by rw [e i]).trans
          (prod_rows (h := h) (hs := hs) (stars k' k) fun i => (sub w i (σ i)).toNat)
        have hle := (other_sum (k' := k') (k := k) lam mu σ).trans hsum
        have hlt : ∑ i, (sub w i i ^ 2 - 2 * K * sub w i i) <
            ∑ i, (sub w i (σ i) ^ 2 - 2 * K * sub w i (σ i)) := other_term (k' := k') (k := k) lam mu K (part lam s (Multiset.le_add_right _ _) hl)
          (part mu t (Multiset.le_add_left _ _) hu) σ hσ
        have hnn : 0 ≤ -∑ i, (sub w i (σ i) ^ 2 - 2 * K * sub w i (σ i)) := by
          rw [← sum_neg_distrib]
          refine sum_nonneg fun i _ => ?_
          have : sub w i (σ i) ≤ K :=
            (single_le_sum (f := fun i => sub w i (σ i)) (fun j _ => hneg j) (mem_univ i)).trans hle
          nlinarith [hneg i]
        rw [e1]
        refine ih (-∑ i, (sub w i (σ i) ^ 2 - 2 * K * sub w i (σ i))).toNat ?_ _ _ ?_ ?_
        · omega
        · refine (sum_rows (stars k' k) _ fun n => (n : ℤ)).trans_le ?_
          simp only [e]; exact hle
        · refine (sum_rows (stars k' k) _ fun n => (n : ℤ) ^ 2 - 2 * K * n).trans ?_
          simp only [e]
          rw [Int.toNat_of_nonneg hnn, neg_neg]
    have hD : pairDet h hs (lam, mu) = T 1 + ∑ σ ∈ univ.erase (1 : Perm (Fin (k' + k))), (Perm.sign σ : ℤ) • T σ := by
      have := StandardMonomial.dt_apply (fun j : Fin (k' + k) => entry h hs (stars k' k) w j)
      refine this.trans ?_
      rw [← add_sum_erase _ _ (mem_univ 1), Perm.sign_one, Units.val_one, one_smul]
      have e : ∀ σ : Perm (Fin (k' + k)), ∏ i, entry h hs (stars k' k) w (σ i : ℕ) i = T σ := fun σ =>
        prod_congr rfl fun i _ => by
          simp only [entry, sub]; split_ifs <;> rfl
      simp only [e]
    rw [← T1, ← add_sub_cancel_right (T 1) (∑ σ ∈ univ.erase (1 : Perm (Fin (k' + k))), (Perm.sign σ : ℤ) • T σ),
      ← hD]
    refine sub_mem (Submodule.subset_span ⟨_, rfl⟩) (sum_mem fun σ hσ => ?_)
    exact zsmul_mem (hT σ (ne_of_mem_erase hσ)) _

/-- **Every product is a linear combination of the determinants.** -/
theorem mon_mem_span (h0 : h 0 = 1) (hs0 : hs 0 = 1) (hn : ∀ n < 0, h n = 0) (hsn : ∀ n < 0, hs n = 0)
    (s t : Multiset ℕ) : mon h hs s t ∈ Submodule.span R (Set.range (pairDet h hs)) := by
  have key : ∀ (K : ℤ) (r : Multiset ℕ), (∀ n ∈ r, (n : ℤ) ≤ 2 * K) →
      (r.map fun n : ℕ => (n : ℤ) ^ 2 - 2 * K * n).sum ≤ 0 := by
    intro K r hr
    induction r using Multiset.induction_on with
    | empty => simp
    | cons n r ih =>
      rw [Multiset.map_cons, Multiset.sum_cons]
      have := ih fun n hn => hr n (Multiset.mem_cons_of_mem hn)
      nlinarith [hr n (Multiset.mem_cons_self n r), Int.natCast_nonneg n]
  have hle := key (((s + t).map fun n : ℕ => (n : ℤ)).sum) (s + t) fun n hn => by
    have := le_sum_cast hn
    omega
  exact mem_of_measure h0 hs0 hn hsn _ (-((s + t).map fun n : ℕ =>
    (n : ℤ) ^ 2 - 2 * (((s + t).map fun n : ℕ => (n : ℤ)).sum) * n).sum).toNat s t le_rfl
    (by rw [Int.toNat_of_nonneg (by omega), neg_neg])

/-- **The determinants span the algebra that the two sequences generate.** -/
theorem span_pairDet (h0 : h 0 = 1) (hs0 : hs 0 = 1) (hn : ∀ n < 0, h n = 0) (hsn : ∀ n < 0, hs n = 0) :
    Subalgebra.toSubmodule (Algebra.adjoin R (Set.range h ∪ Set.range hs)) ≤
      Submodule.span R (Set.range (pairDet h hs)) := by
  rw [Algebra.adjoin_eq_span, Submodule.span_le]
  have key : ∀ x ∈ Submonoid.closure (Set.range h ∪ Set.range hs), x = 0 ∨ ∃ s t, x = mon h hs s t := by
    intro x hx
    induction hx using Submonoid.closure_induction with
    | mem x hx =>
      rcases hx with ⟨n, rfl⟩ | ⟨n, rfl⟩
      · rcases lt_or_ge n 0 with h1 | h1
        · exact Or.inl (hn n h1)
        · lift n to ℕ using h1
          exact Or.inr ⟨{n}, 0, by simp [mon]⟩
      · rcases lt_or_ge n 0 with h1 | h1
        · exact Or.inl (hsn n h1)
        · lift n to ℕ using h1
          exact Or.inr ⟨0, {n}, by simp [mon]⟩
    | one => exact Or.inr ⟨0, 0, by simp [mon]⟩
    | mul x y _ _ hx hy =>
      rcases hx with rfl | ⟨s, t, rfl⟩
      · exact Or.inl (zero_mul _)
      rcases hy with rfl | ⟨s', t', rfl⟩
      · exact Or.inl (mul_zero _)
      exact Or.inr ⟨s + s', t + t', by
        simp only [mon, Multiset.map_add, Multiset.prod_add]; ring⟩
  intro x hx
  rcases key x hx with rfl | ⟨s, t, rfl⟩
  · exact zero_mem _
  · exact mon_mem_span h0 hs0 hn hsn s t

end MathlibExt.MeridianDeterminant
