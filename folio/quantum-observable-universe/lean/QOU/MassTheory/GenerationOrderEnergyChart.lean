import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic

/-!
# QOU.MassTheory.GenerationOrderEnergyChart

The raw framing-corrected masses of the lepton words (`def:mass-identity`, convention D) are
`m = P/q^d` with

* electron `σ₁σ₂σ₁`: `P_e = (q²+1)(q⁴+1)`, `d = 6`;
* muon `σ₁⁴σ₂⁻¹`: `P_μ = (q²+1)(q⁸+q⁴−q²+1)`, `d = 12`;
* tau `σ₁⁶σ₂⁻¹`: `P_τ = (q²+1)(q⁴+1)(q⁸−q²+1)`, `d = 18`

(electron: `InvariantsBeyondMassTrace.mass3_electron`; muon and tau: probe
`probes/invariants_beyond_mass/mirror_bar.py`, and `MesonElectronMassCoincidence` for the `T(2,4)`,
`T(2,6)` classes). On the mass itself the order is wrong for `q > 1` (the raw muon is lighter
than the electron; audit §11). In the **energy chart** `U = −q ∂_q log m = d − q P′/P` the order
is right at every `q ≥ 1`:

  `U(e) < U(μ) < U(τ)`.

At `q = 1` the values are `3, 6, 9 = 3·lk`; as `q → ∞` they tend to `0, 2, 4`. The proof writes
`U(μ) − U(e) = 2(q²+1)² N₁/(P_e P_μ)` and `U(τ) − U(μ) = 2(q²+1)² N₂/(P_μ P_τ)` and shows that
`N₁, N₂, P_e, P_μ, P_τ` have all coefficients positive in `t = q − 1`. No measured value enters.

Audit: `docs/audits/2026-12-04-invariants-beyond-mass-trace.md` §12.
-/

open Polynomial

namespace QOU.MassTheory.GenerationOrderEnergyChart

noncomputable def Pe : ℝ[X] := (X ^ 2 + 1) * (X ^ 4 + 1)
noncomputable def Pmu : ℝ[X] := (X ^ 2 + 1) * (X ^ 8 + X ^ 4 - X ^ 2 + 1)

/-- Energy chart `U = −q ∂_q log m` for `m = P/q^d`: `U(q) = d − q P′(q)/P(q)`. -/
noncomputable def U (P : ℝ[X]) (d : ℝ) (x : ℝ) : ℝ :=
  d - x * (derivative P).eval x / P.eval x

def N1 (x : ℝ) : ℝ := x ^ 12 + 2 * x ^ 8 - 4 * x ^ 6 + 6 * x ^ 4 - 2 * x ^ 2 + 3

theorem U_mu_sub_U_e (x : ℝ) (h1 : Pe.eval x ≠ 0) (h2 : Pmu.eval x ≠ 0) :
    U Pmu 12 x - U Pe 6 x = 2 * (x ^ 2 + 1) ^ 2 * N1 x / (Pe.eval x * Pmu.eval x) := by
  simp only [Pe, Pmu] at h1 h2 ⊢
  simp only [U, N1, derivative_mul, derivative_add, derivative_sub, derivative_X_pow,
    derivative_one, eval_mul, eval_add, eval_sub, eval_pow, eval_X, eval_one, eval_zero,
    eval_natCast, map_natCast] at h1 h2 ⊢
  obtain ⟨ha, hb⟩ := mul_ne_zero_iff.mp h1
  obtain ⟨-, hc⟩ := mul_ne_zero_iff.mp h2
  have hc' : 1 - x ^ 2 + x ^ 4 + x ^ 8 ≠ 0 := by convert hc using 1; ring
  field_simp
  ring_nf
  field_simp
  ring


noncomputable def Ptau : ℝ[X] := (X ^ 2 + 1) * (X ^ 4 + 1) * (X ^ 8 - X ^ 2 + 1)

def N2 (x : ℝ) : ℝ := x ^ 20 + 2 * x ^ 16 - 2 * x ^ 14 + 3 * x ^ 12 - 8 * x ^ 10 + 10 * x ^ 8
  - 6 * x ^ 6 + 9 * x ^ 4 - 6 * x ^ 2 + 3

theorem U_eq (P : ℝ[X]) (d x : ℝ) (h : P.eval x ≠ 0) :
    U P d x = (d * P.eval x - x * (derivative P).eval x) / P.eval x := by
  rw [U, eq_div_iff h, sub_mul, div_mul_cancel₀ _ h]

