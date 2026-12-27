import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.FluidDynamics.DECNavierStokes

/-!
# QOU.FluidDynamics.q_ns_alpha_dissipation_bound — the exponent `α` of Part A
# is bounded below by `1` exactly when the energy loss does not vanish

Bean `qou-d2tt` (item 5 of `qou-innq`: the true `α` from the q-NS spectrum).
Owner ruling 2026-11-27: Part A holds its data fixed in the **substrate** layer,
so `q → 1⁺` is a vanishing-viscosity limit `ν_q = (1 − q⁻¹)/2 → 0`.

Part A asks whether `Ω_max(q) ~ (q − 1)^{−α}`. The corpus records two values,
`α = 1` (dissipation closure) and `α = 4/3` (Kolmogorov closure), both heuristic
(`p2-critical-exponent`). This file replaces the dissipation closure by a theorem.
It uses only the energy **equality** `E(T) + 2ν ∫₀ᵀ Ω = E(0)`. That equality is
exact for the semi-discrete q-NS system (`energy_equality` in `DECNavierStokes`),
because the nonlinear term conserves energy. It therefore holds **with** triad
transfer between modes, unlike the per-mode law `modal_inequality` that makes
Part A false (`q_ns_enstrophy_order_parameter`).

## Contents

* `sup_ge_energy_loss` — the mean-value bound
  `sup_{[0,T]} Ω ≥ (E(0) − E(T)) / (2νT)`.
* `sup_ge_energy_loss_nuQ` — at `ν = ν_q`, `sup Ω ≥ δ / ((q − 1) T)` whenever
  the energy loss on `[0, T]` is at least `δ`.
* `alpha_ge_one_of_anomaly` — if the energy loss on a fixed window `[0, T]` stays
  `≥ δ > 0` for every `q ∈ (1, q₀]`, then `(q − 1) · Ω_max(q) ≥ δ / T`, i.e.
  `α ≥ 1`. The dissipation-closure value is the lower edge of what a
  non-vanishing energy loss (a dissipation anomaly) forces.
* `balance_witness` — the hypotheses are consistent: a constant enstrophy with the
  matching energy loss satisfies them, and the bound is attained.

## What this does not show

It does not show that the energy loss stays bounded below as `q → 1⁺`; that is the
dissipation-anomaly question, and it is open. For the linear Stokes family with
`q`-independent data the loss tends to `0`, consistent with Part A failing there.
No upper bound on `α` follows, so the Kolmogorov value `4/3` is neither confirmed
nor excluded. No empirical value enters any proof.

Archimedean step: T3 `sup_ge_energy_loss`. The remaining 3 statement(s) of this file are one per module in the `q_ns_alpha_dissipation_bound/` chain; import `QOU.Transcendental.FluidDynamics.q_ns_alpha_dissipation_bound.BalanceWitness` for all of them.

-/

namespace QOU.FluidDynamics.QNsAlphaDissipationBound

open MeasureTheory intervalIntegral

/-- Mean-value bound from the energy equality: if `E(T) + 2ν ∫₀ᵀ Ω = E(0)` and
`Ω ≤ M` on `[0, T]`, then `(E(0) − E(T)) / (2νT) ≤ M`. -/
theorem sup_ge_energy_loss {Ω : ℝ → ℝ} {T ν E₀ E_T M : ℝ} (hT : 0 < T) (hν : 0 < ν)
    (hint : IntervalIntegrable Ω volume 0 T)
    (hbal : E_T + 2 * ν * (∫ t in (0 : ℝ)..T, Ω t) = E₀)
    (hM : ∀ t ∈ Set.Icc (0 : ℝ) T, Ω t ≤ M) :
    (E₀ - E_T) / (2 * ν * T) ≤ M := by
  have hle : (∫ t in (0 : ℝ)..T, Ω t) ≤ ∫ _ in (0 : ℝ)..T, M :=
    integral_mono_on hT.le hint intervalIntegrable_const hM
  rw [intervalIntegral.integral_const, smul_eq_mul, sub_zero] at hle
  rw [div_le_iff₀ (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_left hle (by positivity : (0 : ℝ) ≤ 2 * ν)]

/-- `2 ν_q = (q − 1)/q`, with `ν_q = (1 − q⁻¹)·2⁻¹`. -/
theorem two_nuQ (q : ℝ) (hq : q ≠ 0) : 2 * QOU.FluidDynamics.DEC.nuQ q⁻¹ 2⁻¹ = (q - 1) / q := by
  unfold QOU.FluidDynamics.DEC.nuQ
  field_simp


end QOU.FluidDynamics.QNsAlphaDissipationBound
