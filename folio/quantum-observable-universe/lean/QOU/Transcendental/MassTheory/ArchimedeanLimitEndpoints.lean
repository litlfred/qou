import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative
import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative.ArchimedeanLimitNegIoo

/-!
# `ArchimedeanLimit` at the endpoints `x = 1` and `x = -1` (bean `qou-adgd`, issue #7942)

* **`x = 1`: the class is false as stated** (`not_archimedeanLimit_one`). The
  denominator `D_n(x; q) = ∏_{k<n} (1 - x qᵏ)` starts at `k = 0`, so at `x = 1` its
  first factor is `1 - q⁰ = 0`. Then `Φ_n(1; q) = 0⁻¹ = 0` in Lean, `log 0 = 0`, and the
  rescaled log-product is `0` for every `n ≥ 1`, while `LiTwo 1 ≥ 1`.
* **`x = 1` with shifted index `k ≥ 1` (Owner Default B1)**: keeping `denomPolyLocal`
  unchanged (`k = 0..n-1` for `x < 1`) and `not_archimedeanLimit_one` intact, the
  classical `(q; q)_n = ∏_{k=1}^n (1 - qᵏ)` partial product `partialProductShiftedOne`
  converges under Faddeev scaling to `LiTwo 1 = π²/6`
  (`archimedeanLimit_shifted_one`, `archimedeanLimit_shifted_one_pi_sq_div_six`).
* **`x = -1`: the limit holds** (`archimedeanLimit_neg_one`). No duplication is needed.
  The rescaled log-product is uniformly Lipschitz in the left endpoint: for
  `-1 < y < 0`,
  `0 ≤ (1-q) log D_n(-1) - (1-q) log D_n(y) ≤ (1+y)(1 - qⁿ) ≤ 1 + y`
  for every `q ∈ [0,1)` and every `n`. Together with the limit at `y`
  (`archimedeanLimit_neg_Ioo`) and the continuity of `LiTwo` on `[-1,1]` (Weierstrass
  M-test), a three-ε argument gives the limit at `-1`.

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit

Archimedean step: T3 `denomPolyLocal_one_succ`. The remaining 4 statement(s) of this file are one per module in the `ArchimedeanLimitEndpoints/` chain; import `QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints.ArchimedeanLimitShiftedOnePiSqDivSix` for all of them.

-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection


open _root_.QPochhammer


/-! ## `x = 1`: the stated class fails -/


theorem denomPolyLocal_one_succ (q : ℝ) (m : ℕ) : denomPolyLocal q 1 (m + 1) = 0 := by
  induction m with
  | zero => simp [denomPolyLocal]
  | succ m ih => rw [denomPolyLocal, ih, mul_zero]

theorem denomPolyLocal_pos_of_nonpos {q x : ℝ} (hq0 : 0 ≤ q) (hx : x ≤ 0) (n : ℕ) :
    0 < denomPolyLocal q x n := by
  induction n with
  | zero => simp [denomPolyLocal]
  | succ n ih =>
    rw [denomPolyLocal]
    have : 0 ≤ -x * q ^ n := mul_nonneg (by linarith) (pow_nonneg hq0 n)
    exact mul_pos (by linarith) ih


/-- Classical shifted-index `q`-Pochhammer denominator
    `(q; q)_n = ∏_{k=0}^{n-1} (1 - q^{k+1}) = ∏_{j=1}^n (1 - q^j)` at `x = 1`,
    omitting the vanishing `k = 0` factor `1 - q⁰ = 0` while leaving `denomPolyLocal`
    unchanged for `x < 1` (Owner Default B1). -/
def qPochhammerShiftedOne (q : ℝ) (n : ℕ) : ℝ :=
  ∏ k ∈ Finset.range n, (1 - q ^ (k + 1))


/-- Classical shifted-index partial product `(q; q)_n⁻¹` at `x = 1`. -/
noncomputable def partialProductShiftedOne (q : ℝ) (n : ℕ) : ℝ :=
  (qPochhammerShiftedOne q n)⁻¹


/-- `(q; q)_n` agrees with `denomPolyLocal q q n` (`x = q` shifts every exponent by `1`). -/
theorem qPochhammerShiftedOne_eq_denomPolyLocal (q : ℝ) (n : ℕ) :
    qPochhammerShiftedOne q n = denomPolyLocal q q n := by
  rw [qPochhammerShiftedOne, denomPolyLocal_eq_prod]
  refine Finset.prod_congr rfl (fun k _ => ?_)
  ring


