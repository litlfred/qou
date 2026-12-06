import QOU.Core.ThetaStep
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.ModularForms.JacobiTheta.OneVariable

/-!
# QOU.Transcendental.Bridges.Exponential.Theta — `jacobiTheta` names the theta cut

Owner, 2026-12-04 (Carl, tnz1 thread, remaining card options θ / Φ_b): the naming
bridge for the one-variable Jacobi theta function. Mathlib's
`jacobiTheta τ = Σ_{n∈ℤ} exp(πi n² τ)` is written in the variable `τ`; on cuts
the natural variable is the **nome** `q = exp(πiτ)`. For a rational nome
`0 < q < 1` put `τ_q = i·(−log q)/π` (so `exp(πiτ_q) = q`). Then

  `jacobiTheta τ_q = value (thetaStep q)` (`jacobiTheta_eq_value`),

the real point of the located cut of `1 + 2 Σ_{k<n} q^{(k+1)²}`
(`QOU.Core.ThetaStep`).

Family. Theta is a q-series of exponential type in `τ`, so it sits in the
**exponential family** (`Bridges/Exponential/`), governed by Schanuel's
conjecture. The proved case is Nesterenko's theorem (1996): `θ(q)` is
transcendental for every algebraic `0 < |q| < 1`. Neither is used here. At CM points `τ` the
values are Γ-values (Chowla–Selberg; e.g. `θ(e^{−π}) = π^{1/4}/Γ(3/4)`), the
Rohrlich–Lang family. That is a *different* nome, `e^{−π}`, never rational.

The modular transformation `θ(−1/τ) = (−iτ)^{1/2} θ(τ)` (Mathlib
`jacobiTheta_S_smul`) is Poisson summation, a T3 step. It changes the nome
`e^{−πt} ↦ e^{−π/t}`, so it never relates two rational cuts. The algebraic side
of theta is lacunarity (`QOU.Core.ThetaStep.halfTheta_not_rational`).

Only another bridge or the root imports this file.

Archimedean step: T2 jacobiTheta_eq_value

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Exponential.Theta

open QOU.Core.ThetaStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset Complex
open Real (pi)
open scoped Real

/-- The upper-half-plane point with nome `q`: `τ_q = i·(−log q)/π`. -/
noncomputable def tauOfNome (q : ℝ) : ℂ := I * ((-Real.log q / Real.pi : ℝ) : ℂ)

theorem im_tauOfNome {q : ℝ} (h0 : 0 < q) (h1 : q < 1) : 0 < (tauOfNome q).im := by
  rw [tauOfNome, mul_comm, Complex.mul_I_im, Complex.ofReal_re]
  exact div_pos (neg_pos.mpr (Real.log_neg h0 h1)) Real.pi_pos

/-- The theta term at `τ_q` is the real power `q^{n²}`. -/
theorem cexp_term {q : ℝ} (h0 : 0 < q) (n : ℕ) :
    cexp (π * I * ((n : ℂ) + 1) ^ 2 * tauOfNome q) = ((q ^ ((n + 1) ^ 2) : ℝ) : ℂ) := by
  have hπ : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  have : π * I * ((n : ℂ) + 1) ^ 2 * tauOfNome q
      = (((n + 1) ^ 2 : ℕ) : ℂ) * (Real.log q : ℂ) := by
    rw [tauOfNome]
    push_cast
    field_simp
    rw [I_sq]
    ring
  rw [this, ← Complex.ofReal_natCast, ← Complex.ofReal_mul, ← Complex.ofReal_exp,
    ← Real.log_pow, Real.exp_log (pow_pos h0 _)]

/-- **Bridge.** For a rational nome `0 < q < 1`, Mathlib's `jacobiTheta` at
`τ_q` is the value of the theta cut `thetaStep q`. -/
theorem jacobiTheta_eq_value (q : ℚ) (h0 : 0 < q) (h1 : q < 1) :
    jacobiTheta (tauOfNome q) = (value (thetaStep q h0.le h1) : ℂ) := by
  have h0' : (0 : ℝ) < q := by exact_mod_cast h0
  have h1' : (q : ℝ) < 1 := by exact_mod_cast h1
  -- the real series `Σ q^{(k+1)²}`
  have hsum : Summable fun k : ℕ => (q : ℝ) ^ ((k + 1) ^ 2) := by
    refine Summable.of_nonneg_of_le (fun k => pow_nonneg h0'.le _) (fun k => ?_)
      (summable_geometric_of_lt_one h0'.le h1')
    exact pow_le_pow_of_le_one h0'.le h1'.le (by nlinarith)
  set S := ∑' k : ℕ, (q : ℝ) ^ ((k + 1) ^ 2)
  -- the cut's value is `1 + 2S`
  have hv : value (thetaStep q h0.le h1) = 1 + 2 * S := by
    have h2 := tendsto_realise (thetaStep q h0.le h1)
    have h3 : (fun n => ((thetaStep q h0.le h1).realStage n : ℝ)) =
        fun n => 1 + 2 * ∑ k ∈ range n, (q : ℝ) ^ ((k + 1) ^ 2) := by
      funext n
      rw [thetaStep_realStage, Finset.mul_sum]
      push_cast
      rfl
    rw [h3] at h2
    have h4 := (hsum.hasSum.tendsto_sum_nat.const_mul 2).const_add 1
    exact tendsto_nhds_unique h2 h4
  rw [hv, jacobiTheta_eq_tsum_nat (im_tauOfNome h0' h1')]
  simp_rw [cexp_term h0']
  simp only [S, Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_one, Complex.ofReal_ofNat,
    Complex.ofReal_tsum]

end QOU.Transcendental.Bridges.Exponential.Theta
