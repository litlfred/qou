import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.DeltaB3Summable
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The Form C two-loop defect has no second-order germ at the classical point

Bean `qou-aemx` / `qou-l4t2`. Audit `docs/audits/2026-12-13-formc-two-loop-coefficient.md`.

Form C's two-loop slot is `c₂ = habiroNorm q · Δ_{B₃}(q) / (π b₁)` with
`Δ_{B₃}(q) = ζ(3) − Li₃(q⁻²)` (`deltaB3`). This file proves, with no cited expansion and no
hypothesis class, that `Δ_{B₃}` is **not** of the form `a + b·x + O(x²)` near the classical point
`x = 2 log q = 0` (`no_second_order_germ`), and the same in the variable `log q`
(`no_second_order_germ_log`).

**Why it matters for the coefficient.** A function that is real-analytic at `q = 1` (a polynomial
or Laurent polynomial in `q`, a convergent power series in `ħ = log q`, the evaluation of a
Habiro-ring element where it converges) has a second-order germ there. So no such function equals
`Δ_{B₃}` on any interval `(1, 1 + ε)`, and a two-loop coefficient built from finitely many graph
values in such a class cannot produce `Δ_{B₃}`. Producing it needs a premise that sums infinitely
many terms (a thermal winding sum, or a planar resummation). This is the `x² log x` term of the
exact jet (module `QOU.Transcendental.MassTheory.BlochDefectExactJet`), proved here directly from the series, without the cited
expansion `BlochDefectJetExpansion`.

**Proof.** With `w = e^{−(n+1)x}`, the second difference that kills `a + b x`,
`3Δ(2x) − 2Δ(x) − Δ(4x)`, has the nonnegative terms `w(1 − w)²(2 + w)/(n+1)³`. For
`(n+1)x ≤ 1/2` each is at least `x²/(4(n+1))`, so at `x = 1/(2N)` the sum is at least
`x²·H_N/4`, where `H_N` is the harmonic sum. A second-order germ bounds it by `30 C x²`.
`H_N` is unbounded.

No measured value enters. No instance, no axiom, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

/-- The two-loop defect as a function of `x = 2 log q`. -/
noncomputable def g (x : ℝ) : ℝ := deltaB3 (Real.exp (x / 2))

