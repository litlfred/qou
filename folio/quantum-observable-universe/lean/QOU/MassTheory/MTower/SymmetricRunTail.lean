import QOU.MassTheory.MTower.ColourTailBound
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Premise A3 and the infinite colour limit: the symmetric run of the Bratteli walk

Front F8e (bean `qou-8yo1`, epic `qou-mfx2`). Owner, 2026-11-30: *"prioritize chipping away at the
polylog mass Tower ... derivation gaps. Fill in everything that you can"*.

**A3, split into theorem and choice.**
* `run_law` (theorem): on the top (one-row) row of the Temperley–Lieb Bratteli walk the up-probability
  is `p_up(j) = [j+2]/([2][j+1])`, and the probability that the walk is still on the top row after
  `k` steps is `Π_{j<k} p_up(j) = [k+1]/[2]^k = τ(P_k)` (telescoping). So `τ(P_k) = P(N ≥ k)`, `N` the
  length of the initial symmetric run.
* `run_exit` (theorem): `P(N = m) = τ(P_m) − τ(P_{m+1}) = τ(P_m) · p_down(m)`.
* `tail_sum_finite` (theorem, Abel summation): `Σ_{k ≤ K} τ_k g_k = Σ_{m<K} P(N = m) Σ_{k ≤ m} g_k
  + τ_K Σ_{k ≤ K} g_k`, i.e. `E[Σ_{k ≤ min(N, K)} g_k]`, for **every** sequence `g`.
* **The choice.** That the colour-`k` slot of `M` is "supported on `{N ≥ k}`" is the decision to weight
  level `k` by the one-row (symmetric) sector only, so that paths which have left the top row
  contribute nothing. That is the colour-tower ruling (one-row colours `P_k`), not a consequence of the
  trace. The structural fact behind the reading, `P_k ⊗ 1 = Σ` of the Gelfand–Tsetlin path idempotents
  through the one-row vertex (one-row is one-dimensional, so `P_k` is its central idempotent), is
  standard and is not formalised here.

**The infinite limit (evaluation layer, `ℝ`).** For `q > 1` and `|g_k| ≤ C`:
`tau_le_geom` (`τ_k ≤ (q/h)(q/[2])^k`), `summable_tau_mul`, `boundary_tendsto_zero`
(`τ_K Σ_{k≤K} g_k → 0`, at rate `C (K+1)(q/h)(q/[2])^K`), and **`tail_sum_limit`**: the expected
accumulated cost `Σ_{m<K} P(N = m) Σ_{k ≤ m} g_k` tends to `Σ'_k τ_k g_k`.

No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.MTower.SymmetricRunTail

open Finset QOU.Core.QStepIdentities QOU.MTower.ColourTailBound Filter Topology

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

