/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ChapotonNewtonConjecture

/-!
# Strict colourings of a poset and `q`-Ehrhart polynomials at negative `q`-integers

Let `r` be a partial order on `m` elements and `E` the `q`-Ehrhart polynomial of its order polytope,
so that `E([n]) = Σ q^|σ|` over the increasing colourings `σ` with values in `{0, …, n}`.

* `exists_unique_degree` (Chapoton, arXiv 1301.1844, Proposition 4.1): `E` exists over `ℚ(q)`, is
  unique, and has degree `m`.
* `eval_numerator_neg`: the value of `[m]! E` at `[-n]` over any commutative ring, for a natural
  labelling.
* `reciprocity` (Proposition 4.2): `(-1)^m E([-n]) = Σ q^(-|σ|)`, over the strictly increasing
  colourings with values in `{1, …, n - 1}`. The printed statement has the weight `q^|σ|`, which
  must be read with `1/q` for `q`, as in the reciprocity theorem it is derived from:
  `printed_weight_fails` is the case of one element and `n = 2`.

The strict colourings are sorted with ties in the opposite order of the labels. This exchanges the
descents and the ascents of a linear extension.
-/

set_option autoImplicit false

namespace MathlibExt.PPartitionReciprocity

open Finset Polynomial PPartitionLinearExtension OrderPolytopeQEhrhart ChapotonNewtonConjecture
  LinearExtensionMajorIndex

variable {R : Type*} [CommRing R] {m : ℕ}

/-! ### Strict partitions -/

/-- The functions with values below `N` and `σ y < σ x` whenever `r x y` and `x ≠ y`. -/
def strictPartitions (r : Fin m → Fin m → Prop) [DecidableRel r] (N : ℕ) : Finset (Fin m → ℕ) :=
  (Fintype.piFinset fun _ => range N).filter fun σ => ∀ x y, r x y → x ≠ y → σ y < σ x

theorem mem_strictPartitions {r : Fin m → Fin m → Prop} [DecidableRel r] {N : ℕ} {σ : Fin m → ℕ} :
    σ ∈ strictPartitions r N ↔ (∀ x, σ x < N) ∧ ∀ x y, r x y → x ≠ y → σ y < σ x := by
  simp [strictPartitions]

/-- The permutation with the labels reversed. -/
def flip (π : Equiv.Perm (Fin m)) : Equiv.Perm (Fin m) := π.trans Fin.revPerm

theorem flip_flip (π : Equiv.Perm (Fin m)) : flip (flip π) = π :=
  Equiv.ext fun _ => Fin.rev_rev _

theorem flip_lt {π : Equiv.Perm (Fin m)} {i j : Fin m} : flip π i < flip π j ↔ π j < π i :=
  Fin.rev_lt_rev

theorem descent_flip (π : Equiv.Perm (Fin m)) {i : ℕ} (hi : i + 1 < m) :
    descent (flip π) i + descent π i = 1 := by
  have hne : π ⟨i, by omega⟩ ≠ π ⟨i + 1, hi⟩ := π.injective.ne (by simp)
  unfold descent
  rcases lt_or_gt_of_ne hne with h | h
  · rw [if_pos ⟨hi, flip_lt.2 h⟩, if_neg fun ⟨_, h'⟩ => lt_asymm h h']
  · rw [if_neg fun ⟨_, h'⟩ => lt_asymm h (flip_lt.1 h'), if_pos ⟨hi, h⟩]

