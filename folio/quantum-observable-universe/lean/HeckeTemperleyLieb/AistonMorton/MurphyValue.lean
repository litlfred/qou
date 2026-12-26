/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import HeckeTemperleyLieb.AistonMorton.Idempotent
import HeckeTemperleyLieb.AistonMorton.Peel

/-!
# The Murphy elements on a Young symmetriser (Aiston-Morton, Lemma 5.6)

Let `s` be a unit of a commutative ring `K` and `q = s²`. The elements `g_i = s⁻¹ T_i` satisfy the braid
relations and `g² = (s - s⁻¹) g + 1`. The Murphy element `M(k)` is the sum of the positive transposition
braids `ω_{(i k)}`, `i < k`. Let the cell number `k` of `lam` lie in the row `i` and the column `j`. Then

`rowSum lam * M(k) * a * colSum lam = s^{j-i} [j-i] • rowSum lam * a * colSum lam` for every `a`

(`rowSum_murphy`). The scalar `contentVal s c = s^c [c]` is defined without a division, and
`(s - s⁻¹) contentVal s c = s^{2c} - 1`.

The proof goes along the rows. One step to the right uses only that `rowSum` is an eigenvector. One step
down uses that `rowSum` times the sum of the coset representatives of a row in the row with one more cell
is a multiple of the Young sum of blocks that no permutation separates from the columns
(`rowSum_mul_coset`), so the vanishing lemma applies.

## References

* A. K. Aiston, H. R. Morton, *Idempotents of Hecke algebras of type A* (1998), Lemma 5.6.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AistonMorton

open QOU.BraidKnot QOU.BraidKnot.HeckeMurphy QOU.Hecke.TwBasis Equiv Finset
open QOU.Hecke.IwahoriHecke (σ)

variable {K : Type*} [CommRing K] {n : ℕ} {lam : YoungDiagram}

/-! ## The scalar -/

/-- `s^c [c]`, that is `s + s³ + ⋯ + s^{2c-1}` for `c ≥ 0` and `-(s⁻¹ + ⋯ + s^{2c+1})` for `c < 0`. -/
def contentVal (s : Kˣ) : ℤ → K
  | .ofNat k => ∑ j ∈ range k, (s : K) ^ (2 * j + 1)
  | .negSucc k => -∑ j ∈ range (k + 1), ((s⁻¹ : Kˣ) : K) ^ (2 * j + 1)

theorem contentVal_zero (s : Kˣ) : contentVal s 0 = 0 := rfl