/-- `partialProductShiftedOne q n` agrees with `partialProductLocal q q n`. -/
theorem partialProductShiftedOne_eq_partialProductLocal (q : ℝ) (n : ℕ) :
    partialProductShiftedOne q n = partialProductLocal q q n := by
  rw [partialProductShiftedOne, partialProductLocal, qPochhammerShiftedOne_eq_denomPolyLocal]


/-- Per-mode `m`-series summand of `(1 - q) log((q; q)_n⁻¹)`. -/
noncomputable def shiftedOneTerm (q : ℝ) (n m : ℕ) : ℝ :=
  (1 - q) * (q ^ (m + 1) / ((m : ℝ) + 1) * ((q ^ ((m + 1) * n) - 1) / (q ^ (m + 1) - 1)))


theorem shiftedOneTerm_eq_geom {q : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (n m : ℕ) :
    shiftedOneTerm q n m =
      (q ^ (m + 1) / ∑ j ∈ Finset.range (m + 1), q ^ j) *
        (1 - q ^ ((m + 1) * n)) / ((m : ℝ) + 1) := by
  set S : ℝ := ∑ j ∈ Finset.range (m + 1), q ^ j
  have hS1 : 1 ≤ S := by
    have h0 : (0 : ℕ) ∈ Finset.range (m + 1) := Finset.mem_range.mpr (Nat.succ_pos m)
    have := Finset.single_le_sum (fun j _ => pow_nonneg hq0.le j) h0
    simpa using this
  have hSne : S ≠ 0 := by linarith
  have h1qne : 1 - q ≠ 0 := by linarith
  have hgm : q ^ (m + 1) - 1 = -((1 - q) * S) := by
    have := geom_sum_mul q (m + 1)
    linarith
  have hqmne : q ^ (m + 1) - 1 ≠ 0 := by rw [hgm]; exact neg_ne_zero.mpr (mul_ne_zero h1qne hSne)
  have hmne : ((m : ℝ) + 1) ≠ 0 := by positivity
  unfold shiftedOneTerm
  rw [hgm]
  field_simp
  ring


theorem shiftedOneTerm_bounds {q : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (n m : ℕ) :
    0 ≤ shiftedOneTerm q n m ∧
      shiftedOneTerm q n m ≤ 1 / ((m : ℝ) + 1) ^ 2 ∧
      1 / ((m : ℝ) + 1) ^ 2 - shiftedOneTerm q n m ≤ (1 - q) + q ^ n := by
  set S : ℝ := ∑ j ∈ Finset.range (m + 1), q ^ j
  have hm_pos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hS1 : 1 ≤ S := by
    have h0 : (0 : ℕ) ∈ Finset.range (m + 1) := Finset.mem_range.mpr (Nat.succ_pos m)
    have := Finset.single_le_sum (fun j _ => pow_nonneg hq0.le j) h0
    simpa using this
  have hSpos : 0 < S := by linarith
  have hS_lo : ((m : ℝ) + 1) * q ^ (m + 1) ≤ S := by
    calc ((m : ℝ) + 1) * q ^ (m + 1)
        = ∑ _j ∈ Finset.range (m + 1), q ^ (m + 1) := by
            simp [Finset.sum_const, Nat.cast_add, Nat.cast_one]
      _ ≤ ∑ j ∈ Finset.range (m + 1), q ^ j := by
            refine Finset.sum_le_sum (fun j hj => ?_)
            exact pow_le_pow_of_le_one hq0.le hq1.le
              (Nat.le_of_lt (Finset.mem_range.mp hj))
  have hS_hi : S ≤ (m : ℝ) + 1 := by
    calc ∑ j ∈ Finset.range (m + 1), q ^ j
        ≤ ∑ _j ∈ Finset.range (m + 1), (1 : ℝ) :=
          Finset.sum_le_sum (fun j _ => pow_le_one₀ hq0.le hq1.le)
      _ = (m : ℝ) + 1 := by simp
  set u : ℝ := q ^ (m + 1) / S
  set v : ℝ := 1 - q ^ ((m + 1) * n)
  have hu0 : 0 ≤ u := div_nonneg (pow_nonneg hq0.le _) hSpos.le
  have hu_hi : u ≤ 1 / ((m : ℝ) + 1) := by
    rw [div_le_div_iff₀ hSpos hm_pos, one_mul, mul_comm]
    exact hS_lo
  have hv0 : 0 ≤ v := by
    have : q ^ ((m + 1) * n) ≤ 1 := pow_le_one₀ hq0.le hq1.le
    linarith
  have hv_hi : v ≤ 1 := by
    have : 0 ≤ q ^ ((m + 1) * n) := pow_nonneg hq0.le _
    linarith
  rw [shiftedOneTerm_eq_geom hq0 hq1 n m]
  change 0 ≤ u * v / ((m : ℝ) + 1) ∧
    u * v / ((m : ℝ) + 1) ≤ 1 / ((m : ℝ) + 1) ^ 2 ∧
    1 / ((m : ℝ) + 1) ^ 2 - u * v / ((m : ℝ) + 1) ≤ (1 - q) + q ^ n
  refine ⟨div_nonneg (mul_nonneg hu0 hv0) hm_pos.le, ?_, ?_⟩
  · have huv : u * v ≤ 1 / ((m : ℝ) + 1) := by
      calc u * v ≤ (1 / ((m : ℝ) + 1)) * 1 :=
            mul_le_mul hu_hi hv_hi hv0 (by positivity)
        _ = 1 / ((m : ℝ) + 1) := mul_one _
    calc u * v / ((m : ℝ) + 1)
        ≤ (1 / ((m : ℝ) + 1)) / ((m : ℝ) + 1) :=
          div_le_div_of_nonneg_right huv hm_pos.le
      _ = 1 / ((m : ℝ) + 1) ^ 2 := by rw [div_div, sq]
  · -- Bernoulli lower bound on `q^{m+1}` and `q^{(m+1)n} ≤ q^n`
    have hbern : 1 - ((m : ℝ) + 1) * (1 - q) ≤ q ^ (m + 1) := by
      have h := one_add_mul_le_pow (a := -(1 - q)) (by linarith) (m + 1)
      have heq : 1 + -(1 - q) = q := by ring
      rw [heq] at h
      push_cast at h
      linarith
    have hu_lo : 1 / ((m : ℝ) + 1) - (1 - q) ≤ u := by
      have hstep1 : q ^ (m + 1) / ((m : ℝ) + 1) ≤ q ^ (m + 1) / S :=
        div_le_div_of_nonneg_left (pow_nonneg hq0.le _) hSpos hS_hi
      have hstep2 : 1 / ((m : ℝ) + 1) - (1 - q) ≤ q ^ (m + 1) / ((m : ℝ) + 1) := by
        rw [le_div_iff₀ hm_pos]
        have : (1 / ((m : ℝ) + 1) - (1 - q)) * ((m : ℝ) + 1) =
            1 - ((m : ℝ) + 1) * (1 - q) := by field_simp
        linarith
      exact le_trans hstep2 hstep1
    have hqmn : q ^ ((m + 1) * n) ≤ q ^ n :=
      pow_le_pow_of_le_one hq0.le hq1.le (Nat.le_mul_of_pos_left n (Nat.succ_pos m))
    have hv_lo : 1 - q ^ n ≤ v := by simp only [v]; linarith
    have hgap : 1 / ((m : ℝ) + 1) - u * v ≤ (1 - q) + q ^ n := by
      have h1 : 1 / ((m : ℝ) + 1) - u ≤ 1 - q := by linarith
      have h2 : u * (1 - v) ≤ q ^ n := by
        have h1v : 1 - v ≤ q ^ n := by linarith
        have hu1 : u ≤ 1 := le_trans hu_hi (by rw [div_le_one hm_pos]; linarith)
        calc u * (1 - v) ≤ 1 * q ^ n :=
              mul_le_mul hu1 h1v (by linarith) zero_le_one
          _ = q ^ n := one_mul _
      linarith
    have hdiv : 1 / ((m : ℝ) + 1) ^ 2 - u * v / ((m : ℝ) + 1) =
        (1 / ((m : ℝ) + 1) - u * v) / ((m : ℝ) + 1) := by
      field_simp
    rw [hdiv]
    calc (1 / ((m : ℝ) + 1) - u * v) / ((m : ℝ) + 1)
        ≤ ((1 - q) + q ^ n) / ((m : ℝ) + 1) :=
          div_le_div_of_nonneg_right hgap hm_pos.le
      _ ≤ (1 - q) + q ^ n :=
          div_le_self (by linarith [pow_nonneg hq0.le n]) (by linarith [Nat.cast_nonneg (α := ℝ) m])



end QOU.Archimedean
