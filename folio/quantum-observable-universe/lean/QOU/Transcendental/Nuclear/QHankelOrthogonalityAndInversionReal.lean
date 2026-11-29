/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.QHankelGreenIdentity
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Finsupp.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

open scoped BigOperators Topology
open Filter Finset

/-!
# Analytic `q`-Hankel Orthogonality, Unit Normalization, and Inversion on `p^ℤ` (`qou-t3nx`)

Completes all three analytic obligations listed in `QOU/Nuclear/QHankelGreenIdentity.lean`
for the Hahn–Exton `q`-Bessel function on the full Jackson lattice `p^ℤ` (`0 < p < 1`,
base `Q = p² = q₀⁻²` inverse to the sphere side's `q₀²`), with zero `sorry`, zero custom
axioms, and zero empirical constants (`aether` terminology throughout):

1. **Analytic Hahn–Exton Power Series & Symmetric Two-Variable Kernel (`hahnExtonSeries`, `hahnExtonPhi`):**
   - Proves ratio-test convergence on all of `ℝ`, discharges the analytic `q`-difference
     equation of `hahnExtonSeries`, and verifies the lattice hypothesis of
     `QOU.Nuclear.QHankel.jacobi_form`.
   - Builds the Euler `q`-exponential `qExpEuler Q w` (`qExpEuler Q w = (1 - w) qExpEuler Q (Q w)`,
     `0 < qExpEuler Q Q`, `qExpEuler Q (Q^{-s}) = 0`) and proves Fubini symmetry
     `hahnExtonPhi Q b z = hahnExtonPhi Q z b`, giving super-exponential Gaussian decay
     `O(p^{(r+1)^2} τ^{r+1})` on the negative Jackson lattice `k = -(r + 1) → -∞`.

2. **Vanishing Boundary Casoratians & Full-`ℤ` Koelink–Swarttouw Orthogonality (`qhankel_orthogonality_int`):**
   - Proves both upper (`K → +∞`, for all `0 < t ≤ 1` including `ν = 1/2` and `ν = 0`) and
     lower (`K → -∞`) Casoratians in `QOU.Nuclear.QHankel.qhankel_window` converge to `0`,
     yielding `∑'_{k : ℤ} (p²)^k F(k + m) F(k + n) = 0` for all `m ≠ n ∈ ℤ`.

3. **Darboux Contiguity Shift, Tannery Collapse, Unit Normalization, & `q`-Hankel Inversion:**
   - Proves the exact first-order Darboux raising/lowering identities between `t` and `p t`,
     summing by parts on `ℤ` to establish `∑'_{k : ℤ} (p²)^k F_t(k)² = ∑'_{k : ℤ} (p²)^k F_{p^m t}(k)²`.
   - Passes `m → ∞` via Tannery's theorem (`tendsto_tsum_of_dominated_convergence`) where only
     `k = 0` survives (`F_0(0) = qExpEuler Q Q / qExpEuler Q Q = 1`), proving unconditional
     unit normalization `∑'_{k : ℤ} (p²)^k F_t(k)² = 1` (`0 < p < 1`, `0 < t ≤ 1`).
   - Proves full Kronecker orthonormality, Plancherel isometry, and exact `q`-Hankel inversion
     `∑'_{k : ℤ} K_H(m, k) (ℋ c)(k) = c(m)` on `ℤ →₀ ℝ`.

-- Ref: [koelink-swarttouw-1994] H. T. Koelink, R. F. Swarttouw, J. Math. Anal. Appl. 186 (1994), 690–710.
-- Ref: [koornwinderswarttouw1992] T. H. Koornwinder, R. F. Swarttouw, Trans. Amer. Math. Soc. 333 (1992), 445–461.
-/

namespace QOU.Transcendental.Nuclear.QHankelReal

open QOU.Nuclear.QHankel

/-! ## §1. Base Reciprocity (`Q = p² = q₀⁻²`), Zigzag `ℕ ≃ ℤ`, & Symmetric Windows -/

/-- Explicit base reciprocity between the radial `E_q(2)` Jackson step `p = q₀⁻¹` (`Q = p²`)
and the `O_q(SU(2))` sphere Haar base `q₀²`: `Q = (q₀²)⁻¹`, `Q * q₀² = 1`, and `0 < Q < 1`
whenever `1 < q₀`. -/
theorem radial_base_inv_sphere_base {q0 : ℝ} (hq0 : 1 < q0) :
    let p := q0⁻¹
    let Q := p ^ 2
    0 < p ∧ p < 1 ∧ 0 < Q ∧ Q < 1 ∧ Q = (q0 ^ 2)⁻¹ ∧ Q * q0 ^ 2 = 1 := by
  dsimp only
  have hq0_pos : 0 < q0 := lt_trans zero_lt_one hq0
  have hp_pos : 0 < q0⁻¹ := inv_pos.mpr hq0_pos
  have hp_lt : q0⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq0
  have hQ_pos : 0 < (q0⁻¹) ^ 2 := sq_pos_of_pos hp_pos
  have hQ_lt : (q0⁻¹) ^ 2 < 1 := by nlinarith
  refine ⟨hp_pos, hp_lt, hQ_pos, hQ_lt, ?_, ?_⟩
  · rw [inv_pow]
  · have hne : q0 ≠ 0 := ne_of_gt hq0_pos
    field_simp

/-- Zigzag bijection `ℕ → ℤ` mapping `2n ↦ n` and `2n + 1 ↦ -(n + 1)`. -/
def intZigzag (m : ℕ) : ℤ :=
  if m % 2 = 0 then ((m / 2 : ℕ) : ℤ) else -((m / 2 + 1 : ℕ) : ℤ)

/-- Inverse of `intZigzag`. -/
def intZigzagInv (z : ℤ) : ℕ :=
  if 0 ≤ z then 2 * z.toNat else 2 * (-z - 1).toNat + 1

/-- Explicit zigzag equivalence `ℕ ≃ ℤ` aligning `Finset.range (2 * M)` with `[-M, M - 1]`. -/
def intZigzagEquiv : ℕ ≃ ℤ where
  toFun := intZigzag
  invFun := intZigzagInv
  left_inv m := by
    unfold intZigzag intZigzagInv
    by_cases hm : m % 2 = 0
    · have h0 : 0 ≤ ((m / 2 : ℕ) : ℤ) := Nat.cast_nonneg _
      simp only [hm, h0, ↓reduceIte, Int.toNat_natCast]
      omega
    · have hneg : ¬(0 ≤ -((m / 2 + 1 : ℕ) : ℤ)) := by omega
      have hsub : -(-((m / 2 + 1 : ℕ) : ℤ)) - 1 = ((m / 2 : ℕ) : ℤ) := by omega
      simp only [hm, hneg, ↓reduceIte, hsub, Int.toNat_natCast]
      omega
  right_inv z := by
    unfold intZigzag intZigzagInv
    by_cases hz : 0 ≤ z
    · simp only [hz, ↓reduceIte]
      have hmod : (2 * z.toNat) % 2 = 0 := by omega
      have hdiv : (2 * z.toNat) / 2 = z.toNat := by omega
      simp only [hmod, hdiv, ↓reduceIte]
      omega
    · simp only [hz, ↓reduceIte]
      have hmod : ¬((2 * (-z - 1).toNat + 1) % 2 = 0) := by omega
      have hdiv : (2 * (-z - 1).toNat + 1) / 2 = (-z - 1).toNat := by omega
      simp only [hmod, hdiv, ↓reduceIte]
      omega

theorem sum_range_intZigzag_eq_window (f : ℤ → ℝ) (M : ℕ) :
    ∑ m ∈ range (2 * M), f (intZigzagEquiv m) =
      ∑ i ∈ range (2 * M), f (-(M : ℤ) + i) := by
  apply Finset.sum_nbij (fun m => if m % 2 = 0 then M + m / 2 else M - 1 - m / 2)
  · intro m hm
    simp only [mem_range] at hm ⊢
    by_cases hpar : m % 2 = 0 <;> simp [hpar] <;> omega
  · intro m₁ hm₁ m₂ hm₂ heq
    simp only [mem_coe, mem_range] at hm₁ hm₂
    dsimp only at heq
    by_cases h1 : m₁ % 2 = 0 <;> by_cases h2 : m₂ % 2 = 0 <;> simp [h1, h2] at heq <;> omega
  · intro i hi
    simp only [mem_coe, mem_range] at hi
    by_cases hge : M ≤ i
    · refine ⟨2 * (i - M), ?_, ?_⟩
      · simp only [mem_coe, mem_range]; omega
      · dsimp only
        have hpar : (2 * (i - M)) % 2 = 0 := by omega
        simp only [hpar, ↓reduceIte]; omega
    · refine ⟨2 * (M - 1 - i) + 1, ?_, ?_⟩
      · simp only [mem_coe, mem_range]; omega
      · dsimp only
        have hpar : ¬((2 * (M - 1 - i) + 1) % 2 = 0) := by omega
        simp only [hpar, ↓reduceIte]; omega
  · intro m hm
    simp only [mem_range] at hm
    change f (intZigzag m) = _
    unfold intZigzag
    by_cases hpar : m % 2 = 0
    · simp only [hpar, ↓reduceIte]
      congr 1; omega
    · simp only [hpar, ↓reduceIte]
      congr 1; omega

/-- **Symmetric window convergence on `ℤ`:** for any `Summable` sequence `f : ℤ → ℝ`,
`∑_{i < 2M} f(-M + i)` converges to `∑'_{k : ℤ} f k` as `M → ∞`. -/
theorem tendsto_symmetric_window_tsum {f : ℤ → ℝ} (hf : Summable f) :
    Tendsto (fun M : ℕ => ∑ i ∈ range (2 * M), f (-(M : ℤ) + i))
      atTop (𝓝 (∑' k : ℤ, f k)) := by
  have hf_nat : Summable (fun m : ℕ => f (intZigzagEquiv m)) :=
    (Equiv.summable_iff intZigzagEquiv).mpr hf
  have htsum : ∑' m : ℕ, f (intZigzagEquiv m) = ∑' k : ℤ, f k :=
    Equiv.tsum_eq intZigzagEquiv f
  have hlim_nat := hf_nat.hasSum.tendsto_sum_nat
  rw [htsum] at hlim_nat
  have h2M : Tendsto (fun M : ℕ => 2 * M) atTop atTop :=
    tendsto_atTop_mono (fun M => by dsimp; omega) tendsto_id
  have hcomp := hlim_nat.comp h2M
  simpa only [Function.comp_def, sum_range_intZigzag_eq_window] using hcomp

/-- **Two-sided geometric summability on `ℤ`:** `k ↦ r ^ k.natAbs` is summable for `0 ≤ r < 1`. -/
theorem summable_pow_natAbs {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1) :
    Summable (fun k : ℤ => r ^ k.natAbs) := by
  rcases eq_or_lt_of_le hr0 with rfl | hr_pos
  · refine summable_of_ne_finset_zero (s := {0}) (fun k hk => ?_)
    simp only [Finset.mem_singleton] at hk
    exact zero_pow (Int.natAbs_ne_zero.mpr hk)
  · rw [← Equiv.summable_iff intZigzagEquiv]
    set s := Real.sqrt r
    have hs_pos : 0 < s := Real.sqrt_pos.mpr hr_pos
    have hs0 : 0 ≤ s := le_of_lt hs_pos
    have hs_ne : s ≠ 0 := ne_of_gt hs_pos
    have hs1 : s < 1 := by
      have : Real.sqrt r < Real.sqrt 1 := Real.sqrt_lt_sqrt hr0 hr1
      simpa using this
    have hbase : Summable (fun m : ℕ => s ^ (m - 1)) := by
      have hg : Summable (fun m : ℕ => s ^ m) := summable_geometric_of_lt_one hs0 hs1
      refine Summable.of_norm_bounded (g := fun m : ℕ => max 1 s⁻¹ * s ^ m) (hg.mul_left _) (fun m => ?_)
      rw [Real.norm_of_nonneg (pow_nonneg hs0 _)]
      rcases m with _ | m
      · simp only [Nat.zero_sub, pow_zero, mul_one]
        exact le_max_left 1 s⁻¹
      · simp only [Nat.add_sub_cancel]
        have h1 : s ^ m = s⁻¹ * s ^ (m + 1) := by
          rw [pow_succ', ← mul_assoc, inv_mul_cancel₀ hs_ne, one_mul]
        rw [h1]
        exact mul_le_mul_of_nonneg_right (le_max_right 1 s⁻¹) (pow_nonneg hs0 _)
    refine Summable.of_norm_bounded hbase (fun m => ?_)
    dsimp only [Function.comp_def]
    rw [Real.norm_of_nonneg (pow_nonneg hr0 _)]
    have hsq : r = s ^ 2 := (Real.sq_sqrt hr0).symm
    rw [hsq, ← pow_mul]
    have hexp : m - 1 ≤ 2 * (intZigzagEquiv m).natAbs := by
      change m - 1 ≤ 2 * (intZigzag m).natAbs
      unfold intZigzag
      by_cases hp : m % 2 = 0 <;> simp [hp] <;> omega
    exact pow_le_pow_of_le_one hs0 (le_of_lt hs1) hexp

/-! ## §2. Finite `q`-Pochhammer, Analytic `hahnExtonSeries`, & Lattice `jacobi_form` -/

/-- Finite `q`-Pochhammer product `(x; Q)_n = ∏_{u < n} (1 - x Q^u)`. -/
def qPoch (x Q : ℝ) (n : ℕ) : ℝ :=
  ∏ u ∈ range n, (1 - x * Q ^ u)

@[simp] theorem qPoch_zero (x Q : ℝ) : qPoch x Q 0 = 1 := by simp [qPoch]

theorem qPoch_succ (x Q : ℝ) (n : ℕ) :
    qPoch x Q (n + 1) = qPoch x Q n * (1 - x * Q ^ n) := by
  simp [qPoch, prod_range_succ]

theorem qPoch_self_bounds {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (n : ℕ) :
    (1 - Q) ^ n ≤ qPoch Q Q n ∧ 0 < qPoch Q Q n ∧ qPoch Q Q n ≤ 1 := by
  induction n with
  | zero => simp
  | succ k ih =>
      rcases ih with ⟨hle, hpos, hle1⟩
      rw [qPoch_succ]
      have hpow_le : Q * Q ^ k ≤ Q := by
        have hk : Q ^ k ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
        nlinarith
      have hpow_nonneg : 0 ≤ Q * Q ^ k := by positivity
      have hfac_ge : 1 - Q ≤ 1 - Q * Q ^ k := by linarith
      have hfac_pos : 0 < 1 - Q * Q ^ k := by linarith
      have hfac_le1 : 1 - Q * Q ^ k ≤ 1 := by linarith
      refine ⟨?_, mul_pos hpos hfac_pos, ?_⟩
      · rw [pow_succ]
        exact mul_le_mul hle hfac_ge (by linarith) (le_of_lt hpos)
      · nlinarith

/-- Hahn–Exton series coefficients defined by the exact recurrence of `QHankelGreenIdentity`. -/
noncomputable def hahnExtonCoeff (Q a : ℝ) : ℕ → ℝ
  | 0 => 1
  | j + 1 => -(Q ^ (j + 1) * hahnExtonCoeff Q a j) / ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j))

@[simp] theorem hahnExtonCoeff_zero (Q a : ℝ) : hahnExtonCoeff Q a 0 = 1 := rfl

theorem hahnExtonCoeff_succ (Q a : ℝ) (j : ℕ) :
    hahnExtonCoeff Q a (j + 1) =
      -(Q ^ (j + 1) * hahnExtonCoeff Q a j) / ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j)) := rfl

theorem hahnExtonCoeff_rec {Q a : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (ha0 : 0 ≤ a) (ha1 : a < 1)
    (j : ℕ) :
    hahnExtonCoeff Q a (j + 1) * ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j)) =
      -(Q ^ (j + 1) * hahnExtonCoeff Q a j) := by
  have h1 : 0 < 1 - Q ^ (j + 1) := by
    have : Q ^ (j + 1) < 1 := pow_lt_one₀ (le_of_lt hQ0) hQ1 (by omega)
    linarith
  have h2 : 0 < 1 - a * Q ^ j := by
    have : Q ^ j ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
    nlinarith
  rw [hahnExtonCoeff_succ]
  exact div_mul_cancel₀ _ (ne_of_gt (mul_pos h1 h2))

theorem summable_hahnExtonTerm {Q a : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (ha0 : 0 ≤ a) (ha1 : a < 1) (y : ℝ) :
    Summable (fun j : ℕ => hahnExtonCoeff Q a j * y ^ j) := by
  refine summable_of_ratio_norm_eventually_le (r := (1 : ℝ) / 2) (by norm_num) ?_
  have hden_pos : 0 < (1 - Q) * (1 - a) := mul_pos (by linarith) (by linarith)
  have hlim : Tendsto (fun j : ℕ => Q ^ (j + 1) * |y| / ((1 - Q) * (1 - a))) atTop (𝓝 0) := by
    have h0 := (tendsto_pow_atTop_nhds_zero_of_lt_one (le_of_lt hQ0) hQ1).comp
      (tendsto_add_atTop_nat 1)
    simpa [mul_div_assoc] using h0.mul_const (|y| / ((1 - Q) * (1 - a)))
  have hev : ∀ᶠ j : ℕ in atTop, Q ^ (j + 1) * |y| / ((1 - Q) * (1 - a)) ≤ 1 / 2 :=
    hlim.eventually (ge_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2))
  filter_upwards [hev] with j hj
  have h1 : 1 - Q ≤ 1 - Q ^ (j + 1) := by
    have : Q ^ (j + 1) ≤ Q ^ 1 := pow_le_pow_of_le_one (le_of_lt hQ0) (le_of_lt hQ1) (by omega)
    linarith
  have h2 : 1 - a ≤ 1 - a * Q ^ j := by
    have : Q ^ j ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
    nlinarith
  have hden_le : (1 - Q) * (1 - a) ≤ (1 - Q ^ (j + 1)) * (1 - a * Q ^ j) :=
    mul_le_mul h1 h2 (by linarith) (by linarith)
  have hstep : hahnExtonCoeff Q a (j + 1) * y ^ (j + 1) =
      (-(Q ^ (j + 1) * y) / ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j))) *
        (hahnExtonCoeff Q a j * y ^ j) := by
    rw [hahnExtonCoeff_succ, pow_succ]
    ring
  rw [hstep, norm_mul, Real.norm_eq_abs, abs_div, abs_neg, abs_mul,
    abs_of_pos (pow_pos hQ0 _), abs_of_pos (lt_of_lt_of_le hden_pos hden_le)]
  have hfrac : Q ^ (j + 1) * |y| / ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j)) ≤ 1 / 2 := by
    calc Q ^ (j + 1) * |y| / ((1 - Q ^ (j + 1)) * (1 - a * Q ^ j))
        ≤ Q ^ (j + 1) * |y| / ((1 - Q) * (1 - a)) :=
          div_le_div_of_nonneg_left (by positivity) hden_pos hden_le
      _ ≤ 1 / 2 := hj
  exact mul_le_mul_of_nonneg_right hfrac (norm_nonneg _)

