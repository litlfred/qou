/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.HeckeFrobeniusFormula
import BraidKnotOctonion.PrincipalSchurHook
import BraidKnotOctonion.HookSumClosedForm
import HeckeTemperleyLieb.SeminormalBridge
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# Counting semistandard tableaux with bounded entries

`tabCount μ d` is the number of semistandard tableaux of shape `μ` with entries in `{0, …, d − 1}`,
in the reverse convention (rows weakly decreasing, columns strictly decreasing); replacing an entry
`e` by `d − 1 − e` gives the usual convention.

* `sum_card_mul_tabCount`: `∑_{μ ⊢ n+1} f^μ · tabCount μ d = d^{n+1}`, with `f^μ` the number of
  standard tableaux. This is the Frobenius formula at the identity of the Hecke algebra.
* `tabCount_mul_hooks`: the hook-content formula
  `tabCount μ d · ∏_c h(c) = ∏_{(i,j) ∈ μ} (d + j − i)`. It is the
  principal specialisation of the Schur polynomial, divided by `(1 − Q)^n` and taken at `Q = 1`.
* `card_sortedPair_le`: pairs of a weakly decreasing word `w` and a standard tableau `T`, such that
  equal neighbouring letters of `w` sit in increasing columns of `T`, are at most `tabCount μ d`:
  writing `w` along `T` gives a semistandard tableau, and `T` is read back from it by ordering the
  cells by entry and then by column.

-- Ref: [macdonald1995] I.3, Example 4 (hook-content formula); [fulton1997] §4.3.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.TableauCount

open Finset MajStandardization QOU.Mathlib QOU.Mathlib.RSSYTSchur QOU.SchurWeyl.TableauCells

