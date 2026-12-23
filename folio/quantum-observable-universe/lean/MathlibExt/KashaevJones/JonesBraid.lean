import MathlibExt.KashaevJones.Tensor

/-!
# `R_J` commutes with the quantum group action, satisfies the Yang–Baxter equation and is invertible

`e k` is the basis vector `v_k` of `R^N` for `k < N` and `0` for `k ≥ N`. For `l < N` (`jonesOp_tp`)

`R_J (e_k ⊗ e_l) = ∑_n c(k, l, n) e_{l-n} ⊗ e_{k+n}`.

* `raise`: `X e_k = (s^{N-1-k} - s^{-(N-1-k)}) e_{k+1}`; `wt z`: `e_k ↦ r^{z(2k-N+1)} e_k`.
* `jonesOp_comm`: `R_J` commutes with `X ⊗ K + K⁻¹ ⊗ X`, `K = wt 1`.
* `jonesOp_yb`: the Yang–Baxter equation. The composite `(R_J ⊗ 1)(1 ⊗ R_J)` sends `u ⊗ e_l` to
  `∑_m e_{l-m} ⊗ φ_m(u)`, where `φ_m` is a multiple of a power of `X ⊗ K + K⁻¹ ⊗ X` times a weight operator, so `φ_m`
  commutes with `R_J`.
* `jonesInv`: the inverse, with `jonesOp_mul_inv`.

The product rule for Gaussian binomials is used under the hypothesis that `s^k - s^{-k}` is regular for `k ≥ 1`; the
results are transported to every ring in `MathlibExt/KashaevJones/JonesEnhanced.lean`.

-- Ref: [murakami-murakami2001] §3
-/

namespace MathlibExt.KashaevJones

open Finset
open Finsupp (single linearCombination linearCombination_single smul_single)

variable {R : Type*} [CommRing R] (r : Rˣ) (N : ℕ)

variable (R) in
/-- The basis vector `e_k` of `R^N`; it is `0` for `k ≥ N`. -/
noncomputable def e (k : ℕ) : Fin N →₀ R := if h : k < N then single ⟨k, h⟩ 1 else 0

theorem e_fin (k : Fin N) : e R N k = single k 1 := by simp [e]

theorem e_ge {k : ℕ} (h : N ≤ k) : e R N k = 0 := dif_neg (by omega)

/-- `s^{N-1-k} - s^{-(N-1-k)}`. -/
def wn (k : ℕ) : R := zp r (2 * ((N : ℤ) - 1 - k)) - zp r (-2 * ((N : ℤ) - 1 - k))

/-- `∏_{t<n} (s^{N-1-k-t} - s^{-(N-1-k-t)})`. -/
def wp (k n : ℕ) : R := ∏ t ∈ range n, wn r N (k + t)

/-- `2k - N + 1`. -/
def wx (k : ℕ) : ℤ := 2 * k - N + 1

theorem wp_succ (k n : ℕ) : wp r N k (n + 1) = wp r N k n * wn r N (k + n) := prod_range_succ _ _