theorem contentVal_succ (s : Kˣ) (c : ℤ) :
    contentVal s (c + 1) = (s : K) ^ 2 * contentVal s c + s := by
  have hs : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := s.mul_inv
  rcases c with k | k
  · change ∑ j ∈ range (k + 1), (s : K) ^ (2 * j + 1) = (s : K) ^ 2 * ∑ j ∈ range k, (s : K) ^ (2 * j + 1) + s
    rw [sum_range_succ', Finset.mul_sum]
    congr 1
    · exact sum_congr rfl fun j _ => by ring
    · ring
  · have h1 : ∀ m, (s : K) ^ 2 * -∑ j ∈ range (m + 1), ((s⁻¹ : Kˣ) : K) ^ (2 * j + 1) + s
        = -∑ j ∈ range m, ((s⁻¹ : Kˣ) : K) ^ (2 * j + 1) := fun m => by
      induction m with
      | zero => rw [sum_range_one, sum_range_zero]; linear_combination (-(s : K)) * hs
      | succ m ih =>
        rw [sum_range_succ, neg_add, mul_add, add_right_comm, ih, sum_range_succ _ m, neg_add]
        congr 1
        rw [show 2 * (m + 1) + 1 = 2 * m + 1 + 2 by ring, pow_add]
        linear_combination (-((s⁻¹ : Kˣ) : K) ^ (2 * m + 1) * ((s : K) * ((s⁻¹ : Kˣ) : K) + 1)) * hs
    change _ = (s : K) ^ 2 * -∑ j ∈ range (k + 1), ((s⁻¹ : Kˣ) : K) ^ (2 * j + 1) + s
    rw [h1]
    rcases k with _ | k
    · rw [sum_range_zero, neg_zero]; rfl
    · have : Int.negSucc (k + 1) + 1 = Int.negSucc k := by omega
      rw [this]; rfl

theorem contentVal_pred (s : Kˣ) (c : ℤ) :
    contentVal s (c - 1) = ((s⁻¹ : Kˣ) : K) ^ 2 * contentVal s c - ((s⁻¹ : Kˣ) : K) := by
  have hs : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := s.mul_inv
  have h1 := contentVal_succ s (c - 1)
  rw [sub_add_cancel] at h1
  rw [h1]
  linear_combination (-(((s : K) * ((s⁻¹ : Kˣ) : K) + 1) * contentVal s (c - 1)) - ((s⁻¹ : Kˣ) : K)) * hs

theorem sub_mul_contentVal (s : Kˣ) (c : ℤ) :
    ((s : K) - ((s⁻¹ : Kˣ) : K)) * contentVal s c = ((s ^ (2 * c) : Kˣ) : K) - 1 := by
  have hs : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := s.mul_inv
  induction c using Int.induction_on with
  | zero => simp [contentVal_zero]
  | succ k ih =>
    rw [contentVal_succ, show (2 : ℤ) * (k + 1) = 2 * k + 2 by ring, zpow_add, Units.val_mul]
    have h2 : ((s ^ (2 : ℤ) : Kˣ) : K) = (s : K) ^ 2 := by norm_cast
    rw [h2]
    linear_combination (s : K) ^ 2 * ih - hs
  | pred k ih =>
    rw [contentVal_pred, show (2 : ℤ) * (-k - 1) = 2 * -k + -2 by ring, zpow_add, Units.val_mul]
    have h2 : ((s ^ (-2 : ℤ) : Kˣ) : K) = ((s⁻¹ : Kˣ) : K) ^ 2 := by
      rw [zpow_neg, ← inv_zpow]; norm_cast
    rw [h2]
    linear_combination ((s⁻¹ : Kˣ) : K) ^ 2 * ih - hs

/-! ## The braid generators -/

/-- The parameter `q = s²` as a unit. -/
abbrev qs (s : Kˣ) : K := ((s ^ 2 : Kˣ) : K)

instance (s : Kˣ) : Invertible (qs s) := (s ^ 2).invertible

theorem qs_eq (s : Kˣ) : qs s = (s : K) ^ 2 := Units.val_pow_eq_pow_val s 2

theorem invOf_qs (s : Kˣ) : ⅟(qs s) = ((s⁻¹ : Kˣ) : K) ^ 2 := by
  have h1 : ⅟(qs s) * qs s = 1 := invOf_mul_self _
  have h2 : qs s * ((s⁻¹ : Kˣ) : K) ^ 2 = 1 := by rw [qs_eq, ← mul_pow, s.mul_inv, one_pow]
  exact left_inv_eq_right_inv h1 h2

variable (s : Kˣ)

/-- The generators `g_i = s⁻¹ T_i` with `g² = (s - s⁻¹) g + 1`. -/
def br (n i : ℕ) : QOU.Hecke.IwahoriHecke K (qs s) n := ((s⁻¹ : Kˣ) : K) • gen K (qs s) n i

theorem gen_eq (i : ℕ) : gen K (qs s) n i = (s : K) • br s n i := by
  rw [br, smul_smul, s.mul_inv, one_smul]

theorem br_quad (i : ℕ) (hi : i < n) :
    br s n i * br s n i = ((s : K) - ((s⁻¹ : Kˣ) : K)) • br s n i + 1 := by
  have hs : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := s.mul_inv
  rw [br, gen_of_lt _ _ hi, smul_mul_smul_comm, QOU.Hecke.IwahoriHecke.σ_quadratic, qs_eq]
  linear_combination (norm := module)
    (((s : K) * ((s⁻¹ : Kˣ) : K) + 1) * hs) • (1 : QOU.Hecke.IwahoriHecke K (qs s) n)
      + ((s : K) * ((s⁻¹ : Kˣ) : K) * hs) • σ K (qs s) n ⟨i, hi⟩

theorem br_braid (i : ℕ) (hi : i + 1 < n) :
    br s n i * br s n (i + 1) * br s n i = br s n (i + 1) * br s n i * br s n (i + 1) := by
  have h1 := QOU.Hecke.IwahoriHecke.σ_braid K (qs s) n ⟨i, by omega⟩ hi
  simp only [br, gen_of_lt K (qs s) hi, gen_of_lt K (qs s) (show i < n by omega), smul_mul_smul_comm]
  rw [h1]

theorem br_far (i j : ℕ) (hij : i + 2 ≤ j) (hj : j < n) : br s n i * br s n j = br s n j * br s n i := by
  have h1 := QOU.Hecke.IwahoriHecke.σ_commute K (qs s) n ⟨j, hj⟩ ⟨i, by omega⟩ hij
  simp only [br, gen_of_lt K (qs s) hj, gen_of_lt K (qs s) (show i < n by omega), smul_mul_smul_comm]
  rw [h1]

theorem dn_gen (u k : ℕ) :
    RowStep.dn (gen K (qs s) n) u k = (s : K) ^ k • RowStep.dn (br s n) u k := by
  induction k with
  | zero => rw [RowStep.dn, RowStep.dn, pow_zero, one_smul]
  | succ k ih => rw [RowStep.dn, RowStep.dn, ih, gen_eq, smul_mul_smul_comm, pow_succ']

theorem cosetSum_eq (u m : ℕ) : RowStep.cosetSum (s : K) (br s n) u m
    = ∑ j ∈ range (m + 1), RowStep.dn (gen K (qs s) n) (u + j) (m - j) :=
  sum_congr rfl fun j _ => (dn_gen s (u + j) (m - j)).symm

theorem rowSum_mul_br (h : Specht.nOf lam = n + 1) (i : ℕ) (hi : i < n)
    (hr : rowF h ⟨i, by omega⟩ = rowF h ⟨i + 1, by omega⟩) :
    rowSum K (qs s) h * br s n i = (s : K) • rowSum K (qs s) h := by
  have h1 := (isPair K (qs s) (n := n)).youngSum_mul (i := ⟨i, hi⟩) (f := rowF h) hr
  rw [br, gen_of_lt K _ hi, mul_smul_comm, rowSum, h1, smul_smul, qs_eq]
  congr 1
  have hs : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := s.mul_inv
  linear_combination (s : K) * hs

/-! ## The elements that vanish on the columns -/

/-- The elements `a` with `a b colSum = 0` for all `b`. -/
noncomputable def annCol (h : Specht.nOf lam = n + 1) : Submodule K (QOU.Hecke.IwahoriHecke K (qs s) n) where
  carrier := {a | ∀ b, a * b * colSum K (qs s) h = 0}
  add_mem' ha hb c := by rw [add_mul, add_mul, ha c, hb c, add_zero]
  zero_mem' c := by rw [zero_mul, zero_mul]
  smul_mem' c a ha b := by rw [smul_mul_assoc, smul_mul_assoc, ha b, smul_zero]

theorem annCol_mul (h : Specht.nOf lam = n + 1) {a : QOU.Hecke.IwahoriHecke K (qs s) n}
    (ha : a ∈ annCol s h) (b : QOU.Hecke.IwahoriHecke K (qs s) n) : a * b ∈ annCol s h := fun c => by
  rw [mul_assoc a]
  exact ha _

/-- The blocks of the rows of the first `k` cells, and one block for each cell from `k` on. -/
noncomputable def stage (h : Specht.nOf lam = n + 1) (k : ℕ) (x : Fin (n + 1)) : ℕ :=
  if (x : ℕ) < k then rowF h x else n + 1 + x

theorem rowF_le_val (h : Specht.nOf lam = n + 1) (x : Fin (n + 1)) : rowF h x ≤ x := by
  have h1 : ∀ r ≤ rowF h x, r ≤ rowPrefix lam r := fun r => by
    induction r with
    | zero => exact fun _ => Nat.zero_le _
    | succ r ih =>
      intro h2
      have h3 := ih (by omega)
      have h4 : 0 < lam.rowLen r := YoungDiagram.mem_iff_lt_rowLen.mp
        (lam.up_left_mem (show r ≤ rowF h x by omega) (Nat.zero_le _) (cell_mem h x))
      rw [rowPrefix_succ]
      omega
  have h2 := h1 _ le_rfl
  have h3 := val_eq h x
  omega

variable (K) in
theorem stage_step (q : K) (h : Specht.nOf lam = n + 1) (k : ℕ) (hk : k < n + 1) :
    ∃ a, youngSum K q 1 (stage h (k + 1)) = a * youngSum K q 1 (stage h k) := by
  set x : Fin (n + 1) := ⟨k, hk⟩ with hx
  have hv := val_eq h x
  set u := rowPrefix lam (rowF h x) with hu
  have hk' : k = u + colF h x := hv
  suffices H : youngSum K q 1 (stage h (k + 1)) = youngSum K q 1 (stage h k)
      * ∑ j ∈ range (colF h x + 1), RowStep.dn (gen K q n) (u + j) (colF h x - j) by
    refine ⟨HeckeStarRing.hstar K q n
      (∑ j ∈ range (colF h x + 1), RowStep.dn (gen K q n) (u + j) (colF h x - j)), ?_⟩
    have h1 := congrArg (HeckeStarRing.hstar K q n) H
    rwa [HeckeStarRing.hstar_mul, hstar_youngSum, hstar_youngSum] at h1
  have hlt : ∀ y : Fin (n + 1), rowF h y < n + 1 := fun y => lt_of_le_of_lt (rowF_le_val h y) y.isLt
  refine youngSum_peel K q (r := rowF h x) (hk' ▸ hk) (fun y hy => ?_) ?_ (fun y hy => ?_) fun y hy => ?_
  · rw [← hk'] at hy
    unfold stage
    by_cases h1 : (y : ℕ) < k
    · rw [if_pos h1, if_pos (by omega)]
    · rw [if_neg h1, if_neg (by omega)]
  · have : (⟨u + colF h x, hk' ▸ hk⟩ : Fin (n + 1)) = x := Fin.ext hk'.symm
    rw [this]
    exact if_pos (Nat.lt_succ_self k)
  · rw [← hk'] at hy
    have : (⟨u + colF h x, hk' ▸ hk⟩ : Fin (n + 1)) = x := Fin.ext hk'.symm
    rw [this]
    unfold stage
    rw [if_neg (show ¬ (x : ℕ) < k from lt_irrefl k)]
    have := hlt y
    split_ifs with h1
    · omega
    · intro h2
      have : (y : ℕ) = k := by have : (x : ℕ) = k := rfl; omega
      exact hy this
  · rw [← hk'] at hy ⊢
    unfold stage
    have h2 := hlt x
    split_ifs with h1
    · have h3 := (lt_rowPrefix_iff h y (rowF h x)).not
      have h4 : rowF h y ≤ rowF h x := rowF_mono h (show (y : ℕ) ≤ k by omega)
      rw [← hu] at h3
      constructor
      · intro h5
        exact ⟨not_lt.mp (h3.mpr (by omega)), h1⟩
      · intro h5
        have := h3.mp (by omega)
        omega
    · constructor
      · intro h3; omega
      · intro h3; omega

theorem rowSum_eq_mul_stage (h : Specht.nOf lam = n + 1) (k : ℕ) (hk : k ≤ n + 1) :
    ∃ a, rowSum K (qs s) h = a * youngSum K (qs s) 1 (stage h k) := by
  have h1 : rowSum K (qs s) h = youngSum K (qs s) 1 (stage h (n + 1)) := by
    rw [rowSum]
    congr 1
    funext x
    exact (if_pos x.isLt).symm
  rw [h1]
  induction hd : n + 1 - k generalizing k with
  | zero => exact ⟨1, by rw [one_mul, show n + 1 = k by omega]⟩
  | succ d ih =>
    obtain ⟨a, ha⟩ := ih (k + 1) (by omega) (by omega)
    obtain ⟨b, hb⟩ := stage_step K (qs s) h k (by omega)
    exact ⟨a * b, by rw [ha, hb, mul_assoc]⟩

/-- The sum of the coset representatives of the row `r` in the row with one more cell kills the columns. -/
theorem rowSum_mul_coset (h : Specht.nOf lam = n + 1) {x : Fin (n + 1)} {r : ℕ} (hr : rowF h x = r + 1)
    (hc : colF h x = 0) :
    rowSum K (qs s) h * RowStep.cosetSum (s : K) (br s n) (rowPrefix lam r) (lam.rowLen r)
      ∈ annCol s h := by
  have hv := val_eq h x
  rw [hr, hc, add_zero, rowPrefix_succ] at hv
  obtain ⟨a, ha⟩ := rowSum_eq_mul_stage s h (x : ℕ) x.isLt.le
  have hlt : ∀ y : Fin (n + 1), rowF h y < n + 1 := fun y => lt_of_le_of_lt (rowF_le_val h y) y.isLt
  set p' : Fin (n + 1) → ℕ := fun y => if y = x then r else stage h x y with hp'
  have hk : rowPrefix lam r + lam.rowLen r < n + 1 := hv ▸ x.isLt
  have hxe : (⟨rowPrefix lam r + lam.rowLen r, hk⟩ : Fin (n + 1)) = x := Fin.ext hv.symm
  have hrow : ∀ y : Fin (n + 1), (y : ℕ) < x → rowF h y ≤ r := fun y hy => by
    have := (lt_rowPrefix_iff h y (r + 1)).mp (by rw [rowPrefix_succ]; omega)
    omega
  have hpeel : youngSum K (qs s) 1 p' = youngSum K (qs s) 1 (stage h x)
      * RowStep.cosetSum (s : K) (br s n) (rowPrefix lam r) (lam.rowLen r) := by
    rw [cosetSum_eq]
    refine youngSum_peel K (qs s) (r := r) hk (fun y hy => ?_) ?_ (fun y hy => ?_) fun y hy => ?_
    · rw [← hv] at hy
      exact if_neg fun h1 => hy (by rw [h1])
    · rw [hxe]; exact if_pos rfl
    · rw [hxe]
      rw [← hv] at hy
      unfold stage
      rw [if_neg (lt_irrefl _)]
      have := hlt y
      split_ifs with h1
      · omega
      · omega
    · rw [← hv] at hy ⊢
      unfold stage
      have h2 := hlt x
      split_ifs with h1
      · have h3 := (lt_rowPrefix_iff h y r).not
        have h4 := hrow y h1
        constructor
        · intro h5
          exact ⟨not_lt.mp (h3.mpr (by omega)), h1⟩
        · intro h5
          have := h3.mp (by omega)
          omega
      · constructor
        · intro h3; omega
        · intro h3; omega
  have hmono : Monotone p' := fun y z hyz => by
    have hyz' : (y : ℕ) ≤ z := hyz
    have h1 := hlt y
    have h2 := hlt x
    have h3 : rowF h y ≤ rowF h z := rowF_mono h hyz
    simp only [hp', stage]
    by_cases e1 : y = x <;> by_cases e2 : z = x
    · rw [if_pos e1, if_pos e2]
    · rw [if_pos e1, if_neg e2]
      have : (z : ℕ) ≠ x := fun e => e2 (Fin.ext e)
      rw [e1] at hyz'
      rw [if_neg (by omega)]
      omega
    · rw [if_neg e1, if_pos e2]
      have : (y : ℕ) ≠ x := fun e => e1 (Fin.ext e)
      rw [e2] at hyz'
      rw [if_pos (by omega)]
      exact hrow y (by omega)
    · rw [if_neg e1, if_neg e2]
      split_ifs <;> omega
  have hsep : ∀ w, ¬ Separates p' (rowF (nOf_transpose h)) w := fun w hs => by
    have h1 := card_le_rowPrefix (nOf_transpose h) hs (S := Finset.Iic x) (r := r + 1) fun y hy => by
      have hy' : (y : ℕ) ≤ x := Fin.le_def.mp (Finset.mem_Iic.mp hy)
      simp only [hp', stage]
      by_cases e1 : y = x
      · rw [if_pos e1]; exact Nat.lt_succ_self r
      · have : (y : ℕ) ≠ x := fun e => e1 (Fin.ext e)
        rw [if_neg e1, if_pos (by omega)]
        exact Nat.lt_succ_of_le (hrow y (by omega))
    rw [YoungDiagram.transpose_transpose, Fin.card_Iic, rowPrefix_succ] at h1
    omega
  intro b
  rw [ha, mul_assoc a, ← hpeel, mul_assoc a, mul_assoc a]
  have h2 := sandwich_zero_of (K := K) (q := qs s) hmono (rowF_mono (nOf_transpose h)) hsep b
  rw [colSum, h2, mul_zero]

/-! ## The value -/

/-- The content of the cell number `x`: column minus row. -/
noncomputable def contentF (h : Specht.nOf lam = n + 1) (x : Fin (n + 1)) : ℤ := (colF h x : ℤ) - rowF h x

theorem rowSum_murphy_mem (h : Specht.nOf lam = n + 1) (x : Fin (n + 1)) :
    rowSum K (qs s) h * RowStep.murphyAdd (br s n) x - contentVal s (contentF h x) • rowSum K (qs s) h
      ∈ annCol s h := by
  have hZ : ∀ a ∈ annCol s h, ∀ b, a * b ∈ annCol s h := fun a ha b => annCol_mul s h ha b
  induction hx : (x : ℕ) using Nat.strong_induction_on generalizing x with
  | _ k ih =>
  subst hx
  have hv := val_eq h x
  rcases hc : colF h x with _ | c
  · rcases hr : rowF h x with _ | r
    · rw [hc, hr, rowPrefix_zero] at hv
      rw [contentF, hc, hr, hv]
      simp only [Nat.cast_zero, sub_zero, contentVal_zero, RowStep.murphyAdd, mul_zero, zero_smul]
      exact (annCol s h).zero_mem
    · have hmem : (r, 0) ∈ lam :=
        lam.up_left_mem (show r ≤ rowF h x by omega) (Nat.zero_le _) (cell_mem h x)
      have hlen := YoungDiagram.mem_iff_lt_rowLen.mp hmem
      obtain ⟨m, hm⟩ : ∃ m, lam.rowLen r = m + 1 := ⟨lam.rowLen r - 1, by omega⟩
      obtain ⟨y, hy1, hy2⟩ := exists_cell h hmem
      have hvy := val_eq h y
      rw [hy1, hy2, add_zero] at hvy
      have hco := rowSum_mul_coset s h hr hc
      rw [hc, hr, rowPrefix_succ, hm, add_zero] at hv
      rw [hm, ← hvy] at hco
      rw [← hvy] at hv
      have h1 := ih y (by omega) y rfl
      have h2 := RowStep.murphyAdd_row s.mul_inv (br_braid s) (br_far s) (br_quad s) hZ (y : ℕ) m
        (by have := x.isLt; omega) (fun i h3 h4 => ?_) hco h1
      · rw [← hv] at h2
        have h3 : contentF h x = contentF h y - 1 := by
          rw [contentF, contentF, hc, hr, hy1, hy2]; push_cast; ring
        rw [h3, contentVal_pred]
        exact h2
      · have hx := x.isLt
        refine rowSum_mul_br s h i (by omega) ?_
        have h5 : ∀ z : Fin (n + 1), (y : ℕ) ≤ z → (z : ℕ) < x → rowF h z = r := fun z h6 h7 => by
          have h8 := (lt_rowPrefix_iff h z r).not.mp (by omega)
          have h9 := (lt_rowPrefix_iff h z (r + 1)).mp (by rw [rowPrefix_succ, hm]; omega)
          omega
        rw [h5 _ h3 (by simp only; omega), h5 _ (by simp only; omega) (by simp only; omega)]
  · obtain ⟨y, hy1, hy2⟩ := exists_cell h
      (lam.up_left_mem le_rfl (show c ≤ colF h x by omega) (cell_mem h x))
    have hvy := val_eq h y
    rw [hy1, hy2] at hvy
    rw [hc] at hv
    have hxy : (x : ℕ) = y + 1 := by omega
    have h1 := ih y (by omega) y rfl
    have hx := x.isLt
    have h2 := RowStep.murphyAdd_next hZ (rowSum_mul_br s h y (by omega) (by
      have e1 : (⟨(y : ℕ), by omega⟩ : Fin (n + 1)) = y := rfl
      have e2 : (⟨(y : ℕ) + 1, by omega⟩ : Fin (n + 1)) = x := Fin.ext hxy.symm
      rw [e1, e2, hy1])) h1
    have h3 : contentF h x = contentF h y + 1 := by
      rw [contentF, contentF, hc, hy1, hy2]; push_cast; ring
    rw [hxy, h3, contentVal_succ]
    exact h2

/-- **Aiston-Morton, Lemma 5.6.** The Murphy element of the cell number `x` between the symmetriser of the
rows and the antisymmetriser of the columns is the scalar `s^c [c]`, `c` the content of the cell.

Cited result: hecidem#lemma:5.6 -/
theorem rowSum_murphy (h : Specht.nOf lam = n + 1) (x : Fin (n + 1))
    (a : QOU.Hecke.IwahoriHecke K (qs s) n) :
    rowSum K (qs s) h * RowStep.murphyAdd (br s n) x * a * colSum K (qs s) h
      = contentVal s (contentF h x) • (rowSum K (qs s) h * a * colSum K (qs s) h) := by
  have h1 := rowSum_murphy_mem s h x a
  rw [sub_mul, sub_mul, smul_mul_assoc, smul_mul_assoc, sub_eq_zero] at h1
  exact h1

end QOU.BraidKnot.AistonMorton