theorem U_tau_sub_U_mu (x : ℝ) (h1 : Pmu.eval x ≠ 0) (h2 : Ptau.eval x ≠ 0) :
    U Ptau 18 x - U Pmu 12 x = 2 * (x ^ 2 + 1) ^ 2 * N2 x / (Pmu.eval x * Ptau.eval x) := by
  rw [U_eq _ _ _ h2, U_eq _ _ _ h1, div_sub_div _ _ h2 h1, div_eq_div_iff (mul_ne_zero h2 h1)
    (mul_ne_zero h1 h2)]
  simp only [Pmu, Ptau, N2, derivative_mul, derivative_add, derivative_sub, derivative_X_pow,
    derivative_one, eval_mul, eval_add, eval_sub, eval_pow, eval_X, eval_one, eval_zero,
    eval_natCast, map_natCast]
  ring

/-- Positivity of the factors for `x = 1 + t`, `t ≥ 0`. -/
theorem evals_pos (t : ℝ) (ht : 0 ≤ t) :
    0 < Pe.eval (1 + t) ∧ 0 < Pmu.eval (1 + t) ∧ 0 < Ptau.eval (1 + t) ∧
      0 < N1 (1 + t) ∧ 0 < N2 (1 + t) := by
  have e1 : (1 + t) ^ 8 + (1 + t) ^ 4 - (1 + t) ^ 2 + 1 = 2 + 10 * t + 33 * t ^ 2 + 60 * t ^ 3
      + 71 * t ^ 4 + 56 * t ^ 5 + 28 * t ^ 6 + 8 * t ^ 7 + t ^ 8 := by ring
  have e2 : (1 + t) ^ 8 - (1 + t) ^ 2 + 1 = 1 + 6 * t + 27 * t ^ 2 + 56 * t ^ 3 + 70 * t ^ 4
      + 56 * t ^ 5 + 28 * t ^ 6 + 8 * t ^ 7 + t ^ 8 := by ring
  have e3 : N1 (1 + t) = 6 + 24 * t + 96 * t ^ 2 + 276 * t ^ 3 + 581 * t ^ 4 + 880 * t ^ 5
      + 976 * t ^ 6 + 808 * t ^ 7 + 497 * t ^ 8 + 220 * t ^ 9 + 66 * t ^ 10 + 12 * t ^ 11
      + t ^ 12 := by simp only [N1]; ring
  have e4 : N2 (1 + t) = 6 + 48 * t + 324 * t ^ 2 + 1708 * t ^ 3 + 6907 * t ^ 4
      + 21120 * t ^ 5 + 50136 * t ^ 6 + 95032 * t ^ 7 + 146839 * t ^ 8 + 187416 * t ^ 9
      + 198960 * t ^ 10 + 176004 * t ^ 11 + 129431 * t ^ 12 + 78612 * t ^ 13
      + 38998 * t ^ 14 + 15536 * t ^ 15 + 4847 * t ^ 16 + 1140 * t ^ 17 + 190 * t ^ 18
      + 20 * t ^ 19 + t ^ 20 := by simp only [N2]; ring
  simp only [Pe, Pmu, Ptau, eval_mul, eval_add, eval_sub, eval_pow, eval_X, eval_one]
  rw [e1, e2, e3, e4]
  refine ⟨by positivity, by positivity, by positivity, by positivity, by positivity⟩

/-- **Generation ordering in the energy chart.** For every `q ≥ 1`,
`U(e) < U(μ) < U(τ)`, where `U = −q ∂_q log m` and `m = P/q^d` is the framing-corrected
mass of the lepton word. -/
theorem U_generation_order (x : ℝ) (hx : 1 ≤ x) :
    U Pe 6 x < U Pmu 12 x ∧ U Pmu 12 x < U Ptau 18 x := by
  obtain ⟨t, ht, rfl⟩ : ∃ t : ℝ, 0 ≤ t ∧ x = 1 + t := ⟨x - 1, by linarith, by ring⟩
  obtain ⟨hA, hB, hC, hN1, hN2⟩ := evals_pos t ht
  constructor
  · have := U_mu_sub_U_e (1 + t) hA.ne' hB.ne'
    have hpos : 0 < 2 * ((1 + t) ^ 2 + 1) ^ 2 * N1 (1 + t) / (Pe.eval (1 + t) * Pmu.eval (1 + t)) := by
      positivity
    linarith
  · have := U_tau_sub_U_mu (1 + t) hB.ne' hC.ne'
    have hpos : 0 < 2 * ((1 + t) ^ 2 + 1) ^ 2 * N2 (1 + t) / (Pmu.eval (1 + t) * Ptau.eval (1 + t)) := by
      positivity
    linarith

end QOU.MassTheory.GenerationOrderEnergyChart