/-! ## The run law, over an ordered field -/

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
    rw [div_add_div_same, div_eq_one_iff_eq (mul_ne_zero ht.ne' hB)]
    linear_combination hw

/-- **The symmetric-run reading (theorem part of A3):** for every `g`,
`Σ_{k≤K} τ_k g_k = Σ_{m<K} P(N = m) Σ_{k≤m} g_k + P(N ≥ K) Σ_{k≤K} g_k`. -/
theorem expected_run_cost {q : K} (hq : 1 < q) (g : ℕ → K) (Kn : ℕ) :
    ∑ k ∈ range (Kn + 1), tau q k * g k =
      ∑ m ∈ range Kn, (tau q m * pDown q m) * ∑ k ∈ range (m + 1), g k +
        tau q Kn * ∑ k ∈ range (Kn + 1), g k := by
  rw [tail_sum_finite (tau q) g Kn]
  congr 1
  refine sum_congr rfl fun m _ => ?_
  rw [(run_exit hq m).1]

end Run

/-! ## The infinite limit over `ℝ` -/

section Limit

variable {q : ℝ}

theorem tau_le_geom (hq : 1 < q) (k : ℕ) :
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

theorem tau_nonneg' (hq : 1 < q) (k : ℕ) : 0 ≤ tau q k := tau_nonneg hq k

theorem ratio_lt_one (hq : 1 < q) : 0 ≤ q / (q + q⁻¹) ∧ q / (q + q⁻¹) < 1 := by
  have hq0 : 0 < q := by linarith
  have hqi := inv_pos.mpr hq0
  have ht : 0 < q + q⁻¹ := by linarith
  exact ⟨by positivity, (div_lt_one ht).mpr (by linarith)⟩

/-- `Σ τ_k g_k` converges absolutely for bounded `g`. -/
theorem summable_tau_mul (hq : 1 < q) (g : ℕ → ℝ) (C : ℝ) (hg : ∀ k, |g k| ≤ C) :
    Summable fun k => tau q k * g k := by
  obtain ⟨hr0, hr1⟩ := ratio_lt_one hq
  have hgeom : Summable fun k => C * (q / (q - q⁻¹) * (q / (q + q⁻¹)) ^ k) :=
    ((summable_geometric_of_lt_one hr0 hr1).mul_left _).mul_left _
  refine Summable.of_norm_bounded hgeom fun k => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (tau_nonneg' hq k)]
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hg 0)
  calc tau q k * |g k| ≤ tau q k * C := mul_le_mul_of_nonneg_left (hg k) (tau_nonneg' hq k)
    _ ≤ (q / (q - q⁻¹) * (q / (q + q⁻¹)) ^ k) * C := mul_le_mul_of_nonneg_right (tau_le_geom hq k) hC
    _ = C * (q / (q - q⁻¹) * (q / (q + q⁻¹)) ^ k) := by ring

/-- **The boundary term vanishes:** `τ_K Σ_{k≤K} g_k → 0`, with
`|τ_K Σ_{k≤K} g_k| ≤ C (K+1)(q/h)(q/[2])^K`. -/
theorem boundary_tendsto_zero (hq : 1 < q) (g : ℕ → ℝ) (C : ℝ) (hg : ∀ k, |g k| ≤ C) :
    Tendsto (fun K => tau q K * ∑ k ∈ range (K + 1), g k) atTop (𝓝 0) := by
  obtain ⟨hr0, hr1⟩ := ratio_lt_one hq
  set r := q / (q + q⁻¹)
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by have := inv_lt_one_of_one_lt₀ hq; linarith
  have hc : 0 ≤ q / (q - q⁻¹) := by positivity
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hg 0)
  have hbound : ∀ K : ℕ, ‖tau q K * ∑ k ∈ range (K + 1), g k‖ ≤
      C * (q / (q - q⁻¹)) * (((K : ℝ) * r ^ K) + r ^ K) := by
    intro K
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (tau_nonneg' hq K)]
    have hs : |∑ k ∈ range (K + 1), g k| ≤ (K + 1) * C := by
      calc |∑ k ∈ range (K + 1), g k| ≤ ∑ k ∈ range (K + 1), |g k| := abs_sum_le_sum_abs _ _
        _ ≤ ∑ _k ∈ range (K + 1), C := sum_le_sum fun k _ => hg k
        _ = (K + 1) * C := by simp
    calc tau q K * |∑ k ∈ range (K + 1), g k|
        ≤ (q / (q - q⁻¹) * r ^ K) * ((K + 1) * C) :=
          mul_le_mul (tau_le_geom hq K) hs (abs_nonneg _) (by positivity)
      _ = C * (q / (q - q⁻¹)) * (((K : ℝ) * r ^ K) + r ^ K) := by ring
  refine squeeze_zero_norm hbound ?_
  have h1 : Tendsto (fun K : ℕ => (K : ℝ) * r ^ K) atTop (𝓝 0) :=
    tendsto_self_mul_const_pow_of_lt_one hr0 hr1
  have h2 : Tendsto (fun K : ℕ => r ^ K) atTop (𝓝 0) := tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1
  have := (h1.add h2).const_mul (C * (q / (q - q⁻¹)))
  simpa using this

/-- **The infinite limit of the tail-sum identity:** the expected accumulated cost along the
symmetric run converges to `Σ'_k τ_k g_k`. -/
theorem tail_sum_limit (hq : 1 < q) (g : ℕ → ℝ) (C : ℝ) (hg : ∀ k, |g k| ≤ C) :
    Tendsto (fun Kn => ∑ m ∈ range Kn, (tau q m * pDown q m) * ∑ k ∈ range (m + 1), g k) atTop
      (𝓝 (∑' k, tau q k * g k)) := by
  have hS := (summable_tau_mul hq g C hg).hasSum.tendsto_sum_nat
  have hS1 : Tendsto (fun Kn => ∑ k ∈ range (Kn + 1), tau q k * g k) atTop
      (𝓝 (∑' k, tau q k * g k)) := hS.comp (tendsto_add_atTop_nat 1)
  have hB := boundary_tendsto_zero hq g C hg
  have := hS1.sub hB
  rw [sub_zero] at this
  refine this.congr fun Kn => ?_
  rw [expected_run_cost hq g Kn]; ring

end Limit

end QOU.MTower.SymmetricRunTail
