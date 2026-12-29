import MathlibExt.HabiroKnot.Operators

/-!
# At a root of unity the open index does not matter

Let `[K] = 0`, that is `r^{4K} = 1`, and let the indices run over `0 ≤ k < K`, with any integer `ν` in place of `N`. The
operator `E e_k = [k] e_{k-1}` acts on tensor products by `E ⊗ r^x + r^{-x} ⊗ E`, where `x e_k = (2k - ν + 1) e_k`, and
the operators of the crossings commute with this action (`rOp_comm_dE`, `rInv_comm_dE`). The top index causes no trouble,
because `E e_K = [K] e_{K-1} = 0`. So the open trace commutes with `E`, and its entries at `a` and `a + 1` agree when
`[a + 1]` is not a zero divisor (`cF_succ`).

-- Ref: [habiro2008] Section 6.2, formula (6.5)
-/

namespace MathlibExt.HabiroKnot

open Finset MathlibExt.KashaevJones
open Finsupp (single linearCombination linearCombination_single smul_single)

variable {R : Type*} [CommRing R] (r : Rˣ) (ν : ℤ) (K : ℕ)

/-! ### The identity of the coefficients -/

theorem num_add_mul (a b : ℤ) (x : ℤ) : zp r x * (num r a * num r b) =
    zp r (x + 2 * a + 2 * b) - zp r (x + 2 * a - 2 * b) - zp r (x - 2 * a + 2 * b) + zp r (x - 2 * a - 2 * b) := by
  simp only [num, mul_sub, sub_mul, ← zp_add]
  ring_nf

theorem num_mul (a : ℤ) (x : ℤ) : zp r x * num r a = zp r (x + 2 * a) - zp r (x - 2 * a) := by
  simp only [num, mul_sub, ← zp_add]
  ring_nf

theorem sBinom_ratio' {l n : ℕ} (h : n ≤ l) : num r (n + 1 : ℕ) * sBinom r l (n + 1) = num r (l - n) * sBinom r l n := by
  have := sBinom_ratio r h
  rw [num, num]; push_cast; exact this

theorem sBinom_pred_of_regular (hr : ∀ n, IsRegular (sFact r n)) {l n : ℕ} (h : n ≤ l) :
    num r (l + 1 : ℕ) * sBinom r l n = num r ((l + 1 : ℕ) - n) * sBinom r (l + 1) n := by
  have h1 := sBinom_fact r h
  have h2 := sBinom_fact r (by omega : n ≤ l + 1)
  have h3 : ∀ m, sFact r (m + 1) = sFact r m * num r (m + 1 : ℕ) := fun m => by rw [sFact_succ, num]; push_cast; rfl
  rw [show l + 1 - n = l - n + 1 by omega, h3, h3, ← h1] at h2
  apply (hr n).left; apply (hr (l - n)).left
  dsimp only
  rw [show ((l + 1 : ℕ) : ℤ) - n = (l - n + 1 : ℕ) by omega]
  linear_combination -h2

theorem sBinom_pred {l n : ℕ} (h : n ≤ l) :
    num r (l + 1 : ℕ) * sBinom r l n = num r ((l + 1 : ℕ) - n) * sBinom r (l + 1) n := by
  have := congrArg (spec r) (sBinom_pred_of_regular tU tU_regular h)
  simpa only [map_mul, map_num, map_sBinom, spec_tU] using this