/-- The `n`-th term of the series, at `w = q⁻²`. -/
noncomputable def tm (w : ℝ) (n : ℕ) : ℝ := (1 - w ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3

theorem inv_sq_exp_half (x : ℝ) : ((Real.exp (x / 2)) ^ 2)⁻¹ = Real.exp (-x) := by
  rw [← Real.exp_nat_mul, ← Real.exp_neg]
  congr 1
  push_cast
  ring

theorem g_eq (x : ℝ) : g x = ∑' n, tm (Real.exp (-x)) n := by
  unfold g deltaB3 tm
  rw [inv_sq_exp_half]

theorem tm_summable {x : ℝ} (hx : 0 ≤ x) : Summable (tm (Real.exp (-x))) := by
  have h1 : (1 : ℝ) ≤ Real.exp (x / 2) := Real.one_le_exp (by linarith)
  have := deltaB3_summable h1
  rw [inv_sq_exp_half] at this
  exact this

theorem exp_neg_mul_pow (x : ℝ) (k n : ℕ) :
    Real.exp (-((k : ℝ) * x)) ^ (n + 1) = (Real.exp (-x) ^ (n + 1)) ^ k := by
  rw [show -((k : ℝ) * x) = (k : ℝ) * (-x) by ring, Real.exp_nat_mul, ← pow_mul, ← pow_mul,
    mul_comm]

/-- The combined term `w(1 − w)²(2 + w)/(n+1)³`, `w = e^{−(n+1)x}`. -/
noncomputable def combo (x : ℝ) (n : ℕ) : ℝ :=
  Real.exp (-x) ^ (n + 1) * (1 - Real.exp (-x) ^ (n + 1)) ^ 2 * (2 + Real.exp (-x) ^ (n + 1)) /
    ((n + 1 : ℕ) : ℝ) ^ 3

theorem combo_eq (x : ℝ) (n : ℕ) :
    3 * tm (Real.exp (-((2 : ℕ) * x))) n - 2 * tm (Real.exp (-x)) n
      - tm (Real.exp (-((4 : ℕ) * x))) n = combo x n := by
  unfold tm combo
  rw [exp_neg_mul_pow, exp_neg_mul_pow]
  have hk : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ 3 := by positivity
  field_simp
  ring

theorem combo_nonneg (x : ℝ) (n : ℕ) : 0 ≤ combo x n := by
  unfold combo
  positivity

/-- **The second difference is a series of nonnegative terms.** -/
theorem second_difference_eq {x : ℝ} (hx : 0 ≤ x) :
    HasSum (combo x) (3 * g (2 * x) - 2 * g x - g (4 * x)) := by
  have h2 := tm_summable (x := (2 : ℕ) * x) (by positivity)
  have h1 := tm_summable hx
  have h4 := tm_summable (x := (4 : ℕ) * x) (by positivity)
  have hs := ((h2.hasSum.mul_left 3).sub (h1.hasSum.mul_left 2)).sub h4.hasSum
  have hfun : (fun n => 3 * tm (Real.exp (-((2 : ℕ) * x))) n - 2 * tm (Real.exp (-x)) n
      - tm (Real.exp (-((4 : ℕ) * x))) n) = combo x := funext (combo_eq x)
  rw [hfun] at hs
  have e2 : g (2 * x) = ∑' n, tm (Real.exp (-((2 : ℕ) * x))) n := by
    rw [g_eq]; push_cast; rfl
  have e4 : g (4 * x) = ∑' n, tm (Real.exp (-((4 : ℕ) * x))) n := by
    rw [g_eq]; push_cast; rfl
  rw [e2, e4, g_eq]
  exact hs

/-- For `0 < y ≤ 1/2`: `e^{−y} ≥ 1/2` and `1 − e^{−y} ≥ y/2`. -/
theorem exp_neg_bounds {y : ℝ} (hy0 : 0 ≤ y) (hy : y ≤ 1 / 2) :
    1 / 2 ≤ Real.exp (-y) ∧ y / 2 ≤ 1 - Real.exp (-y) := by
  have hlow : -y + 1 ≤ Real.exp (-y) := Real.add_one_le_exp (-y)
  have hpos : 0 < Real.exp (-y) := Real.exp_pos _
  have hup : y + 1 ≤ Real.exp y := Real.add_one_le_exp y
  have hprod : Real.exp (-y) * Real.exp y = 1 := by
    rw [← Real.exp_add]; simp
  have hm : Real.exp (-y) * (y + 1) ≤ 1 := by
    calc Real.exp (-y) * (y + 1) ≤ Real.exp (-y) * Real.exp y :=
          mul_le_mul_of_nonneg_left hup hpos.le
      _ = 1 := hprod
  refine ⟨by linarith, ?_⟩
  nlinarith

/-- **Each early term is at least `x²/(4(n+1))`.** -/
theorem combo_lower {x : ℝ} (hx : 0 ≤ x) (n : ℕ) (hn : ((n : ℝ) + 1) * x ≤ 1 / 2) :
    x ^ 2 / (4 * ((n : ℝ) + 1)) ≤ combo x n := by
  set y := ((n : ℝ) + 1) * x with hydef
  have hy0 : 0 ≤ y := by positivity
  have hw : Real.exp (-x) ^ (n + 1) = Real.exp (-y) := by
    rw [← Real.exp_nat_mul, hydef]; congr 1; push_cast; ring
  obtain ⟨hw1, hw2⟩ := exp_neg_bounds hy0 hn
  unfold combo
  rw [hw]
  have hnum : y ^ 2 / 4 ≤
      Real.exp (-y) * (1 - Real.exp (-y)) ^ 2 * (2 + Real.exp (-y)) := by
    have hpos : 0 < Real.exp (-y) := Real.exp_pos _
    calc y ^ 2 / 4 = (1 / 2) * (y / 2) ^ 2 * 2 := by ring
      _ ≤ Real.exp (-y) * (1 - Real.exp (-y)) ^ 2 * (2 + Real.exp (-y)) := by
          gcongr
          · linarith
  have hk : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ 3 := by positivity
  calc x ^ 2 / (4 * ((n : ℝ) + 1)) = (y ^ 2 / 4) / ((n + 1 : ℕ) : ℝ) ^ 3 := by
        rw [hydef]; push_cast; field_simp
    _ ≤ _ := div_le_div_of_nonneg_right hnum hk.le

/-- **Lower bound by the harmonic sum.** At `x = 1/(2N)` the second difference is at least
`x² H_N / 4`. -/
theorem second_difference_ge (N : ℕ) (hN : 0 < N) :
    (1 / (2 * (N : ℝ))) ^ 2 / 4 * ∑ i ∈ range N, (1 / ((i : ℝ) + 1)) ≤
      3 * g (2 * (1 / (2 * (N : ℝ)))) - 2 * g (1 / (2 * (N : ℝ)))
        - g (4 * (1 / (2 * (N : ℝ)))) := by
  set x := 1 / (2 * (N : ℝ)) with hxdef
  have hNr : (0 : ℝ) < N := by exact_mod_cast hN
  have hx : 0 ≤ x := by positivity
  have hs := second_difference_eq hx
  rw [← hs.tsum_eq]
  calc x ^ 2 / 4 * ∑ i ∈ range N, (1 / ((i : ℝ) + 1))
      = ∑ i ∈ range N, x ^ 2 / (4 * ((i : ℝ) + 1)) := by
        rw [mul_sum]; refine sum_congr rfl (fun i _ => ?_)
        have : (0 : ℝ) < (i : ℝ) + 1 := by positivity
        field_simp
    _ ≤ ∑ i ∈ range N, combo x i := by
        refine sum_le_sum (fun i hi => combo_lower hx i ?_)
        have hi' : (i : ℝ) + 1 ≤ N := by
          have := mem_range.mp hi; exact_mod_cast this
        calc ((i : ℝ) + 1) * x ≤ (N : ℝ) * x := mul_le_mul_of_nonneg_right hi' hx
          _ = 1 / 2 := by rw [hxdef]; field_simp
    _ ≤ ∑' i, combo x i := hs.summable.sum_le_tsum _ (fun i _ => combo_nonneg x i)

/-- **No second-order germ (variable `x = 2 log q`).** There are no constants `a, b, C, ε` with
`|Δ_{B₃}(e^{x/2}) − a − b x| ≤ C x²` for all `0 < x < ε`. -/
theorem no_second_order_germ :
    ¬ ∃ a b C ε : ℝ, 0 < ε ∧ ∀ x : ℝ, 0 < x → x < ε → |g x - a - b * x| ≤ C * x ^ 2 := by
  rintro ⟨a, b, C, ε, hε, h⟩
  have htend := Real.tendsto_sum_range_one_div_nat_succ_atTop
  obtain ⟨N, hH, hNε⟩ :=
    ((htend.eventually (eventually_gt_atTop (120 * C))).and
      (eventually_gt_atTop ⌈2 / ε⌉₊)).exists
  have hN : 0 < N := lt_of_le_of_lt (Nat.zero_le _) hNε
  have hNr : (0 : ℝ) < N := by exact_mod_cast hN
  set x := 1 / (2 * (N : ℝ)) with hxdef
  have hx : 0 < x := by positivity
  have h4x : 4 * x < ε := by
    have hc : 2 / ε < (N : ℝ) :=
      lt_of_le_of_lt (Nat.le_ceil _) (by exact_mod_cast hNε)
    have : 4 * x = 2 / N := by rw [hxdef]; field_simp; ring
    rw [this, div_lt_iff₀ hNr]
    rw [div_lt_iff₀ hε] at hc
    linarith
  have e1 := abs_le.mp (h x hx (by linarith))
  have e2 := abs_le.mp (h (2 * x) (by linarith) (by linarith))
  have e4 := abs_le.mp (h (4 * x) (by linarith) (by linarith))
  have hlow := second_difference_ge N hN
  rw [← hxdef] at hlow
  -- the second difference is at most `30 C x²`
  have hup : 3 * g (2 * x) - 2 * g x - g (4 * x) ≤ 30 * C * x ^ 2 := by
    nlinarith [e1.1, e1.2, e2.1, e2.2, e4.1, e4.2]
  have hx2 : 0 < x ^ 2 := by positivity
  have : x ^ 2 * (∑ i ∈ range N, (1 / ((i : ℝ) + 1))) ≤ x ^ 2 * (120 * C) := by
    nlinarith
  have := le_of_mul_le_mul_left this hx2
  linarith

/-- **No second-order germ in `log q`.** There are no constants `a, b, C, ε` with
`|Δ_{B₃}(q) − a − b log q| ≤ C (log q)²` for all `1 < q < 1 + ε`. In particular `Δ_{B₃}` agrees
with no function real-analytic at `q = 1` on any interval `(1, 1 + ε)`. -/
theorem no_second_order_germ_log :
    ¬ ∃ a b C ε : ℝ, 0 < ε ∧ ∀ q : ℝ, 1 < q → q < 1 + ε →
      |deltaB3 q - a - b * Real.log q| ≤ C * (Real.log q) ^ 2 := by
  rintro ⟨a, b, C, ε, hε, h⟩
  apply no_second_order_germ
  refine ⟨a, b / 2, C / 4, 2 * Real.log (1 + ε), ?_, fun x hx hxε => ?_⟩
  · have : 0 < Real.log (1 + ε) := Real.log_pos (by linarith)
    linarith
  · have hq1 : 1 < Real.exp (x / 2) := Real.one_lt_exp_iff.mpr (by linarith)
    have hq2 : Real.exp (x / 2) < 1 + ε := by
      calc Real.exp (x / 2) < Real.exp (Real.log (1 + ε)) := Real.exp_lt_exp.mpr (by linarith)
        _ = 1 + ε := Real.exp_log (by linarith)
    have := h _ hq1 hq2
    rw [Real.log_exp] at this
    unfold g
    calc |deltaB3 (Real.exp (x / 2)) - a - b / 2 * x|
        = |deltaB3 (Real.exp (x / 2)) - a - b * (x / 2)| := by ring_nf
      _ ≤ C * (x / 2) ^ 2 := this
      _ = C / 4 * x ^ 2 := by ring

end FormCDefectGerm
end QOU.Archimedean