/-- Convergent Hahn–Exton series `S(y) = ∑'_{j=0}^∞ c_j y^j` on `ℝ`. -/
noncomputable def hahnExtonSeries (Q a y : ℝ) : ℝ :=
  ∑' j : ℕ, hahnExtonCoeff Q a j * y ^ j

/-- **Analytic `q`-difference equation of `hahnExtonSeries` on all of `ℝ` (`qou-t3nx`).** -/
theorem hahnExtonSeries_qdifference {Q a : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (ha0 : 0 ≤ a) (ha1 : a < 1) (y : ℝ) :
    a * hahnExtonSeries Q a (Q ^ 2 * y) - (Q + a) * hahnExtonSeries Q a (Q * y) +
      Q * hahnExtonSeries Q a y + Q ^ 2 * y * hahnExtonSeries Q a (Q * y) = 0 := by
  have hs0 := summable_hahnExtonTerm hQ0 hQ1 ha0 ha1 y
  have hs1 := summable_hahnExtonTerm hQ0 hQ1 ha0 ha1 (Q * y)
  have hs2 := summable_hahnExtonTerm hQ0 hQ1 ha0 ha1 (Q ^ 2 * y)
  unfold hahnExtonSeries
  have h0_eq := hs0.tsum_eq_zero_add
  have h1_eq := hs1.tsum_eq_zero_add
  have h2_eq := hs2.tsum_eq_zero_add
  simp only [hahnExtonCoeff_zero, pow_zero, mul_one] at h0_eq h1_eq h2_eq
  have hs0' : Summable (fun j => hahnExtonCoeff Q a (j + 1) * y ^ (j + 1)) :=
    hs0.comp_injective (add_left_injective 1)
  have hs1' : Summable (fun j => hahnExtonCoeff Q a (j + 1) * (Q * y) ^ (j + 1)) :=
    hs1.comp_injective (add_left_injective 1)
  have hs2' : Summable (fun j => hahnExtonCoeff Q a (j + 1) * (Q ^ 2 * y) ^ (j + 1)) :=
    hs2.comp_injective (add_left_injective 1)
  have hcomb :
      ∀ j : ℕ,
        a * (hahnExtonCoeff Q a (j + 1) * (Q ^ 2 * y) ^ (j + 1)) -
            (Q + a) * (hahnExtonCoeff Q a (j + 1) * (Q * y) ^ (j + 1)) +
            Q * (hahnExtonCoeff Q a (j + 1) * y ^ (j + 1)) +
            Q ^ 2 * y * (hahnExtonCoeff Q a j * (Q * y) ^ j) = 0 := by
    intro j
    have hrec := hahnExtonCoeff_rec hQ0 hQ1 ha0 ha1 j
    rw [mul_pow, mul_pow, mul_pow, ← pow_mul]
    linear_combination (Q * y ^ (j + 1)) * hrec
  have hsum_zero :
      ∑' j : ℕ,
        (a * (hahnExtonCoeff Q a (j + 1) * (Q ^ 2 * y) ^ (j + 1)) -
          (Q + a) * (hahnExtonCoeff Q a (j + 1) * (Q * y) ^ (j + 1)) +
          Q * (hahnExtonCoeff Q a (j + 1) * y ^ (j + 1)) +
          Q ^ 2 * y * (hahnExtonCoeff Q a j * (Q * y) ^ j)) = 0 := by
    simp [hcomb]
  rw [(((hs2'.mul_left a).sub (hs1'.mul_left (Q + a))).add (hs0'.mul_left Q)).tsum_add
    (hs1.mul_left (Q ^ 2 * y)),
    ((hs2'.mul_left a).sub (hs1'.mul_left (Q + a))).tsum_add (hs0'.mul_left Q),
    (hs2'.mul_left a).tsum_sub (hs1'.mul_left (Q + a)),
    tsum_mul_left, tsum_mul_left, tsum_mul_left, tsum_mul_left] at hsum_zero
  rw [h1_eq] at hsum_zero
  rw [h0_eq, h1_eq, h2_eq]
  linear_combination hsum_zero

/-- **Analytic discharge of the lattice hypothesis of `QOU.Nuclear.QHankel.jacobi_form`.** -/
theorem hahnExtonSeries_satisfies_jacobi_form {Q t : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (ht0 : 0 < t) (hat : Q * t ^ 2 < 1) :
    let s : ℤ → ℝ := fun k => hahnExtonSeries Q (Q * t ^ 2) (Q ^ k)
    ∀ k : ℤ,
      t * (t ^ (k + 1) * s (k + 1) + t ^ (k - 1) * s (k - 1)) -
        (1 + t ^ 2) * (t ^ k * s k) = -(Q ^ k * (t ^ k * s k)) := by
  dsimp only
  set Qu : ℝˣ := Units.mk0 Q (ne_of_gt hQ0)
  set tu : ℝˣ := Units.mk0 t (ne_of_gt ht0)
  have hs : ∀ k : ℤ,
      (tu : ℝ) ^ 2 * hahnExtonSeries Q (Q * t ^ 2) (Q ^ (k + 2)) -
        (1 + (tu : ℝ) ^ 2 - ((Qu ^ (k + 1) : ℝˣ) : ℝ)) *
          hahnExtonSeries Q (Q * t ^ 2) (Q ^ (k + 1)) +
        hahnExtonSeries Q (Q * t ^ 2) (Q ^ k) = 0 := by
    intro k
    have hqd := hahnExtonSeries_qdifference hQ0 hQ1 (by positivity) hat (Q ^ k)
    have hpow1 : Q * Q ^ k = Q ^ (k + 1) := by
      rw [zpow_add_one₀ (ne_of_gt hQ0), mul_comm]
    have hpow12 : Q * Q ^ (k + 1) = Q ^ (k + 2) := by
      conv_rhs => rw [show k + 2 = (k + 1) + 1 by ring, zpow_add_one₀ (ne_of_gt hQ0), mul_comm]
    have hpow2 : Q ^ 2 * Q ^ k = Q ^ (k + 2) := by
      rw [← hpow12, ← hpow1]; ring
    rw [hpow1, hpow2] at hqd
    simp only [Qu, tu, Units.val_zpow_eq_zpow_val, Units.val_mk0]
    have hQne : Q ≠ 0 := ne_of_gt hQ0
    apply mul_left_cancel₀ hQne
    linear_combination hqd + hahnExtonSeries Q (Q * t ^ 2) (Q ^ (k + 1)) * hpow12
  intro k
  simpa only [Qu, tu, Units.val_zpow_eq_zpow_val, Units.val_mk0] using
    QOU.Nuclear.QHankel.jacobi_form Qu tu (fun m => hahnExtonSeries Q (Q * t ^ 2) (Q ^ m)) hs k

/-! ## §3. Euler `q`-Exponential `qExpEuler`, Symmetric `hahnExtonPhi`, & Darboux Identities -/

/-- `i`-th term `(-1)^i Q^{i(i-1)/2} w^i / (Q; Q)_i` of Euler's `q`-exponential series. -/
noncomputable def qExpEulerTerm (Q w : ℝ) (i : ℕ) : ℝ :=
  (-1 : ℝ) ^ i * Q ^ (i * (i - 1) / 2) * w ^ i / qPoch Q Q i

@[simp] theorem qExpEulerTerm_zero (Q w : ℝ) : qExpEulerTerm Q w 0 = 1 := by
  simp [qExpEulerTerm]

/-- Non-negative Gaussian majorant `Q^{i(i-1)/2} (B / (1 - Q))^i` for `qExpEulerTerm`. -/
noncomputable def eulerMajorant (Q B : ℝ) (i : ℕ) : ℝ :=
  Q ^ (i * (i - 1) / 2) * (B / (1 - Q)) ^ i

theorem eulerMajorant_nonneg {Q B : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (hB : 0 ≤ B) (i : ℕ) :
    0 ≤ eulerMajorant Q B i := by
  have h1Q : 0 < 1 - Q := sub_pos.mpr hQ1
  unfold eulerMajorant
  positivity

private lemma two_dvd_succ_mul (m : ℕ) : 2 ∣ (m + 1) * m := by
  rw [mul_comm]
  exact even_iff_two_dvd.mp (Nat.even_mul_succ_self m)

private lemma tri_succ_eq (i : ℕ) : (i + 1) * i / 2 = i * (i - 1) / 2 + i := by
  rcases i with _ | m
  · simp
  · simp only [Nat.add_sub_cancel]
    rw [show (m + 1 + 1) * (m + 1) = (m + 1) * m + (m + 1) * 2 by ring,
      Nat.add_mul_div_right _ _ (by positivity : 0 < 2)]

theorem summable_eulerMajorant {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (B : ℝ) (hB : 0 ≤ B) :
    Summable (eulerMajorant Q B) := by
  have h1Q : 0 < 1 - Q := sub_pos.mpr hQ1
  have hpos_major : Summable (eulerMajorant Q (B + 1)) := by
    refine summable_of_ratio_norm_eventually_le (r := (1 : ℝ) / 2) (by norm_num) ?_
    have hlim : Tendsto (fun i : ℕ => Q ^ i * ((B + 1) / (1 - Q))) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (le_of_lt hQ0) hQ1).mul_const
        ((B + 1) / (1 - Q))
    filter_upwards [hlim.eventually (ge_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2))] with i hi
    have hstep : eulerMajorant Q (B + 1) (i + 1) =
        (Q ^ i * ((B + 1) / (1 - Q))) * eulerMajorant Q (B + 1) i := by
      unfold eulerMajorant
      simp only [Nat.add_sub_cancel, tri_succ_eq, pow_add, pow_succ]
      ring
    rw [hstep, norm_mul, Real.norm_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_right hi (norm_nonneg _)
  refine Summable.of_norm_bounded hpos_major (fun i => ?_)
  have hnn : 0 ≤ eulerMajorant Q B i := eulerMajorant_nonneg hQ0 hQ1 hB i
  rw [Real.norm_of_nonneg hnn]
  unfold eulerMajorant
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact pow_le_pow_left₀ (by positivity) (div_le_div_of_nonneg_right (by linarith) (le_of_lt h1Q)) i

theorem norm_qExpEulerTerm_le {Q B w : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hB : 0 ≤ B) (hw : |w| ≤ B) (i : ℕ) :
    ‖qExpEulerTerm Q w i‖ ≤ eulerMajorant Q B i := by
  rcases qPoch_self_bounds hQ0 hQ1 i with ⟨hp_ge, hp_pos, _⟩
  unfold qExpEulerTerm eulerMajorant
  rw [Real.norm_eq_abs, abs_div, abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_pos (pow_pos hQ0 _), abs_pow, abs_of_pos hp_pos]
  rw [div_pow, mul_div_assoc]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  calc |w| ^ i / qPoch Q Q i
      ≤ B ^ i / qPoch Q Q i :=
        div_le_div_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg w) hw i) (le_of_lt hp_pos)
    _ ≤ B ^ i / (1 - Q) ^ i :=
        div_le_div_of_nonneg_left (pow_nonneg hB i) (pow_pos (by linarith) i) hp_ge

theorem summable_qExpEulerTerm {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (w : ℝ) :
    Summable (qExpEulerTerm Q w) :=
  Summable.of_norm_bounded (summable_eulerMajorant hQ0 hQ1 |w| (abs_nonneg w))
    (norm_qExpEulerTerm_le hQ0 hQ1 (abs_nonneg w) (le_refl _))

/-- Euler's analytic `q`-exponential `E_Q(w) = ∑'_{i=0}^∞ (-1)^i Q^{i(i-1)/2} w^i / (Q; Q)_i = (w; Q)_∞`. -/
noncomputable def qExpEuler (Q w : ℝ) : ℝ :=
  ∑' i : ℕ, qExpEulerTerm Q w i

@[simp] theorem qExpEuler_zero (Q : ℝ) : qExpEuler Q 0 = 1 := by
  unfold qExpEuler
  rw [tsum_eq_single 0]
  · simp [qExpEulerTerm]
  · intro i hi
    simp [qExpEulerTerm, zero_pow hi]

theorem norm_qExpEuler_le_majorant {Q B w : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hB : 0 ≤ B) (hw : |w| ≤ B) :
    ‖qExpEuler Q w‖ ≤ ∑' i : ℕ, eulerMajorant Q B i := by
  have hmaj := summable_eulerMajorant hQ0 hQ1 B hB
  have hsn : Summable (fun i : ℕ => ‖qExpEulerTerm Q w i‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (norm_qExpEulerTerm_le hQ0 hQ1 hB hw) hmaj
  exact (norm_tsum_le_tsum_norm hsn).trans (hsn.tsum_le_tsum (norm_qExpEulerTerm_le hQ0 hQ1 hB hw) hmaj)

/-- **Euler's first-order `q`-difference equation `qExpEuler Q w = (1 - w) * qExpEuler Q (Q * w)`.** -/
theorem qExpEuler_qdiff {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (w : ℝ) :
    qExpEuler Q w = (1 - w) * qExpEuler Q (Q * w) := by
  have hs1 := summable_qExpEulerTerm hQ0 hQ1 w
  have hs2 := summable_qExpEulerTerm hQ0 hQ1 (Q * w)
  have hs1' : Summable (fun i => qExpEulerTerm Q w (i + 1)) :=
    hs1.comp_injective (add_left_injective 1)
  have hs2' : Summable (fun i => qExpEulerTerm Q (Q * w) (i + 1)) :=
    hs2.comp_injective (add_left_injective 1)
  have hterm : ∀ i : ℕ,
      qExpEulerTerm Q w (i + 1) - qExpEulerTerm Q (Q * w) (i + 1) =
        -w * qExpEulerTerm Q (Q * w) i := by
    intro i
    unfold qExpEulerTerm
    simp only [Nat.add_sub_cancel, tri_succ_eq, qPoch_succ]
    have h1 : 1 - Q * Q ^ i ≠ 0 := by
      have : Q * Q ^ i < 1 := by
        have hk : Q ^ i ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
        nlinarith
      linarith
    have hp : qPoch Q Q i ≠ 0 := ne_of_gt (qPoch_self_bounds hQ0 hQ1 i).2.1
    rw [← sub_div, div_eq_iff (mul_ne_zero hp h1)]
    have hrhs : -w * ((-1 : ℝ) ^ i * Q ^ (i * (i - 1) / 2) * (Q * w) ^ i / qPoch Q Q i) *
        (qPoch Q Q i * (1 - Q * Q ^ i)) =
        -w * ((-1 : ℝ) ^ i * Q ^ (i * (i - 1) / 2) * (Q * w) ^ i) * (1 - Q * Q ^ i) := by
      calc -w * ((-1 : ℝ) ^ i * Q ^ (i * (i - 1) / 2) * (Q * w) ^ i / qPoch Q Q i) *
              (qPoch Q Q i * (1 - Q * Q ^ i))
          = -w * (((-1 : ℝ) ^ i * Q ^ (i * (i - 1) / 2) * (Q * w) ^ i / qPoch Q Q i) * qPoch Q Q i) *
              (1 - Q * Q ^ i) := by ring
        _ = -w * ((-1 : ℝ) ^ i * Q ^ (i * (i - 1) / 2) * (Q * w) ^ i) * (1 - Q * Q ^ i) := by
              rw [div_mul_cancel₀ _ hp]
    rw [hrhs, pow_succ (-1 : ℝ), pow_add Q, pow_succ w, mul_pow Q w (i + 1), pow_succ Q i, mul_pow Q w i]
    ring
  have hdiff : ∑' i : ℕ, (qExpEulerTerm Q w (i + 1) - qExpEulerTerm Q (Q * w) (i + 1)) =
      -w * qExpEuler Q (Q * w) := by
    simp_rw [hterm]
    unfold qExpEuler
    exact tsum_mul_left
  rw [hs1'.tsum_sub hs2'] at hdiff
  unfold qExpEuler at hdiff ⊢
  have h0a := hs1.tsum_eq_zero_add
  have h0b := hs2.tsum_eq_zero_add
  rw [qExpEulerTerm_zero] at h0a h0b
  linarith

theorem qExpEuler_iter {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (w : ℝ) (r : ℕ) :
    qExpEuler Q w = qPoch w Q r * qExpEuler Q (w * Q ^ r) := by
  induction r with
  | zero => simp
  | succ k ih =>
      rw [ih, qExpEuler_qdiff hQ0 hQ1 (w * Q ^ k), qPoch_succ]
      have hmul : Q * (w * Q ^ k) = w * Q ^ (k + 1) := by rw [pow_succ]; ring
      rw [hmul]
      ring

/-- **Zeroes of `qExpEuler` at `w = Q^{-s}` (`s : ℕ`).** -/
theorem qExpEuler_neg_pow_zero {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (s : ℕ) :
    qExpEuler Q (Q ^ (-(s : ℤ))) = 0 := by
  rw [qExpEuler_iter hQ0 hQ1 _ (s + 1)]
  have hp0 : qPoch (Q ^ (-(s : ℤ))) Q (s + 1) = 0 := by
    unfold qPoch
    refine Finset.prod_eq_zero (mem_range.mpr (Nat.lt_succ_self s)) ?_
    have hne : Q ≠ 0 := ne_of_gt hQ0
    rw [← zpow_natCast, ← zpow_add₀ hne, neg_add_cancel, zpow_zero, sub_self]
  rw [hp0, zero_mul]

/-- Lipschitz bound `|qExpEuler Q w - 1| ≤ |w| * C` on `|w| ≤ 1`, giving continuity at `0`. -/
theorem abs_qExpEuler_sub_one_le {Q w : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (hw : |w| ≤ 1) :
    |qExpEuler Q w - 1| ≤ |w| * ((1 - Q)⁻¹ * ∑' i : ℕ, eulerMajorant Q 1 i) := by
  have hs := summable_qExpEulerTerm hQ0 hQ1 w
  have hsub : qExpEuler Q w - 1 = ∑' i : ℕ, qExpEulerTerm Q w (i + 1) := by
    have h0 := hs.tsum_eq_zero_add
    unfold qExpEuler
    rw [qExpEulerTerm_zero] at h0
    linarith
  rw [hsub, ← Real.norm_eq_abs]
  have hterm_le : ∀ i : ℕ, ‖qExpEulerTerm Q w (i + 1)‖ ≤
      (|w| * (1 - Q)⁻¹) * eulerMajorant Q 1 i := by
    intro i
    rcases qPoch_self_bounds hQ0 hQ1 (i + 1) with ⟨hp_ge, hp_pos, _⟩
    unfold qExpEulerTerm eulerMajorant
    simp only [Nat.add_sub_cancel, tri_succ_eq]
    rw [Real.norm_eq_abs, abs_div, abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
      abs_of_pos (pow_pos hQ0 _), abs_pow, abs_of_pos hp_pos, pow_add Q, pow_succ |w|]
    have hQi : Q ^ i ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
    have hwi : |w| ^ i ≤ 1 := pow_le_one₀ (abs_nonneg w) hw
    have hp_split : (1 - Q) ^ (i + 1) = (1 - Q) ^ i * (1 - Q) := pow_succ _ _
    have h1Q : 0 < 1 - Q := by linarith
    calc Q ^ (i * (i - 1) / 2) * Q ^ i * (|w| ^ i * |w|) / qPoch Q Q (i + 1)
        ≤ Q ^ (i * (i - 1) / 2) * 1 * (1 ^ i * |w|) / (1 - Q) ^ (i + 1) := by
          apply div_le_div₀ (by positivity) _ (pow_pos h1Q _) hp_ge
          have hw_prod : |w| ^ i * |w| ≤ 1 ^ i * |w| := by
            rw [one_pow]
            exact mul_le_mul_of_nonneg_right hwi (abs_nonneg w)
          have hmul1 : Q ^ i * (|w| ^ i * |w|) ≤ 1 * (1 ^ i * |w|) :=
            mul_le_mul hQi hw_prod (by positivity) zero_le_one
          have htri_nn : 0 ≤ Q ^ (i * (i - 1) / 2) := le_of_lt (pow_pos hQ0 _)
          simpa only [mul_assoc] using mul_le_mul_of_nonneg_left hmul1 htri_nn
      _ = (|w| * (1 - Q)⁻¹) * (Q ^ (i * (i - 1) / 2) * (1 / (1 - Q)) ^ i) := by
          rw [hp_split, div_pow, one_pow]
          field_simp
  have hmaj_mul := (summable_eulerMajorant hQ0 hQ1 1 zero_le_one).mul_left (|w| * (1 - Q)⁻¹)
  have hsn : Summable (fun i : ℕ => ‖qExpEulerTerm Q w (i + 1)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hterm_le hmaj_mul
  calc ‖∑' i : ℕ, qExpEulerTerm Q w (i + 1)‖
      ≤ ∑' i : ℕ, ‖qExpEulerTerm Q w (i + 1)‖ := norm_tsum_le_tsum_norm hsn
    _ ≤ ∑' i : ℕ, (|w| * (1 - Q)⁻¹) * eulerMajorant Q 1 i := hsn.tsum_le_tsum hterm_le hmaj_mul
    _ = |w| * ((1 - Q)⁻¹ * ∑' i : ℕ, eulerMajorant Q 1 i) := by
        rw [tsum_mul_left]; ring

/-- **Strict positivity `0 < qExpEuler Q Q` and uniform positive lower bound on `qPoch Q Q n`.** -/
theorem qExpEuler_self_pos_and_qPoch_lower_bound {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) :
    0 < qExpEuler Q Q ∧
      ∃ δ > 0, ∀ n : ℕ, δ ≤ qPoch Q Q n := by
  set C := (1 - Q)⁻¹ * ∑' i : ℕ, eulerMajorant Q 1 i
  have hlim : Tendsto (fun r : ℕ => Q ^ (r + 1) * C) atTop (𝓝 0) := by
    simpa using ((tendsto_pow_atTop_nhds_zero_of_lt_one (le_of_lt hQ0) hQ1).comp
      (tendsto_add_atTop_nat 1)).mul_const C
  obtain ⟨r, hr⟩ := (hlim.eventually (ge_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2))).exists
  have hQr_le1 : |Q ^ (r + 1)| ≤ 1 := by
    rw [abs_of_pos (pow_pos hQ0 _)]
    exact pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
  have hclose := abs_qExpEuler_sub_one_le hQ0 hQ1 hQr_le1
  rw [abs_of_pos (pow_pos hQ0 _)] at hclose
  have hgt_half : 1 / 2 ≤ qExpEuler Q (Q ^ (r + 1)) := by
    have := abs_sub_le_iff.mp (hclose.trans hr)
    linarith
  have hpos_E : 0 < qExpEuler Q Q := by
    rw [qExpEuler_iter hQ0 hQ1 Q r, show Q * Q ^ r = Q ^ (r + 1) by rw [← pow_succ']]
    exact mul_pos (qPoch_self_bounds hQ0 hQ1 r).2.1 (by linarith)
  refine ⟨hpos_E, ?_⟩
  set M₁ := ∑' i : ℕ, eulerMajorant Q 1 i
  have hM1_pos : 0 < M₁ := by
    have hnn : ∀ i, 0 ≤ eulerMajorant Q 1 i := eulerMajorant_nonneg hQ0 hQ1 zero_le_one
    have h0 := (summable_eulerMajorant hQ0 hQ1 1 zero_le_one).tsum_eq_zero_add
    have ht0 : eulerMajorant Q 1 0 = 1 := by simp [eulerMajorant]
    have htail : 0 ≤ ∑' i : ℕ, eulerMajorant Q 1 (i + 1) :=
      tsum_nonneg (fun i => hnn (i + 1))
    change 0 < ∑' i : ℕ, eulerMajorant Q 1 i
    linarith
  refine ⟨qExpEuler Q Q / M₁, div_pos hpos_E hM1_pos, fun n => ?_⟩
  have hiter := qExpEuler_iter hQ0 hQ1 Q n
  have hQn1 : |Q * Q ^ n| ≤ 1 := by
    rw [abs_of_pos (by positivity), ← pow_succ']
    exact pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
  have hbound := norm_qExpEuler_le_majorant hQ0 hQ1 zero_le_one hQn1
  rw [Real.norm_eq_abs] at hbound
  have hpos_tail : 0 < qExpEuler Q (Q * Q ^ n) := by
    by_contra hnp
    push_neg at hnp
    have hp := (qPoch_self_bounds hQ0 hQ1 n).2.1
    nlinarith
  rw [abs_of_pos hpos_tail] at hbound
  rw [div_le_iff₀ hM1_pos, hiter]
  exact mul_le_mul_of_nonneg_left hbound (le_of_lt (qPoch_self_bounds hQ0 hQ1 n).2.1)

/-- Symmetric two-variable double-sum kernel behind `hahnExtonPhi`. -/
noncomputable def phiKernel (Q b z : ℝ) (ij : ℕ × ℕ) : ℝ :=
  (-1 : ℝ) ^ (ij.1 + ij.2) *
    Q ^ (ij.1 * (ij.1 - 1) / 2 + ij.2 * (ij.2 - 1) / 2 + ij.1 * ij.2) *
    b ^ ij.1 * z ^ ij.2 / (qPoch Q Q ij.1 * qPoch Q Q ij.2)

theorem norm_phiKernel_le {Q B₁ B₂ b z : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hB₁ : 0 ≤ B₁) (hB₂ : 0 ≤ B₂) (hb : |b| ≤ B₁) (hz : |z| ≤ B₂) (ij : ℕ × ℕ) :
    ‖phiKernel Q b z ij‖ ≤ eulerMajorant Q B₁ ij.1 * eulerMajorant Q B₂ ij.2 := by
  have hsplit : phiKernel Q b z ij =
      Q ^ (ij.1 * ij.2) * (qExpEulerTerm Q b ij.1 * qExpEulerTerm Q z ij.2) := by
    unfold phiKernel qExpEulerTerm
    rw [pow_add (-1 : ℝ), pow_add Q, pow_add Q]
    ring
  rw [hsplit, norm_mul, norm_mul, Real.norm_of_nonneg (by positivity)]
  have hQij : Q ^ (ij.1 * ij.2) ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
  have h1 := norm_qExpEulerTerm_le hQ0 hQ1 hB₁ hb ij.1
  have h2 := norm_qExpEulerTerm_le hQ0 hQ1 hB₂ hz ij.2
  calc Q ^ (ij.1 * ij.2) * (‖qExpEulerTerm Q b ij.1‖ * ‖qExpEulerTerm Q z ij.2‖)
      ≤ 1 * (eulerMajorant Q B₁ ij.1 * eulerMajorant Q B₂ ij.2) := by
        apply mul_le_mul hQij
          (mul_le_mul h1 h2 (norm_nonneg _) (eulerMajorant_nonneg hQ0 hQ1 hB₁ ij.1))
          (by positivity) zero_le_one
    _ = eulerMajorant Q B₁ ij.1 * eulerMajorant Q B₂ ij.2 := one_mul _

theorem summable_phiKernel {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : ℝ) :
    Summable (phiKernel Q b z) := by
  have hm := Summable.mul_of_nonneg
    (summable_eulerMajorant hQ0 hQ1 |b| (abs_nonneg b))
    (summable_eulerMajorant hQ0 hQ1 |z| (abs_nonneg z))
    (eulerMajorant_nonneg hQ0 hQ1 (abs_nonneg b))
    (eulerMajorant_nonneg hQ0 hQ1 (abs_nonneg z))
  exact Summable.of_norm_bounded hm
    (norm_phiKernel_le hQ0 hQ1 (abs_nonneg b) (abs_nonneg z) (le_refl _) (le_refl _))

/-- Symmetric two-variable Hahn–Exton entire function
`Φ(b, z; Q) = ∑'_{j=0}^∞ (-1)^j Q^{j(j-1)/2} E_Q(b Q^j) z^j / (Q; Q)_j`. -/
noncomputable def hahnExtonPhi (Q b z : ℝ) : ℝ :=
  ∑' j : ℕ, (-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * qExpEuler Q (b * Q ^ j) * z ^ j / qPoch Q Q j

theorem summable_hahnExtonPhiTerm {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : ℝ) :
    Summable (fun j : ℕ =>
      (-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * qExpEuler Q (b * Q ^ j) * z ^ j / qPoch Q Q j) := by
  set M_b := ∑' i : ℕ, eulerMajorant Q |b| i
  refine Summable.of_norm_bounded
    ((summable_eulerMajorant hQ0 hQ1 |z| (abs_nonneg z)).mul_left M_b) (fun j => ?_)
  have hbj : |b * Q ^ j| ≤ |b| := by
    rw [abs_mul, abs_of_pos (pow_pos hQ0 j)]
    exact mul_le_of_le_one_right (abs_nonneg b) (pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1))
  have hEj := norm_qExpEuler_le_majorant hQ0 hQ1 (abs_nonneg b) hbj
  have hfac : (-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * qExpEuler Q (b * Q ^ j) * z ^ j / qPoch Q Q j =
      qExpEuler Q (b * Q ^ j) * qExpEulerTerm Q z j := by
    unfold qExpEulerTerm; ring
  rw [hfac, norm_mul]
  exact mul_le_mul hEj (norm_qExpEulerTerm_le hQ0 hQ1 (abs_nonneg z) (le_refl _) j)
    (norm_nonneg _) (tsum_nonneg (eulerMajorant_nonneg hQ0 hQ1 (abs_nonneg b)))

/-- **Two-variable Hahn symmetry `Φ(b, z; Q) = Φ(z, b; Q)` (`qou-t3nx`).** -/
theorem hahnExtonPhi_symm {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : ℝ) :
    hahnExtonPhi Q b z = hahnExtonPhi Q z b := by
  have hexpand : ∀ u v : ℝ,
      hahnExtonPhi Q u v = ∑' (j : ℕ) (i : ℕ), phiKernel Q u v (i, j) := by
    intro u v
    unfold hahnExtonPhi
    congr 1; ext j
    unfold qExpEuler
    have hmul : ∀ i : ℕ,
        phiKernel Q u v (i, j) =
          ((-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * v ^ j / qPoch Q Q j) *
            qExpEulerTerm Q (u * Q ^ j) i := by
      intro i
      unfold phiKernel qExpEulerTerm
      rw [pow_add (-1 : ℝ), pow_add Q, pow_add Q, mul_pow u (Q ^ j) i, ← pow_mul Q j i]
      ring
    simp_rw [hmul, tsum_mul_left]
    ring
  rw [hexpand b z, hexpand z b]
  have hcomm := Summable.tsum_comm' (f := fun i j => phiKernel Q b z (i, j))
    (summable_phiKernel hQ0 hQ1 b z)
    (fun i => (summable_phiKernel hQ0 hQ1 b z).comp_injective (fun j₁ j₂ h => by simpa using h))
    (fun j => (summable_phiKernel hQ0 hQ1 b z).comp_injective (fun i₁ i₂ h => by simpa using h))
  rw [hcomm]
  congr 1; ext i; congr 1; ext j
  dsimp only
  unfold phiKernel
  dsimp only
  rw [add_comm i j, add_comm (i * (i - 1) / 2) (j * (j - 1) / 2), mul_comm i j]
  ring

@[simp] theorem hahnExtonPhi_zero_left {Q : ℝ} (_hQ0 : 0 < Q) (_hQ1 : Q < 1) (z : ℝ) :
    hahnExtonPhi Q 0 z = qExpEuler Q z := by
  unfold hahnExtonPhi
  have hq : qExpEuler Q z = ∑' j : ℕ, qExpEulerTerm Q z j := rfl
  rw [hq]
  congr 1; ext j
  unfold qExpEulerTerm
  simp [qExpEuler_zero]

/-- Uniform Lipschitz continuity of `b ↦ hahnExtonPhi Q b z` for `|b| ≤ 1`, `|z| ≤ 1`. -/
theorem abs_hahnExtonPhi_sub_zero_left_le {Q b z : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hb : |b| ≤ 1) (hz : |z| ≤ 1) :
    |hahnExtonPhi Q b z - qExpEuler Q z| ≤
      |b| * ((1 - Q)⁻¹ * (∑' i : ℕ, eulerMajorant Q 1 i) ^ 2) := by
  have hs1 := summable_hahnExtonPhiTerm hQ0 hQ1 b z
  have hs2 := summable_qExpEulerTerm hQ0 hQ1 z
  have hdiff_eq : hahnExtonPhi Q b z - qExpEuler Q z =
      ∑' j : ℕ, (qExpEuler Q (b * Q ^ j) - 1) * qExpEulerTerm Q z j := by
    have hq : qExpEuler Q z = ∑' j : ℕ, qExpEulerTerm Q z j := rfl
    unfold hahnExtonPhi
    rw [hq, ← hs1.tsum_sub hs2]
    congr 1; ext j
    unfold qExpEulerTerm
    ring
  set M₁ := ∑' i : ℕ, eulerMajorant Q 1 i
  have hM1_nn : 0 ≤ M₁ := tsum_nonneg (eulerMajorant_nonneg hQ0 hQ1 zero_le_one)
  have h1Q : 0 < 1 - Q := sub_pos.mpr hQ1
  have hterm : ∀ j : ℕ,
      ‖(qExpEuler Q (b * Q ^ j) - 1) * qExpEulerTerm Q z j‖ ≤
        (|b| * (1 - Q)⁻¹ * M₁) * eulerMajorant Q 1 j := by
    intro j
    have hbj : |b * Q ^ j| ≤ 1 := by
      rw [abs_mul, abs_of_pos (pow_pos hQ0 j)]
      exact (mul_le_of_le_one_right (abs_nonneg b) (pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1))).trans hb
    have hlip := abs_qExpEuler_sub_one_le hQ0 hQ1 hbj
    have hbj_le : |b * Q ^ j| ≤ |b| := by
      rw [abs_mul, abs_of_pos (pow_pos hQ0 j)]
      exact mul_le_of_le_one_right (abs_nonneg b) (pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1))
    have hlip' : |qExpEuler Q (b * Q ^ j) - 1| ≤ |b| * ((1 - Q)⁻¹ * M₁) :=
      hlip.trans (mul_le_mul_of_nonneg_right hbj_le (by positivity))
    rw [norm_mul, Real.norm_eq_abs]
    calc |qExpEuler Q (b * Q ^ j) - 1| * ‖qExpEulerTerm Q z j‖
        ≤ (|b| * ((1 - Q)⁻¹ * M₁)) * eulerMajorant Q 1 j :=
          mul_le_mul hlip' (norm_qExpEulerTerm_le hQ0 hQ1 zero_le_one hz j) (norm_nonneg _) (by positivity)
      _ = (|b| * (1 - Q)⁻¹ * M₁) * eulerMajorant Q 1 j := by ring
  have hmaj_mul := (summable_eulerMajorant hQ0 hQ1 1 zero_le_one).mul_left (|b| * (1 - Q)⁻¹ * M₁)
  have hsn : Summable (fun j : ℕ => ‖(qExpEuler Q (b * Q ^ j) - 1) * qExpEulerTerm Q z j‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hterm hmaj_mul
  rw [hdiff_eq, ← Real.norm_eq_abs]
  calc ‖∑' j : ℕ, (qExpEuler Q (b * Q ^ j) - 1) * qExpEulerTerm Q z j‖
      ≤ ∑' j : ℕ, ‖(qExpEuler Q (b * Q ^ j) - 1) * qExpEulerTerm Q z j‖ :=
        norm_tsum_le_tsum_norm hsn
    _ ≤ ∑' j : ℕ, (|b| * (1 - Q)⁻¹ * M₁) * eulerMajorant Q 1 j :=
        hsn.tsum_le_tsum hterm hmaj_mul
    _ = |b| * ((1 - Q)⁻¹ * M₁ ^ 2) := by rw [tsum_mul_left]; ring

/-- Continuity in `z` at `0`: `hahnExtonPhi Q b z → qExpEuler Q b` as `z → 0`. -/
theorem abs_hahnExtonPhi_sub_zero_right_le {Q b z : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hb : |b| ≤ 1) (hz : |z| ≤ 1) :
    |hahnExtonPhi Q b z - qExpEuler Q b| ≤
      |z| * ((1 - Q)⁻¹ * (∑' i : ℕ, eulerMajorant Q 1 i) ^ 2) := by
  rw [hahnExtonPhi_symm hQ0 hQ1 b z]
  exact abs_hahnExtonPhi_sub_zero_left_le hQ0 hQ1 hz hb

theorem hahnExtonCoeff_closed {Q a : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (_ha0 : 0 ≤ a) (_ha1 : a < 1) (j : ℕ) :
    hahnExtonCoeff Q a j =
      (-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * Q ^ j / (qPoch Q Q j * qPoch a Q j) := by
  induction j with
  | zero => simp
  | succ k ih =>
      rw [hahnExtonCoeff_succ, ih, qPoch_succ, qPoch_succ]
      simp only [Nat.add_sub_cancel, tri_succ_eq]
      rw [← mul_div_assoc, ← neg_div, div_div]
      congr 1
      · rw [pow_succ (-1 : ℝ), pow_add Q]
        ring
      · rw [pow_succ Q k]
        ring

/-- **Exact bridge `qExpEuler Q a * hahnExtonSeries Q a y = hahnExtonPhi Q a (Q * y)`.** -/
theorem qExpEuler_mul_hahnExtonSeries {Q a : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (ha0 : 0 ≤ a) (ha1 : a < 1) (y : ℝ) :
    qExpEuler Q a * hahnExtonSeries Q a y = hahnExtonPhi Q a (Q * y) := by
  unfold hahnExtonSeries hahnExtonPhi
  rw [← tsum_mul_left]
  congr 1; ext j
  rw [hahnExtonCoeff_closed hQ0 hQ1 ha0 ha1 j, qExpEuler_iter hQ0 hQ1 a j]
  have hp_ne : qPoch a Q j ≠ 0 := by
    unfold qPoch
    rw [prod_ne_zero_iff]
    intro u _
    have : a * Q ^ u < 1 := by
      have hk : Q ^ u ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
      nlinarith
    linarith
  have hq_ne : qPoch Q Q j ≠ 0 := ne_of_gt (qPoch_self_bounds hQ0 hQ1 j).2.1
  rw [mul_pow Q y j]
  field_simp

/-- **First Darboux contiguity on `hahnExtonPhi`: `Φ(b Q, z) - Φ(b, z) = b Φ(b Q, Q z)`.** -/
theorem hahnExtonPhi_contiguity_left {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : ℝ) :
    hahnExtonPhi Q (b * Q) z - hahnExtonPhi Q b z = b * hahnExtonPhi Q (b * Q) (Q * z) := by
  have hs1 := summable_hahnExtonPhiTerm hQ0 hQ1 (b * Q) z
  have hs2 := summable_hahnExtonPhiTerm hQ0 hQ1 b z
  unfold hahnExtonPhi
  rw [← hs1.tsum_sub hs2, ← tsum_mul_left]
  congr 1; ext j
  have heul := qExpEuler_qdiff hQ0 hQ1 (b * Q ^ j)
  have hmul : Q * (b * Q ^ j) = b * Q * Q ^ j := by ring
  rw [hmul] at heul
  rw [heul, mul_pow Q z j]
  ring

/-- **Second Darboux contiguity on `hahnExtonPhi`: `Φ(b, Q z) - Φ(b, z) = z Φ(b Q, Q z)`.** -/
theorem hahnExtonPhi_contiguity_right {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : ℝ) :
    hahnExtonPhi Q b (Q * z) - hahnExtonPhi Q b z = z * hahnExtonPhi Q (b * Q) (Q * z) := by
  rw [hahnExtonPhi_symm hQ0 hQ1 b (Q * z), hahnExtonPhi_symm hQ0 hQ1 b z,
    hahnExtonPhi_symm hQ0 hQ1 (b * Q) (Q * z), mul_comm Q z, mul_comm b Q]
  exact hahnExtonPhi_contiguity_left hQ0 hQ1 z b

/-! ## §4. Lattice `q`-Bessel State, Orthogonality, Unit Normalization, & `q`-Hankel Inversion -/

/-- Normalized Hahn–Exton `q`-Bessel state `J_ν(p^k; p²)` on the Jackson lattice `k ∈ ℤ`,
parametrized by step `p` (`Q = p²`) and spectral order factor `t = p^ν` (`a = p² t²`). -/
noncomputable def qBesselLattice (p t : ℝ) (k : ℤ) : ℝ :=
  t ^ k * hahnExtonPhi (p ^ 2) (p ^ 2 * t ^ 2) ((p ^ 2) ^ (k + 1)) /
    qExpEuler (p ^ 2) (p ^ 2)

/-- Agreement with `(Q^{ν+1}; Q)_∞ / (Q; Q)_∞ · t^k · hahnExtonSeries Q (Q t²) (Q^k)`. -/
theorem qBesselLattice_eq_series {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (_ht0 : 0 < t) (hat : p ^ 2 * t ^ 2 < 1) (k : ℤ) :
    qBesselLattice p t k =
      (qExpEuler (p ^ 2) (p ^ 2 * t ^ 2) / qExpEuler (p ^ 2) (p ^ 2)) *
        t ^ k * hahnExtonSeries (p ^ 2) (p ^ 2 * t ^ 2) ((p ^ 2) ^ k) := by
  have hQ0 : 0 < p ^ 2 := sq_pos_of_pos hp0
  have hQ1 : p ^ 2 < 1 := by nlinarith
  have hpow : p ^ 2 * (p ^ 2) ^ k = (p ^ 2) ^ (k + 1) := by
    rw [zpow_add_one₀ (ne_of_gt hQ0), mul_comm]
  unfold qBesselLattice
  rw [← hpow, ← qExpEuler_mul_hahnExtonSeries hQ0 hQ1 (by positivity) hat]
  ring

/-- **Darboux lowering identity (`DARBOUX 1`):**
`F_t(k) - t F_t(k - 1) = p^k F_{p t}(k)` for all `k : ℤ`. -/
theorem qBesselLattice_darboux_lower {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (k : ℤ) :
    qBesselLattice p t k - t * qBesselLattice p t (k - 1) =
      p ^ k * qBesselLattice p (p * t) k := by
  have hQ0 : 0 < p ^ 2 := sq_pos_of_pos hp0
  have hQ1 : p ^ 2 < 1 := by nlinarith
  have hne_p : p ≠ 0 := ne_of_gt hp0
  have hne_t : t ≠ 0 := ne_of_gt ht0
  have hne_Q : p ^ 2 ≠ 0 := ne_of_gt hQ0
  have hcont := hahnExtonPhi_contiguity_right hQ0 hQ1 (p ^ 2 * t ^ 2) ((p ^ 2) ^ k)
  have hz1 : p ^ 2 * (p ^ 2) ^ k = (p ^ 2) ^ (k + 1) := by
    rw [zpow_add_one₀ hne_Q, mul_comm]
  have hb1 : p ^ 2 * t ^ 2 * p ^ 2 = p ^ 2 * (p * t) ^ 2 := by ring
  have hk_sub : k - 1 + 1 = k := by ring
  have ht_sub : t * t ^ (k - 1) = t ^ k := by
    conv_rhs => rw [← hk_sub, zpow_add_one₀ hne_t, mul_comm]
  have hp_mul : p ^ k * (p * t) ^ k = (p ^ 2) ^ k * t ^ k := by
    rw [mul_zpow, ← mul_assoc, ← mul_zpow, ← sq]
  unfold qBesselLattice
  rw [hk_sub, ← mul_div_assoc, ← mul_assoc t, ht_sub]
  rw [hz1, hb1] at hcont
  rw [← sub_div, ← mul_sub, hcont, ← mul_div_assoc, ← mul_assoc (p ^ k), hp_mul]
  ring

/-- **Darboux raising identity (`DARBOUX 2`):**
`F_t(k) = p^{-k} F_{p t}(k) - p^{1-k} t F_{p t}(k + 1)` for all `k : ℤ`. -/
theorem qBesselLattice_darboux_raise {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (_ht0 : 0 < t) (k : ℤ) :
    qBesselLattice p t k =
      p ^ (-k) * qBesselLattice p (p * t) k -
        p ^ (1 - k) * t * qBesselLattice p (p * t) (k + 1) := by
  have hQ0 : 0 < p ^ 2 := sq_pos_of_pos hp0
  have hQ1 : p ^ 2 < 1 := by nlinarith
  have hne_p : p ≠ 0 := ne_of_gt hp0
  have hne_Q : p ^ 2 ≠ 0 := ne_of_gt hQ0
  have hcont := hahnExtonPhi_contiguity_left hQ0 hQ1 (p ^ 2 * t ^ 2) ((p ^ 2) ^ (k + 1))
  have hb1 : p ^ 2 * t ^ 2 * p ^ 2 = p ^ 2 * (p * t) ^ 2 := by ring
  have hz1 : p ^ 2 * (p ^ 2) ^ (k + 1) = (p ^ 2) ^ (k + 1 + 1) := by
    conv_rhs => rw [zpow_add_one₀ hne_Q, mul_comm]
  rw [hb1, hz1] at hcont
  have hphi : hahnExtonPhi (p ^ 2) (p ^ 2 * t ^ 2) ((p ^ 2) ^ (k + 1)) =
      hahnExtonPhi (p ^ 2) (p ^ 2 * (p * t) ^ 2) ((p ^ 2) ^ (k + 1)) -
        p ^ 2 * t ^ 2 * hahnExtonPhi (p ^ 2) (p ^ 2 * (p * t) ^ 2) ((p ^ 2) ^ (k + 1 + 1)) := by
    linarith
  have hp1_id : p ^ (-k) * (p * t) ^ k = t ^ k := by
    rw [mul_zpow, ← mul_assoc, ← zpow_add₀ hne_p, neg_add_cancel, zpow_zero, one_mul]
  have hp2_id : p ^ (1 - k) * t * (p * t) ^ (k + 1) = t ^ k * (p ^ 2 * t ^ 2) := by
    rw [mul_zpow]
    by_cases ht_z : t = 0
    · subst ht_z; simp
    · rw [zpow_add_one₀ ht_z]
      have hp_comb : p ^ (1 - k) * (p ^ k * p) = p ^ 2 := by
        calc p ^ (1 - k) * (p ^ k * p)
            = p ^ (1 - k) * p ^ (k + 1) := by rw [zpow_add_one₀ hne_p]
          _ = p ^ ((1 - k) + (k + 1)) := (zpow_add₀ hne_p _ _).symm
          _ = p ^ (2 : ℤ) := by congr 1; ring
          _ = p ^ 2 := (zpow_two p).trans (sq p).symm
      calc p ^ (1 - k) * t * (p ^ (k + (1 : ℤ)) * (t ^ k * t))
          = (p ^ (1 - k) * (p ^ k * p)) * (t ^ k * t ^ 2) := by
              rw [zpow_add_one₀ hne_p]; ring
        _ = t ^ k * (p ^ 2 * t ^ 2) := by rw [hp_comb]; ring
  unfold qBesselLattice
  rw [hphi, ← mul_div_assoc, ← mul_div_assoc, ← sub_div, ← mul_assoc (p ^ (-k)), hp1_id,
    ← mul_assoc (p ^ (1 - k) * t), hp2_id]
  ring

/-- **Symmetric Jacobi lattice equation (`QHankelGreenIdentity` hypothesis) for all `p, t > 0`.** -/
theorem qBesselLattice_jacobi_eq {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (k : ℤ) :
    t * (qBesselLattice p t (k + 1) + qBesselLattice p t (k - 1)) -
      (1 + t ^ 2) * qBesselLattice p t k = -((p ^ 2) ^ k * qBesselLattice p t k) := by
  have hd1 := qBesselLattice_darboux_lower hp0 hp1 ht0 k
  have hd1_next := qBesselLattice_darboux_lower hp0 hp1 ht0 (k + 1)
  rw [show k + 1 - 1 = k by ring] at hd1_next
  have hd2 := qBesselLattice_darboux_raise hp0 hp1 ht0 k
  have hne_p : p ≠ 0 := ne_of_gt hp0
  have hp_sq1 : (p ^ 2) ^ k * p ^ (-k) = p ^ k := by
    rw [sq, mul_zpow, mul_assoc, ← zpow_add₀ hne_p, add_neg_cancel, zpow_zero, mul_one]
  have hp_sq2 : (p ^ 2) ^ k * p ^ (1 - k) = p ^ (k + 1) := by
    rw [sq, mul_zpow, ← zpow_add₀ hne_p, ← zpow_add₀ hne_p]
    congr 1; ring
  have hmul_d2 : (p ^ 2) ^ k * qBesselLattice p t k =
      p ^ k * qBesselLattice p (p * t) k -
        t * (p ^ (k + 1) * qBesselLattice p (p * t) (k + 1)) := by
    calc (p ^ 2) ^ k * qBesselLattice p t k
        = (p ^ 2) ^ k * (p ^ (-k) * qBesselLattice p (p * t) k -
            p ^ (1 - k) * t * qBesselLattice p (p * t) (k + 1)) := by rw [hd2]
      _ = ((p ^ 2) ^ k * p ^ (-k)) * qBesselLattice p (p * t) k -
            t * (((p ^ 2) ^ k * p ^ (1 - k)) * qBesselLattice p (p * t) (k + 1)) := by ring
      _ = p ^ k * qBesselLattice p (p * t) k -
            t * (p ^ (k + 1) * qBesselLattice p (p * t) (k + 1)) := by rw [hp_sq1, hp_sq2]
  linear_combination t * hd1_next - hd1 + hmul_d2

/-- **Uniform two-sided decay of `p^k qBesselLattice p τ k` across all `0 < τ ≤ 1` (`qou-t3nx`).** -/
theorem qBesselLattice_uniform_bounds {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) :
    ∃ C_p > 0, ∀ τ : ℝ, 0 < τ → τ ≤ 1 →
      (∀ k : ℕ, |p ^ (k : ℤ) * qBesselLattice p τ (k : ℤ)| ≤ C_p * (p * τ) ^ k) ∧
      (∀ r : ℕ,
        |p ^ (-((r + 1 : ℕ) : ℤ)) * qBesselLattice p τ (-((r + 1 : ℕ) : ℤ))| ≤
          C_p * p ^ ((r + 1) ^ 2) * τ ^ (r + 1)) ∧
      (∀ k : ℤ, |p ^ k * qBesselLattice p τ k| ≤ C_p * p ^ k.natAbs) := by
  set Q := p ^ 2
  have hQ0 : 0 < Q := sq_pos_of_pos hp0
  have hQ1 : Q < 1 := by nlinarith
  rcases qExpEuler_self_pos_and_qPoch_lower_bound hQ0 hQ1 with ⟨hE_pos, δ, hδ_pos, hδ_le⟩
  set M₁ := ∑' i : ℕ, eulerMajorant Q 1 i
  have hM1_pos : 0 < M₁ := by
    have h0 := (summable_eulerMajorant hQ0 hQ1 1 zero_le_one).tsum_eq_zero_add
    have ht0 : eulerMajorant Q 1 0 = 1 := by simp [eulerMajorant]
    have htail : 0 ≤ ∑' i : ℕ, eulerMajorant Q 1 (i + 1) :=
      tsum_nonneg fun i => eulerMajorant_nonneg hQ0 hQ1 zero_le_one (i + 1)
    change 0 < ∑' i : ℕ, eulerMajorant Q 1 i
    linarith
  set S_geom := ∑' idx : ℕ, Q ^ idx
  have hS_pos : 0 < S_geom := by
    have h0 := (summable_geometric_of_lt_one (le_of_lt hQ0) hQ1).tsum_eq_zero_add
    have htail : 0 ≤ ∑' i : ℕ, Q ^ (i + 1) := tsum_nonneg fun i => by positivity
    change 0 < ∑' idx : ℕ, Q ^ idx
    simp only [pow_zero] at h0
    linarith
  set C_pos := M₁ * M₁ / qExpEuler Q Q
  set C_neg := (M₁ / δ * S_geom) / qExpEuler Q Q
  set C_p := max C_pos C_neg + 1
  have hCp_pos : 0 < C_p := by positivity
  refine ⟨C_p, hCp_pos, fun τ hτ0 hτ1 => ?_⟩
  have ha_le_Q : p ^ 2 * τ ^ 2 ≤ Q := by
    have hτ2 : τ ^ 2 ≤ 1 := pow_le_one₀ (le_of_lt hτ0) hτ1
    nlinarith
  have hpart1 : ∀ k : ℕ, |p ^ (k : ℤ) * qBesselLattice p τ (k : ℤ)| ≤ C_p * (p * τ) ^ k := by
    intro k
    have hz_le1 : |(p ^ 2) ^ ((k : ℤ) + 1)| ≤ 1 := by
      rw [show (k : ℤ) + 1 = ((k + 1 : ℕ) : ℤ) by omega, zpow_natCast, abs_of_pos (by positivity)]
      exact pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
    have hphi_le : |hahnExtonPhi Q (p ^ 2 * τ ^ 2) ((p ^ 2) ^ ((k : ℤ) + 1))| ≤ M₁ * M₁ := by
      have hterm : ∀ j : ℕ,
          ‖(-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * qExpEuler Q (p ^ 2 * τ ^ 2 * Q ^ j) *
            ((p ^ 2) ^ ((k : ℤ) + 1)) ^ j / qPoch Q Q j‖ ≤ M₁ * eulerMajorant Q 1 j := by
        intro j
        have hbj : |p ^ 2 * τ ^ 2 * Q ^ j| ≤ 1 := by
          rw [abs_of_pos (by positivity)]
          have hk : Q ^ j ≤ 1 := pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
          calc p ^ 2 * τ ^ 2 * Q ^ j
              ≤ Q * 1 := mul_le_mul ha_le_Q hk (by positivity) (le_of_lt hQ0)
            _ ≤ 1 := by linarith
        have hEj := norm_qExpEuler_le_majorant hQ0 hQ1 zero_le_one hbj
        have hrew : (-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * qExpEuler Q (p ^ 2 * τ ^ 2 * Q ^ j) *
            ((p ^ 2) ^ ((k : ℤ) + 1)) ^ j / qPoch Q Q j =
            qExpEuler Q (p ^ 2 * τ ^ 2 * Q ^ j) *
              qExpEulerTerm Q ((p ^ 2) ^ ((k : ℤ) + 1)) j := by
          unfold qExpEulerTerm; ring
        rw [hrew, norm_mul]
        exact mul_le_mul hEj (norm_qExpEulerTerm_le hQ0 hQ1 zero_le_one hz_le1 j)
          (norm_nonneg _) (le_of_lt hM1_pos)
      have hmaj_mul := (summable_eulerMajorant hQ0 hQ1 1 zero_le_one).mul_left M₁
      have hsn := Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hterm hmaj_mul
      unfold hahnExtonPhi
      rw [← Real.norm_eq_abs]
      calc ‖∑' j : ℕ, _‖ ≤ ∑' j : ℕ, ‖_‖ := norm_tsum_le_tsum_norm hsn
        _ ≤ ∑' j : ℕ, M₁ * eulerMajorant Q 1 j := hsn.tsum_le_tsum hterm hmaj_mul
        _ = M₁ * M₁ := tsum_mul_left
    unfold qBesselLattice
    rw [zpow_natCast, zpow_natCast, mul_div_assoc, ← mul_assoc, ← mul_pow, abs_mul, abs_div,
      abs_of_pos (pow_pos (mul_pos hp0 hτ0) k), abs_of_pos hE_pos]
    have hdiv_le : |hahnExtonPhi Q (p ^ 2 * τ ^ 2) ((p ^ 2) ^ ((k : ℤ) + 1))| / qExpEuler Q Q ≤ C_p := by
      have : |hahnExtonPhi Q (p ^ 2 * τ ^ 2) ((p ^ 2) ^ ((k : ℤ) + 1))| / qExpEuler Q Q ≤ C_pos :=
        div_le_div_of_nonneg_right hphi_le (le_of_lt hE_pos)
      have hmax : C_pos ≤ max C_pos C_neg := le_max_left _ _
      linarith
    nlinarith [pow_nonneg (le_of_lt (mul_pos hp0 hτ0)) k]
  have hpart2 : ∀ r : ℕ,
      |p ^ (-((r + 1 : ℕ) : ℤ)) * qBesselLattice p τ (-((r + 1 : ℕ) : ℤ))| ≤
        C_p * p ^ ((r + 1) ^ 2) * τ ^ (r + 1) := by
    intro r
    set a := p ^ 2 * τ ^ 2
    have hkr : (-((r + 1 : ℕ) : ℤ)) + 1 = -(r : ℤ) := by omega
    have hsym := hahnExtonPhi_symm hQ0 hQ1 a (Q ^ (-(r : ℤ)))
    set g : ℕ → ℝ := fun j =>
      (-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * qExpEuler Q (Q ^ (-(r : ℤ)) * Q ^ j) *
        a ^ j / qPoch Q Q j
    have hg_sum : Summable g := summable_hahnExtonPhiTerm hQ0 hQ1 (Q ^ (-(r : ℤ))) a
    have hg_zero : ∀ j < r + 1, g j = 0 := by
      intro j hj
      unfold g
      have hpow_eq : Q ^ (-(r : ℤ)) * Q ^ j = Q ^ (-((r - j : ℕ) : ℤ)) := by
        rw [← zpow_natCast, ← zpow_add₀ (ne_of_gt hQ0)]
        congr 1; omega
      rw [hpow_eq, qExpEuler_neg_pow_zero hQ0 hQ1 (r - j)]
      ring
    have hsplit_sum : ∑' j : ℕ, g j = ∑' idx : ℕ, g (idx + (r + 1)) := by
      have hadd := hg_sum.sum_add_tsum_nat_add (r + 1)
      have hfin0 : ∑ j ∈ range (r + 1), g j = 0 :=
        Finset.sum_eq_zero (fun j hj => hg_zero j (mem_range.mp hj))
      rw [hfin0, zero_add] at hadd
      exact hadd.symm
    have hphi_neg_eq : hahnExtonPhi Q a (Q ^ (-(r : ℤ))) = ∑' idx : ℕ, g (idx + (r + 1)) := by
      rw [hsym]
      exact hsplit_sum
    have hterm_neg : ∀ idx : ℕ,
        ‖g (idx + (r + 1))‖ ≤
          (M₁ / δ * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1))) * Q ^ idx := by
      intro idx
      unfold g
      set j := idx + (r + 1)
      have hpow_pos : Q ^ (-(r : ℤ)) * Q ^ j = Q ^ (idx + 1) := by
        rw [← zpow_natCast Q j, ← zpow_natCast Q (idx + 1), ← zpow_add₀ (ne_of_gt hQ0)]
        congr 1; omega
      have hQidx_le1 : |Q ^ (idx + 1)| ≤ 1 := by
        rw [abs_of_pos (pow_pos hQ0 _)]
        exact pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
      have hE_le := norm_qExpEuler_le_majorant hQ0 hQ1 zero_le_one hQidx_le1
      rw [Real.norm_eq_abs] at hE_le ⊢
      rw [hpow_pos]
      rw [abs_div, abs_mul, abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
        abs_of_pos (pow_pos hQ0 _), abs_of_pos (pow_pos (by positivity : 0 < a) j),
        abs_of_pos (qPoch_self_bounds hQ0 hQ1 j).2.1]
      have htri_ge : (r + 1) * r / 2 ≤ j * (j - 1) / 2 :=
        Nat.div_le_div_right (Nat.mul_le_mul (by omega) (by omega))
      have hQtri_le : Q ^ (j * (j - 1) / 2) ≤ Q ^ ((r + 1) * r / 2) :=
        pow_le_pow_of_le_one (le_of_lt hQ0) (le_of_lt hQ1) htri_ge
      have ha_split : a ^ j = a ^ (r + 1) * a ^ idx := by
        rw [← pow_add, add_comm]
      have ha_idx_le : a ^ idx ≤ Q ^ idx :=
        pow_le_pow_left₀ (by positivity) ha_le_Q idx
      have hnum_le : Q ^ (j * (j - 1) / 2) * |qExpEuler Q (Q ^ (idx + 1))| * a ^ j ≤
          (M₁ * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1))) * Q ^ idx := by
        rw [ha_split]
        have h1 : Q ^ (j * (j - 1) / 2) * |qExpEuler Q (Q ^ (idx + 1))| ≤
            Q ^ ((r + 1) * r / 2) * M₁ :=
          mul_le_mul hQtri_le hE_le (abs_nonneg _) (by positivity)
        have h2 : a ^ (r + 1) * a ^ idx ≤ a ^ (r + 1) * Q ^ idx :=
          mul_le_mul_of_nonneg_left ha_idx_le (by positivity)
        calc Q ^ (j * (j - 1) / 2) * |qExpEuler Q (Q ^ (idx + 1))| * (a ^ (r + 1) * a ^ idx)
            ≤ (Q ^ ((r + 1) * r / 2) * M₁) * (a ^ (r + 1) * Q ^ idx) :=
              mul_le_mul h1 h2 (by positivity) (by positivity)
          _ = (M₁ * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1))) * Q ^ idx := by ring
      calc Q ^ (j * (j - 1) / 2) * |qExpEuler Q (Q ^ (idx + 1))| * a ^ j / qPoch Q Q j
          ≤ (M₁ * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1)) * Q ^ idx) / δ :=
            div_le_div₀ (by positivity) hnum_le hδ_pos (hδ_le j)
        _ = (M₁ / δ * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1))) * Q ^ idx := by ring
    have hgeom_mul := (summable_geometric_of_lt_one (le_of_lt hQ0) hQ1).mul_left
      (M₁ / δ * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1)))
    have hg_shift_norm := Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hterm_neg hgeom_mul
    have hphi_neg_le :
        |hahnExtonPhi Q a (Q ^ (-(r : ℤ)))| ≤
          (M₁ / δ * S_geom) * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1)) := by
      rw [hphi_neg_eq, ← Real.norm_eq_abs]
      calc ‖∑' idx : ℕ, g (idx + (r + 1))‖
          ≤ ∑' idx : ℕ, ‖g (idx + (r + 1))‖ := norm_tsum_le_tsum_norm hg_shift_norm
        _ ≤ ∑' idx : ℕ, (M₁ / δ * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1))) * Q ^ idx :=
            hg_shift_norm.tsum_le_tsum hterm_neg hgeom_mul
        _ = (M₁ / δ * S_geom) * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1)) := by
            rw [tsum_mul_left]; ring
    unfold qBesselLattice
    rw [hkr]
    have hp_exp_id :
        p ^ (-((r + 1 : ℕ) : ℤ)) * τ ^ (-((r + 1 : ℕ) : ℤ)) *
          (Q ^ ((r + 1) * r / 2) * a ^ (r + 1)) =
          p ^ ((r + 1) ^ 2) * τ ^ (r + 1) := by
      have heven : 2 * ((r + 1) * r / 2) = (r + 1) * r :=
        Nat.mul_div_cancel' (two_dvd_succ_mul r)
      have hQ_pow : Q ^ ((r + 1) * r / 2) = p ^ ((r + 1) * r) := by
        unfold Q; rw [← pow_mul, heven]
      have ha_pow : a ^ (r + 1) = p ^ (2 * (r + 1)) * τ ^ (2 * (r + 1)) := by
        unfold a; rw [mul_pow, ← pow_mul, ← pow_mul]
      rw [hQ_pow, ha_pow, zpow_neg, zpow_neg, zpow_natCast, zpow_natCast]
      have hp_ne : p ^ (r + 1) ≠ 0 := pow_ne_zero _ (ne_of_gt hp0)
      have hτ_ne : τ ^ (r + 1) ≠ 0 := pow_ne_zero _ (ne_of_gt hτ0)
      have hsq_exp : (r + 1) * r + 2 * (r + 1) = (r + 1) ^ 2 + (r + 1) := by ring
      have hp_split : p ^ ((r + 1) * r) * p ^ (2 * (r + 1)) =
          p ^ ((r + 1) ^ 2) * p ^ (r + 1) := by rw [← pow_add, hsq_exp, pow_add]
      have hτ_split : τ ^ (2 * (r + 1)) = τ ^ (r + 1) * τ ^ (r + 1) := by
        rw [two_mul, pow_add]
      calc (p ^ (r + 1))⁻¹ * (τ ^ (r + 1))⁻¹ *
              (p ^ ((r + 1) * r) * (p ^ (2 * (r + 1)) * τ ^ (2 * (r + 1))))
          = ((p ^ (r + 1))⁻¹ * (p ^ ((r + 1) * r) * p ^ (2 * (r + 1)))) *
              ((τ ^ (r + 1))⁻¹ * τ ^ (2 * (r + 1))) := by ring
        _ = ((p ^ (r + 1))⁻¹ * (p ^ ((r + 1) ^ 2) * p ^ (r + 1))) *
              ((τ ^ (r + 1))⁻¹ * (τ ^ (r + 1) * τ ^ (r + 1))) := by rw [hp_split, hτ_split]
        _ = p ^ ((r + 1) ^ 2) * τ ^ (r + 1) := by field_simp
    rw [mul_div_assoc, ← mul_assoc, abs_mul, abs_mul, abs_div,
      abs_of_pos (zpow_pos hp0 _), abs_of_pos (zpow_pos hτ0 _), abs_of_pos hE_pos]
    have hdiv_neg :
        |hahnExtonPhi Q a (Q ^ (-(r : ℤ)))| / qExpEuler Q Q ≤
          C_p * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1)) := by
      have h1 : |hahnExtonPhi Q a (Q ^ (-(r : ℤ)))| / qExpEuler Q Q ≤
          C_neg * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1)) := by
        calc |hahnExtonPhi Q a (Q ^ (-(r : ℤ)))| / qExpEuler Q Q
            ≤ ((M₁ / δ * S_geom) * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1))) / qExpEuler Q Q :=
              div_le_div_of_nonneg_right hphi_neg_le (le_of_lt hE_pos)
          _ = C_neg * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1)) := by unfold C_neg; ring
      have hmax : C_neg ≤ C_p := le_trans (le_max_right C_pos C_neg) (by linarith)
      exact h1.trans (mul_le_mul_of_nonneg_right hmax (by positivity))
    calc p ^ (-((r + 1 : ℕ) : ℤ)) * τ ^ (-((r + 1 : ℕ) : ℤ)) *
            (|hahnExtonPhi Q a (Q ^ (-(r : ℤ)))| / qExpEuler Q Q)
        ≤ p ^ (-((r + 1 : ℕ) : ℤ)) * τ ^ (-((r + 1 : ℕ) : ℤ)) *
            (C_p * (Q ^ ((r + 1) * r / 2) * a ^ (r + 1))) :=
          mul_le_mul_of_nonneg_left hdiv_neg (by positivity)
      _ = C_p * (p ^ (-((r + 1 : ℕ) : ℤ)) * τ ^ (-((r + 1 : ℕ) : ℤ)) *
            (Q ^ ((r + 1) * r / 2) * a ^ (r + 1))) := by ring
      _ = C_p * p ^ ((r + 1) ^ 2) * τ ^ (r + 1) := by rw [hp_exp_id]; ring
  refine ⟨hpart1, hpart2, fun k => ?_⟩
  rcases le_or_gt 0 k with hk | hk
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hk
    have hpt : (p * τ) ^ n ≤ p ^ n :=
      pow_le_pow_left₀ (by positivity) (mul_le_of_le_one_right (le_of_lt hp0) hτ1) n
    simpa using (hpart1 n).trans (mul_le_mul_of_nonneg_left hpt (le_of_lt hCp_pos))
  · obtain ⟨r, hr_eq⟩ : ∃ r : ℕ, k = -((r + 1 : ℕ) : ℤ) := ⟨(-k - 1).toNat, by omega⟩
    subst hr_eq
    have hp_sq_le : p ^ ((r + 1) ^ 2) * τ ^ (r + 1) ≤ p ^ (r + 1) := by
      have h1 : p ^ ((r + 1) ^ 2) ≤ p ^ (r + 1) :=
        pow_le_pow_of_le_one (le_of_lt hp0) (le_of_lt hp1) (by nlinarith)
      have h2 : τ ^ (r + 1) ≤ 1 := pow_le_one₀ (le_of_lt hτ0) hτ1
      calc p ^ ((r + 1) ^ 2) * τ ^ (r + 1)
          ≤ p ^ (r + 1) * 1 := mul_le_mul h1 h2 (by positivity) (by positivity)
        _ = p ^ (r + 1) := mul_one _
    have hna : (-((r + 1 : ℕ) : ℤ)).natAbs = r + 1 := by omega
    rw [hna]
    calc |p ^ (-((r + 1 : ℕ) : ℤ)) * qBesselLattice p τ (-((r + 1 : ℕ) : ℤ))|
        ≤ C_p * p ^ ((r + 1) ^ 2) * τ ^ (r + 1) := hpart2 r
      _ = C_p * (p ^ ((r + 1) ^ 2) * τ ^ (r + 1)) := mul_assoc _ _ _
      _ ≤ C_p * p ^ (r + 1) := mul_le_mul_of_nonneg_left hp_sq_le (le_of_lt hCp_pos)