/-- The coefficients of `e_{l-n-1} ⊗ e_{k+n}` on the two sides, for `l = l' + 1`. -/
theorem co_step {k l n : ℕ} (h : n ≤ l) :
    num r k * zp r (wz ν (l + 1)) * co r ν (k - 1) (l + 1) (n + 1) + zp r (-wz ν k) * num r (l + 1 : ℕ) * co r ν k l n =
      co r ν k (l + 1) n * (num r ((l + 1 : ℕ) - n) * zp r (wz ν (k + n))) +
        co r ν k (l + 1) (n + 1) * (zp r (-wz ν (l - n)) * num r (k + (n + 1) : ℕ)) := by
  have h1 := sBinom_ratio' r (by omega : n ≤ l + 1)
  have h2 := sBinom_pred r h
  have hw : wz ν (l - n) = 2 * (l - n) - ν + 1 := by simp only [wz]; push_cast [Nat.cast_sub h]; ring
  set P := ∏ t ∈ range n, num r (ν - 1 - (k + t : ℕ)) with hP
  have e1 : num r k * co r ν (k - 1) (l + 1) (n + 1) = zp r (wz ν (l + 1) * (wz ν k - 2) +
      (n + 1) * (wz ν (l + 1) - (wz ν k - 2)) - (n + 1) * (n + 1) - (n + 1)) * (num r k * num r (ν - k)) *
        sBinom r (l + 1) (n + 1) * P := by
    rcases k with _ | k
    · simp [num_zero]
    · rw [co, prod_range_succ', hP]
      have h3 : ∀ t ∈ range n, num r (ν - 1 - (k + 1 - 1 + (t + 1) : ℕ)) = num r (ν - 1 - (k + 1 + t : ℕ)) := fun t _ => by
        congr 1; push_cast; ring
      rw [prod_congr rfl h3]
      have h4 : wz ν (l + 1) * wz ν (k + 1 - 1) + (n + 1 : ℕ) * (wz ν (l + 1) - wz ν (k + 1 - 1)) - (n + 1 : ℕ) * (n + 1 : ℕ) -
          (n + 1 : ℕ) = wz ν (l + 1) * (wz ν (k + 1) - 2) + (n + 1) * (wz ν (l + 1) - (wz ν (k + 1) - 2)) -
            (n + 1) * (n + 1) - (n + 1) := by simp only [wz]; push_cast; ring
      have h5 : ν - 1 - (k + 1 - 1 + 0 : ℕ) = ν - (k + 1 : ℕ) := by push_cast; ring
      rw [h4, h5]; ring
  have e2 : co r ν k (l + 1) (n + 1) = zp r (wz ν (l + 1) * wz ν k + (n + 1) * (wz ν (l + 1) - wz ν k) -
      (n + 1) * (n + 1) - (n + 1)) * sBinom r (l + 1) (n + 1) * (P * num r (ν - 1 - (k + n : ℕ))) := by
    rw [co, prod_range_succ]; push_cast; rfl
  have e3 : co r ν k (l + 1) n = zp r (wz ν (l + 1) * wz ν k + n * (wz ν (l + 1) - wz ν k) - n * n - n) *
      sBinom r (l + 1) n * P := rfl
  have e4 : co r ν k l n = zp r ((wz ν (l + 1) - 2) * wz ν k + n * ((wz ν (l + 1) - 2) - wz ν k) - n * n - n) *
      sBinom r l n * P := by
    rw [co]; congr 3; simp only [wz]; push_cast; ring
  have key : zp r (wz ν (l + 1)) * (zp r (wz ν (l + 1) * (wz ν k - 2) + (n + 1) * (wz ν (l + 1) - (wz ν k - 2)) -
      (n + 1) * (n + 1) - (n + 1)) * (num r k * num r (ν - k))) +
      zp r (-wz ν k) * zp r ((wz ν (l + 1) - 2) * wz ν k + n * ((wz ν (l + 1) - 2) - wz ν k) - n * n - n) * num r (n + 1 : ℕ) =
      zp r (wz ν (l + 1) * wz ν k + n * (wz ν (l + 1) - wz ν k) - n * n - n) * zp r (wz ν (k + n)) * num r (n + 1 : ℕ) +
      zp r (wz ν (l + 1) * wz ν k + (n + 1) * (wz ν (l + 1) - wz ν k) - (n + 1) * (n + 1) - (n + 1)) * zp r (-wz ν (l - n)) *
        (num r (ν - 1 - (k + n : ℕ)) * num r (k + (n + 1) : ℕ)) := by
    rw [← mul_assoc, ← zp_add, ← zp_add, ← zp_add, ← zp_add, num_add_mul, num_add_mul, num_mul, num_mul, hw]
    simp only [wz]
    push_cast
    ring_nf
  linear_combination zp r (wz ν (l + 1)) * e1 + zp r (-wz ν k) * num r (l + 1 : ℕ) * e4 -
    (num r ((l + 1 : ℕ) - n) * zp r (wz ν (k + n))) * e3 - (zp r (-wz ν (l - n)) * num r (k + (n + 1) : ℕ)) * e2 +
    zp r (-wz ν k) * zp r ((wz ν (l + 1) - 2) * wz ν k + n * ((wz ν (l + 1) - 2) - wz ν k) - n * n - n) * P * h2 -
    (zp r (-wz ν k) * zp r ((wz ν (l + 1) - 2) * wz ν k + n * ((wz ν (l + 1) - 2) - wz ν k) - n * n - n) -
      zp r (wz ν (l + 1) * wz ν k + n * (wz ν (l + 1) - wz ν k) - n * n - n) * zp r (wz ν (k + n))) * P * h1 +
    sBinom r (l + 1) (n + 1) * P * key

/-! ### The action -/

/-- `E e_k = [k] e_{k-1}`. -/
noncomputable def lowE : Op R (Fin K) := linearCombination R fun k : Fin K => num r (k : ℕ) • e R K (k - 1)

theorem lowE_e (hK : num r K = 0) (k : ℕ) : lowE r K (e R K k) = num r k • e R K (k - 1) := by
  by_cases h : k < K
  · rw [e, dif_pos h, lowE, linearCombination_single, one_smul]
  · rw [e_ge K (by omega : K ≤ k), map_zero]
    by_cases h1 : k = K
    · rw [h1, hK, zero_smul]
    · rw [e_ge K (by omega : K ≤ k - 1), smul_zero]

theorem wzOp_e (z : ℤ) (k : ℕ) : wzOp r ν K z (e R K k) = zp r (z * wz ν k) • e R K k := by
  by_cases h : k < K
  · rw [e, dif_pos h, wzOp_single]
  · rw [e_ge K (by omega : K ≤ k), map_zero, smul_zero]

/-- `E ⊗ r^x + r^{-x} ⊗ E`. -/
noncomputable def dE : Op R (Fin K × Fin K) :=
  ampL (lowE r K) * ampR (wzOp r ν K 1) + ampL (wzOp r ν K (-1)) * ampR (lowE r K)

theorem dE_tp (hK : num r K = 0) (k l : ℕ) : dE r ν K (tp (e R K k) (e R K l)) =
    (num r k * zp r (wz ν l)) • tp (e R K (k - 1)) (e R K l) +
      (zp r (-wz ν k) * num r l) • tp (e R K k) (e R K (l - 1)) := by
  rw [dE, LinearMap.add_apply, Module.End.mul_apply, Module.End.mul_apply, ampR_tp, ampR_tp, ampL_tp, ampL_tp,
    wzOp_e, wzOp_e, lowE_e r K hK, lowE_e r K hK]
  simp only [map_smul, LinearMap.smul_apply, smul_smul, one_mul, neg_one_mul]
  rw [mul_comm (zp r (wz ν l)), mul_comm (zp r (-wz ν k))]

theorem rOp_comm_wz (z : ℤ) : Commute (ampL (wzOp r ν K z) * ampR (wzOp r ν K z)) (rOp r ν K) := by
  refine op_ext_tp K fun k l hl => ?_
  by_cases hk : k < K
  swap
  · rw [e_ge K (by omega : K ≤ k), map_zero, LinearMap.zero_apply, map_zero, map_zero]
  have h1 : ∀ a b, (ampL (wzOp r ν K z) * ampR (wzOp r ν K z) : Op R (Fin K × Fin K)) (tp (e R K a) (e R K b)) =
      zp r (z * (wz ν a + wz ν b)) • tp (e R K a) (e R K b) := fun a b => by
    rw [Module.End.mul_apply, ampR_tp, ampL_tp, wzOp_e, wzOp_e]
    simp only [map_smul, LinearMap.smul_apply, smul_smul]
    rw [mul_add, zp_add, mul_comm]
  change (ampL (wzOp r ν K z) * ampR (wzOp r ν K z) : Op R (Fin K × Fin K)) (rOp r ν K _) =
    rOp r ν K ((ampL (wzOp r ν K z) * ampR (wzOp r ν K z) : Op R (Fin K × Fin K)) _)
  rw [h1, map_smul, rOp_tp r ν K hk hl, map_sum, smul_sum]
  refine sum_congr rfl fun n hn => ?_
  rw [map_smul, h1, smul_smul, smul_smul, mul_comm]
  congr 3
  have := mem_range.1 hn
  simp only [wz]; push_cast [Nat.cast_sub (by omega : n ≤ l)]; ring

theorem rOp_comm_dE (hK : num r K = 0) : Commute (dE r ν K) (rOp r ν K) := by
  refine op_ext_tp K fun k l hl => ?_
  by_cases hk : k < K
  swap
  · rw [e_ge K (by omega : K ≤ k), map_zero, LinearMap.zero_apply, map_zero, map_zero]
  have h1 : dE r ν K (rOp r ν K (tp (e R K k) (e R K l))) = ∑ n ∈ range l,
      (co r ν k l n * (num r (l - n : ℕ) * zp r (wz ν (k + n))) +
        co r ν k l (n + 1) * (zp r (-wz ν (l - (n + 1))) * num r (k + (n + 1) : ℕ))) •
          tp (e R K (l - (n + 1))) (e R K (k + n)) +
      (co r ν k l 0 * (zp r (-wz ν l) * num r k)) • tp (e R K l) (e R K (k - 1)) := by
    rw [rOp_tp r ν K hk hl, map_sum]
    simp only [map_smul, dE_tp r ν K hK, smul_add, smul_smul]
    rw [sum_add_distrib, sum_range_succ, sum_range_succ' _ l]
    simp only [Nat.sub_self, Nat.cast_zero, num_zero, zero_mul, mul_zero, zero_smul, add_zero, Nat.sub_zero, add_smul,
      sum_add_distrib, ← add_assoc]
    simp only [Nat.add_sub_cancel, Nat.sub_sub]
  have h2 : rOp r ν K (dE r ν K (tp (e R K k) (e R K l))) = ∑ n ∈ range l,
      (num r k * zp r (wz ν l) * co r ν (k - 1) l (n + 1) + zp r (-wz ν k) * num r l * co r ν k (l - 1) n) •
          tp (e R K (l - (n + 1))) (e R K (k + n)) +
      (num r k * zp r (wz ν l) * co r ν (k - 1) l 0) • tp (e R K l) (e R K (k - 1)) := by
    rw [dE_tp r ν K hK, map_add, map_smul, map_smul, rOp_tp r ν K (by omega : k - 1 < K) hl,
      rOp_tp r ν K hk (by omega : l - 1 < K), sum_range_succ' _ l]
    simp only [smul_add, smul_sum, smul_smul, add_smul, sum_add_distrib, Nat.sub_zero, add_zero]
    rw [add_right_comm]
    congr 2
    · refine sum_congr rfl fun n _ => ?_
      rcases k with _ | k
      · simp [num_zero]
      · rw [show k + 1 - 1 + (n + 1) = k + 1 + n by omega]
    · rcases l with _ | l
      · simp [num_zero]
      · rw [Nat.add_sub_cancel]
        exact sum_congr rfl fun n _ => by rw [show l + 1 - (n + 1) = l - n by omega]
  rw [Module.End.mul_apply, Module.End.mul_apply, h1, h2]
  congr 1
  · refine sum_congr rfl fun n hn => ?_
    have hn := mem_range.1 hn
    obtain ⟨l, rfl⟩ : ∃ m, l = m + 1 := ⟨l - 1, by omega⟩
    have h := co_step r ν (by omega : n ≤ l) (k := k)
    rw [Nat.add_sub_cancel, h, show l + 1 - (n + 1) = l - n by omega, Nat.cast_sub (by omega : n ≤ l + 1)]
  · congr 1
    rcases k with _ | k
    · simp [num_zero]
    · simp only [co, Nat.cast_zero, zero_mul, add_zero, sub_zero, range_zero, prod_empty, mul_one, sBinom_zero]
      have h3 : zp r (wz ν l * wz ν (k + 1)) * zp r (-wz ν l) = zp r (wz ν l) * zp r (wz ν l * wz ν (k + 1 - 1)) := by
        rw [← zp_add, ← zp_add]; congr 1; simp only [wz]; push_cast; ring
      linear_combination num r (k + 1 : ℕ) * h3

/-! ### The inverse crossing -/

/-- The exchange of the two factors. -/
noncomputable def flp : Op R (Fin K × Fin K) := Finsupp.lmapDomain R R Prod.swap

theorem flp_tp (k l : ℕ) : flp K (tp (e R K k) (e R K l)) = tp (e R K l) (e R K k) := by
  by_cases hk : k < K
  · by_cases hl : l < K
    · rw [e, e, dif_pos hk, dif_pos hl, tp_single, tp_single, flp, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
      rfl
    · rw [e_ge K (by omega : K ≤ l)]; simp
  · rw [e_ge K (by omega : K ≤ k)]; simp

theorem flp_mul : flp (R := R) K * flp K = 1 :=
  op_ext_tp K fun k l _ => by rw [Module.End.mul_apply, flp_tp, flp_tp]; rfl

theorem rInv_eq : rInv r ν K = flp K * rOp r⁻¹ ν K * flp K :=
  op_ext_tp K fun k l hl => by
    by_cases hk : k < K
    · rw [Module.End.mul_apply, Module.End.mul_apply, flp_tp, rInv_tp r ν K hk hl, rOp_tp r⁻¹ ν K hl hk, map_sum]
      exact sum_congr rfl fun n _ => by rw [map_smul, flp_tp]
    · rw [e_ge K (by omega : K ≤ k), map_zero, LinearMap.zero_apply, map_zero, map_zero]

theorem comm_flp {A B : Op R (Fin K × Fin K)} (h : Commute A B) : Commute (flp K * A * flp K) (flp K * B * flp K) := by
  have h1 : ∀ A B : Op R (Fin K × Fin K), flp K * A * flp K * (flp K * B * flp K) = flp K * (A * B) * flp K := fun A B => by
    rw [show flp K * A * flp K * (flp K * B * flp K) = flp K * A * (flp K * flp K) * B * flp K by noncomm_ring, flp_mul]
    noncomm_ring
  rw [Commute, SemiconjBy, h1, h1, h.eq]

theorem rInv_comm_wz (z : ℤ) : Commute (ampL (wzOp r ν K z) * ampR (wzOp r ν K z)) (rInv r ν K) := by
  have h := comm_flp K (rOp_comm_wz r⁻¹ ν K (-z))
  rw [← rInv_eq] at h
  convert h using 1
  refine op_ext_tp K fun k l _ => ?_
  simp only [Module.End.mul_apply, flp_tp, ampR_tp, ampL_tp, wzOp_e, map_smul, LinearMap.smul_apply, smul_smul, zp_inv]
  rw [mul_comm]; congr 2 <;> · congr 1; ring

set_option maxSynthPendingDepth 3 in
theorem rInv_comm_dE (hK : num r K = 0) : Commute (dE r ν K) (rInv r ν K) := by
  have hK' : num r⁻¹ K = 0 := by rw [num_inv, hK, neg_zero]
  have h := (comm_flp K (rOp_comm_dE r⁻¹ ν K hK')).neg_left
  rw [← rInv_eq] at h
  convert h using 1
  refine op_ext_tp K fun k l _ => ?_
  rw [LinearMap.neg_apply, Module.End.mul_apply, Module.End.mul_apply, flp_tp, dE_tp r ν K hK, dE_tp r⁻¹ ν K hK',
    map_add, map_smul, map_smul, flp_tp, flp_tp, neg_add, ← neg_smul, ← neg_smul, add_comm]
  simp only [num_inv, zp_inv, neg_neg]
  congr 2 <;> ring

/-! ### The open trace -/

/-- `r^{z x}` as a unit. -/
noncomputable def wzU (z : ℤ) : (Op R (Fin K))ˣ :=
  ⟨wzOp r ν K z, wzOp r ν K (-z), op_ext fun k => by
    rw [Module.End.mul_apply, wzOp_single, map_smul, wzOp_single, smul_smul, ← zp_add,
      show -z * wz ν k + z * wz ν k = 0 by ring, zp_zero, one_smul]; rfl, op_ext fun k => by
    rw [Module.End.mul_apply, wzOp_single, map_smul, wzOp_single, smul_smul, ← zp_add,
      show z * wz ν k + -z * wz ν k = 0 by ring, zp_zero, one_smul]; rfl⟩

theorem wzOp_mul (a b : ℤ) : wzOp r ν K a * wzOp r ν K b = wzOp r ν K (a + b) := op_ext fun k => by
  rw [Module.End.mul_apply, wzOp_single, map_smul, wzOp_single, wzOp_single, smul_smul, ← zp_add]
  congr 2; ring

theorem wzOp_zero : wzOp r ν K 0 = 1 := op_ext fun k => by
  rw [wzOp_single, zero_mul, zp_zero, one_smul]; rfl

theorem wOp_comm (hK : num r K = 0) (n : ℕ) : ∀ w : List Cr, (∀ c ∈ w, c.1 < n) →
    Commute (tens (wzOp r ν K (-1)) (n + 1)) (wOp r ν K n w) ∧
      Commute (skew (lowE r K) (wzOp r ν K 1) (wzOp r ν K (-1)) (n + 1)) (wOp r ν K n w)
  | [], _ => ⟨Commute.one_right _, Commute.one_right _⟩
  | c :: w, hw => by
    obtain ⟨h1, h2⟩ := wOp_comm hK n w fun c hc => hw c (List.mem_cons_of_mem _ hc)
    have hc := hw c (List.mem_cons_self ..)
    have hz : ∀ z, Commute (ampL (wzOp r ν K z) * ampR (wzOp r ν K z)) (cOp r ν K c) := fun z => by
      unfold cOp; split_ifs
      · exact rOp_comm_wz r ν K z
      · exact rInv_comm_wz r ν K z
    have hE : Commute (dE r ν K) (cOp r ν K c) := by
      unfold cOp; split_ifs
      · exact rOp_comm_dE r ν K hK
      · exact rInv_comm_dE r ν K hK
    exact ⟨h1.mul_right (tens_comm_genO _ _ (hz (-1)) n _ hc),
      h2.mul_right (skew_comm_genO _ _ _ _ (hz 1) (hz (-1)) hE n _ hc)⟩

/-- The coordinate of `E v`. -/
theorem lowE_apply (v : Fin K →₀ R) {a : ℕ} (ha : a + 1 < K) :
    lowE r K v ⟨a, by omega⟩ = num r (a + 1 : ℕ) * v ⟨a + 1, ha⟩ := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv => rw [map_add, Finsupp.add_apply, hu, hv, Finsupp.add_apply, mul_add]
  | single k c =>
    rw [lowE, linearCombination_single, Finsupp.smul_apply, Finsupp.smul_apply, e, dif_pos (by omega : (k : ℕ) - 1 < K)]
    by_cases h : (k : ℕ) = a + 1
    · have h1 : k = ⟨a + 1, ha⟩ := Fin.ext h
      subst h1
      simp [mul_comm]
    · rw [Finsupp.single_apply (a := k), if_neg fun h' => h (congrArg Fin.val h')]
      rcases Nat.eq_zero_or_pos (k : ℕ) with h0 | h0
      · rw [show num r ((k : ℕ) : ℤ) = 0 by rw [h0, Nat.cast_zero, num_zero]]; simp
      · rw [Finsupp.single_eq_of_ne fun h' => by have := congrArg Fin.val h'; dsimp only at this; omega]
        simp

/-- **At a root of unity the value for the open index `a` is the value for `a + 1`.** -/
theorem cF_succ (hK : num r K = 0) (n : ℕ) (w : List Cr) (hw : ∀ c ∈ w, c.1 < n) (d : ℕ) {a : ℕ} (ha : a + 1 < K)
    (hr : IsLeftRegular (num r (a + 1 : ℕ))) : cF r ν K n w d (a + 1) = cF r ν K n w d a := by
  set F := openTr (wzOp r ν K 2) n (wOp r ν K n w) with hF
  obtain ⟨h1, h2⟩ := wOp_comm r ν K hK n w hw
  have h3 := (openTr_comm (g := wzU r ν K 1) (h := wzU r ν K (-1)) (x := lowE r K) (μ := wzOp r ν K 2)
    (by change wzOp r ν K 1 * wzOp r ν K 2 = wzOp r ν K 2 * wzOp r ν K 1; rw [wzOp_mul, wzOp_mul, add_comm])
    (by change wzOp r ν K (-1) * wzOp r ν K 2 = wzOp r ν K 2 * wzOp r ν K (-1); rw [wzOp_mul, wzOp_mul, add_comm])
    (by
      change lowE r K * wzOp r ν K (-1) * wzOp r ν K 2 * wzOp r ν K (-1) =
        wzOp r ν K (-1) * wzOp r ν K (-1) * wzOp r ν K 2 * lowE r K
      rw [mul_assoc, mul_assoc, wzOp_mul, wzOp_mul, wzOp_mul, wzOp_mul]
      simp [wzOp_zero]) n _ h1.symm h2.symm).2
  have h4 : Commute F (lst (n := 0) (lowE r K)) := by rw [← skew_one]; exact h3
  obtain ⟨f, hf⟩ : ∃ f, F = lst (n := 0) f := ⟨_, (lst_unl F).symm⟩
  have h5 : Commute f (lowE r K) := lst_injective (by rw [map_mul, map_mul, ← hf]; exact h4.eq)
  have h6 : ∀ (b : ℕ) (hb : b < K), cF r ν K n w d b = f (single ⟨b, hb⟩ 1) ⟨b, hb⟩ := fun b hb => by
    have h7 := openTr_entry r ν K n w hw ((PUnit.unit, ⟨b, hb⟩) : Strand (Fin K) 0 × Fin K) d
    have h8 : stE (Fin K) 1 ((PUnit.unit, ⟨b, hb⟩) : Strand (Fin K) 0 × Fin K) 0 = ⟨b, hb⟩ :=
      stE_last (m := 0) (PUnit.unit : Strand (Fin K) 0) (⟨b, hb⟩ : Fin K)
    rw [h8] at h7
    rw [← h7, ← hF, hf]
    refine (congrArg (fun v : Strand (Fin K) 0 × Fin K →₀ R => v (PUnit.unit, ⟨b, hb⟩))
      (ampR_single (J := Strand (Fin K) 0) f PUnit.unit ⟨b, hb⟩)).trans ?_
    exact Finsupp.mapDomain_apply_of_injective (f := fun x : Fin K => ((PUnit.unit, x) : Strand (Fin K) 0 × Fin K))
      (fun _ _ h => (Prod.mk.inj h).2) _ _
  have h7 := congrArg (fun v : Fin K →₀ R => v ⟨a, by omega⟩) (LinearMap.congr_fun h5.eq (single ⟨a + 1, ha⟩ 1))
  simp only [Module.End.mul_apply] at h7
  rw [lowE_apply r K _ ha, lowE, linearCombination_single, one_smul, map_smul, Finsupp.smul_apply, smul_eq_mul, e,
    dif_pos (by dsimp only; omega)] at h7
  rw [h6 _ ha, h6 a (by omega)]
  exact (hr h7).symm

/-- The value for the open index `a` is the value for `0`, if `[1], …, [K-1]` are not zero divisors. -/
theorem cF_eq_zero_index (hK : num r K = 0) (hr : ∀ a, 0 < a → a < K → IsLeftRegular (num r (a : ℕ))) (n : ℕ) (w : List Cr)
    (hw : ∀ c ∈ w, c.1 < n) (d : ℕ) : ∀ a < K, cF r ν K n w d a = cF r ν K n w d 0
  | 0, _ => rfl
  | a + 1, ha => (cF_succ r ν K hK n w hw d ha (hr _ (by omega) ha)).trans
      (cF_eq_zero_index hK hr n w hw d a (by omega))

end MathlibExt.HabiroKnot