/-- **The strict partitions, by linear extension.** -/
theorem sum_strictPartitions (r : Fin m → Fin m → Prop) [DecidableRel r]
    (hr : ∀ x y, r x y → x ≤ y) (q : Rˣ) (N : ℕ) :
    ∑ σ ∈ strictPartitions r N, (q : R) ^ ∑ x, σ x =
      ∑ π ∈ linearExtensions r, ∑ a ∈ stepSeq (descent (flip π)) m N, (q : R) ^ ∑ i, a i := by
  let srt : (Fin m → ℕ) → Equiv.Perm (Fin m) := fun σ => flip (sortDesc (σ ∘ Fin.rev))
  have hsrt : ∀ σ : Fin m → ℕ, ∀ i j : Fin m, (j : ℕ) = i + 1 →
      σ (srt σ j) + descent (flip (srt σ)) i ≤ σ (srt σ i) := fun σ i j hij => by
    have h := eq_sortDesc_iff.1 (rfl : sortDesc (σ ∘ Fin.rev) = _) i j hij
    simp only [srt, flip_flip]; exact h
  rw [sum_sigma']
  refine sum_nbij' (fun σ => ⟨srt σ, σ ∘ srt σ⟩) (fun p => p.2 ∘ p.1.symm) ?_ ?_ ?_ ?_ ?_
  · intro σ hσ
    obtain ⟨h1, h2⟩ := mem_strictPartitions.1 hσ
    refine mem_sigma.2 ⟨mem_linearExtensions.2 fun i j hij => ?_,
      mem_stepSeq.2 ⟨fun i => h1 _, hsrt σ⟩⟩
    by_contra hlt
    have hlt := not_le.1 hlt
    have h3 := h2 _ _ hij ((srt σ).injective.ne hlt.ne')
    have h4 := le_of_step (a := fun i => σ (srt σ i)) (hsrt σ) hlt.le
    exact absurd h3 (not_lt.2 h4)
  · rintro ⟨π, a⟩ hp
    obtain ⟨hπ, ha⟩ := mem_sigma.1 hp
    obtain ⟨h1, h2⟩ := mem_stepSeq.1 ha
    refine mem_strictPartitions.2 ⟨fun _ => h1 _, fun x y hxy hne => ?_⟩
    obtain ⟨i, rfl⟩ := π.surjective x
    obtain ⟨j, rfl⟩ := π.surjective y
    have hij : i < j := lt_of_le_of_ne (mem_linearExtensions.1 hπ _ _ hxy) fun h => hne (h ▸ rfl)
    simp only [Function.comp_apply, Equiv.symm_apply_apply]
    refine lt_of_le_of_ne (le_of_step h2 hij.le) fun he => ?_
    have hs : flip π = sortDesc (a ∘ (flip π).symm) := eq_sortDesc_iff.2 (by simpa using h2)
    have h3 := (Tuple.eq_sort_iff.1 hs).2 i j hij
      (congrArg OrderDual.toDual (by simpa using he.symm))
    exact absurd (hr _ _ hxy) (not_le.2 (flip_lt.1 h3))
  · intro σ _; ext x; simp
  · rintro ⟨π, a⟩ hp
    have ha := (mem_stepSeq.1 (mem_sigma.1 hp).2).2
    have hs : flip π = sortDesc ((a ∘ π.symm) ∘ Fin.rev) := eq_sortDesc_iff.2 (by
      intro i j hij
      have h := ha i j hij
      simpa [flip] using h)
    have hs' : srt (a ∘ π.symm) = π := by simp only [srt]; rw [← hs, flip_flip]
    simp only [hs', Sigma.mk.injEq, heq_eq_eq, true_and]
    ext i; simp
  · intro σ _
    exact congrArg _ (Equiv.sum_comp (srt σ) σ).symm

/-! ### `q`-integers for `1 / q` -/

theorem qz_neg (q : Rˣ) (k : ℤ) : qz q (-k) = -(((q ^ (-k) : Rˣ) : R) * qz q k) := by
  have h := qz_add q (-k) k
  rw [neg_add_cancel, qz_zero] at h
  linear_combination -h

theorem qz_inv (q : Rˣ) (k : ℤ) : qz q⁻¹ k = ((q ^ (1 - k) : Rˣ) : R) * qz q k := by
  have hstep : ∀ k : ℤ, qz q⁻¹ (k + 1) - ((q ^ (1 - (k + 1)) : Rˣ) : R) * qz q (k + 1) =
      qz q⁻¹ k - ((q ^ (1 - k) : Rˣ) : R) * qz q k := fun k => by
    have h1 := qz_add q 1 k
    have h2 : qz q 1 = 1 := by simpa using qz_succ q 0
    rw [add_comm 1 k, h2, zpow_one] at h1
    have h3 : ((q ^ (1 - k) : Rˣ) : R) = ((q ^ (1 - (k + 1)) : Rˣ) : R) * q := by
      rw [← Units.val_mul, ← zpow_add_one]; congr 2; ring
    have h4 : ((q⁻¹ ^ k : Rˣ) : R) = ((q ^ (1 - (k + 1)) : Rˣ) : R) := by
      rw [inv_zpow, ← zpow_neg]; congr 2; ring
    rw [qz_succ, h1, h3, h4]; ring
  refine sub_eq_zero.1 ?_
  induction k using Int.induction_on with
  | zero => simp
  | succ k ih => rw [hstep, ih]
  | pred k ih => rw [← hstep, sub_add_cancel, ih]

theorem prod_zpow (q : Rˣ) (f : ℕ → ℤ) (k : ℕ) :
    ∏ i ∈ range k, ((q ^ f i : Rˣ) : R) = ((q ^ ∑ i ∈ range k, f i : Rˣ) : R) := by
  induction k with
  | zero => simp
  | succ k ih => rw [prod_range_succ, sum_range_succ, ih, zpow_add, Units.val_mul]

theorem des_flip (π : Equiv.Perm (Fin m)) :
    des (descent (flip π)) m + des (descent π) m = m - 1 := by
  rw [des, des, ← sum_add_distrib, sum_congr rfl fun i hi =>
    descent_flip π (by have := mem_range.1 hi; omega)]
  simp

theorem maj_flip (π : Equiv.Perm (Fin m)) :
    maj (descent (flip π)) m + maj (descent π) m = ∑ i ∈ range m, i := by
  rw [maj, maj, ← sum_add_distrib, sum_congr rfl fun i hi => by
    rw [← mul_add, descent_flip π (by have := mem_range.1 hi; omega), mul_one]]
  cases m with
  | zero => rfl
  | succ m => rw [Nat.add_sub_cancel, sum_range_succ' (fun i => i)]; rfl

/-! ### Reciprocity -/

/-- The strictly increasing colourings with values in `{1, …, n - 1}`. -/
def strictColourings (r : Fin m → Fin m → Prop) [DecidableRel r] (n : ℕ) : Finset (Fin m → ℕ) :=
  (Fintype.piFinset fun _ => Ico 1 n).filter fun σ => ∀ x y, r x y → x ≠ y → σ x < σ y

theorem mem_strictColourings {r : Fin m → Fin m → Prop} [DecidableRel r] {n : ℕ} {σ : Fin m → ℕ} :
    σ ∈ strictColourings r n ↔
      (∀ x, 1 ≤ σ x ∧ σ x < n) ∧ ∀ x y, r x y → x ≠ y → σ x < σ y := by
  simp [strictColourings]

theorem sum_strictColourings (r : Fin m → Fin m → Prop) [DecidableRel r] (q : Rˣ) (N : ℕ) :
    ∑ σ ∈ strictColourings r (N + 1), (q : R) ^ ∑ x, σ x =
      (q : R) ^ m * ∑ σ ∈ strictPartitions (fun i j => r j i) N, (q : R) ^ ∑ x, σ x := by
  rw [mul_sum]
  symm
  refine sum_nbij' (fun σ x => σ x + 1) (fun σ x => σ x - 1) ?_ ?_ ?_ ?_ ?_
  · intro σ hσ
    obtain ⟨h1, h2⟩ := mem_strictPartitions.1 hσ
    exact mem_strictColourings.2 ⟨fun x => ⟨by simp, Nat.succ_lt_succ (h1 x)⟩, fun x y h hne =>
      Nat.succ_lt_succ (h2 y x h hne.symm)⟩
  · intro σ hσ
    obtain ⟨h1, h2⟩ := mem_strictColourings.1 hσ
    refine mem_strictPartitions.2 ⟨fun x => ?_, fun x y h hne => ?_⟩
    · have := h1 x; simp only; omega
    · have := h2 y x h hne.symm; have := h1 y; simp only; omega
  · intro σ _; ext x; simp
  · intro σ hσ
    ext x
    have := (mem_strictColourings.1 hσ).1 x; simp only; omega
  · intro σ _
    rw [← pow_add, sum_add_distrib]; simp [add_comm]

/-- **Reciprocity over any commutative ring**, for a natural labelling. -/
theorem eval_numerator_neg (r : Fin m → Fin m → Prop) [DecidableRel r] (hr : ∀ i j, r i j → j ≤ i)
    (q : Rˣ) {n : ℕ} (hn : 1 ≤ n) : (numerator r q).eval (qz q (-(n : ℤ))) =
      (-1) ^ m * (qfact q m * ∑ σ ∈ strictColourings r n, ((q⁻¹ : Rˣ) : R) ^ ∑ x, σ x) := by
  obtain ⟨N, rfl⟩ : ∃ N, n = N + 1 := ⟨n - 1, by omega⟩
  rw [sum_strictColourings, sum_strictPartitions _ (fun x y h => hr y x h), numerator,
    eval_finset_sum, mul_sum, mul_sum, mul_sum]
  refine sum_congr rfl fun π _ => ?_
  -- the `q`-factorials for `q` and `1 / q`
  have hfact : qfact q m = ((q ^ (∑ i ∈ range m, (i : ℤ)) : Rˣ) : R) * qfact q⁻¹ m := by
    rw [qfact, qfact, ← prod_zpow, ← prod_mul_distrib]
    refine prod_congr rfl fun i _ => ?_
    rw [qz_inv, ← mul_assoc, ← Units.val_mul, ← zpow_add]
    simp
  have hstep := factorial_mul_sum_stepSeq q⁻¹ m (descent (flip π)) (descent_le_one _) N
  have hrise : qrise q⁻¹ ((N : ℤ) - des (descent (flip π)) m) m =
      ((q ^ (∑ i ∈ range m, (1 - ((N : ℤ) - des (descent (flip π)) m + i))) : Rˣ) : R) *
        qrise q ((N : ℤ) - des (descent (flip π)) m) m := by
    rw [qrise, qrise, ← prod_zpow, ← prod_mul_distrib]
    exact prod_congr rfl fun i _ => qz_inv q _
  have hleft : ∏ i ∈ range m, (C (qz q ((i + 1 : ℤ) - des (descent π) m)) +
      C ((q ^ ((i + 1 : ℤ) - des (descent π) m) : Rˣ) : R) * X).eval (qz q (-((N + 1 : ℕ) : ℤ))) =
      (-1) ^ m * (((q ^ (∑ i ∈ range m, -((N : ℤ) - des (descent (flip π)) m + i)) : Rˣ) : R) *
        qrise q ((N : ℤ) - des (descent (flip π)) m) m) := by
    have h1 : ∀ i ∈ range m, (C (qz q ((i + 1 : ℤ) - des (descent π) m)) +
        C ((q ^ ((i + 1 : ℤ) - des (descent π) m) : Rˣ) : R) * X).eval
          (qz q (-((N + 1 : ℕ) : ℤ))) = qz q (-((N : ℤ) + des (descent π) m - i)) := fun i _ => by
      rw [eval_add, eval_mul, eval_C, eval_C, eval_X, ← qz_add]
      congr 1; push_cast; ring
    have h2 : ∀ i ∈ range m, qz q (-((N : ℤ) + des (descent π) m - (m - 1 - i : ℕ))) =
        (-1) * (((q ^ (-((N : ℤ) - des (descent (flip π)) m + i)) : Rˣ) : R) *
          qz q ((N : ℤ) - des (descent (flip π)) m + i)) := fun i hi => by
      have h3 := des_flip π
      have h4 := mem_range.1 hi
      rw [show (N : ℤ) + des (descent π) m - (m - 1 - i : ℕ) =
        (N : ℤ) - des (descent (flip π)) m + i by omega, qz_neg]
      ring
    rw [prod_congr rfl h1, ← prod_range_reflect, prod_congr rfl h2, prod_mul_distrib,
      prod_mul_distrib, prod_const, card_range, prod_zpow, qrise]
  have hexp : (q : R) ^ maj (descent π) m *
      ((q ^ (∑ i ∈ range m, -((N : ℤ) - des (descent (flip π)) m + i)) : Rˣ) : R) =
      ((q ^ (∑ i ∈ range m, (i : ℤ)) : Rˣ) : R) * (((q⁻¹ : Rˣ) : R) ^ m *
        (((q⁻¹ : Rˣ) : R) ^ maj (descent (flip π)) m *
        ((q ^ (∑ i ∈ range m, (1 - ((N : ℤ) - des (descent (flip π)) m + i))) : Rˣ) : R))) := by
    have h5 : ((maj (descent (flip π)) m : ℕ) : ℤ) + maj (descent π) m =
        ∑ i ∈ range m, (i : ℤ) := by
      rw [← Nat.cast_add, maj_flip, Nat.cast_sum]
    simp only [← Units.val_pow_eq_pow_val, ← Units.val_mul]
    simp only [← zpow_natCast, ← zpow_neg_one, ← zpow_mul, ← zpow_add]
    congr 2
    have h6 : ∑ i ∈ range m, (1 - ((N : ℤ) - des (descent (flip π)) m + i)) =
        m + ∑ i ∈ range m, -((N : ℤ) - des (descent (flip π)) m + i) := by
      simp only [sub_eq_add_neg (1 : ℤ), sum_add_distrib]; simp
    rw [h6, ← h5]; ring
  rw [eval_mul, eval_C, eval_prod, hleft, hfact]
  rw [hrise] at hstep
  linear_combination (-1) ^ m * qrise q ((N : ℤ) - des (descent (flip π)) m) m * hexp -
    (-1) ^ m * ((q ^ (∑ i ∈ range m, (i : ℤ)) : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) ^ m * hstep

/-- For one element and `n = 2` the value `-E([-2])` is `q⁻¹`, and not `q`, for `E = 1 + q x`. -/
theorem printed_weight_fails [Nontrivial R] (q : Rˣ) (hq : (q : R) ^ 2 ≠ 1) :
    -(1 + (q : R) * qz q (-2)) = ((q⁻¹ : Rˣ) : R) ∧ -(1 + (q : R) * qz q (-2)) ≠ q := by
  have h2 : qz q 2 = 1 + q := by simpa [sum_range_succ] using qz_natCast q 2
  have hinv : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h : -(1 + (q : R) * qz q (-2)) = ((q⁻¹ : Rˣ) : R) := by
    rw [show (-2 : ℤ) = -(2 : ℤ) from rfl, qz_neg, h2, zpow_neg, ← inv_zpow, zpow_ofNat,
      Units.val_pow_eq_pow_val]
    linear_combination (((q⁻¹ : Rˣ) : R) + (q : R) * ((q⁻¹ : Rˣ) : R)+ 1) * hinv
  refine ⟨h, fun h' => hq ?_⟩
  rw [h] at h'
  rw [sq]; nth_rewrite 1 [← h']; rw [mul_comm]; exact hinv

/-! ### Over `ℚ(q)`, for every partial order -/

theorem strictColourings_relabel (r : Fin m → Fin m → Prop) [DecidableRel r]
    (σ : Equiv.Perm (Fin m)) (c : R) (n : ℕ) :
    ∑ τ ∈ strictColourings (fun i j => r (σ i) (σ j)) n, c ^ ∑ x, τ x =
      ∑ τ ∈ strictColourings r n, c ^ ∑ x, τ x := by
  refine sum_nbij' (fun τ => τ ∘ σ.symm) (fun τ => τ ∘ σ) ?_ ?_ ?_ ?_ ?_
  · intro τ hτ
    obtain ⟨h1, h2⟩ := mem_strictColourings.1 hτ
    exact mem_strictColourings.2 ⟨fun x => h1 _, fun x y h hne =>
      h2 _ _ (by simpa using h) (σ.symm.injective.ne hne)⟩
  · intro τ hτ
    obtain ⟨h1, h2⟩ := mem_strictColourings.1 hτ
    exact mem_strictColourings.2 ⟨fun x => h1 _, fun x y h hne => h2 _ _ h (σ.injective.ne hne)⟩
  · intro τ _; ext x; simp
  · intro τ _; ext x; simp
  · intro τ _; exact congrArg _ (Equiv.sum_comp σ.symm τ).symm

/-- The numerator over `ℚ(q)` has degree `m`. -/
theorem natDegree_numerator (r : Fin m → Fin m → Prop) [DecidableRel r]
    (hr : ∀ i j, r i j → j ≤ i) : (numerator r ratQ).natDegree = m := by
  obtain ⟨F, hF, h1, h2⟩ := exists_integral (fun i j => r j i) fun x y h => hr y x h
  rw [← map_ev hF, natDegree_map_eq_of_injective ev_ratQ_injective]
  exact natDegree_eq_of_le_of_coeff_ne_zero (natDegree_le_iff_coeff_eq_zero.2 fun k hk => h2 k hk)
    (h1 m le_rfl).1

/-- **Chapoton, Proposition 4.1.** The order polytope of every partial order on `m` elements has
one and only one `q`-Ehrhart polynomial over `ℚ(q)`, and its degree is `m`. -/
theorem exists_unique_degree {r : Fin m → Fin m → Prop} [DecidableRel r]
    (htrans : ∀ x y z, r x y → r y z → r x z) (hanti : ∀ x y, r x y → r y x → x = y)
    (hrefl : ∀ x, r x x) : ∃ E : (RatFunc ℚ)[X], IsQEhrhart r E ∧ E.natDegree = m ∧
      ∀ E', IsQEhrhart r E' → E' = E := by
  obtain ⟨σ, hσ⟩ := exists_relabel htrans hanti hrefl
  have hw : ∀ n, weight (fun i j => r (σ i) (σ j)) ratQ n = weight r ratQ n := weight_relabel r σ
  obtain ⟨h1, h2⟩ := existsUnique_ratFunc (fun i j => r (σ i) (σ j)) hσ
  refine ⟨_, fun n => (h1 n).trans (hw n), ?_,
    fun E' hE' => h2 E' fun n => (hE' n).trans (hw n).symm⟩
  rw [natDegree_C_mul (inv_ne_zero (qfact_ratQ_ne_zero m))]
  exact natDegree_numerator _ hσ

/-- **Chapoton, Proposition 4.2**, with the weight written out: for `n ≥ 1`,
`(-1)^m E([-n]) = Σ q^(-|σ|)` over the strictly increasing colourings with values in
`{1, …, n - 1}`. -/
theorem reciprocity {r : Fin m → Fin m → Prop} [DecidableRel r]
    (htrans : ∀ x y z, r x y → r y z → r x z) (hanti : ∀ x y, r x y → r y x → x = y)
    (hrefl : ∀ x, r x x) {E : (RatFunc ℚ)[X]} (hE : IsQEhrhart r E) {n : ℕ} (hn : 1 ≤ n) :
    (-1) ^ m * E.eval (qz ratQ (-(n : ℤ))) =
      ∑ σ ∈ strictColourings r n, ((ratQ⁻¹ : (RatFunc ℚ)ˣ) : RatFunc ℚ) ^ ∑ x, σ x := by
  obtain ⟨σ, hσ⟩ := exists_relabel htrans hanti hrefl
  have h := kimSong _ hσ ratQ qz_ratQ_injective E fun k => (hE k).trans (weight_relabel r σ k).symm
  have h1 := eval_numerator_neg _ hσ ratQ hn
  rw [← h, eval_mul, eval_C, strictColourings_relabel] at h1
  refine mul_left_cancel₀ (qfact_ratQ_ne_zero m) ?_
  have h2 : ((-1 : RatFunc ℚ) ^ m) * (-1) ^ m = 1 := by rw [← mul_pow]; simp
  linear_combination (-1) ^ m * h1 + qfact ratQ m *
    (∑ τ ∈ strictColourings r n, ((ratQ⁻¹ : (RatFunc ℚ)ˣ) : RatFunc ℚ) ^ ∑ x, τ x) * h2

end MathlibExt.PPartitionReciprocity
