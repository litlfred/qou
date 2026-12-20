/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic
import QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12

set_option autoImplicit false

/-!
# The `M_Z/M_W` dressing exponent and Fibonacci step behind the torus-link Weinberg ratio

Pre-fibre `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `ℝ`, no measured
value); `q⁻¹` is a ring element `qi` with `q * qi = 1`.

* `fibH`, `fibH_laurent`, `hecke_pow_normal_form`: the Fibonacci polynomials of the Hecke skein
  step `h = q - q⁻¹`, their Laurent form, and the normal form `σⁿ⁺¹ = F_{n+1} σ + F_n`.
* `tauH_trace`, `plancherel_trace`: the folio's `2P_m` is the trace with channel weights
  `(q, q⁻¹)/[2]`; the canonical (Plancherel) trace of `H₂` is one rung lower.
* `plancherelTwoP_eq_fibH`: the repository's `plancherelTwoP n h` is `F_{2n+1}(h)`.
* `onshell_sin2_any_exponent`, `custodial_limit`: the on-shell angle for any dressing exponent
  `e`, and the custodial limit `q = 1` where every exponent gives `M_Z = M_W`.
* `no_integer_affine_dressing_count`: no integer affine per-carrier count gives total exponent 1.

None of these fixes the exponent or the step: they state what each choice means.

-- Ref: [kassel2008] Braid Groups, Springer GTM 247, ch. 4
-- Ref: [geckpfeiffer2000] Characters of finite Coxeter groups and Iwahori–Hecke algebras, ch. 8
-/

namespace QOU.StandardModel.WeinbergExponentStep

variable {R : Type*} [CommRing R]

/-- Fibonacci polynomials in the Hecke skein step `h`: `F 0 = 0`, `F 1 = 1`, `F (n+2) = h F (n+1) + F n`. -/
def fibH (h : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | (n + 2) => h * fibH h (n + 1) + fibH h n

/-- Laurent form: `(q + q⁻¹) F_n(q - q⁻¹) = qⁿ - (-q⁻¹)ⁿ`, all `n`. -/
theorem fibH_laurent (q qi : R) (hq : q * qi = 1) :
    ∀ n : ℕ, (q + qi) * fibH (q - qi) n = q ^ n - (-qi) ^ n := by
  have key : ∀ n : ℕ, (q + qi) * fibH (q - qi) n = q ^ n - (-qi) ^ n ∧
      (q + qi) * fibH (q - qi) (n + 1) = q ^ (n + 1) - (-qi) ^ (n + 1) := by
    intro n
    induction n with
    | zero => exact ⟨by simp [fibH], by simp [fibH]⟩
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      show (q + qi) * ((q - qi) * fibH (q - qi) (n + 1) + fibH (q - qi) n) = _
      linear_combination (q - qi) * ih.2 + ih.1 + ((-qi) ^ n - q ^ n) * hq
  exact fun n => (key n).1

/-- Hecke normal form: if `s² = h s + 1` then `s^(n+1) = F_(n+1) s + F_n`. -/
theorem hecke_pow_normal_form (h s : R) (hs : s ^ 2 = h * s + 1) :
    ∀ n : ℕ, s ^ (n + 1) = fibH h (n + 1) * s + fibH h n := by
  intro n
  induction n with
  | zero => simp [fibH]
  | succ n ih =>
    show s ^ (n + 2) = (h * fibH h (n + 1) + fibH h n) * s + fibH h (n + 1)
    linear_combination s * ih + fibH h (n + 1) * hs

/-- The folio's `2P_m` is the trace with channel weights `(q, q⁻¹)/[2]` (on eigenvalues `q`, `-q⁻¹`):
`q·qⁿ + q⁻¹·(-q⁻¹)ⁿ = [2] F_(n+1)`. On `σ^(2m)` this is `[2]·2P_m`. Its value on `σ` is `h`. -/
theorem tauH_trace (q qi : R) (hq : q * qi = 1) (n : ℕ) :
    q * q ^ n + qi * (-qi) ^ n = (q + qi) * fibH (q - qi) (n + 1) := by
  linear_combination (-1 : R) * fibH_laurent q qi hq (n + 1)

/-- The canonical (symmetrising / Plancherel) trace of `H₂`, Schur elements `c_(2) = q[2]`,
`c_(1,1) = q⁻¹[2]`, i.e. channel weights `(q⁻¹, q)/[2]`: `q⁻¹·q^(n+1) + q·(-q⁻¹)^(n+1) = [2] F_n`.
On `σ^(2m)` it gives `[2]·2P_(m-1)`: one rung lower than the folio's reading. -/
theorem plancherel_trace (q qi : R) (hq : q * qi = 1) (n : ℕ) :
    qi * q ^ (n + 1) + q * (-qi) ^ (n + 1) = (q + qi) * fibH (q - qi) n := by
  linear_combination (-1 : R) * fibH_laurent q qi hq n + (q ^ n - (-qi) ^ n) * hq

/-- Binomial form = Fibonacci form for the rungs used (`2P_2`, `2P_3`). -/
theorem twoP2_eq_fib (h : R) : 1 + 3 * h ^ 2 + h ^ 4 = fibH h 5 := by
  simp [fibH]; ring

theorem twoP3_eq_fib (h : R) : 1 + 6 * h ^ 2 + 5 * h ^ 4 + h ^ 6 = fibH h 7 := by
  simp [fibH]; ring


/-- Four-step Fibonacci recurrence: `F (n+4) = (h² + 2) F (n+2) - F n`. -/
theorem fibH_step4 (h : R) (n : ℕ) :
    fibH h (n + 4) = (h ^ 2 + 2) * fibH h (n + 2) - fibH h n := by
  simp only [fibH]; ring

/-- Bridge to the repo: `plancherelTwoP n h = F_(2n+1)(h)` for all `n`
(`plancherelTwoP` from `BosonLadderWeinbergBarGradingAndPlancherelN12`). -/
theorem plancherelTwoP_eq_fibH (h : R) :
    ∀ n : ℕ, QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12.plancherelTwoP n h
      = fibH h (2 * n + 1) := by
  have key : ∀ n : ℕ,
      (QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12.plancherelTwoP n h
        = fibH h (2 * n + 1)) ∧
      (QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12.plancherelTwoP (n + 1) h
        = fibH h (2 * (n + 1) + 1)) := by
    intro n
    induction n with
    | zero =>
      refine ⟨by simp [QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12.plancherelTwoP, fibH], ?_⟩
      simp [QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12.plancherelTwoP, fibH]; ring
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      rw [QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12.plancherelTwoP, ih.1, ih.2]
      have e4 := fibH_step4 h (2 * n + 1)
      have : 2 * (n + 1 + 1) + 1 = 2 * n + 1 + 4 := by ring
      rw [this, e4]
      have : 2 * (n + 1) + 1 = 2 * n + 1 + 2 := by ring
      rw [this]; ring
  exact fun n => (key n).1

/-- The folio ratio `M_Z/M_W = (P₃/P₂)([2]/2)²` in Laurent form: `4 V₅ r = V₇ [2]²`. -/
theorem folio_ratio_laurent (q qi P2 P3 V5 V7 r : R)
    (lau2 : (q + qi) * P2 = V5) (lau3 : (q + qi) * P3 = V7)
    (hr : 4 * P2 * r = P3 * (q + qi) ^ 2) :
    4 * V5 * r = V7 * (q + qi) ^ 2 := by
  linear_combination (q + qi) * hr - 4 * r * lau2 + (q + qi) ^ 2 * lau3

/-- Any exponent `e`: `2^e V₅ r = V₇ [2]^e`, `c² r² = 1`, `s = 1 - c²` ⇒ `s (V₇[2]^e)² = (V₇[2]^e)² - (2^e)² V₅²`. -/
theorem onshell_sin2_any_exponent (V1 V5 V7 r c2 s : R) (e : ℕ)
    (hr : (2 : R) ^ e * V5 * r = V7 * V1 ^ e) (hc : c2 * r ^ 2 = 1) (hs : s = 1 - c2) :
    s * (V7 * V1 ^ e) ^ 2 = (V7 * V1 ^ e) ^ 2 - ((2 : R) ^ e) ^ 2 * V5 ^ 2 := by
  linear_combination (V7 * V1 ^ e) ^ 2 * hs + c2 * (V7 * V1 ^ e + (2 : R) ^ e * V5 * r) * hr
    - ((2 : R) ^ e) ^ 2 * V5 ^ 2 * hc

/-- Custodial limit: at `q = q⁻¹ = 1` (`V_n = 2`, `[2] = 2`) every exponent gives `2^(e+1) (r - 1) = 0`. -/
theorem custodial_limit (r : R) (e : ℕ) (hr : (2 : R) ^ e * 2 * r = 2 * (2 : R) ^ e) :
    (2 : R) ^ (e + 1) * (r - 1) = 0 := by
  linear_combination hr

/-- The `e = 0` folio step is a single-trace ratio: channel weights `(q², 1)` give
`τ(σ⁶) V₅ = τ(σ⁴) V₇`. -/
theorem single_trace_weight_q2 (q qi : R) (hq : q * qi = 1) :
    (q ^ 2 * q ^ 6 + qi ^ 6) * (q ^ 5 + qi ^ 5) = (q ^ 2 * q ^ 4 + qi ^ 4) * (q ^ 7 + qi ^ 7) := by
  linear_combination q ^ 5 * qi ^ 4 * (q ^ 2 - qi ^ 2) * hq

/-- No integer affine per-carrier dressing count `n(k) = a k + b` (k = 1..4 twist index of
`σ², σ⁴, σ⁶, σ⁸`) gives the `N_v` tree exponent `n(1)+n(2)+n(3)+n(4) = 1`: the sum `10a + 4b` is even. -/
theorem no_integer_affine_dressing_count : ¬ ∃ a b : ℤ, 10 * a + 4 * b = 1 := by
  rintro ⟨a, b, h⟩; omega

end QOU.StandardModel.WeinbergExponentStep
