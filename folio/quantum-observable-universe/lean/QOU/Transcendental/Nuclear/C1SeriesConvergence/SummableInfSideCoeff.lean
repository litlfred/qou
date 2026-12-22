import QOU.Transcendental.Nuclear.C1SeriesConvergence.NormInvPow
import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.C1SeriesCoeffs

/-!
# `C1SeriesConvergence`, step 5 of 9: `summable_infSideCoeff`

Split from `QOU.Transcendental.Nuclear.C1SeriesConvergence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_infSideCoeff
-/

namespace QOU.QBeta.C1Series

/-- **The `∞`-side series is entire.**

The recursion's two coefficients decay like `‖p‖^{-k}` and `‖p‖^{-2k}` while
the denominator tends to the nonzero constant `1 − p²`, so
`summable_of_two_step_geometric` applies: the radius of convergence in `1/z`
is infinite. -/
theorem summable_infSideCoeff (p T : ℂ) (hp : 1 < ‖p‖) (hp2 : p ^ 2 ≠ 1) (u : ℂ) :
    Summable (fun k => infSideCoeff p T k * u ^ k) := by
  have hpn : (0:ℝ) < ‖p‖ := lt_trans zero_lt_one hp
  have hp0 : p ≠ 0 := by intro h; rw [h] at hpn; simp at hpn
  set ρ : ℝ := ‖p‖⁻¹ with hρdef
  have hρ0 : 0 < ρ := by rw [hρdef]; positivity
  have hρ1 : ρ < 1 := by rw [hρdef, inv_lt_one_iff₀]; right; exact hp
  set E : ℝ := ‖1 - p ^ 2‖ with hEdef
  have hE0 : 0 < E := by
    rw [hEdef, norm_pos_iff]
    intro h; exact hp2 (by linear_combination -h)
  -- beyond `K` the denominator is at least `E/2`
  have htend : Filter.Tendsto
      (fun k : ℕ => ‖T‖ ^ 2 * ‖p‖ ^ 3 * ρ ^ (2 * (k + 2))) Filter.atTop (nhds 0) := by
    have h1 : Filter.Tendsto (fun k : ℕ => ρ ^ (2 * (k + 2))) Filter.atTop (nhds 0) := by
      have hr : (0:ℝ) ≤ ρ ^ 2 := by positivity
      have hr1 : ρ ^ 2 < 1 := by nlinarith
      have hbase := tendsto_pow_atTop_nhds_zero_of_lt_one hr hr1
      have heq : ∀ k : ℕ, ρ ^ (2 * (k + 2)) = (ρ ^ 2) ^ k * (ρ ^ 2) ^ 2 := by
        intro k
        rw [← pow_mul, ← pow_mul, ← pow_add]
        congr 1
      simp only [heq]
      simpa using hbase.mul_const ((ρ ^ 2) ^ 2)
    simpa using h1.const_mul (‖T‖ ^ 2 * ‖p‖ ^ 3)
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp
    (htend.eventually (gt_mem_nhds (by linarith : (0:ℝ) < E / 2)))
  have hden : ∀ k, K ≤ k → E / 2 ≤ ‖infSideDen p T (k + 2)‖ := by
    intro k hk
    have hsmall : ‖T‖ ^ 2 * ‖p‖ ^ 3 * ρ ^ (2 * (k + 2)) < E / 2 := hK k hk
    have hx : ‖T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2))‖
        = ‖T‖ ^ 2 * ‖p‖ ^ 3 * ρ ^ (2 * (k + 2)) := by
      rw [norm_mul, norm_mul, norm_pow, norm_pow, norm_inv_pow]
    have hge := norm_sub_norm_le (1 - p ^ 2) (-(T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2))))
    rw [norm_neg, sub_neg_eq_add, hx] at hge
    rw [infSideDen, Ring.inverse_eq_inv']
    calc E / 2 ≤ E - ‖T‖ ^ 2 * ‖p‖ ^ 3 * ρ ^ (2 * (k + 2)) := by linarith
      _ ≤ ‖1 - p ^ 2 + T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2))‖ := hge
      _ = ‖T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2)) + (1 - p ^ 2)‖ := by rw [add_comm]
  set D₀ : ℝ := ‖T‖ * E + ‖T‖ ^ 2 / ‖p‖ with hD₀
  have hD₀0 : 0 ≤ D₀ := by rw [hD₀]; positivity
  set D : ℝ := max 1 (2 * D₀ / E) with hDdef
  have hD1 : (1:ℝ) ≤ D := le_max_left _ _
  have hDE : D₀ ≤ D * (E / 2) := by
    have h2 : 2 * D₀ / E ≤ D := le_max_right _ _
    have : (2 * D₀ / E) * (E / 2) = D₀ := by field_simp
    calc D₀ = (2 * D₀ / E) * (E / 2) := this.symm
      _ ≤ D * (E / 2) := mul_le_mul_of_nonneg_right h2 (by linarith)
  refine summable_of_two_step_geometric (D := D) (ρ := ρ) (K := K)
    (by linarith) hρ0 hρ1 ?_ u
  intro k hk
  set mx : ℝ := max ‖infSideCoeff p T (k + 1)‖ ‖infSideCoeff p T k‖ with hmx
  have hmx0 : 0 ≤ mx := le_trans (norm_nonneg _) (le_max_right _ _)
  have hdk : E / 2 ≤ ‖infSideDen p T (k + 2)‖ := hden k hk
  have hdpos : (0:ℝ) < ‖infSideDen p T (k + 2)‖ := by linarith
  have hρk : (0:ℝ) < ρ ^ k := pow_pos hρ0 k
  -- numerator estimate
  have hnum : ‖-T * (1 - p ^ 2) * (p⁻¹) ^ (k + 1) * infSideCoeff p T (k + 1)
      + T ^ 2 / p * (p⁻¹) ^ (2 * k) * infSideCoeff p T k‖ ≤ D₀ * ρ ^ k * mx := by
    refine (norm_add_le _ _).trans ?_
    have h1 : ‖-T * (1 - p ^ 2) * (p⁻¹) ^ (k + 1) * infSideCoeff p T (k + 1)‖
        = ‖T‖ * E * ρ ^ (k + 1) * ‖infSideCoeff p T (k + 1)‖ := by
      rw [norm_mul, norm_mul, norm_mul, norm_neg, norm_inv_pow, hEdef]
    have h2 : ‖T ^ 2 / p * (p⁻¹) ^ (2 * k) * infSideCoeff p T k‖
        = ‖T‖ ^ 2 / ‖p‖ * ρ ^ (2 * k) * ‖infSideCoeff p T k‖ := by
      rw [norm_mul, norm_mul, norm_div, norm_pow, norm_inv_pow]
    rw [h1, h2]
    have e1 : ρ ^ (k + 1) ≤ ρ ^ k := pow_le_pow_of_le_one hρ0.le hρ1.le (by omega)
    have e2 : ρ ^ (2 * k) ≤ ρ ^ k := pow_le_pow_of_le_one hρ0.le hρ1.le (by omega)
    have c1 : ‖infSideCoeff p T (k + 1)‖ ≤ mx := le_max_left _ _
    have c2 : ‖infSideCoeff p T k‖ ≤ mx := le_max_right _ _
    have b1 : ‖T‖ * E * ρ ^ (k + 1) * ‖infSideCoeff p T (k + 1)‖ ≤ (‖T‖ * E) * ρ ^ k * mx := by
      have hc : (0:ℝ) ≤ ‖T‖ * E := by positivity
      have := mul_le_mul e1 c1 (norm_nonneg _) (pow_nonneg hρ0.le k)
      nlinarith [hc, this]
    have b2 : ‖T‖ ^ 2 / ‖p‖ * ρ ^ (2 * k) * ‖infSideCoeff p T k‖
        ≤ (‖T‖ ^ 2 / ‖p‖) * ρ ^ k * mx := by
      have hc : (0:ℝ) ≤ ‖T‖ ^ 2 / ‖p‖ := by positivity
      have := mul_le_mul e2 c2 (norm_nonneg _) (pow_nonneg hρ0.le k)
      nlinarith [hc, this]
    rw [hD₀]
    nlinarith [b1, b2]
  have heq : infSideCoeff p T (k + 2)
      = (-T * (1 - p ^ 2) * (p⁻¹) ^ (k + 1) * infSideCoeff p T (k + 1)
         + T ^ 2 / p * (p⁻¹) ^ (2 * k) * infSideCoeff p T k) / infSideDen p T (k + 2) := by
    rw [infSideCoeff, Ring.inverse_eq_inv', div_eq_mul_inv, div_eq_mul_inv]
  rw [heq, norm_div, div_le_iff₀ hdpos]
  calc ‖-T * (1 - p ^ 2) * (p⁻¹) ^ (k + 1) * infSideCoeff p T (k + 1)
        + T ^ 2 / p * (p⁻¹) ^ (2 * k) * infSideCoeff p T k‖
      ≤ D₀ * ρ ^ k * mx := hnum
    _ ≤ (D * (E / 2)) * ρ ^ k * mx :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hDE hρk.le) hmx0
    _ = (D * ρ ^ k * mx) * (E / 2) := by ring
    _ ≤ (D * ρ ^ k * mx) * ‖infSideDen p T (k + 2)‖ := by
        have : (0:ℝ) ≤ D * ρ ^ k * mx := by
          have : (0:ℝ) ≤ D := by linarith
          positivity
        exact mul_le_mul_of_nonneg_left hdk this

/-! ### The two recursions, derived from the operator

Added 2026-08-08 (bean `qou-slvl` item 2). Above, `zeroSideCoeff` and
`infSideCoeff` were *defined* to match `c3_w2_c1_pole_divisor.py`, so the
summability theorems certified convergence of stated sequences rather than of
solutions. Both recursions are now consequences of

    L = (p⁴z² − 1)τ² − (p²−1)τ − (p²−1),   τF(z) = F(pz),  q = p².

Neither side is a bare power series, and the theta prefactors are what make the
brackets polynomial — via the functional equation `θ_p(pw) = w·θ_p(w)`:

* **0-side** `y₀ = e_t(z)·G(z)`, `e_t = θ_p(z)/θ_p(z/t)`, `G = ∑ g_k z^k`. Then
  `τe_t = t·e_t`, so `L y₀ / e_t = (p⁴z²−1)t²τ²G − (p²−1)t·τG − (p²−1)G`, whose
  `z^{k+2}` coefficient is `zeroCoeffAt`.
* **∞-side** `y_∞ = H(z)/θ_p(z/T)`, `H = ∑ h_k z^{-k}`. Then
  `τ[1/θ_p(z/T)] = (T/z)/θ_p(z/T)` and `τ²[…] = T²/(pz²)·/θ_p(z/T)`, and in
  `u = 1/z` the bracket's `u^{k+2}` coefficient is `infCoeffAt`.

That these collections really *are* those coefficients, and that solving them
returns `gc()` and `hc()` verbatim, is machine-checked symbolically in
`computations/qbeta/c3_w2_c1_side_recursions_derived.py` (4/4). The two theorems
`QOU.Core.C1SeriesCoeffs` proves, over a commutative ring, that each collection vanishes iff
its recursion holds.

**Still not established**: that these series, times their theta prefactors, are
the *canonical* solutions at `0` and `∞` — that is `qou-c1ln` row 4. What is
established is that the recursions are forced by the operator. -/

end QOU.QBeta.C1Series
