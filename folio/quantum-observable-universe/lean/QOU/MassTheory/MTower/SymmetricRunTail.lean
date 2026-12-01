import QOU.MassTheory.MTower.ColourTailBound

/-!
# Premise A3: the symmetric run of the Bratteli walk (`[CommRing R]` & `[Field K]` core)

Algebraic & ordered-field core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SymmetricRunTail.lean`
(front F8e, bean `qou-8yo1`, epic `qou-mfx2`), with **zero** `Tendsto`, **zero** `tsum`, and
**zero** `ℝ` completeness:
* `tail_sum_finite` (`[CommRing R]`): exact Abel summation.
* `run_law`, `run_exit`, `expected_run_cost` (`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`):
  top-row survival product `Π_{j<k} p_up(j) = τ(P_k)` and exit law.
* `tau_le_geom`, `tau_nonneg'`, `ratio_lt_one`, `boundary_term_abs_le`: explicit geometric rate
  `|τ_K Σ_{k≤K} g_k| ≤ C (K+1)(q/h)(q/[2])^K` over any strict ordered field.

The archimedean `Tendsto`/`tsum` limit theorems (`summable_tau_mul`, `boundary_tendsto_zero`,
`tail_sum_limit`) live in `QOU/Transcendental/MassTheory/MTower/SymmetricRunTailReal.lean`.
No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.MTower.SymmetricRunTail

open Finset QOU.Core.QStepIdentities QOU.MTower.ColourTailBound

/-! ## Abel summation, over any commutative ring -/

theorem tail_sum_finite {R : Type*} [CommRing R] (T g : ℕ → R) (K : ℕ) :
    ∑ k ∈ range (K + 1), T k * g k =
      ∑ m ∈ range K, (T m - T (m + 1)) * ∑ k ∈ range (m + 1), g k +
        T K * ∑ k ∈ range (K + 1), g k := by
  induction K with
  | zero => simp
  | succ K ih =>
    rw [sum_range_succ, ih, sum_range_succ (fun m => (T m - T (m + 1)) * ∑ k ∈ range (m + 1), g k),
      sum_range_succ g (K + 1)]
    ring

/-! ## The run law and geometric boundary rate, over an ordered field -/

section Run

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Up-probability at the top-row vertex `j`: `p_up(j) = [j+2]/([2][j+1])`. -/
def pUp (q : K) (j : ℕ) : K := bal (q + q⁻¹) (j + 2) / ((q + q⁻¹) * bal (q + q⁻¹) (j + 1))

/-- Down-probability at the top-row vertex `j`: `p_down(j) = [j]/([2][j+1])`. -/
def pDown (q : K) (j : ℕ) : K := bal (q + q⁻¹) j / ((q + q⁻¹) * bal (q + q⁻¹) (j + 1))

theorem bal_pos {q : K} (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n) : 0 < bal (q + q⁻¹) n := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by have := inv_lt_one_of_one_lt₀ hq; linarith
  rw [bal_eq hq0.ne' hh.ne']
  apply div_pos _ hh
  rw [sub_pos, inv_pow]
  have h1 : 1 < q ^ n := one_lt_pow₀ hq (by omega)
  have h2 : (q ^ n)⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
  linarith

/-- **Run law:** `Π_{j<k} p_up(j) = τ(P_k) = [k+1]/[2]^k`. -/
theorem run_law {q : K} (hq : 1 < q) (k : ℕ) : ∏ j ∈ range k, pUp q j = tau q k := by
  have hq0 : 0 < q := by linarith
  have ht : 0 < q + q⁻¹ := by have := inv_pos.mpr hq0; linarith
  induction k with
  | zero => simp [tau, bal]
  | succ k ih =>
    rw [prod_range_succ, ih]
    have hB := (bal_pos hq (n := k + 1) (by omega)).ne'
    simp only [tau, pUp]
    set t := q + q⁻¹ with htdef
    clear_value t
    rw [pow_succ]
    field_simp