/-- The number of (reverse) semistandard tableaux of shape `μ` with entries in `{0, …, d − 1}`. -/
noncomputable def tabCount (μ : YoungDiagram) (d : ℕ) : ℕ :=
  Nat.card {T : Cell μ → Fin d // IsBT T}

/-- A semistandard filling: rows weakly increase, columns strictly increase. -/
def IsSemistandard {μ : YoungDiagram} {d : ℕ} (T : Cell μ → Fin d) : Prop :=
  (∀ c c' : Cell μ, c.1.1 = c'.1.1 → c.1.2 < c'.1.2 → T c ≤ T c') ∧
  (∀ c c' : Cell μ, c.1.2 = c'.1.2 → c.1.1 < c'.1.1 → T c < T c')

/-- Replacing each entry `e` by `d − 1 − e` exchanges the two conventions. -/
theorem card_semistandard (μ : YoungDiagram) (d : ℕ) :
    Nat.card {T : Cell μ → Fin d // IsSemistandard T} = tabCount μ d := by
  refine Nat.card_congr ((Equiv.arrowCongr (Equiv.refl _) Fin.revPerm).subtypeEquiv fun T => ?_)
  simp only [IsSemistandard, IsBT, IsRSSYT, Equiv.arrowCongr_apply, Equiv.refl_symm,
    Equiv.coe_refl, Function.comp_apply, id, Fin.revPerm_apply]
  simp only [← Fin.lt_iff_val_lt_val, ← Fin.le_iff_val_le_val, Fin.rev_lt_rev, Fin.rev_le_rev]

theorem bsum_one {R : Type*} [CommRing R] (μ : YoungDiagram) (d : ℕ) :
    bsum μ d (fun _ => (1 : R)) = tabCount μ d := by
  haveI : DecidablePred (IsBT : (Cell μ → Fin d) → Prop) := fun T => by
    unfold IsBT IsRSSYT; infer_instance
  unfold bsum
  simp only [prod_const_one, sum_const, nsmul_eq_mul, mul_one]
  rw [tabCount, Nat.card_eq_fintype_card, Fintype.card_subtype]
  congr!

/-! ## The total count -/

section Total

open HeckeFrobenius GenericParameter

theorem word_false {K : Type*} [CommRing K] (q qi : K) (n : ℕ) :
    word q qi (fun _ => false) (fun _ => false) n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [word, nextGen, ih]

theorem runProd_false {R : Type*} [CommRing R] {N : ℕ} (q qi : R) (x : Fin N → R) (n : ℕ) :
    runProd q qi x (fun _ => false) n 0 = ramPoly q qi 1 x ^ (n + 1) := by
  induction n with
  | zero => simp [runProd]
  | succ n ih => rw [runProd, if_neg (by simp), ih]; ring

theorem ramPoly_one_one {R : Type*} [CommRing R] (d : ℕ) (q qi : R) :
    ramPoly q qi 1 (fun _ : Fin d => (1 : R)) = d := by
  have h : ∀ κ ∈ piAntidiag (univ : Finset (Fin d)) 1,
      q ^ (1 - (AlternantWalk.supp κ).card) * (q - qi) ^ ((AlternantWalk.supp κ).card - 1) *
        ∏ j, (1 : R) ^ κ j = 1 := by
    intro κ hκ
    have h1 : ∑ j, κ j = 1 := (mem_piAntidiag.1 hκ).1
    obtain ⟨j, -, hj⟩ := exists_ne_zero_of_sum_ne_zero (h1.trans_ne one_ne_zero)
    have h2 : AlternantWalk.supp κ = {j} := by
      ext i
      simp only [AlternantWalk.supp, mem_filter, mem_univ, true_and, mem_singleton]
      refine ⟨fun hi => ?_, fun hi => hi ▸ hj⟩
      by_contra hij
      have := sum_le_univ_sum_of_nonneg (f := κ) (s := {i, j}) fun _ => Nat.zero_le _
      rw [sum_pair hij] at this
      omega
    simp [h2]
  rw [ramPoly, sum_congr rfl h, sum_const, nsmul_eq_mul, mul_one]
  congr 1
  refine Eq.trans ?_ (card_fin d)
  symm
  refine card_bij (fun j _ => Pi.single j 1) (fun j _ => ?_) (fun i _ j _ hij => ?_) fun κ hκ => ?_
  · simp [mem_piAntidiag]
  · by_contra hne
    have := congrFun hij i
    simp [Pi.single_eq_of_ne hne] at this
  · have h1 : ∑ j, κ j = 1 := (mem_piAntidiag.1 hκ).1
    obtain ⟨j, -, hj⟩ := exists_ne_zero_of_sum_ne_zero (h1.trans_ne one_ne_zero)
    refine ⟨j, mem_univ _, funext fun i => ?_⟩
    rcases eq_or_ne i j with rfl | hij
    · have := single_le_sum (f := κ) (fun _ _ => Nat.zero_le _) (mem_univ i)
      beta_reduce; rw [Pi.single_eq_same]; omega
    · have := sum_le_univ_sum_of_nonneg (f := κ) (s := {i, j}) fun _ => Nat.zero_le _
      rw [sum_pair hij] at this
      beta_reduce; rw [Pi.single_eq_of_ne hij]; omega

/-- **The total count**: `∑_{μ ⊢ n+1} f^μ · tabCount μ d = d^{n+1}`. -/
theorem sum_card_mul_tabCount (n d : ℕ) :
    ∑ L : {ρ : YoungDiagram // ρ.cells.card = n + 1},
      Fintype.card (StandardYoungTableau L.1) * tabCount L.1 d = d ^ (n + 1) := by
  have hq0 : (2 : ℚ) ≠ 0 := two_ne_zero
  have hq : NotRootOfUnity (2 : ℚ) := fun m hm => (one_lt_pow₀ one_lt_two hm.ne').ne'
  have h := frobenius_formula (2 : ℚ)⁻¹ (mul_inv_cancel₀ hq0)
    (notRootOfUnity_iff_genericUnits.mp hq) (fun _ => false) (fun _ => false) n
    (fun _ : Fin d => (1 : ℚ))
  rw [runProd_false, ramPoly_one_one, word_false] at h
  simp only [bsum_one, character_eq, map_one] at h
  simp at h
  exact_mod_cast h

end Total

/-! ## The hook-content formula -/

section Hook

open Polynomial

theorem one_sub_X_pow (k : ℕ) :
    (1 - X ^ k : ℤ[X]) = (1 - X) * ∑ i ∈ range k, X ^ i := (mul_neg_geom_sum X k).symm

/-- A product over the cells is a product over the rows. -/
theorem prod_cells_eq_prod_rows {M : Type*} [CommMonoid M] (μ : YoungDiagram) {d : ℕ}
    (hμ : μ.colLen 0 ≤ d) (f : ℕ × ℕ → M) :
    ∏ c ∈ μ.cells, f c = ∏ i ∈ range d, ∏ t ∈ range (μ.rowLen i), f (i, t) := by
  rw [← prod_fiberwise_of_maps_to (g := Prod.fst) fun c hc => mem_range.2
    ((QOU.BraidKnot.HookSum.fst_lt_colLen_zero μ hc).trans_le hμ)]
  refine prod_congr rfl fun i _ => ?_
  rw [QOU.BraidKnot.HookSum.filter_fst_eq_row, YoungDiagram.row_eq_prod, prod_product,
    prod_singleton]

/-- No tableau has more rows than letters. -/
theorem tabCount_eq_zero (μ : YoungDiagram) (d : ℕ) (hμ : d < μ.colLen 0) : tabCount μ d = 0 := by
  have h := HeckeFrobenius.bsum_eq_ite (fun _ : Fin d => (1 : ℤ)) μ
  rw [bsum_one, if_neg] at h
  · exact_mod_cast h
  · have := YoungDiagram.mem_iff_lt_rowLen.1 (YoungDiagram.mem_iff_lt_colLen.2 hμ)
    omega

/-- **The hook-content formula**: `tabCount μ d · ∏_c h(c) = ∏_{(i,j) ∈ μ} (d + j − i)`. In the
right-hand side the subtraction is truncated; if `μ` has more than `d` rows, the cell `(d, 0)` gives
the factor `0`. -/
theorem tabCount_mul_hooks (μ : YoungDiagram) (d : ℕ) :
    tabCount μ d * ∏ c ∈ μ.cells, QOU.QBeta.WenzlWeight.hook μ c
      = ∏ c ∈ μ.cells, (d + c.2 - c.1) := by
  rcases lt_or_ge d (μ.colLen 0) with hμ | hμ
  · rw [tabCount_eq_zero μ d hμ, zero_mul, prod_eq_zero (i := (d, 0))]
    · exact (YoungDiagram.mem_cells _).2 (YoungDiagram.mem_iff_lt_colLen.2 hμ)
    · simp
  have hX : ∀ k : ℕ, 0 < k → (1 - X ^ k : ℤ[X]) ≠ 0 := by
    intro k hk h
    have := congrArg (eval 0) h
    simp [hk.ne'] at this
  have h := PrincipalSchur.hook_mul_bsum_principal (X : ℤ[X]) X_ne_zero hX d μ hμ
  have hcard : ∑ i ∈ range d, μ.rowLen i = μ.cells.card := by
    exact_mod_cast QOU.BraidKnot.HookSum.sum_rowLen_eq_card μ hμ
  simp only [one_sub_X_pow, prod_mul_distrib, prod_const, card_range] at h
  rw [prod_pow_eq_pow_sum, hcard, mul_assoc, mul_left_comm (X ^ _)] at h
  have h1 := mul_left_cancel₀ (pow_ne_zero _ (by simpa using hX 1 one_pos)) h
  have h2 := congrArg (eval 1) h1
  have h3 : eval 1 (bsum μ d fun i : Fin d => (X : ℤ[X]) ^ (i : ℕ)) = tabCount μ d := by
    rw [← bsum_one (R := ℤ)]
    simp [bsum, eval_finset_sum, eval_prod]
  simp only [eval_mul, eval_prod, eval_finset_sum, eval_pow, eval_X, one_pow, h3, one_mul,
    sum_const, card_range, nsmul_eq_mul, mul_one] at h2
  rw [mul_comm, prod_cells_eq_prod_rows μ hμ fun c => d + c.2 - c.1]
  have h4 : ∏ i ∈ range d, ∏ t ∈ range (μ.rowLen i), (d + t - i)
      = ∏ i ∈ range d, ∏ t ∈ range (μ.rowLen i), (d - i + t) :=
    prod_congr rfl fun i hi => prod_congr rfl fun t _ => by
      have := mem_range.1 hi; omega
  rw [h4]
  exact_mod_cast h2

end Hook

/-! ## Standard tableaux with a sorted word -/

section Sorted

variable {μ : YoungDiagram} {N d : ℕ}

/-- A weakly decreasing word `w` and a standard tableau `T`, such that `w_i = w_{i+1}` only when
`i + 1` sits in a column of `T` to the right of the column of `i`. -/
def IsSortedPair (w : Fin N → Fin d) (T : StandardYoungTableau μ) : Prop :=
  Antitone w ∧ ∀ i j : Fin N, (j : ℕ) = i + 1 → w i = w j →
    (cellOf T ((i : ℕ) + 1)).2 < (cellOf T ((j : ℕ) + 1)).2

theorem IsSortedPair.col_lt {w : Fin N → Fin d} {T : StandardYoungTableau μ}
    (h : IsSortedPair w T) {i j : Fin N} (hij : i < j) (hw : w i = w j) :
    (cellOf T ((i : ℕ) + 1)).2 < (cellOf T ((j : ℕ) + 1)).2 := by
  obtain ⟨j, hj⟩ := j
  induction j with
  | zero => exact absurd hij (Nat.not_lt_zero _)
  | succ j ih =>
    have hj' : j < N := by omega
    have hle : i ≤ ⟨j, hj'⟩ := Nat.lt_succ_iff.1 hij
    have e1 : w i = w ⟨j, hj'⟩ :=
      le_antisymm (hw.trans_le (h.1 (Nat.le_succ j))) (h.1 hle)
    have h2 := h.2 ⟨j, hj'⟩ ⟨j + 1, hj⟩ rfl (e1.symm.trans hw)
    rcases hle.lt_or_eq with hlt | heq
    · exact (ih hj' hlt e1).trans h2
    · rw [heq]; exact h2

/-- The cells of `T` in the order of their entries. -/
noncomputable def cellEquiv (hN : μ.cells.card = N) (T : StandardYoungTableau μ) :
    Fin N ≃ Cell μ :=
  Equiv.ofBijective (SeminormalBridge.toFilling hN T)
    (QOU.BraidKnot.SeminormalGeneral.IsStd.bijective (SeminormalBridge.isStd_toFilling hN T))

theorem cellEquiv_coe (hN : μ.cells.card = N) (T : StandardYoungTableau μ) (i : Fin N) :
    ((cellEquiv hN T i : Cell μ) : ℕ × ℕ) = cellOf T ((i : ℕ) + 1) := rfl

theorem cellEquiv_lt (hN : μ.cells.card = N) (T : StandardYoungTableau μ) {i j : Fin N}
    (h1 : (cellEquiv hN T i).1.1 ≤ (cellEquiv hN T j).1.1)
    (h2 : (cellEquiv hN T i).1.2 ≤ (cellEquiv hN T j).1.2) (hne : i ≠ j) : i < j :=
  lt_of_le_of_ne ((SeminormalBridge.isStd_toFilling hN T).2 i j h1 h2) hne

/-- `w` written along `T`: the cell of the `i`-th entry gets the letter `w_i`. -/
noncomputable def fillWith (hN : μ.cells.card = N) (w : Fin N → Fin d)
    (T : StandardYoungTableau μ) : Cell μ → Fin d := fun c => w ((cellEquiv hN T).symm c)

theorem fillWith_isBT (hN : μ.cells.card = N) {w : Fin N → Fin d} {T : StandardYoungTableau μ}
    (h : IsSortedPair w T) : IsBT (fillWith hN w T) := by
  refine ⟨fun c c' h1 h2 => ?_, fun c c' h1 h2 => ?_⟩
  all_goals
    obtain ⟨i, rfl⟩ := (cellEquiv hN T).surjective c
    obtain ⟨j, rfl⟩ := (cellEquiv hN T).surjective c'
    have hne : i ≠ j := by rintro rfl; exact lt_irrefl _ h2
    simp only [fillWith, Equiv.symm_apply_apply]
  · exact h.1 (cellEquiv_lt hN T h1.le h2.le hne).le
  · have hij := cellEquiv_lt hN T h2.le h1.le hne
    refine lt_of_le_of_ne (h.1 hij.le) fun he => ?_
    have := h.col_lt hij (Fin.ext he.symm)
    rw [← cellEquiv_coe hN, ← cellEquiv_coe hN] at this
    omega

theorem fillWith_injective (hN : μ.cells.card = N) {w w' : Fin N → Fin d}
    {T T' : StandardYoungTableau μ} (h : IsSortedPair w T) (h' : IsSortedPair w' T')
    (he : fillWith hN w T = fillWith hN w' T') : w = w' ∧ T = T' := by
  have hσ : StrictMono fun k => (cellEquiv hN T').symm (cellEquiv hN T k) := by
    intro k l hkl
    by_contra hlt
    have hlt' := lt_of_le_of_ne (not_lt.1 hlt) fun e =>
      hkl.ne' ((cellEquiv hN T).injective ((cellEquiv hN T').symm.injective e))
    have ek := congrFun he (cellEquiv hN T k)
    have el := congrFun he (cellEquiv hN T l)
    simp only [fillWith, Equiv.symm_apply_apply] at ek el
    have hw : w k = w l :=
      le_antisymm (by rw [ek, el]; exact h'.1 hlt'.le) (h.1 hkl.le)
    have c1 := h.col_lt hkl hw
    have c2 := h'.col_lt hlt' (by rw [← ek, ← el, hw])
    rw [← cellEquiv_coe hN, ← cellEquiv_coe hN] at c1 c2
    simp only [Equiv.apply_symm_apply] at c2
    omega
  have hid : (fun k => (cellEquiv hN T').symm (cellEquiv hN T k)) = id := by
    refine (hσ.range_inj strictMono_id).1 ?_
    rw [Set.range_id]
    exact ((cellEquiv hN T).trans (cellEquiv hN T').symm).surjective.range_eq
  have hc : ∀ k, cellEquiv hN T k = cellEquiv hN T' k := fun k => by
    rw [← Equiv.symm_apply_eq]; exact congrFun hid k
  refine ⟨funext fun k => ?_, ?_⟩
  · have := congrFun he (cellEquiv hN T k)
    rw [fillWith, fillWith, Equiv.symm_apply_apply, hc, Equiv.symm_apply_apply] at this
    exact this
  · refine (SeminormalBridge.sytEquivFilling hN).injective (Subtype.ext ?_)
    exact funext hc

/-- **Sorted pairs are at most the semistandard tableaux.** -/
theorem card_sortedPair_le (hN : μ.cells.card = N) (d : ℕ) :
    Nat.card {p : (Fin N → Fin d) × StandardYoungTableau μ // IsSortedPair p.1 p.2}
      ≤ tabCount μ d := by
  refine Nat.card_le_card_of_injective (fun p => ⟨fillWith hN p.1.1 p.1.2, fillWith_isBT hN p.2⟩) ?_
  intro p p' h
  obtain ⟨h1, h2⟩ := fillWith_injective hN p.2 p'.2 (congrArg Subtype.val h)
  exact Subtype.ext (Prod.ext h1 h2)

end Sorted

/-! ## Three boxes -/

section Three

theorem rowLen_eq_of_mem {μ : YoungDiagram} {i r : ℕ} (h : ∀ j, (i, j) ∈ μ.cells ↔ j < r) :
    μ.rowLen i = r :=
  eq_of_forall_lt_iff fun j => by
    rw [← YoungDiagram.mem_iff_lt_rowLen, ← YoungDiagram.mem_cells, h]

theorem colLen_eq_of_mem {μ : YoungDiagram} {j r : ℕ} (h : ∀ i, (i, j) ∈ μ.cells ↔ i < r) :
    μ.colLen j = r :=
  eq_of_forall_lt_iff fun i => by
    rw [← YoungDiagram.mem_iff_lt_colLen, ← YoungDiagram.mem_cells, h]

/-- The cells of the shape with row lengths `l`. -/
theorem mem_cells_of_parts {n : ℕ} (lam : Nat.Partition n) {l : List ℕ} (hl : lam.parts = l)
    (hs : l.Pairwise (· ≥ ·)) (i j : ℕ) :
    (i, j) ∈ (partitionShape lam).cells ↔ j < l.getD i 0 := by
  have h : lam.parts.sort (· ≥ ·) = l := by
    rw [hl]; exact List.Perm.eq_of_pairwise (fun _ _ _ _ h₁ h₂ => antisymm h₁ h₂) (Multiset.pairwise_sort _ _) hs (List.mergeSort_perm l _)
  rw [YoungDiagram.mem_cells, partitionShape, YoungDiagram.mem_ofRowLens]
  simp only [h]
  rcases lt_or_ge i l.length with hi | hi
  · simp [hi]
  · simp [hi]

theorem six_mul_choose (n : ℕ) : 6 * n.choose 3 = n * (n - 1) * (n - 2) := by
  have := Nat.descFactorial_eq_factorial_mul_choose n 3
  simp only [Nat.descFactorial, Nat.factorial, Nat.sub_zero, mul_one] at this
  linarith

/-- Shape `(3)`: `C(d + 2, 3)` tableaux. -/
theorem tabCount_three (lam : Nat.Partition 3) (h : lam.parts = {3}) (d : ℕ) :
    tabCount (partitionShape lam) d = (d + 2).choose 3 := by
  have hm := mem_cells_of_parts lam (l := [3]) h (by simp)
  have hc : (partitionShape lam).cells = {(0, 0), (0, 1), (0, 2)} := by
    ext ⟨i, j⟩
    rw [hm]
    rcases i with _ | i
    · simp; omega
    · simp
  have hr : (partitionShape lam).rowLen 0 = 3 := rowLen_eq_of_mem fun j => by rw [hm]; simp
  have h0 : ∀ j < 3, (partitionShape lam).colLen j = 1 := fun j hj => colLen_eq_of_mem fun i => by
    rw [hm]; rcases i with _ | i <;> simp [hj]
  have hf := tabCount_mul_hooks (partitionShape lam) d
  rw [hc] at hf
  simp [QOU.QBeta.WenzlWeight.hook, hr, h0] at hf
  have := six_mul_choose (d + 2)
  simp only [Nat.add_sub_cancel, show d + 2 - 1 = d + 1 by omega] at this
  linarith

/-- Shape `(2, 1)`: `2 C(d + 1, 3)` tableaux. -/
theorem tabCount_two_one (lam : Nat.Partition 3) (h : lam.parts = {2, 1}) (d : ℕ) :
    tabCount (partitionShape lam) d = 2 * (d + 1).choose 3 := by
  have hm := mem_cells_of_parts lam (l := [2, 1]) h (by simp)
  have hc : (partitionShape lam).cells = {(0, 0), (0, 1), (1, 0)} := by
    ext ⟨i, j⟩
    rw [hm]
    rcases i with _ | _ | i
    · simp; omega
    · simp
    · simp
  have hr0 : (partitionShape lam).rowLen 0 = 2 := rowLen_eq_of_mem fun j => by rw [hm]; simp
  have hr1 : (partitionShape lam).rowLen 1 = 1 := rowLen_eq_of_mem fun j => by rw [hm]; simp
  have h0 : (partitionShape lam).colLen 0 = 2 := colLen_eq_of_mem fun i => by
    rw [hm]; rcases i with _ | _ | i <;> simp
  have h1 : (partitionShape lam).colLen 1 = 1 := colLen_eq_of_mem fun i => by
    rw [hm]; rcases i with _ | _ | i <;> simp
  have hf := tabCount_mul_hooks (partitionShape lam) d
  rw [hc] at hf
  simp [QOU.QBeta.WenzlWeight.hook, hr0, hr1, h0, h1] at hf
  have := six_mul_choose (d + 1)
  simp only [Nat.add_sub_cancel, show d + 1 - 2 = d - 1 by omega] at this
  linarith

/-- Shape `(1, 1, 1)`: `C(d, 3)` tableaux. -/
theorem tabCount_one_one_one (lam : Nat.Partition 3) (h : lam.parts = {1, 1, 1}) (d : ℕ) :
    tabCount (partitionShape lam) d = d.choose 3 := by
  have hm := mem_cells_of_parts lam (l := [1, 1, 1]) h (by simp)
  have hc : (partitionShape lam).cells = {(0, 0), (1, 0), (2, 0)} := by
    ext ⟨i, j⟩
    rw [hm]
    rcases i with _ | _ | _ | i <;> simp
  have hr : ∀ i < 3, (partitionShape lam).rowLen i = 1 := fun i hi => rowLen_eq_of_mem fun j => by
    rw [hm]; rcases i with _ | _ | _ | i <;> simp at hi ⊢; omega
  have h0 : (partitionShape lam).colLen 0 = 3 := colLen_eq_of_mem fun i => by
    rw [hm]; rcases i with _ | _ | _ | i <;> simp
  have hf := tabCount_mul_hooks (partitionShape lam) d
  rw [hc] at hf
  simp [QOU.QBeta.WenzlWeight.hook, hr, h0] at hf
  have := six_mul_choose d
  linarith

theorem partition_three (lam : Nat.Partition 3) :
    lam.parts = {3} ∨ lam.parts = {2, 1} ∨ lam.parts = {1, 1, 1} := by
  obtain ⟨s, hs, h3⟩ := lam
  simp only
  have key : ∀ t : Multiset ℕ, (∀ i ∈ t, 0 < i) → (t.sum = 0 → t = 0) ∧ (t.sum = 1 → t = {1}) ∧
      (t.sum = 2 → t = {2} ∨ t = {1, 1}) ∧
      (t.sum = 3 → t = {3} ∨ t = {2, 1} ∨ t = {1, 1, 1}) := by
    intro t
    induction t using Multiset.induction_on with
    | empty => simp
    | cons a t ih =>
      intro ht
      have ha := ht a (Multiset.mem_cons_self a t)
      obtain ⟨h0, h1, h2, -⟩ := ih fun i hi => ht i (Multiset.mem_cons_of_mem hi)
      rw [Multiset.sum_cons]
      refine ⟨by omega, fun h => ?_, fun h => ?_, fun h => ?_⟩
      · obtain rfl : a = 1 := by omega
        rw [h0 (by omega)]; rfl
      · obtain rfl | rfl : a = 1 ∨ a = 2 := by omega
        · rw [h1 (by omega)]; exact Or.inr rfl
        · rw [h0 (by omega)]; exact Or.inl rfl
      · obtain rfl | rfl | rfl : a = 1 ∨ a = 2 ∨ a = 3 := by omega
        · rcases h2 (by omega) with rfl | rfl
          · exact Or.inr (Or.inl (Multiset.cons_swap 1 2 0))
          · exact Or.inr (Or.inr rfl)
        · rw [h1 (by omega)]; exact Or.inr (Or.inl rfl)
        · rw [h0 (by omega)]; exact Or.inl rfl
  exact (key s fun i hi => hs hi).2.2.2 h3

theorem sum_partition_three {M : Type*} [AddCommMonoid M] (f : Nat.Partition 3 → M)
    {a b c : Nat.Partition 3} (ha : a.parts = {3}) (hb : b.parts = {2, 1})
    (hc : c.parts = {1, 1, 1}) : ∑ lam, f lam = f a + f b + f c := by
  have h : (univ : Finset (Nat.Partition 3)) = {a, b, c} := by
    ext lam
    simp only [mem_univ, mem_insert, mem_singleton, true_iff, Nat.Partition.ext_iff, ha, hb, hc]
    exact partition_three lam
  have h1 : a ≠ b := fun e => by rw [e, hb] at ha; exact absurd ha (by decide)
  have h2 : a ≠ c := fun e => by rw [e, hc] at ha; exact absurd ha (by decide)
  have h3 : b ≠ c := fun e => by rw [e, hc] at hb; exact absurd hb (by decide)
  rw [h, sum_insert (by simp [h1, h2]), sum_insert (by simp [h3]), sum_singleton, add_assoc]

/-- The shapes `(3)`, `(2, 1)`, `(1, 1, 1)` have `1`, `2`, `1` standard tableaux. Read off from the
total count at `d = 1, 2, 3`. -/
theorem card_standard_three {a b c : Nat.Partition 3} (ha : a.parts = {3}) (hb : b.parts = {2, 1})
    (hc : c.parts = {1, 1, 1}) :
    Fintype.card (StandardYoungTableau (partitionShape a)) = 1 ∧
      Fintype.card (StandardYoungTableau (partitionShape b)) = 2 ∧
      Fintype.card (StandardYoungTableau (partitionShape c)) = 1 := by
  have h : ∀ d, _ := fun d => (Equiv.sum_comp (partitionShapeEquiv 3) _).trans
    (sum_card_mul_tabCount 2 d)
  simp only [sum_partition_three _ ha hb hc, partitionShapeEquiv_apply, tabCount_three a ha,
    tabCount_two_one b hb, tabCount_one_one_one c hc] at h
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  simp [Nat.choose] at h1 h2 h3
  have k1 : Fintype.card (StandardYoungTableau (partitionShape a)) = 1 := h1
  have k2 : Fintype.card (StandardYoungTableau (partitionShape a)) * 4 +
      Fintype.card (StandardYoungTableau (partitionShape b)) * 2 = 8 := h2
  have k3 : Fintype.card (StandardYoungTableau (partitionShape a)) * 10 +
      Fintype.card (StandardYoungTableau (partitionShape b)) * 8 +
      Fintype.card (StandardYoungTableau (partitionShape c)) = 27 := h3
  omega

end Three

end QOU.SchurWeyl.TableauCount