theorem wp_succ' (k n : ℕ) : wp r N k (n + 1) = wn r N k * wp r N (k + 1) n := by
  rw [wp, prod_range_succ', mul_comm, add_zero]
  congr 1
  exact prod_congr rfl fun t _ => by rw [show k + (t + 1) = k + 1 + t by omega]

theorem wn_top (h : 1 ≤ N) : wn r N (N - 1) = 0 := by
  rw [wn, show ((N - 1 : ℕ) : ℤ) = N - 1 by omega]; simp

/-- `c(k, l, n)`. -/
def jc (k l n : ℕ) : R :=
  zp r (wx N l * wx N k + n * (wx N l - wx N k) - n * n - n) * sBinom r l n * wp r N k n

theorem jonesCoef_eq (k i n : ℕ) : jonesCoef r N i (k + n) n = jc r N k (i + n) n := by
  rw [jonesCoef, jc]
  congr 1
  · congr 2; simp only [wx]; push_cast; ring
  · rw [wp, ← prod_range_reflect]
    refine prod_congr rfl fun t ht => ?_
    rw [mem_range] at ht
    rw [wn, show (N : ℤ) - (k + n : ℕ) + (n - 1 - t : ℕ) = N - 1 - (k + t : ℕ) by omega]

theorem jc_eq_zero {k l n : ℕ} (h : l < n) : jc r N k l n = 0 := by
  rw [jc, sBinom_eq_zero r h, mul_zero, zero_mul]

theorem op_ext_tp {f g : Op R (Fin N × Fin N)}
    (h : ∀ k l, l < N → f (tp (e R N k) (e R N l)) = g (tp (e R N k) (e R N l))) : f = g := by
  refine op_ext fun ⟨k, l⟩ => ?_
  have := h k l l.2
  rwa [e_fin, e_fin, tp_single, mul_one] at this

theorem jonesOp_tp {k l : ℕ} (hl : l < N) {M : ℕ} (hM : l < M) :
    jonesOp r N (tp (e R N k) (e R N l)) =
      ∑ n ∈ range M, jc r N k l n • tp (e R N (l - n)) (e R N (k + n)) := by
  have h0 : ∑ n ∈ range M, jc r N k l n • tp (e R N (l - n)) (e R N (k + n)) =
      ∑ n ∈ range (l + 1), jc r N k l n • tp (e R N (l - n)) (e R N (k + n)) := by
    refine (sum_subset (range_mono (by omega)) fun n _ hn => ?_).symm
    rw [jc_eq_zero r N (by simpa using hn), zero_smul]
  rw [h0]
  by_cases hk : k < N
  swap
  · rw [e_ge N (by omega : N ≤ k), map_zero, LinearMap.zero_apply, map_zero]
    refine (sum_eq_zero fun n _ => ?_).symm
    rw [e_ge N (by omega : N ≤ k + n), map_zero, smul_zero]
  have h1 : tp (e R N k) (e R N l) = single ((⟨k, hk⟩ : Fin N), (⟨l, hl⟩ : Fin N)) (1 : R) := by
    rw [e, e, dif_pos hk, dif_pos hl, tp_single, mul_one]
  rw [h1, jonesOp, linearCombination_single, one_smul]
  have h2 : ∀ n < N, ∑ i : Fin N, ∑ j : Fin N,
      (if l = i + n ∧ (j : ℕ) = k + n then single (i, j) (jonesCoef r N i j n) else 0) =
        if n ≤ l then jc r N k l n • tp (e R N (l - n)) (e R N (k + n)) else 0 := by
    intro n _
    by_cases hn : n ≤ l
    swap
    · rw [if_neg hn]
      exact sum_eq_zero fun i _ => sum_eq_zero fun j _ => if_neg (by omega)
    rw [if_pos hn, sum_eq_single (⟨l - n, by omega⟩ : Fin N)]
    rotate_left
    · intro i _ hi
      refine sum_eq_zero fun j _ => if_neg fun h => hi (Fin.ext ?_)
      dsimp only; omega
    · simp
    by_cases hkn : k + n < N
    · rw [sum_eq_single (⟨k + n, hkn⟩ : Fin N)]
      rotate_left
      · intro j _ hj
        exact if_neg fun h => hj (Fin.ext h.2)
      · simp
      rw [if_pos ⟨by dsimp only; omega, rfl⟩, e, e, dif_pos (by omega : l - n < N), dif_pos hkn, tp_single, smul_single]
      dsimp only
      rw [jonesCoef_eq, Nat.sub_add_cancel hn, mul_one, smul_eq_mul, mul_one]
    · rw [e_ge N (by omega : N ≤ k + n), map_zero, smul_zero]
      exact sum_eq_zero fun j _ => if_neg fun h => by have := j.2; omega
  dsimp only
  rw [sum_congr rfl fun i _ => sum_comm, sum_comm, sum_congr rfl fun n hn => h2 n (mem_range.mp hn), ← sum_filter]
  refine sum_congr ?_ fun _ _ => rfl
  ext n; simp only [mem_filter, mem_range]; omega

/-! ### The action -/

/-- `X e_k = (s^{N-1-k} - s^{-(N-1-k)}) e_{k+1}`. -/
noncomputable def raise : Op R (Fin N) := linearCombination R fun k : Fin N => wn r N k • e R N (k + 1)

/-- `e_k ↦ r^{z(2k-N+1)} e_k`. -/
noncomputable def wt (z : ℤ) : Op R (Fin N) := linearCombination R fun k : Fin N => zp r (z * wx N k) • e R N k

theorem raise_e (k : ℕ) : raise r N (e R N k) = wn r N k • e R N (k + 1) := by
  by_cases h : k < N
  · conv_lhs => rw [e, dif_pos h]
    rw [raise, linearCombination_single, one_smul]
  · rw [e_ge N (by omega), e_ge N (by omega), map_zero, smul_zero]

theorem wt_e (z : ℤ) (k : ℕ) : wt r N z (e R N k) = zp r (z * wx N k) • e R N k := by
  by_cases h : k < N
  · conv_lhs => rw [e, dif_pos h]
    rw [wt, linearCombination_single, one_smul]
  · rw [e_ge N (by omega), map_zero, smul_zero]

/-- `X ⊗ K + K⁻¹ ⊗ X`. -/
noncomputable def dlt : Op R (Fin N × Fin N) :=
  ampL (raise r N) * ampR (wt r N 1) + ampL (wt r N (-1)) * ampR (raise r N)

theorem dlt_tp (k l : ℕ) : dlt r N (tp (e R N k) (e R N l)) =
    (wn r N k * zp r (wx N l)) • tp (e R N (k + 1)) (e R N l) +
      (zp r (-wx N k) * wn r N l) • tp (e R N k) (e R N (l + 1)) := by
  simp only [dlt, LinearMap.add_apply, Module.End.mul_apply, ampR_tp, ampL_tp, raise_e, wt_e, map_smul,
    LinearMap.smul_apply, smul_smul, one_mul, neg_mul]
  rw [mul_comm (wn r N l), mul_comm (zp r (wx N l))]

/-- The scalar identity behind `jonesOp_comm`. -/
theorem jc_step {k l n : ℕ} (h : n ≤ l) :
    wn r N k * zp r (wx N l) * jc r N (k + 1) l n + zp r (-wx N k) * wn r N l * jc r N k (l + 1) (n + 1) =
      jc r N k l (n + 1) * (wn r N (l - (n + 1)) * zp r (wx N (k + (n + 1)))) +
        jc r N k l n * (zp r (-wx N (l - n)) * wn r N (k + n)) := by
  have hW : wn r N k * wp r N (k + 1) n = wp r N k (n + 1) := (wp_succ' r N k n).symm
  set W := wp r N k (n + 1) with hWd
  set E : ℤ := wx N l * wx N k + n * (wx N l - wx N k) - n * n - n with hE
  have t1 : wn r N k * zp r (wx N l) * jc r N (k + 1) l n = zp r (E + (-3 * N + 4 * l + 3) + 2 * ((l : ℤ) - n)) * sBinom r l n * W := by
    rw [jc, ← hW, show E + (-3 * N + 4 * l + 3) + 2 * ((l : ℤ) - n) = wx N l + (wx N l * wx N (k + 1) + n * (wx N l - wx N (k + 1)) -
      n * n - n) by simp only [hE, wx]; push_cast; ring, zp_add]
    ring
  have t2 : zp r (-wx N k) * wn r N l * jc r N k (l + 1) (n + 1) =
      zp r (E + ((N : ℤ) - 1)) * sBinom r (l + 1) (n + 1) * W -
        zp r (E + (-3 * N + 4 * l + 3)) * sBinom r (l + 1) (n + 1) * W := by
    rw [jc, wn, show E + ((N : ℤ) - 1) = -wx N k + 2 * ((N : ℤ) - 1 - l) +
        (wx N (l + 1) * wx N k + (n + 1 : ℕ) * (wx N (l + 1) - wx N k) - (n + 1 : ℕ) * (n + 1 : ℕ) - (n + 1 : ℕ)) by
          simp only [hE, wx]; push_cast; ring,
      show E + (-3 * N + 4 * l + 3) = -wx N k + -2 * ((N : ℤ) - 1 - l) +
        (wx N (l + 1) * wx N k + (n + 1 : ℕ) * (wx N (l + 1) - wx N k) - (n + 1 : ℕ) * (n + 1 : ℕ) - (n + 1 : ℕ)) by
          simp only [hE, wx]; push_cast; ring]
    simp only [zp_add]
    ring
  have t3 : jc r N k l (n + 1) * (wn r N (l - (n + 1)) * zp r (wx N (k + (n + 1)))) =
      zp r (E + ((N : ℤ) - 1) + 2 * (n + 1)) * sBinom r l (n + 1) * W -
        zp r (E + (-3 * N + 4 * l + 3) - 2 * (n + 1)) * sBinom r l (n + 1) * W := by
    rcases Nat.lt_or_ge l (n + 1) with h1 | h1
    · rw [jc_eq_zero r N h1, sBinom_eq_zero r h1]; ring
    rw [jc, wn, show ((l - (n + 1) : ℕ) : ℤ) = l - (n + 1) by omega,
      show E + ((N : ℤ) - 1) + 2 * (n + 1) = 2 * ((N : ℤ) - 1 - (l - (n + 1))) +
        wx N (k + (n + 1)) + (wx N l * wx N k + (n + 1 : ℕ) * (wx N l - wx N k) - (n + 1 : ℕ) * (n + 1 : ℕ) - (n + 1 : ℕ))
          by simp only [hE, wx]; push_cast; ring,
      show E + (-3 * N + 4 * l + 3) - 2 * (n + 1) = -2 * ((N : ℤ) - 1 - (l - (n + 1))) +
        wx N (k + (n + 1)) + (wx N l * wx N k + (n + 1 : ℕ) * (wx N l - wx N k) - (n + 1 : ℕ) * (n + 1 : ℕ) - (n + 1 : ℕ))
          by simp only [hE, wx]; push_cast; ring]
    simp only [zp_add]
    ring
  have t4 : jc r N k l n * (zp r (-wx N (l - n)) * wn r N (k + n)) =
      zp r (E + ((N : ℤ) - 1) - 2 * ((l : ℤ) - n)) * sBinom r l n * W := by
    rw [jc, hWd, wp_succ, show E + ((N : ℤ) - 1) - 2 * ((l : ℤ) - n) = -wx N (l - n) + E by
      simp only [wx]; rw [show ((l - n : ℕ) : ℤ) = l - n by omega]; ring, zp_add]
    ring
  have p1 := pascal₁ r h (E + ((N : ℤ) - 1))
  have p2 := pascal₂ r h (E + (-3 * N + 4 * l + 3))
  rw [t1, t2, t3, t4]
  linear_combination W * p1 - W * p2

/-- **`R_J` commutes with `X ⊗ K + K⁻¹ ⊗ X`.** -/
theorem jonesOp_comm : Commute (dlt r N) (jonesOp r N) := by
  refine op_ext_tp N fun k l hl => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, dlt_tp, map_add, map_smul, map_smul,
    jonesOp_tp r N hl (Nat.lt_succ_self l), jonesOp_tp r N hl (Nat.lt_succ_self l)]
  have h1 : (zp r (-wx N k) * wn r N l) • jonesOp r N (tp (e R N k) (e R N (l + 1))) =
      (zp r (-wx N k) * wn r N l) • ∑ n ∈ range (l + 2), jc r N k (l + 1) n • tp (e R N (l + 1 - n)) (e R N (k + n)) := by
    rcases Nat.lt_or_ge (l + 1) N with h | h
    · rw [jonesOp_tp r N h (Nat.lt_succ_self _)]
    · obtain rfl : l = N - 1 := by omega
      rw [wn_top r N (by omega), mul_zero, zero_smul, zero_smul]
  rw [h1, sum_range_succ' _ (l + 1), map_sum]
  have h2 : ∀ n ∈ range (l + 1), dlt r N (jc r N k l n • tp (e R N (l - n)) (e R N (k + n))) =
      (jc r N k l n * (wn r N (l - n) * zp r (wx N (k + n)))) • tp (e R N (l + 1 - n)) (e R N (k + n)) +
        (jc r N k l n * (zp r (-wx N (l - n)) * wn r N (k + n))) • tp (e R N (l - n)) (e R N (k + (n + 1))) := by
    intro n hn
    rw [mem_range] at hn
    rw [map_smul, dlt_tp, smul_add, smul_smul, smul_smul, show l - n + 1 = l + 1 - n by omega, add_assoc k]
  rw [sum_congr rfl h2, sum_add_distrib]
  have h3 : ∑ n ∈ range (l + 1), (jc r N k l n * (wn r N (l - n) * zp r (wx N (k + n)))) •
      tp (e R N (l + 1 - n)) (e R N (k + n)) = ∑ n ∈ range (l + 2), (jc r N k l n * (wn r N (l - n) * zp r (wx N (k + n)))) •
      tp (e R N (l + 1 - n)) (e R N (k + n)) := by
    rw [sum_range_succ _ (l + 1), jc_eq_zero r N (Nat.lt_succ_self l), zero_mul, zero_smul, add_zero]
  rw [h3, sum_range_succ' _ (l + 1), smul_add, smul_sum, smul_sum, ← add_assoc, ← sum_add_distrib, add_right_comm,
    ← sum_add_distrib]
  symm
  congr 1
  · refine sum_congr rfl fun n hn => ?_
    rw [mem_range] at hn
    rw [Nat.add_sub_add_right, show k + 1 + n = k + (n + 1) by omega, smul_smul, smul_smul, ← add_smul, ← add_smul,
      ← jc_step r N (by omega : n ≤ l)]
  · rw [smul_smul]
    congr 1
    have h4 : zp r (wx N (l + 1) * wx N k) = zp r (wx N k) * zp r (wx N k) * zp r (wx N l * wx N k) := by
      rw [← zp_add, ← zp_add]; congr 1; simp only [wx]; push_cast; ring
    have h5 : zp r (-wx N k) * zp r (wx N k) = 1 := by rw [← zp_add, neg_add_cancel, zp_zero]
    simp only [jc, sBinom_zero, wp, range_zero, prod_empty, Nat.cast_zero, zero_mul, add_zero, sub_zero, mul_one,
      Nat.sub_zero]
    rw [h4]
    linear_combination (wn r N l * zp r (wx N k) * zp r (wx N l * wx N k)) * h5

/-- `R_J` commutes with `K^z ⊗ K^z`. -/
theorem jonesOp_comm_wt (z : ℤ) : Commute (ampL (wt r N z) * ampR (wt r N z)) (jonesOp r N) := by
  refine op_ext_tp N fun k l hl => ?_
  simp only [Module.End.mul_apply, ampR_tp, ampL_tp, wt_e, map_smul, LinearMap.smul_apply, smul_smul]
  rw [jonesOp_tp r N hl (Nat.lt_succ_self l), map_sum, map_sum, smul_sum]
  refine sum_congr rfl fun n hn => ?_
  rw [mem_range] at hn
  have h : zp r (z * wx N (l - n)) * zp r (z * wx N (k + n)) = zp r (z * wx N l) * zp r (z * wx N k) := by
    rw [← zp_add, ← zp_add]; congr 1
    simp only [wx]; rw [show ((l - n : ℕ) : ℤ) = l - n by omega]; push_cast; ring
  simp only [ampR_tp, ampL_tp, wt_e, map_smul, LinearMap.smul_apply, smul_smul]
  congr 1
  linear_combination jc r N k l n * h

/-! ### The Yang–Baxter equation -/

theorem dlt_pow_tp (k k' m : ℕ) : (dlt r N ^ m) (tp (e R N k) (e R N k')) =
    ∑ p ∈ range (m + 1), (zp r (-(p * wx N k) + ((m : ℤ) - p) * wx N k') * sBinom r m p * wp r N k (m - p) * wp r N k' p) •
      tp (e R N (k + (m - p))) (e R N (k' + p)) := by
  induction m with
  | zero => simp [zp_zero, sBinom_zero, wp]
  | succ m ih =>
    rw [pow_succ', Module.End.mul_apply, ih, map_sum]
    have h1 : ∀ p ∈ range (m + 1), dlt r N
        ((zp r (-(p * wx N k) + ((m : ℤ) - p) * wx N k') * sBinom r m p * wp r N k (m - p) * wp r N k' p) •
          tp (e R N (k + (m - p))) (e R N (k' + p))) =
        (zp r (-(p * wx N k) + ((m : ℤ) + 1 - p) * wx N k' + 2 * p) * sBinom r m p * wp r N k (m + 1 - p) *
            wp r N k' p) • tp (e R N (k + (m + 1 - p))) (e R N (k' + p)) +
          (zp r (-((p + 1) * wx N k) + ((m : ℤ) - p) * wx N k' - 2 * ((m : ℤ) - p)) * sBinom r m p *
            wp r N k (m - p) * wp r N k' (p + 1)) • tp (e R N (k + (m - p))) (e R N (k' + (p + 1))) := by
      intro p hp
      rw [mem_range] at hp
      rw [map_smul, dlt_tp, smul_add, smul_smul, smul_smul, show m + 1 - p = m - p + 1 by omega, wp_succ, wp_succ,
        add_assoc k, add_assoc k']
      congr 2
      · rw [show -(p * wx N k) + ((m : ℤ) + 1 - p) * wx N k' + 2 * p = -(p * wx N k) + ((m : ℤ) - p) * wx N k' +
          wx N (k' + p) by simp only [wx]; push_cast; ring, zp_add _ _ (wx N (k' + p))]
        ring
      · rw [show -((p + 1) * wx N k) + ((m : ℤ) - p) * wx N k' - 2 * ((m : ℤ) - p) =
          -(p * wx N k) + ((m : ℤ) - p) * wx N k' + -wx N (k + (m - p)) by
            simp only [wx]; push_cast [show p ≤ m by omega]; ring, zp_add _ _ (-wx N _)]
        ring
    rw [sum_congr rfl h1, sum_add_distrib]
    have h3 : ∑ p ∈ range (m + 1), (zp r (-(p * wx N k) + ((m : ℤ) + 1 - p) * wx N k' + 2 * p) * sBinom r m p *
          wp r N k (m + 1 - p) * wp r N k' p) • tp (e R N (k + (m + 1 - p))) (e R N (k' + p)) =
        ∑ p ∈ range (m + 2), (zp r (-(p * wx N k) + ((m : ℤ) + 1 - p) * wx N k' + 2 * p) * sBinom r m p *
          wp r N k (m + 1 - p) * wp r N k' p) • tp (e R N (k + (m + 1 - p))) (e R N (k' + p)) := by
      rw [sum_range_succ _ (m + 1), sBinom_eq_zero r (Nat.lt_succ_self m), mul_zero, zero_mul, zero_mul, zero_smul,
        add_zero]
    rw [h3, sum_range_succ' _ (m + 1), sum_range_succ' _ (m + 1), add_right_comm, ← sum_add_distrib]
    congr 1
    · refine sum_congr rfl fun p hp => ?_
      rw [mem_range] at hp
      rw [Nat.add_sub_add_right, ← add_smul]
      congr 1
      have h4 := pascal₁ r (by omega : p ≤ m) (-((p + 1) * wx N k) + ((m : ℤ) - p) * wx N k')
      push_cast
      rw [show (m : ℤ) + 1 - (p + 1) = m - p by ring]
      linear_combination -(wp r N k (m - p) * wp r N k' (p + 1)) * h4
    · simp [sBinom_zero]

/-- `φ_m`. -/
noncomputable def phi (l m : ℕ) : Op R (Fin N × Fin N) :=
  (zp r (m * wx N l - m * m - m) * sBinom r l m) • (dlt r N ^ m * (ampL (wt r N (wx N l - m)) * ampR (wt r N (wx N l - m))))

theorem phi_comm (l m : ℕ) : Commute (phi r N l m) (jonesOp r N) :=
  (((jonesOp_comm r N).pow_left m).mul_left (jonesOp_comm_wt r N _)).smul_left _

theorem jc_mul (hr : ∀ n, IsRegular (sFact r n)) {k k' l p q : ℕ} (h : p + q ≤ l) :
    jc r N k' l p * jc r N k (l - p) q = zp r ((p + q : ℕ) * wx N l - (p + q : ℕ) * (p + q : ℕ) - (p + q : ℕ)) *
      sBinom r l (p + q) * (zp r ((wx N l - (p + q : ℕ)) * wx N k') * zp r ((wx N l - (p + q : ℕ)) * wx N k)) *
      (zp r (-(p * wx N k) + (((p + q : ℕ) : ℤ) - p) * wx N k') * sBinom r (p + q) p * wp r N k q * wp r N k' p) := by
  have h1 := sBinom_mul_of_regular r hr h
  have h2 : zp r (wx N l * wx N k' + p * (wx N l - wx N k') - p * p - p) *
      zp r (wx N (l - p) * wx N k + q * (wx N (l - p) - wx N k) - q * q - q) =
      zp r ((p + q : ℕ) * wx N l - (p + q : ℕ) * (p + q : ℕ) - (p + q : ℕ)) *
        (zp r ((wx N l - (p + q : ℕ)) * wx N k') * zp r ((wx N l - (p + q : ℕ)) * wx N k)) *
        zp r (-(p * wx N k) + (((p + q : ℕ) : ℤ) - p) * wx N k') := by
    simp only [← zp_add]; congr 1
    simp only [wx]; rw [show ((l - p : ℕ) : ℤ) = l - p by omega]; push_cast; ring
  rw [jc, jc]
  linear_combination (sBinom r l p * sBinom r (l - p) q * wp r N k' p * wp r N k q) * h2 +
    (zp r ((p + q : ℕ) * wx N l - (p + q : ℕ) * (p + q : ℕ) - (p + q : ℕ)) *
        (zp r ((wx N l - (p + q : ℕ)) * wx N k') * zp r ((wx N l - (p + q : ℕ)) * wx N k)) *
        zp r (-(p * wx N k) + (((p + q : ℕ) : ℤ) - p) * wx N k') * wp r N k' p * wp r N k q) * h1

theorem jones_two (hr : ∀ n, IsRegular (sFact r n)) {l : ℕ} (hl : l < N) (u : Fin N × Fin N →₀ R) :
    ampL (jonesOp r N) (last2 (jonesOp r N) (tp u (e R N l))) =
      ∑ m ∈ range (l + 1), tq (e R N (l - m)) (phi r N l m u) := by
  suffices h : (ampL (jonesOp r N) ∘ₗ last2 (jonesOp r N)) ∘ₗ (tp (R := R) (J := Fin N × Fin N)).flip (e R N l) =
      ∑ m ∈ range (l + 1), tq (e R N (l - m)) ∘ₗ phi r N l m by
    have := LinearMap.congr_fun h u
    simpa [LinearMap.sum_apply] using this
  refine Finsupp.lhom_ext' fun ⟨k, k'⟩ => LinearMap.ext_ring ?_
  have h0 : single (k, k') (1 : R) = tp (e R N k) (e R N k') := by rw [e_fin, e_fin, tp_single, mul_one]
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.flip_apply, LinearMap.sum_apply]
  rw [h0, last2_tp, jonesOp_tp r N hl (Nat.lt_succ_self l), map_sum, map_sum]
  have h1 : ∀ p ∈ range (l + 1), ampL (jonesOp r N) (tq (e R N k) (jc r N k' l p • tp (e R N (l - p)) (e R N (k' + p)))) =
      ∑ q ∈ range (l + 1 - p), (jc r N k' l p * jc r N k (l - p) q) •
        tp (tp (e R N (l - (p + q))) (e R N (k + q))) (e R N (k' + p)) := by
    intro p hp
    rw [mem_range] at hp
    rw [map_smul, tq_tp, map_smul, ampL_tp, jonesOp_tp r N (by omega : l - p < N) (Nat.lt_succ_self (l - p)), map_sum,
      LinearMap.sum_apply, smul_sum, show (l - p).succ = l + 1 - p by omega]
    refine sum_congr rfl fun q _ => ?_
    rw [map_smul, LinearMap.smul_apply, smul_smul, Nat.sub_sub]
  rw [sum_congr rfl h1, ← sum_range_diag_flip]
  refine sum_congr rfl fun m hm => ?_
  rw [mem_range] at hm
  simp only [phi, LinearMap.smul_apply, Module.End.mul_apply, ampR_tp, ampL_tp, wt_e, map_smul, smul_smul]
  rw [dlt_pow_tp, map_sum, smul_sum]
  refine sum_congr rfl fun p hp => ?_
  rw [mem_range] at hp
  obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le (by omega : p ≤ m)
  rw [Nat.add_sub_cancel_left, map_smul, smul_smul, tq_tp, jc_mul r N hr (by omega)]
  congr 1
  ring

/-- **The Yang–Baxter equation for `R_J`**, when no `s^k - s^{-k}`, `k ≥ 1`, is a zero divisor. -/
theorem jonesOp_yb_of_regular (hr : ∀ n, IsRegular (sFact r n)) :
    (ampL (jonesOp r N) * last2 (jonesOp r N) * ampL (jonesOp r N) : Op R ((Fin N × Fin N) × Fin N)) =
      last2 (jonesOp r N) * ampL (jonesOp r N) * last2 (jonesOp r N) := by
  refine op_ext fun ⟨p, l⟩ => ?_
  have h0 : single (p, l) (1 : R) = tp (single p 1) (e R N l) := by rw [e_fin, tp_single, mul_one]
  simp only [h0, Module.End.mul_apply]
  rw [ampL_tp, jones_two r N hr l.2, jones_two r N hr l.2, map_sum]
  refine sum_congr rfl fun m _ => ?_
  rw [last2_tq]
  exact congrArg _ (LinearMap.congr_fun (phi_comm r N l m).eq _)

/-! ### The inverse -/

/-- `(-1)^n r^{-IJ - n(I-J) + n² + n} [i choose n] ∏_{t<n} (s^{N-1-j-t} - s^{-(N-1-j-t)})`, `I = 2i-N+1`, `J = 2j-N+1`. -/
def jcInv (i j n : ℕ) : R :=
  (-1) ^ n * zp r (-(wx N i * wx N j) - n * (wx N i - wx N j) + n * n + n) * sBinom r i n * wp r N j n

/-- `R_J⁻¹ (e_i ⊗ e_j) = ∑_n c'(i, j, n) e_{j+n} ⊗ e_{i-n}`. -/
noncomputable def jonesInv : Op R (Fin N × Fin N) :=
  linearCombination R fun p => ∑ n ∈ range ((p.1 : ℕ) + 1),
    jcInv r N p.1 p.2 n • tp (e R N (p.2 + n)) (e R N (p.1 - n))

theorem jonesInv_tp {i j : ℕ} (hi : i < N) (hj : j < N) : jonesInv r N (tp (e R N i) (e R N j)) =
    ∑ n ∈ range (i + 1), jcInv r N i j n • tp (e R N (j + n)) (e R N (i - n)) := by
  have h1 : tp (e R N i) (e R N j) = single ((⟨i, hi⟩ : Fin N), (⟨j, hj⟩ : Fin N)) (1 : R) := by
    rw [e, e, dif_pos hi, dif_pos hj, tp_single, mul_one]
  rw [h1, jonesInv, linearCombination_single, one_smul]

theorem jcInv_mul (hr : ∀ n, IsRegular (sFact r n)) {i j n m : ℕ} (h : n + m ≤ i) :
    jcInv r N i j n * jc r N (j + n) (i - n) m = zp r ((n + m : ℕ) * (wx N i - wx N j) - (n + m : ℕ) * (n + m : ℕ) - (n + m : ℕ)) *
      sBinom r i (n + m) * wp r N j (n + m) * ((-1) ^ n * zp r (-2 * n * (((n + m : ℕ) : ℤ) - 1)) * sBinom r (n + m) n) := by
  have h1 := sBinom_mul_of_regular r hr h
  have h2 : zp r (-(wx N i * wx N j) - n * (wx N i - wx N j) + n * n + n) *
      zp r (wx N (i - n) * wx N (j + n) + m * (wx N (i - n) - wx N (j + n)) - m * m - m) =
      zp r ((n + m : ℕ) * (wx N i - wx N j) - (n + m : ℕ) * (n + m : ℕ) - (n + m : ℕ)) *
        zp r (-2 * n * (((n + m : ℕ) : ℤ) - 1)) := by
    simp only [← zp_add]; congr 1
    simp only [wx]; rw [show ((i - n : ℕ) : ℤ) = i - n by omega]; push_cast; ring
  have h3 : wp r N j n * wp r N (j + n) m = wp r N j (n + m) := by
    simp only [wp]; rw [prod_range_add]; simp only [add_assoc]
  rw [jcInv, jc, ← h3]
  linear_combination ((-1) ^ n * sBinom r i n * sBinom r (i - n) m * wp r N j n * wp r N (j + n) m) * h2 +
    ((-1) ^ n * zp r ((n + m : ℕ) * (wx N i - wx N j) - (n + m : ℕ) * (n + m : ℕ) - (n + m : ℕ)) *
        zp r (-2 * n * (((n + m : ℕ) : ℤ) - 1)) * wp r N j n * wp r N (j + n) m) * h1

theorem jonesOp_mul_inv_of_regular (hr : ∀ n, IsRegular (sFact r n)) : jonesOp r N * jonesInv r N = 1 := by
  refine op_ext fun ⟨i, j⟩ => ?_
  have h0 : single (i, j) (1 : R) = tp (e R N i) (e R N j) := by rw [e_fin, e_fin, tp_single, mul_one]
  rw [h0, Module.End.mul_apply, jonesInv_tp r N i.2 j.2, map_sum]
  have h1 : ∀ n ∈ range ((i : ℕ) + 1), jonesOp r N (jcInv r N i j n • tp (e R N (j + n)) (e R N (i - n))) =
      ∑ m ∈ range ((i : ℕ) + 1 - n), (jcInv r N i j n * jc r N (j + n) (i - n) m) •
        tp (e R N (i - (n + m))) (e R N (j + (n + m))) := by
    intro n hn
    rw [mem_range] at hn
    rw [map_smul, jonesOp_tp r N (by have := i.2; omega : (i : ℕ) - n < N) (Nat.lt_succ_self (i - n)), smul_sum,
      show ((i : ℕ) - n).succ = i + 1 - n by omega]
    refine sum_congr rfl fun m _ => ?_
    rw [smul_smul, Nat.sub_sub, add_assoc]
  rw [sum_congr rfl h1, ← sum_range_diag_flip]
  have h2 : ∀ M ∈ range ((i : ℕ) + 1), ∑ n ∈ range (M + 1), (jcInv r N i j n * jc r N (j + n) (i - n) (M - n)) •
      tp (e R N (i - (n + (M - n)))) (e R N (j + (n + (M - n)))) =
      if M = 0 then tp (e R N i) (e R N j) else 0 := by
    intro M hM
    rw [mem_range] at hM
    have h3 : ∀ n ∈ range (M + 1), (jcInv r N i j n * jc r N (j + n) (i - n) (M - n)) •
        tp (e R N (i - (n + (M - n)))) (e R N (j + (n + (M - n)))) =
        ((zp r (M * (wx N i - wx N j) - M * M - M) * sBinom r i M * wp r N j M) *
          ((-1) ^ n * zp r (-2 * n * ((M : ℤ) - 1)) * sBinom r M n)) • tp (e R N (i - M)) (e R N (j + M)) := by
      intro n hn
      rw [mem_range] at hn
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le (by omega : n ≤ M)
      rw [Nat.add_sub_cancel_left, jcInv_mul r N hr (by omega)]
    rw [sum_congr rfl h3, ← sum_smul, ← mul_sum]
    rcases M with _ | M
    · simp [zp_zero, sBinom_zero, wp]
    · rw [if_neg (by omega)]
      have h4 := alt_sum r M
      rw [show ∑ n ∈ range (M + 1 + 1), (-1) ^ n * zp r (-2 * n * (((M + 1 : ℕ) : ℤ) - 1)) * sBinom r (M + 1) n = 0 by
        rw [← h4]; refine sum_congr rfl fun n _ => ?_; push_cast; rw [add_sub_cancel_right]]
      rw [mul_zero, zero_smul]
  rw [sum_congr rfl h2, sum_ite_eq' (range ((i : ℕ) + 1)) 0, if_pos (by simp)]

end MathlibExt.KashaevJones