/-- **Exit law:** `P(N = m) = τ_m − τ_{m+1} = τ_m · p_down(m)`, and `p_up + p_down = 1`. -/
theorem run_exit {q : K} (hq : 1 < q) (m : ℕ) :
    tau q m - tau q (m + 1) = tau q m * pDown q m ∧ pUp q m + pDown q m = 1 := by
  have hq0 : 0 < q := by linarith
  have ht : 0 < q + q⁻¹ := by have := inv_pos.mpr hq0; linarith
  have hB := (bal_pos hq (n := m + 1) (by omega)).ne'
  have hw := walk_sum (q + q⁻¹) m
  constructor
  · have e : bal (q + q⁻¹) (m + 1 + 1) = (q + q⁻¹) * bal (q + q⁻¹) (m + 1) - bal (q + q⁻¹) m := by
      rw [show m + 1 + 1 = m + 2 from rfl]; linear_combination hw
    simp only [tau, pDown]
    rw [e]
    set t := q + q⁻¹ with htdef
    clear_value t
    rw [pow_succ]
    field_simp
    ring
  · simp only [pUp, pDown]
    set t := q + q⁻¹ with htdef
    clear_value t
    rw [← add_div, div_eq_one_iff_eq (mul_ne_zero ht.ne' hB)]
    linear_combination hw

/-- **The symmetric-run reading (theorem part of A3).** -/
theorem expected_run_cost {q : K} (hq : 1 < q) (g : ℕ → K) (Kn : ℕ) :
    ∑ k ∈ range (Kn + 1), tau q k * g k =
      ∑ m ∈ range Kn, (tau q m * pDown q m) * ∑ k ∈ range (m + 1), g k +
        tau q Kn * ∑ k ∈ range (Kn + 1), g k := by
  rw [tail_sum_finite (tau q) g Kn]
  congr 1
  refine sum_congr rfl fun m _ => ?_
  rw [(run_exit hq m).1]

theorem tau_le_geom {q : K} (hq : 1 < q) (k : ℕ) :
    tau q k ≤ q / (q - q⁻¹) * (q / (q + q⁻¹)) ^ k := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by have := inv_lt_one_of_one_lt₀ hq; linarith
  have ht : 0 < q + q⁻¹ := by have := inv_pos.mpr hq0; linarith
  unfold tau
  rw [bal_eq hq0.ne' hh.ne', div_div, div_pow]
  have hp : 0 < (q + q⁻¹) ^ k := by positivity
  have hd : 0 < (q - q⁻¹) * (q + q⁻¹) ^ k := by positivity
  calc (q ^ (k + 1) - q⁻¹ ^ (k + 1)) / ((q - q⁻¹) * (q + q⁻¹) ^ k)
      ≤ q ^ (k + 1) / ((q - q⁻¹) * (q + q⁻¹) ^ k) := by
        apply div_le_div_of_nonneg_right _ hd.le
        have : 0 ≤ q⁻¹ ^ (k + 1) := by positivity
        linarith
    _ = q / (q - q⁻¹) * (q ^ k / (q + q⁻¹) ^ k) := by
        rw [pow_succ]; field_simp

theorem tau_nonneg' {q : K} (hq : 1 < q) (k : ℕ) : 0 ≤ tau q k := tau_nonneg hq k

theorem ratio_lt_one {q : K} (hq : 1 < q) : 0 ≤ q / (q + q⁻¹) ∧ q / (q + q⁻¹) < 1 := by
  have hq0 : 0 < q := by linarith
  have hqi := inv_pos.mpr hq0
  have ht : 0 < q + q⁻¹ := by linarith
  exact ⟨by positivity, (div_lt_one ht).mpr (by linarith)⟩

/-- **Explicit finite boundary rate over any strict ordered field (`0` `Tendsto`):**
`|τ_K Σ_{k≤K} g_k| ≤ C · (q / (q − q⁻¹)) · (K · r^K + r^K)` with `r = q / (q + q⁻¹) < 1`. -/
theorem boundary_term_abs_le {q : K} (hq : 1 < q) (g : ℕ → K) (C : K) (hg : ∀ k, |g k| ≤ C)
    (Kn : ℕ) :
    |tau q Kn * ∑ k ∈ range (Kn + 1), g k| ≤
      C * (q / (q - q⁻¹)) * (((Kn : K) * (q / (q + q⁻¹)) ^ Kn) + (q / (q + q⁻¹)) ^ Kn) := by
  obtain ⟨hr0, _⟩ := ratio_lt_one hq
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by have := inv_lt_one_of_one_lt₀ hq; linarith
  rw [abs_mul, abs_of_nonneg (tau_nonneg' hq Kn)]
  have hs : |∑ k ∈ range (Kn + 1), g k| ≤ (Kn + 1 : K) * C := by
    calc |∑ k ∈ range (Kn + 1), g k| ≤ ∑ k ∈ range (Kn + 1), |g k| := abs_sum_le_sum_abs _ _
      _ ≤ ∑ _k ∈ range (Kn + 1), C := sum_le_sum fun k _ => hg k
      _ = (Kn + 1 : K) * C := by simp
  calc tau q Kn * |∑ k ∈ range (Kn + 1), g k|
      ≤ (q / (q - q⁻¹) * (q / (q + q⁻¹)) ^ Kn) * ((Kn + 1 : K) * C) :=
        mul_le_mul (tau_le_geom hq Kn) hs (abs_nonneg _) (by positivity)
    _ = C * (q / (q - q⁻¹)) * (((Kn : K) * (q / (q + q⁻¹)) ^ Kn) + (q / (q + q⁻¹)) ^ Kn) := by
        ring

end Run

end QOU.MTower.SymmetricRunTail