private lemma pow_shift_natAbs_le {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) (k m : ℤ) :
    p ^ (k + m).natAbs ≤ p ^ k.natAbs * (p⁻¹) ^ m.natAbs := by
  have htri : k.natAbs ≤ (k + m).natAbs + m.natAbs := by omega
  have hle := pow_le_pow_of_le_one (le_of_lt hp0) (le_of_lt hp1) htri
  rw [pow_add] at hle
  have hne : p ^ m.natAbs ≠ 0 := pow_ne_zero _ (ne_of_gt hp0)
  have hmul := mul_le_mul_of_nonneg_right hle (by positivity : 0 ≤ (p⁻¹) ^ m.natAbs)
  rwa [mul_assoc, ← mul_pow, mul_inv_cancel₀ (ne_of_gt hp0), one_pow, mul_one] at hmul

/-- **Summability of the `q`-Hankel inner product on `ℤ` for all `0 < p < 1`, `0 < t ≤ 1`.** -/
theorem summable_qBessel_inner {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (ht1 : t ≤ 1) (m n : ℤ) :
    Summable (fun k : ℤ =>
      (p ^ 2) ^ k * qBesselLattice p t (k + m) * qBesselLattice p t (k + n)) := by
  rcases qBesselLattice_uniform_bounds hp0 hp1 with ⟨C_p, hCp, hbounds⟩
  rcases hbounds t ht0 ht1 with ⟨_, _, hall⟩
  have hne_p : p ≠ 0 := ne_of_gt hp0
  set K_mn := p ^ (-m - n) * C_p ^ 2 * (p⁻¹) ^ (m.natAbs + n.natAbs)
  have hdom : Summable (fun k : ℤ => K_mn * (p ^ 2) ^ k.natAbs) :=
    (summable_pow_natAbs (by positivity) (by nlinarith)).mul_left K_mn
  refine Summable.of_norm_bounded hdom (fun k => ?_)
  have hid : (p ^ 2) ^ k * qBesselLattice p t (k + m) * qBesselLattice p t (k + n) =
      p ^ (-m - n) * (p ^ (k + m) * qBesselLattice p t (k + m)) *
        (p ^ (k + n) * qBesselLattice p t (k + n)) := by
    have hp_exp : p ^ (-m - n) * p ^ (k + m) * p ^ (k + n) = (p ^ 2) ^ k := by
      rw [sq, mul_zpow, ← zpow_add₀ hne_p, ← zpow_add₀ hne_p, ← zpow_add₀ hne_p]
      congr 1; ring
    calc (p ^ 2) ^ k * qBesselLattice p t (k + m) * qBesselLattice p t (k + n)
        = (p ^ (-m - n) * p ^ (k + m) * p ^ (k + n)) *
            qBesselLattice p t (k + m) * qBesselLattice p t (k + n) := by rw [hp_exp]
      _ = _ := by ring
  rw [hid, Real.norm_eq_abs, abs_mul, abs_mul, abs_of_pos (zpow_pos hp0 _)]
  have hb1 : |p ^ (k + m) * qBesselLattice p t (k + m)| ≤ C_p * (p ^ k.natAbs * (p⁻¹) ^ m.natAbs) :=
    (hall (k + m)).trans (mul_le_mul_of_nonneg_left (pow_shift_natAbs_le hp0 hp1 k m) (le_of_lt hCp))
  have hb2 : |p ^ (k + n) * qBesselLattice p t (k + n)| ≤ C_p * (p ^ k.natAbs * (p⁻¹) ^ n.natAbs) :=
    (hall (k + n)).trans (mul_le_mul_of_nonneg_left (pow_shift_natAbs_le hp0 hp1 k n) (le_of_lt hCp))
  have hprod := mul_le_mul hb1 hb2 (abs_nonneg _) (by positivity)
  calc p ^ (-m - n) * |p ^ (k + m) * qBesselLattice p t (k + m)| *
          |p ^ (k + n) * qBesselLattice p t (k + n)|
      = p ^ (-m - n) * (|p ^ (k + m) * qBesselLattice p t (k + m)| *
          |p ^ (k + n) * qBesselLattice p t (k + n)|) := by ring
    _ ≤ p ^ (-m - n) *
          ((C_p * (p ^ k.natAbs * (p⁻¹) ^ m.natAbs)) *
            (C_p * (p ^ k.natAbs * (p⁻¹) ^ n.natAbs))) :=
        mul_le_mul_of_nonneg_left hprod (by positivity)
    _ = K_mn * (p ^ 2) ^ k.natAbs := by
        unfold K_mn
        rw [pow_add (p⁻¹), sq p, mul_pow p p k.natAbs]
        ring

/-- **Lower boundary Casoratian vanishes as `M → ∞` (`k = -M - 1 → -∞`).** -/
theorem casoratian_bottom_tendsto_zero {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (ht1 : t ≤ 1) (m n : ℤ) :
    Tendsto (fun M : ℕ =>
      casoratian (fun k => qBesselLattice p t (k + m))
        (fun k => qBesselLattice p t (k + n)) (-(M : ℤ) - 1))
      atTop (𝓝 0) := by
  rcases qBesselLattice_uniform_bounds hp0 hp1 with ⟨C_p, hCp, hbounds⟩
  rcases hbounds t ht0 ht1 with ⟨_, hneg, _⟩
  have htend_shift : ∀ d : ℤ,
      Tendsto (fun M : ℕ => qBesselLattice p t (-(M : ℤ) + d)) atTop (𝓝 0) := by
    intro d
    have hmaj_lim : Tendsto (fun M : ℕ => C_p * (p⁻¹) ^ d.natAbs * p ^ M) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (le_of_lt hp0) hp1).const_mul
        (C_p * (p⁻¹) ^ d.natAbs)
    refine squeeze_zero_norm' ?_ hmaj_lim
    filter_upwards [eventually_ge_atTop (d.natAbs + 1)] with M hM
    set r : ℕ := ((M : ℤ) - d - 1).toNat
    have hr_eq : -(M : ℤ) + d = -((r + 1 : ℕ) : ℤ) := by omega
    rw [hr_eq, Real.norm_eq_abs]
    have hb := hneg r
    have hp_mul := mul_le_mul_of_nonneg_left hb (by positivity : 0 ≤ p ^ (r + 1))
    have hid_l : p ^ (r + 1) * |p ^ (-((r + 1 : ℕ) : ℤ)) * qBesselLattice p t (-((r + 1 : ℕ) : ℤ))| =
        |qBesselLattice p t (-((r + 1 : ℕ) : ℤ))| := by
      rw [abs_mul, abs_of_pos (zpow_pos hp0 _), ← mul_assoc, zpow_neg, zpow_natCast,
        mul_inv_cancel₀ (pow_ne_zero _ (ne_of_gt hp0)), one_mul]
    rw [hid_l] at hp_mul
    have hr_ge : M ≤ (r + 1) + d.natAbs := by omega
    have hpow_le : p ^ (r + 1) * (C_p * p ^ ((r + 1) ^ 2) * t ^ (r + 1)) ≤
        C_p * (p⁻¹) ^ d.natAbs * p ^ M := by
      have ht_le1 : t ^ (r + 1) ≤ 1 := pow_le_one₀ (le_of_lt ht0) ht1
      have hsq_le : p ^ ((r + 1) ^ 2) ≤ 1 := pow_le_one₀ (le_of_lt hp0) (le_of_lt hp1)
      have hp_rM : p ^ (r + 1) ≤ (p⁻¹) ^ d.natAbs * p ^ M := by
        have h1 := pow_le_pow_of_le_one (le_of_lt hp0) (le_of_lt hp1) hr_ge
        rw [pow_add] at h1
        have h2 := mul_le_mul_of_nonneg_left h1 (by positivity : 0 ≤ (p⁻¹) ^ d.natAbs)
        rwa [← mul_assoc, mul_comm ((p⁻¹) ^ d.natAbs) (p ^ (r + 1)), mul_assoc,
          ← mul_pow, inv_mul_cancel₀ (ne_of_gt hp0), one_pow, mul_one] at h2
      have hprod1 : p ^ ((r + 1) ^ 2) * t ^ (r + 1) ≤ 1 :=
        mul_le_one₀ hsq_le (by positivity) ht_le1
      calc p ^ (r + 1) * (C_p * p ^ ((r + 1) ^ 2) * t ^ (r + 1))
          = C_p * p ^ (r + 1) * (p ^ ((r + 1) ^ 2) * t ^ (r + 1)) := by ring
        _ ≤ C_p * p ^ (r + 1) * 1 := mul_le_mul_of_nonneg_left hprod1 (by positivity)
        _ = C_p * p ^ (r + 1) := mul_one _
        _ ≤ C_p * ((p⁻¹) ^ d.natAbs * p ^ M) := mul_le_mul_of_nonneg_left hp_rM (le_of_lt hCp)
        _ = C_p * (p⁻¹) ^ d.natAbs * p ^ M := by ring
    exact hp_mul.trans hpow_le
  have h1 := (htend_shift m).mul (htend_shift (n - 1))
  have h2 := (htend_shift (m - 1)).mul (htend_shift n)
  have hdiff := h1.sub h2
  simp only [mul_zero, sub_self] at hdiff
  refine hdiff.congr (fun M => ?_)
  unfold casoratian
  congr 2 <;> congr 1 <;> ring

/-- **Upper boundary Casoratian vanishes as `M → ∞` (`k = M - 1 → +∞`) for all `0 < t ≤ 1`.** -/
theorem casoratian_top_tendsto_zero {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (ht1 : t ≤ 1) (m n : ℤ) :
    Tendsto (fun M : ℕ =>
      casoratian (fun k => qBesselLattice p t (k + m))
        (fun k => qBesselLattice p t (k + n)) ((M : ℤ) - 1))
      atTop (𝓝 0) := by
  set Q := p ^ 2
  have hQ0 : 0 < Q := sq_pos_of_pos hp0
  have hQ1 : Q < 1 := by nlinarith
  have hE_pos : 0 < qExpEuler Q Q := (qExpEuler_self_pos_and_qPoch_lower_bound hQ0 hQ1).1
  set a := Q * t ^ 2
  have ha_le1 : |a| ≤ 1 := by
    rw [abs_of_pos (by positivity)]
    have ht2 : t ^ 2 ≤ 1 := pow_le_one₀ (le_of_lt ht0) ht1
    nlinarith
  set φ : ℝ → ℝ := fun z => hahnExtonPhi Q a z / qExpEuler Q Q
  have hφ_lim : ∀ d : ℤ, Tendsto (fun M : ℕ => φ (Q ^ ((M : ℤ) + d))) atTop (𝓝 (φ 0)) := by
    intro d
    set K_lip := ((1 - Q)⁻¹ * (∑' i : ℕ, eulerMajorant Q 1 i) ^ 2) / qExpEuler Q Q
    rw [tendsto_iff_norm_sub_tendsto_zero]
    have hQ_lim : Tendsto (fun M : ℕ => (Q⁻¹) ^ d.natAbs * Q ^ M * K_lip) atTop (𝓝 0) := by
      have h := ((tendsto_pow_atTop_nhds_zero_of_lt_one (le_of_lt hQ0) hQ1).const_mul
        ((Q⁻¹) ^ d.natAbs)).mul_const K_lip
      simpa only [mul_zero, zero_mul] using h
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hQ_lim
    filter_upwards [eventually_ge_atTop (d.natAbs + 1)] with M hM
    set u : ℕ := ((M : ℤ) + d).toNat
    have hu_eq : (M : ℤ) + d = (u : ℤ) := by omega
    rw [hu_eq, zpow_natCast, Real.norm_eq_abs]
    have hQu_le1 : |Q ^ u| ≤ 1 := by
      rw [abs_of_pos (pow_pos hQ0 u)]
      exact pow_le_one₀ (le_of_lt hQ0) (le_of_lt hQ1)
    have hlip := abs_hahnExtonPhi_sub_zero_right_le hQ0 hQ1 ha_le1 hQu_le1
    have hφ0 : φ 0 = qExpEuler Q a / qExpEuler Q Q := by
      unfold φ
      rw [hahnExtonPhi_symm hQ0 hQ1 a 0, hahnExtonPhi_zero_left hQ0 hQ1 a]
    rw [hφ0]
    unfold φ
    rw [← sub_div, abs_div, abs_of_pos hE_pos]
    have hdiv := div_le_div_of_nonneg_right hlip (le_of_lt hE_pos)
    rw [abs_of_pos (pow_pos hQ0 u)] at hdiv
    have hu_ge : M ≤ u + d.natAbs := by omega
    have hQu_le_M : Q ^ u ≤ (Q⁻¹) ^ d.natAbs * Q ^ M := by
      have h1 := pow_le_pow_of_le_one (le_of_lt hQ0) (le_of_lt hQ1) hu_ge
      rw [pow_add] at h1
      have h2 := mul_le_mul_of_nonneg_left h1 (by positivity : 0 ≤ (Q⁻¹) ^ d.natAbs)
      rwa [← mul_assoc, mul_comm ((Q⁻¹) ^ d.natAbs) (Q ^ u), mul_assoc,
        ← mul_pow, inv_mul_cancel₀ (ne_of_gt hQ0), one_pow, mul_one] at h2
    have h1Q : 0 < 1 - Q := sub_pos.mpr hQ1
    calc |hahnExtonPhi Q a (Q ^ u) - qExpEuler Q a| / qExpEuler Q Q
        ≤ Q ^ u * ((1 - Q)⁻¹ * (∑' i : ℕ, eulerMajorant Q 1 i) ^ 2) / qExpEuler Q Q := hdiv
      _ = Q ^ u * K_lip := by unfold K_lip; ring
      _ ≤ (Q⁻¹) ^ d.natAbs * Q ^ M * K_lip :=
          mul_le_mul_of_nonneg_right hQu_le_M (by unfold K_lip; positivity)
  have hbracket :
      Tendsto (fun M : ℕ =>
        φ (Q ^ ((M : ℤ) + (m + 1))) * φ (Q ^ ((M : ℤ) + n)) -
          φ (Q ^ ((M : ℤ) + m)) * φ (Q ^ ((M : ℤ) + (n + 1))))
        atTop (𝓝 0) := by
    have h := ((hφ_lim (m + 1)).mul (hφ_lim n)).sub ((hφ_lim m).mul (hφ_lim (n + 1)))
    simpa using h
  have hbr_lim : Tendsto (fun M : ℕ =>
      t ^ (m + n + 1) *
        ‖φ (Q ^ ((M : ℤ) + (m + 1))) * φ (Q ^ ((M : ℤ) + n)) -
          φ (Q ^ ((M : ℤ) + m)) * φ (Q ^ ((M : ℤ) + (n + 1)))‖) atTop (𝓝 0) := by
    simpa only [norm_zero, mul_zero] using hbracket.norm.const_mul (t ^ (m + n + 1))
  refine squeeze_zero_norm' ?_ hbr_lim
  filter_upwards [eventually_ge_atTop 1] with M hM
  set B_M : ℝ :=
    φ (Q ^ ((M : ℤ) + (m + 1))) * φ (Q ^ ((M : ℤ) + n)) -
      φ (Q ^ ((M : ℤ) + m)) * φ (Q ^ ((M : ℤ) + (n + 1)))
  have hcas_eq :
      casoratian (fun k => qBesselLattice p t (k + m))
        (fun k => qBesselLattice p t (k + n)) ((M : ℤ) - 1) =
        t ^ (2 * (M - 1)) * t ^ (m + n + 1) * B_M := by
    unfold casoratian qBesselLattice B_M
    dsimp only
    have hne_t : t ≠ 0 := ne_of_gt ht0
    have he1 : ((M : ℤ) - 1 + 1 + m) + (((M : ℤ) - 1 + n)) = ((2 * (M - 1) : ℕ) : ℤ) + (m + n + 1) := by
      rw [Nat.cast_mul, Nat.cast_ofNat, Nat.cast_sub hM]
      ring
    have he2 : ((M : ℤ) - 1 + m) + (((M : ℤ) - 1 + 1 + n)) = ((2 * (M - 1) : ℕ) : ℤ) + (m + n + 1) := by
      rw [Nat.cast_mul, Nat.cast_ofNat, Nat.cast_sub hM]
      ring
    have ht1_eq : t ^ ((M : ℤ) - 1 + 1 + m) * t ^ ((M : ℤ) - 1 + n) =
        t ^ (2 * (M - 1)) * t ^ (m + n + 1) := by
      rw [← zpow_add₀ hne_t, he1, zpow_add₀ hne_t, zpow_natCast]
    have ht2_eq : t ^ ((M : ℤ) - 1 + m) * t ^ ((M : ℤ) - 1 + 1 + n) =
        t ^ (2 * (M - 1)) * t ^ (m + n + 1) := by
      rw [← zpow_add₀ hne_t, he2, zpow_add₀ hne_t, zpow_natCast]
    have hz1 : (M : ℤ) - 1 + 1 + m + 1 = (M : ℤ) + (m + 1) := by ring
    have hz2 : (M : ℤ) - 1 + n + 1 = (M : ℤ) + n := by ring
    have hz3 : (M : ℤ) - 1 + m + 1 = (M : ℤ) + m := by ring
    have hz4 : (M : ℤ) - 1 + 1 + n + 1 = (M : ℤ) + (n + 1) := by ring
    simp only [mul_div_assoc]
    rw [hz1, hz2, hz3, hz4]
    change (t ^ ((M : ℤ) - 1 + 1 + m) * φ (Q ^ ((M : ℤ) + (m + 1)))) *
          (t ^ ((M : ℤ) - 1 + n) * φ (Q ^ ((M : ℤ) + n))) -
        (t ^ ((M : ℤ) - 1 + m) * φ (Q ^ ((M : ℤ) + m))) *
          (t ^ ((M : ℤ) - 1 + 1 + n) * φ (Q ^ ((M : ℤ) + (n + 1)))) = _
    calc (t ^ ((M : ℤ) - 1 + 1 + m) * φ (Q ^ ((M : ℤ) + (m + 1)))) *
            (t ^ ((M : ℤ) - 1 + n) * φ (Q ^ ((M : ℤ) + n))) -
          (t ^ ((M : ℤ) - 1 + m) * φ (Q ^ ((M : ℤ) + m))) *
            (t ^ ((M : ℤ) - 1 + 1 + n) * φ (Q ^ ((M : ℤ) + (n + 1))))
        = (t ^ ((M : ℤ) - 1 + 1 + m) * t ^ ((M : ℤ) - 1 + n)) *
            (φ (Q ^ ((M : ℤ) + (m + 1))) * φ (Q ^ ((M : ℤ) + n))) -
          (t ^ ((M : ℤ) - 1 + m) * t ^ ((M : ℤ) - 1 + 1 + n)) *
            (φ (Q ^ ((M : ℤ) + m)) * φ (Q ^ ((M : ℤ) + (n + 1)))) := by ring
      _ = _ := by rw [ht1_eq, ht2_eq]; ring
  rw [hcas_eq, norm_mul, norm_mul, Real.norm_of_nonneg (pow_nonneg (le_of_lt ht0) _),
    Real.norm_of_nonneg (zpow_nonneg (le_of_lt ht0) _)]
  have ht_pow_le1 : t ^ (2 * (M - 1)) ≤ 1 := pow_le_one₀ (le_of_lt ht0) ht1
  calc t ^ (2 * (M - 1)) * t ^ (m + n + 1) * ‖B_M‖
      ≤ 1 * t ^ (m + n + 1) * ‖B_M‖ := by
        apply mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_right ht_pow_le1 (zpow_nonneg (le_of_lt ht0) _))
          (norm_nonneg _)
    _ = t ^ (m + n + 1) * ‖B_M‖ := by ring

/-- **Full-`ℤ` Koelink–Swarttouw `q`-Hankel Orthogonality (`qou-t3nx`, `0 sorry`):**
for all `0 < p < 1`, `0 < t ≤ 1`, and distinct lattice shifts `m ≠ n`,
`∑'_{k : ℤ} (p²)^k J_ν(p^{k+m}; p²) J_ν(p^{k+n}; p²) = 0`. -/
theorem qhankel_orthogonality_int {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (ht1 : t ≤ 1) {m n : ℤ} (hmn : m ≠ n) :
    ∑' k : ℤ, (p ^ 2) ^ k * qBesselLattice p t (k + m) * qBesselLattice p t (k + n) = 0 := by
  set Q := p ^ 2
  have hQ0 : 0 < Q := sq_pos_of_pos hp0
  have hQ1 : Q < 1 := by nlinarith
  set Qu : ℝˣ := Units.mk0 Q (ne_of_gt hQ0)
  have hwin : ∀ M : ℕ,
      (Q ^ n - Q ^ m) *
          ∑ i ∈ range (2 * M),
            Q ^ (-(M : ℤ) + i) *
              qBesselLattice p t (-(M : ℤ) + i + m) *
              qBesselLattice p t (-(M : ℤ) + i + n) =
        t * (casoratian (fun k => qBesselLattice p t (k + m))
              (fun k => qBesselLattice p t (k + n)) ((M : ℤ) - 1) -
            casoratian (fun k => qBesselLattice p t (k + m))
              (fun k => qBesselLattice p t (k + n)) (-(M : ℤ) - 1)) := by
    intro M
    have hw := QOU.Nuclear.QHankel.qhankel_window Qu t (qBesselLattice p t)
      (fun k => by
        simpa only [Qu, Units.val_zpow_eq_zpow_val, Units.val_mk0] using
          qBesselLattice_jacobi_eq hp0 hp1 ht0 k)
      m n (-(M : ℤ)) (2 * M)
    have htop : -(M : ℤ) + ((2 * M : ℕ) : ℤ) - 1 = (M : ℤ) - 1 := by omega
    rw [htop] at hw
    simpa only [Qu, Units.val_zpow_eq_zpow_val, Units.val_mk0] using hw
  have hlhs :
      Tendsto (fun M : ℕ =>
        (Q ^ n - Q ^ m) *
          ∑ i ∈ range (2 * M),
            Q ^ (-(M : ℤ) + i) *
              qBesselLattice p t (-(M : ℤ) + i + m) *
              qBesselLattice p t (-(M : ℤ) + i + n))
        atTop
        (𝓝 ((Q ^ n - Q ^ m) *
          ∑' k : ℤ, Q ^ k * qBesselLattice p t (k + m) * qBesselLattice p t (k + n))) :=
    (tendsto_symmetric_window_tsum (summable_qBessel_inner hp0 hp1 ht0 ht1 m n)).const_mul _
  have hrhs :
      Tendsto (fun M : ℕ =>
        t * (casoratian (fun k => qBesselLattice p t (k + m))
              (fun k => qBesselLattice p t (k + n)) ((M : ℤ) - 1) -
            casoratian (fun k => qBesselLattice p t (k + m))
              (fun k => qBesselLattice p t (k + n)) (-(M : ℤ) - 1)))
        atTop (𝓝 0) := by
    have h := ((casoratian_top_tendsto_zero hp0 hp1 ht0 ht1 m n).sub
      (casoratian_bottom_tendsto_zero hp0 hp1 ht0 ht1 m n)).const_mul t
    simpa using h
  have heq := tendsto_nhds_unique hlhs (hrhs.congr (fun M => (hwin M).symm))
  have hQn_ne : Q ^ n ≠ Q ^ m := by
    intro hpow_eq
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · exact absurd hpow_eq (ne_of_lt (zpow_lt_zpow_right_of_lt_one₀ hQ0 hQ1 hlt))
    · exact absurd hpow_eq (ne_of_gt (zpow_lt_zpow_right_of_lt_one₀ hQ0 hQ1 hgt))
  exact (mul_eq_zero.mp heq).resolve_left (sub_ne_zero.mpr hQn_ne)

/-- **Darboux shift invariance of the `q`-Hankel squared norm (`t ↦ p t`):**
`∑'_{k : ℤ} (p²)^k F_t(k)² = ∑'_{k : ℤ} (p²)^k F_{p t}(k)²`. -/
theorem qhankel_normSq_darboux_step {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (ht1 : t ≤ 1) :
    ∑' k : ℤ, (p ^ 2) ^ k * (qBesselLattice p t k) ^ 2 =
      ∑' k : ℤ, (p ^ 2) ^ k * (qBesselLattice p (p * t) k) ^ 2 := by
  rcases qBesselLattice_uniform_bounds hp0 hp1 with ⟨C_p, hCp, hbounds⟩
  have hpt0 : 0 < p * t := mul_pos hp0 ht0
  have hpt1 : p * t ≤ 1 := (mul_le_of_le_one_right (le_of_lt hp0) ht1).trans (le_of_lt hp1)
  rcases hbounds t ht0 ht1 with ⟨_, _, hall_t⟩
  rcases hbounds (p * t) hpt0 hpt1 with ⟨hpos_pt, hneg_pt, _⟩
  have hFpt_abs : ∀ k : ℤ, |qBesselLattice p (p * t) k| ≤ C_p * p ^ k.natAbs := by
    intro k
    rcases le_or_gt 0 k with hk | hk
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hk
      have hb := hpos_pt n
      rw [zpow_natCast, abs_mul, abs_of_pos (pow_pos hp0 n)] at hb
      have hmul : p ^ n * |qBesselLattice p (p * t) n| ≤ p ^ n * (C_p * p ^ n) := by
        calc p ^ n * |qBesselLattice p (p * t) n|
            ≤ C_p * (p * (p * t)) ^ n := hb
          _ = C_p * (p ^ n * (p * t) ^ n) := by rw [mul_pow]
          _ ≤ C_p * (p ^ n * p ^ n) := by
              apply mul_le_mul_of_nonneg_left _ (le_of_lt hCp)
              apply mul_le_mul_of_nonneg_left _ (by positivity)
              exact pow_le_pow_left₀ (by positivity) (mul_le_of_le_one_right (le_of_lt hp0) ht1) n
          _ = p ^ n * (C_p * p ^ n) := by ring
      simpa using le_of_mul_le_mul_left hmul (pow_pos hp0 n)
    · obtain ⟨r, hr_eq⟩ : ∃ r : ℕ, k = -((r + 1 : ℕ) : ℤ) := ⟨(-k - 1).toNat, by omega⟩
      subst hr_eq
      have hb := hneg_pt r
      have hp_mul := mul_le_mul_of_nonneg_left hb (by positivity : 0 ≤ p ^ (r + 1))
      have hid_l : p ^ (r + 1) *
          |p ^ (-((r + 1 : ℕ) : ℤ)) * qBesselLattice p (p * t) (-((r + 1 : ℕ) : ℤ))| =
          |qBesselLattice p (p * t) (-((r + 1 : ℕ) : ℤ))| := by
        rw [abs_mul, abs_of_pos (zpow_pos hp0 _), ← mul_assoc, zpow_neg, zpow_natCast,
          mul_inv_cancel₀ (pow_ne_zero _ (ne_of_gt hp0)), one_mul]
      rw [hid_l] at hp_mul
      have hrhs_le : p ^ (r + 1) * (C_p * p ^ ((r + 1) ^ 2) * (p * t) ^ (r + 1)) ≤
          C_p * p ^ (r + 1) := by
        have h1 : p ^ ((r + 1) ^ 2) ≤ 1 := pow_le_one₀ (le_of_lt hp0) (le_of_lt hp1)
        have h2 : (p * t) ^ (r + 1) ≤ 1 := pow_le_one₀ (le_of_lt hpt0) hpt1
        have hprod1 : p ^ ((r + 1) ^ 2) * (p * t) ^ (r + 1) ≤ 1 :=
          mul_le_one₀ h1 (by positivity) h2
        calc p ^ (r + 1) * (C_p * p ^ ((r + 1) ^ 2) * (p * t) ^ (r + 1))
            = C_p * p ^ (r + 1) * (p ^ ((r + 1) ^ 2) * (p * t) ^ (r + 1)) := by ring
          _ ≤ C_p * p ^ (r + 1) * 1 := mul_le_mul_of_nonneg_left hprod1 (by positivity)
          _ = C_p * p ^ (r + 1) := mul_one _
      have hna : (-((r + 1 : ℕ) : ℤ)).natAbs = r + 1 := by omega
      rw [hna]
      exact hp_mul.trans hrhs_le
  set u : ℤ → ℝ := fun k => p ^ k * qBesselLattice p t k * qBesselLattice p (p * t) k
  set v : ℤ → ℝ := fun k => p ^ (k + 1) * qBesselLattice p t k * qBesselLattice p (p * t) (k + 1)
  have hu_sum : Summable u := by
    refine Summable.of_norm_bounded
      ((summable_pow_natAbs (by positivity : 0 ≤ p ^ 2) (by nlinarith)).mul_left (C_p ^ 2))
      (fun k => ?_)
    unfold u
    rw [Real.norm_eq_abs, abs_mul]
    calc |p ^ k * qBesselLattice p t k| * |qBesselLattice p (p * t) k|
        ≤ (C_p * p ^ k.natAbs) * (C_p * p ^ k.natAbs) :=
          mul_le_mul (hall_t k) (hFpt_abs k) (abs_nonneg _) (by positivity)
      _ = C_p ^ 2 * (p ^ 2) ^ k.natAbs := by rw [sq p, mul_pow p p k.natAbs]; ring
  have hv_sum : Summable v := by
    refine Summable.of_norm_bounded
      ((summable_pow_natAbs (by positivity : 0 ≤ p ^ 2) (by nlinarith)).mul_left (C_p ^ 2))
      (fun k => ?_)
    unfold v
    have hsplit : p ^ (k + 1) * qBesselLattice p t k * qBesselLattice p (p * t) (k + 1) =
        p * (p ^ k * qBesselLattice p t k) * qBesselLattice p (p * t) (k + 1) := by
      rw [zpow_add_one₀ (ne_of_gt hp0)]; ring
    rw [hsplit, Real.norm_eq_abs, abs_mul, abs_mul, abs_of_pos hp0]
    have hb2 : p * |qBesselLattice p (p * t) (k + 1)| ≤ C_p * p ^ k.natAbs := by
      have h1 := mul_le_mul_of_nonneg_left (hFpt_abs (k + 1)) (le_of_lt hp0)
      have htri : k.natAbs ≤ (k + 1).natAbs + 1 := by omega
      have hpow_le : p * p ^ (k + 1).natAbs ≤ p ^ k.natAbs := by
        rw [mul_comm, ← pow_succ]
        exact pow_le_pow_of_le_one (le_of_lt hp0) (le_of_lt hp1) htri
      calc p * |qBesselLattice p (p * t) (k + 1)|
          ≤ p * (C_p * p ^ (k + 1).natAbs) := h1
        _ = C_p * (p * p ^ (k + 1).natAbs) := by ring
        _ ≤ C_p * p ^ k.natAbs := mul_le_mul_of_nonneg_left hpow_le (le_of_lt hCp)
    calc p * |p ^ k * qBesselLattice p t k| * |qBesselLattice p (p * t) (k + 1)|
        = |p ^ k * qBesselLattice p t k| * (p * |qBesselLattice p (p * t) (k + 1)|) := by ring
      _ ≤ (C_p * p ^ k.natAbs) * (C_p * p ^ k.natAbs) :=
          mul_le_mul (hall_t k) hb2 (by positivity) (by positivity)
      _ = C_p ^ 2 * (p ^ 2) ^ k.natAbs := by rw [sq p, mul_pow p p k.natAbs]; ring
  have hterm_raise : ∀ k : ℤ,
      (p ^ 2) ^ k * (qBesselLattice p t k) ^ 2 = u k - t * v k := by
    intro k
    have hd2 := qBesselLattice_darboux_raise hp0 hp1 ht0 k
    have hne_p : p ≠ 0 := ne_of_gt hp0
    have hp1_id : (p ^ 2) ^ k * p ^ (-k) = p ^ k := by
      rw [sq, mul_zpow, mul_assoc, ← zpow_add₀ hne_p, add_neg_cancel, zpow_zero, mul_one]
    have hp2_id : (p ^ 2) ^ k * p ^ (1 - k) = p ^ (k + 1) := by
      rw [sq, mul_zpow, ← zpow_add₀ hne_p, ← zpow_add₀ hne_p]
      congr 1; ring
    unfold u v
    calc (p ^ 2) ^ k * (qBesselLattice p t k) ^ 2
        = ((p ^ 2) ^ k * qBesselLattice p t k) * qBesselLattice p t k := by ring
      _ = ((p ^ 2) ^ k * qBesselLattice p t k) *
            (p ^ (-k) * qBesselLattice p (p * t) k -
              p ^ (1 - k) * t * qBesselLattice p (p * t) (k + 1)) := by
            congr 1
      _ = ((p ^ 2) ^ k * p ^ (-k)) * qBesselLattice p t k * qBesselLattice p (p * t) k -
            t * (((p ^ 2) ^ k * p ^ (1 - k)) * qBesselLattice p t k *
              qBesselLattice p (p * t) (k + 1)) := by ring
      _ = _ := by rw [hp1_id, hp2_id]
  have hv_reindex : ∑' k : ℤ, v k = ∑' j : ℤ, p ^ j * qBesselLattice p t (j - 1) *
      qBesselLattice p (p * t) j := by
    rw [← (Equiv.subRight (1 : ℤ)).tsum_eq v]
    congr 1; ext j
    unfold v
    simp [sub_add_cancel]
  have hv_shifted_sum : Summable (fun j : ℤ =>
      p ^ j * qBesselLattice p t (j - 1) * qBesselLattice p (p * t) j) := by
    have h := (Equiv.summable_iff (Equiv.subRight (1 : ℤ))).mpr hv_sum
    refine h.congr (fun j => ?_)
    unfold v; simp [sub_add_cancel]
  simp_rw [hterm_raise]
  rw [hu_sum.tsum_sub (hv_sum.mul_left t), tsum_mul_left, hv_reindex,
    ← tsum_mul_left, ← hu_sum.tsum_sub (hv_shifted_sum.mul_left t)]
  congr 1; ext j
  unfold u
  have hd1 := qBesselLattice_darboux_lower hp0 hp1 ht0 j
  have hp_sq : p ^ j * p ^ j = (p ^ 2) ^ j := by rw [sq, mul_zpow]
  calc p ^ j * qBesselLattice p t j * qBesselLattice p (p * t) j -
          t * (p ^ j * qBesselLattice p t (j - 1) * qBesselLattice p (p * t) j)
      = p ^ j * (qBesselLattice p t j - t * qBesselLattice p t (j - 1)) *
          qBesselLattice p (p * t) j := by ring
    _ = p ^ j * (p ^ j * qBesselLattice p (p * t) j) * qBesselLattice p (p * t) j := by rw [hd1]
    _ = (p ^ j * p ^ j) * (qBesselLattice p (p * t) j) ^ 2 := by ring
    _ = (p ^ 2) ^ j * (qBesselLattice p (p * t) j) ^ 2 := by rw [hp_sq]

/-- **Unconditional Unit Normalization of the Hahn–Exton `q`-Bessel Lattice State (`qou-t3nx`):**
for all `0 < p < 1` and `0 < t ≤ 1`, `∑'_{k : ℤ} (p²)^k J_ν(p^k; p²)² = 1`. -/
theorem qhankel_unit_normalization {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (ht1 : t ≤ 1) :
    ∑' k : ℤ, (p ^ 2) ^ k * (qBesselLattice p t k) ^ 2 = 1 := by
  have hconst : ∀ m : ℕ,
      ∑' k : ℤ, (p ^ 2) ^ k * (qBesselLattice p (p ^ m * t) k) ^ 2 =
        ∑' k : ℤ, (p ^ 2) ^ k * (qBesselLattice p t k) ^ 2 := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
        have hpm0 : 0 < p ^ m * t := mul_pos (pow_pos hp0 m) ht0
        have hpm1 : p ^ m * t ≤ 1 :=
          mul_le_one₀ (pow_le_one₀ (le_of_lt hp0) (le_of_lt hp1)) (le_of_lt ht0) ht1
        have hstep := qhankel_normSq_darboux_step hp0 hp1 hpm0 hpm1
        rw [show p * (p ^ m * t) = p ^ (m + 1) * t by rw [pow_succ']; ring] at hstep
        rw [← hstep, ih]
  rcases qBesselLattice_uniform_bounds hp0 hp1 with ⟨C_p, hCp, hbounds⟩
  set Q := p ^ 2
  have hQ0 : 0 < Q := sq_pos_of_pos hp0
  have hQ1 : Q < 1 := by nlinarith
  have hE_pos : 0 < qExpEuler Q Q := (qExpEuler_self_pos_and_qPoch_lower_bound hQ0 hQ1).1
  have hdom : Summable (fun k : ℤ => C_p ^ 2 * Q ^ k.natAbs) :=
    (summable_pow_natAbs (le_of_lt hQ0) hQ1).mul_left (C_p ^ 2)
  have htannery :
      Tendsto (fun m : ℕ => ∑' k : ℤ, Q ^ k * (qBesselLattice p (p ^ m * t) k) ^ 2)
        atTop (𝓝 (∑' k : ℤ, if k = 0 then (1 : ℝ) else 0)) := by
    refine tendsto_tsum_of_dominated_convergence hdom ?_ ?_
    · intro k
      rcases lt_trichotomy k 0 with hk_neg | rfl | hk_pos
      · obtain ⟨r, hr_eq⟩ : ∃ r : ℕ, k = -((r + 1 : ℕ) : ℤ) := ⟨(-k - 1).toNat, by omega⟩
        subst hr_eq
        have hk_ne0 : (-((r + 1 : ℕ) : ℤ)) ≠ 0 := by omega
        simp only [hk_ne0, ↓reduceIte]
        refine squeeze_zero_norm' ?_
          (by simpa using
            (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity : 0 ≤ Q ^ (r + 1))
              (pow_lt_one₀ (le_of_lt hQ0) hQ1 (by omega))).const_mul (C_p ^ 2))
        filter_upwards with m
        have hpm0 : 0 < p ^ m * t := mul_pos (pow_pos hp0 m) ht0
        have hpm1 : p ^ m * t ≤ 1 :=
          mul_le_one₀ (pow_le_one₀ (le_of_lt hp0) (le_of_lt hp1)) (le_of_lt ht0) ht1
        have hb := (hbounds (p ^ m * t) hpm0 hpm1).2.1 r
        have hsq_id : Q ^ (-((r + 1 : ℕ) : ℤ)) *
            (qBesselLattice p (p ^ m * t) (-((r + 1 : ℕ) : ℤ))) ^ 2 =
            (p ^ (-((r + 1 : ℕ) : ℤ)) *
              qBesselLattice p (p ^ m * t) (-((r + 1 : ℕ) : ℤ))) ^ 2 := by
          unfold Q; rw [sq p, mul_zpow]; ring
        rw [hsq_id, Real.norm_of_nonneg (sq_nonneg _), ← sq_abs]
        have hsq_le : |p ^ (-((r + 1 : ℕ) : ℤ)) *
            qBesselLattice p (p ^ m * t) (-((r + 1 : ℕ) : ℤ))| ^ 2 ≤
            (C_p * p ^ ((r + 1) ^ 2) * (p ^ m * t) ^ (r + 1)) ^ 2 :=
          pow_le_pow_left₀ (abs_nonneg _) hb 2
        refine hsq_le.trans ?_
        have hp_sq1 : p ^ ((r + 1) ^ 2) ≤ 1 := pow_le_one₀ (le_of_lt hp0) (le_of_lt hp1)
        have hpm_le : (p ^ m * t) ^ (r + 1) ≤ (p ^ m) ^ (r + 1) :=
          pow_le_pow_left₀ (by positivity) (mul_le_of_le_one_right (by positivity) ht1) (r + 1)
        have hinner : C_p * p ^ ((r + 1) ^ 2) * (p ^ m * t) ^ (r + 1) ≤
            C_p * (p ^ m) ^ (r + 1) := by
          calc C_p * p ^ ((r + 1) ^ 2) * (p ^ m * t) ^ (r + 1)
              ≤ C_p * 1 * (p ^ m) ^ (r + 1) := by
                apply mul_le_mul (mul_le_mul_of_nonneg_left hp_sq1 (le_of_lt hCp)) hpm_le
                  (by positivity) (by positivity)
            _ = C_p * (p ^ m) ^ (r + 1) := by ring
        have hsq2 : (C_p * p ^ ((r + 1) ^ 2) * (p ^ m * t) ^ (r + 1)) ^ 2 ≤
            (C_p * (p ^ m) ^ (r + 1)) ^ 2 :=
          pow_le_pow_left₀ (by positivity) hinner 2
        have hrw : (C_p * (p ^ m) ^ (r + 1)) ^ 2 = C_p ^ 2 * (Q ^ (r + 1)) ^ m := by
          unfold Q
          rw [mul_pow, ← pow_mul, ← pow_mul, ← pow_mul, ← pow_mul]
          congr 2; ring
        rwa [hrw] at hsq2
      · simp only [↓reduceIte, zpow_zero, one_mul]
        have hF0 : Tendsto (fun m : ℕ => qBesselLattice p (p ^ m * t) 0) atTop (𝓝 1) := by
          rw [tendsto_iff_norm_sub_tendsto_zero]
          set K_0 := ((1 - Q)⁻¹ * (∑' i : ℕ, eulerMajorant Q 1 i) ^ 2) / qExpEuler Q Q *
            (Q * t ^ 2)
          have hK0_lim : Tendsto (fun m : ℕ => Q ^ m * K_0) atTop (𝓝 0) := by
            simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (le_of_lt hQ0) hQ1).mul_const K_0
          refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hK0_lim
          filter_upwards with m
          unfold qBesselLattice
          simp only [zpow_zero, one_mul, zero_add, zpow_one]
          have h1_eq : (1 : ℝ) = qExpEuler Q Q / qExpEuler Q Q :=
            (div_self (ne_of_gt hE_pos)).symm
          conv_lhs => rw [h1_eq, ← sub_div]
          rw [Real.norm_eq_abs, abs_div, abs_of_pos hE_pos]
          have hb_le1 : |p ^ 2 * (p ^ m * t) ^ 2| ≤ 1 := by
            rw [abs_of_pos (by positivity)]
            have hp_m : (p ^ m) ^ 2 ≤ 1 := pow_le_one₀ (by positivity)
              (pow_le_one₀ (le_of_lt hp0) (le_of_lt hp1))
            have ht_2 : t ^ 2 ≤ 1 := pow_le_one₀ (le_of_lt ht0) ht1
            calc p ^ 2 * (p ^ m * t) ^ 2
                = Q * ((p ^ m) ^ 2 * t ^ 2) := by unfold Q; rw [mul_pow]
              _ ≤ 1 * (1 * 1) :=
                  mul_le_mul (le_of_lt hQ1)
                    (mul_le_mul hp_m ht_2 (by positivity) zero_le_one)
                    (by positivity) zero_le_one
              _ = 1 := by ring
          have hz_le1 : |Q| ≤ 1 := by rw [abs_of_pos hQ0]; linarith
          have hlip := abs_hahnExtonPhi_sub_zero_left_le hQ0 hQ1 hb_le1 hz_le1
          have hdiv := div_le_div_of_nonneg_right hlip (le_of_lt hE_pos)
          have hbm_eq : |p ^ 2 * (p ^ m * t) ^ 2| = Q ^ m * (Q * t ^ 2) := by
            rw [abs_of_pos (by positivity)]
            unfold Q
            rw [mul_pow, ← pow_mul, mul_comm m 2, pow_mul]
            ring
          calc |hahnExtonPhi Q (p ^ 2 * (p ^ m * t) ^ 2) Q - qExpEuler Q Q| / qExpEuler Q Q
              ≤ |p ^ 2 * (p ^ m * t) ^ 2| *
                  ((1 - Q)⁻¹ * (∑' i : ℕ, eulerMajorant Q 1 i) ^ 2) / qExpEuler Q Q := hdiv
            _ = Q ^ m * K_0 := by rw [hbm_eq]; unfold K_0; ring
        simpa using hF0.pow 2
      · obtain ⟨n, hn_eq⟩ : ∃ n : ℕ, k = ((n + 1 : ℕ) : ℤ) := ⟨(k - 1).toNat, by omega⟩
        subst hn_eq
        have hk_ne0 : ((n + 1 : ℕ) : ℤ) ≠ 0 := by omega
        simp only [hk_ne0, ↓reduceIte]
        refine squeeze_zero_norm' ?_
          (by simpa using
            (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity : 0 ≤ Q ^ (n + 1))
              (pow_lt_one₀ (le_of_lt hQ0) hQ1 (by omega))).const_mul (C_p ^ 2))
        filter_upwards with m
        have hpm0 : 0 < p ^ m * t := mul_pos (pow_pos hp0 m) ht0
        have hpm1 : p ^ m * t ≤ 1 :=
          mul_le_one₀ (pow_le_one₀ (le_of_lt hp0) (le_of_lt hp1)) (le_of_lt ht0) ht1
        have hb := (hbounds (p ^ m * t) hpm0 hpm1).1 (n + 1)
        have hsq_id : Q ^ ((n + 1 : ℕ) : ℤ) *
            (qBesselLattice p (p ^ m * t) ((n + 1 : ℕ) : ℤ)) ^ 2 =
            (p ^ ((n + 1 : ℕ) : ℤ) * qBesselLattice p (p ^ m * t) ((n + 1 : ℕ) : ℤ)) ^ 2 := by
          unfold Q; rw [sq p, mul_zpow]; ring
        rw [hsq_id, Real.norm_of_nonneg (sq_nonneg _), ← sq_abs]
        have hsq_le : |p ^ ((n + 1 : ℕ) : ℤ) *
            qBesselLattice p (p ^ m * t) ((n + 1 : ℕ) : ℤ)| ^ 2 ≤
            (C_p * (p * (p ^ m * t)) ^ (n + 1)) ^ 2 :=
          pow_le_pow_left₀ (abs_nonneg _) hb 2
        refine hsq_le.trans ?_
        have hinner : p * (p ^ m * t) ≤ p ^ m := by
          have h1 : p * t ≤ 1 := (mul_le_of_le_one_right (le_of_lt hp0) ht1).trans (le_of_lt hp1)
          calc p * (p ^ m * t) = p ^ m * (p * t) := by ring
            _ ≤ p ^ m * 1 := mul_le_mul_of_nonneg_left h1 (by positivity)
            _ = p ^ m := mul_one _
        have hsq2 : (C_p * (p * (p ^ m * t)) ^ (n + 1)) ^ 2 ≤ (C_p * (p ^ m) ^ (n + 1)) ^ 2 :=
          pow_le_pow_left₀ (by positivity)
            (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hinner (n + 1))
              (le_of_lt hCp)) 2
        have hrw : (C_p * (p ^ m) ^ (n + 1)) ^ 2 = C_p ^ 2 * (Q ^ (n + 1)) ^ m := by
          unfold Q
          rw [mul_pow, ← pow_mul, ← pow_mul, ← pow_mul, ← pow_mul]
          congr 2; ring
        rwa [hrw] at hsq2
    · filter_upwards with m k
      have hpm0 : 0 < p ^ m * t := mul_pos (pow_pos hp0 m) ht0
      have hpm1 : p ^ m * t ≤ 1 :=
        mul_le_one₀ (pow_le_one₀ (le_of_lt hp0) (le_of_lt hp1)) (le_of_lt ht0) ht1
      have hall := (hbounds (p ^ m * t) hpm0 hpm1).2.2 k
      have hsq_id : Q ^ k * (qBesselLattice p (p ^ m * t) k) ^ 2 =
          (p ^ k * qBesselLattice p (p ^ m * t) k) ^ 2 := by
        unfold Q; rw [sq p, mul_zpow]; ring
      rw [hsq_id, Real.norm_of_nonneg (sq_nonneg _), ← sq_abs]
      calc |p ^ k * qBesselLattice p (p ^ m * t) k| ^ 2
          ≤ (C_p * p ^ k.natAbs) ^ 2 := pow_le_pow_left₀ (abs_nonneg _) hall 2
        _ = C_p ^ 2 * Q ^ k.natAbs := by
            unfold Q
            rw [mul_pow, ← pow_mul, mul_comm k.natAbs 2, pow_mul]
  rw [tsum_ite_eq] at htannery
  have hconst_lim :
      Tendsto (fun m : ℕ => ∑' k : ℤ, Q ^ k * (qBesselLattice p (p ^ m * t) k) ^ 2)
        atTop (𝓝 (∑' k : ℤ, Q ^ k * (qBesselLattice p t k) ^ 2)) := by
    simp_rw [hconst]
    exact tendsto_const_nhds
  exact tendsto_nhds_unique hconst_lim htannery

/-- Symmetric `q`-Hankel kernel `K_H(m, n) = p^{m + n} J_ν(p^{m + n}; p²)` on `ℤ × ℤ`. -/
noncomputable def qHankelKernel (p t : ℝ) (m n : ℤ) : ℝ :=
  p ^ (m + n) * qBesselLattice p t (m + n)

theorem qHankelKernel_symm (p t : ℝ) (m n : ℤ) :
    qHankelKernel p t m n = qHankelKernel p t n m := by
  unfold qHankelKernel
  rw [add_comm]

theorem summable_qHankelKernel_mul {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (ht1 : t ≤ 1) (m n : ℤ) :
    Summable (fun k : ℤ => qHankelKernel p t m k * qHankelKernel p t k n) := by
  have hs := (summable_qBessel_inner hp0 hp1 ht0 ht1 m n).mul_left (p ^ (m + n))
  refine hs.congr (fun k => ?_)
  unfold qHankelKernel
  have hne_p : p ≠ 0 := ne_of_gt hp0
  have hp_id : p ^ (m + n) * (p ^ 2) ^ k = p ^ (m + k) * p ^ (k + n) := by
    rw [sq, mul_zpow, ← zpow_add₀ hne_p, ← zpow_add₀ hne_p, ← zpow_add₀ hne_p]
    congr 1; ring
  calc p ^ (m + n) * ((p ^ 2) ^ k * qBesselLattice p t (k + m) * qBesselLattice p t (k + n))
      = (p ^ (m + n) * (p ^ 2) ^ k) * qBesselLattice p t (k + m) * qBesselLattice p t (k + n) := by
          ring
    _ = _ := by rw [hp_id, add_comm k m]; ring

/-- **Full Kronecker Orthonormality of the `q`-Hankel Kernel (`qou-t3nx`):**
`∑'_{k : ℤ} K_H(m, k) K_H(k, n) = δ_{m, n}` for all `m, n : ℤ`. -/
theorem qhankel_kernel_orthonormal {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (ht1 : t ≤ 1) (m n : ℤ) :
    ∑' k : ℤ, qHankelKernel p t m k * qHankelKernel p t k n =
      if m = n then 1 else 0 := by
  have hne_p : p ≠ 0 := ne_of_gt hp0
  have hrew : ∀ k : ℤ,
      qHankelKernel p t m k * qHankelKernel p t k n =
        p ^ (m + n) * ((p ^ 2) ^ k * qBesselLattice p t (k + m) * qBesselLattice p t (k + n)) := by
    intro k
    unfold qHankelKernel
    have hp_id : p ^ (m + k) * p ^ (k + n) = p ^ (m + n) * (p ^ 2) ^ k := by
      rw [sq, mul_zpow, ← zpow_add₀ hne_p, ← zpow_add₀ hne_p, ← zpow_add₀ hne_p]
      congr 1; ring
    calc p ^ (m + k) * qBesselLattice p t (m + k) * (p ^ (k + n) * qBesselLattice p t (k + n))
        = (p ^ (m + k) * p ^ (k + n)) * qBesselLattice p t (m + k) *
            qBesselLattice p t (k + n) := by ring
      _ = _ := by rw [hp_id, add_comm m k]; ring
  simp_rw [hrew, tsum_mul_left]
  by_cases hmn : m = n
  · subst hmn
    simp only [↓reduceIte]
    rw [← (Equiv.subRight m).tsum_eq]
    simp only [Equiv.subRight_apply]
    have hshift : ∀ j : ℤ,
        (p ^ 2) ^ (j - m) * qBesselLattice p t (j - m + m) * qBesselLattice p t (j - m + m) =
          (p ^ (-2 * m)) * ((p ^ 2) ^ j * (qBesselLattice p t j) ^ 2) := by
      intro j
      rw [sub_add_cancel]
      have hp_id : (p ^ 2) ^ (j - m) = p ^ (-2 * m) * (p ^ 2) ^ j := by
        rw [sq, mul_zpow, mul_zpow, ← zpow_add₀ hne_p, ← zpow_add₀ hne_p, ← zpow_add₀ hne_p]
        congr 1; ring
      rw [hp_id]; ring
    simp_rw [hshift]
    rw [tsum_mul_left, qhankel_unit_normalization hp0 hp1 ht0 ht1, mul_one, ← zpow_add₀ hne_p]
    have : m + m + -2 * m = 0 := by ring
    rw [this, zpow_zero]
  · simp only [hmn, ↓reduceIte]
    rw [qhankel_orthogonality_int hp0 hp1 ht0 ht1 hmn, mul_zero]

/-- Discrete `q`-Hankel transform `(ℋ c)(k) = ∑_{n ∈ c.support} K_H(k, n) c(n)` on `ℤ →₀ ℝ`. -/
noncomputable def qHankelTransform (p t : ℝ) (c : ℤ →₀ ℝ) (k : ℤ) : ℝ :=
  ∑ n ∈ c.support, qHankelKernel p t k n * c n

/-- **Unconditional `q`-Hankel Plancherel Isometry & Inversion Theorem (`qou-t3nx`, `0 sorry`):**
for all `0 < p < 1`, `0 < t ≤ 1`, and `c : ℤ →₀ ℝ`:
1. **Inversion:** `∀ m : ℤ, ∑'_{k : ℤ} K_H(m, k) (ℋ c)(k) = c m`;
2. **Plancherel Isometry:** `∑'_{k : ℤ} ((ℋ c)(k))² = ∑ n ∈ c.support, (c n)²`. -/
theorem qhankel_inversion_and_plancherel {p t : ℝ} (hp0 : 0 < p) (hp1 : p < 1)
    (ht0 : 0 < t) (ht1 : t ≤ 1) (c : ℤ →₀ ℝ) :
    (∀ m : ℤ, ∑' k : ℤ, qHankelKernel p t m k * qHankelTransform p t c k = c m) ∧
      (∑' k : ℤ, (qHankelTransform p t c k) ^ 2 = ∑ n ∈ c.support, (c n) ^ 2) := by
  have hinv : ∀ m : ℤ, ∑' k : ℤ, qHankelKernel p t m k * qHankelTransform p t c k = c m := by
    intro m
    unfold qHankelTransform
    simp_rw [mul_sum]
    have hsum_each : ∀ n ∈ c.support,
        Summable (fun k : ℤ => qHankelKernel p t m k * (qHankelKernel p t k n * c n)) := by
      intro n _
      have hs := (summable_qHankelKernel_mul hp0 hp1 ht0 ht1 m n).mul_right (c n)
      exact hs.congr (fun k => by ring)
    rw [Summable.tsum_finsetSum hsum_each]
    have hterm : ∀ n ∈ c.support,
        (∑' k : ℤ, qHankelKernel p t m k * (qHankelKernel p t k n * c n)) =
          (if m = n then 1 else 0) * c n := by
      intro n _
      have hmul : ∀ k : ℤ,
          qHankelKernel p t m k * (qHankelKernel p t k n * c n) =
            (qHankelKernel p t m k * qHankelKernel p t k n) * c n := fun k => by ring
      simp_rw [hmul, tsum_mul_right, qhankel_kernel_orthonormal hp0 hp1 ht0 ht1 m n]
    rw [Finset.sum_congr rfl hterm]
    by_cases hm : m ∈ c.support
    · rw [Finset.sum_eq_single m]
      · simp
      · intro n _ hnm
        have hmn : m ≠ n := fun h => hnm h.symm
        simp [hmn]
      · intro hnot; exact absurd hm hnot
    · rw [Finsupp.notMem_support_iff.mp hm]
      apply Finset.sum_eq_zero
      intro n hn
      have hmn : m ≠ n := fun h => hm (h ▸ hn)
      simp [hmn]
  refine ⟨hinv, ?_⟩
  have hsq_expand : ∀ k : ℤ,
      (qHankelTransform p t c k) ^ 2 =
        ∑ m ∈ c.support, c m * (qHankelKernel p t m k * qHankelTransform p t c k) := by
    intro k
    have h1 : (qHankelTransform p t c k) ^ 2 =
        (∑ m ∈ c.support, qHankelKernel p t k m * c m) * qHankelTransform p t c k := by
      rw [sq]
      rfl
    rw [h1, sum_mul]
    refine Finset.sum_congr rfl (fun m _ => ?_)
    rw [qHankelKernel_symm p t k m]
    ring
  simp_rw [hsq_expand]
  have hsum_planch : ∀ m ∈ c.support,
      Summable (fun k : ℤ => c m * (qHankelKernel p t m k * qHankelTransform p t c k)) := by
    intro m _
    have hinner : Summable (fun k : ℤ => qHankelKernel p t m k * qHankelTransform p t c k) := by
      unfold qHankelTransform
      simp_rw [mul_sum]
      refine summable_sum (fun n _ => ?_)
      have hs := (summable_qHankelKernel_mul hp0 hp1 ht0 ht1 m n).mul_right (c n)
      exact hs.congr (fun k => by ring)
    exact hinner.mul_left (c m)
  rw [Summable.tsum_finsetSum hsum_planch]
  refine Finset.sum_congr rfl (fun m _ => ?_)
  rw [tsum_mul_left, hinv m, sq]

end QOU.Transcendental.Nuclear.QHankelReal
