import Mathlib.LinearAlgebra.Prod
import QOU.Core.ModularSlotWeight
import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.DeltaEqDeltaB3

/-!
# The Form C slot as a KMS trace, and its modular eigenvalue

Owner, 2026-12-13: "write the slot as a KMS trace in Lean, and then check whether it is a
modular eigenvalue".

Under the premise `DiracZeroModeLine` the slot is the line's Bose sum shifted by the Reeb gap
`2 log q`. This file shows the shift is the insertion of a modular weight:

* `kms_shift_eq_modular`: `exp(−N(E + 2 log q)) = λᴺ · exp(−N E)` with `λ = q⁻²`.
* `slot_kms_trace`: the slot is `(2π)⁻¹ Σₙ n⁻¹ (1 − λⁿ) ωₙ(1)` where
  `ωₙ(1) = w² ∫ exp(−n E)` is the Gibbs (KMS) weight of the `n`-fold winding sector. So each
  winding sector contributes its Gibbs trace times `1 − λⁿ`.
* `slot_modular_spectral`: `δ = Σₙ (1 − λⁿ)/n³ = Li₃(1) − Li₃(λ)`, and `λ` is the modular
  eigenvalue of one winding: `K F = λ F K` for `K = diag(q, q⁻¹)`, `F = E₂₁`
  (`quantumK_modular_end`; the
  weight relations are in `QOU.Core.ModularSlotWeight`).

**Answer to the owner's question.** The per-winding weight `q⁻²` is a modular eigenvalue, and the
`n`-winding weight is its `n`-th power. The slot `δ` itself is not an eigenvalue: it is a spectral
sum over the winding eigenvalues `λⁿ`, the difference of `Li₃` at the eigenvalue `1` of the
diagonal units and at `λ`. This identifies the weight, not the premise: why the slot is a
thermal Bose sum with `1/n` and `(2π)⁻¹` stays the open part of `DiracZeroModeLine`.

Archimedean step: T2 slot_kms_trace
-/

set_option autoImplicit false

namespace QOU.Transcendental.Realisation.ModularSlotRealisation

open Real MeasureTheory
open QOU.Archimedean.FormCMasslessBoseLine
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Core.ModularSlotWeight

section EndForm

variable {R : Type*} [CommRing R]

/-- Gibbs density `D = diag(a, b)` on the fibre `R × R`, as an endomorphism. -/
def gibbsDensity (a b : R) : Module.End R (R × R) :=
  (a • LinearMap.fst R R R).prod (b • LinearMap.snd R R R)

/-- One winding `W`: `e₁ ↦ e₂`, `e₂ ↦ 0`. -/
def windUp : Module.End R (R × R) := (0 : R × R →ₗ[R] R).prod (LinearMap.fst R R R)

/-- The reverse winding `W*`: `e₂ ↦ e₁`, `e₁ ↦ 0`. -/
def windDown : Module.End R (R × R) := (LinearMap.snd R R R).prod (0 : R × R →ₗ[R] R)

/-- The Gibbs functional `ω(x) = tr(D x)`, read off the standard basis. -/
def gibbsTrace (a b : R) (x : Module.End R (R × R)) : R :=
  a * (x (1, 0)).1 + b * (x (0, 1)).2

/-- **Modular eigenvector.** Under the Markov condition, `D W = qi² (W D)`. -/
theorem markov_modular_eigen_end {q qi a b : R} (hq : q * qi = 1)
    (hs : a * q = b * q + a * (q - qi)) :
    gibbsDensity a b * windUp = qi ^ 2 • (windUp * gibbsDensity a b) := by
  have hb := markov_forces_modular_eigen hq hs
  ext <;> simp [gibbsDensity, windUp, hb]

/-- **KMS condition for the winding pair:** `ω(W W*) = qi² · ω(W* W)`. -/
theorem markov_kms_winding {q qi a b : R} (hq : q * qi = 1)
    (hs : a * q = b * q + a * (q - qi)) :
    gibbsTrace a b (windUp * windDown) = qi ^ 2 * gibbsTrace a b (windDown * windUp) := by
  have hb := markov_forces_modular_eigen hq hs
  simp [gibbsTrace, windUp, windDown, hb]

/-- **Option B:** `K F = qi² F K` for `K = diag(q, qi)`, `F = W`. -/
theorem quantumK_modular_end {q qi : R} (hq : q * qi = 1) :
    gibbsDensity q qi * windUp = qi ^ 2 • (windUp * gibbsDensity q qi) := by
  have hb := quantumK_modular hq
  ext <;> simp [gibbsDensity, windUp]
  linear_combination hb

end EndForm

/-- The modular eigenvalue of one winding, `λ = q⁻²`. -/
noncomputable def modularEigen (q : ℝ) : ℝ := (q ^ 2)⁻¹

/-- **The Reeb-gap shift is the modular weight.** -/
theorem kms_shift_eq_modular {q : ℝ} (hq : 0 < q) (N : ℕ) (E : ℝ) :
    exp (-((N : ℝ) * (E + 2 * Real.log q))) = modularEigen q ^ N * exp (-((N : ℝ) * E)) := by
  have h2 : exp (-(2 * Real.log q)) = modularEigen q := by
    rw [Real.exp_neg, show 2 * Real.log q = Real.log (q ^ 2) by
      rw [Real.log_pow]; push_cast; ring, Real.exp_log (by positivity), modularEigen]
  rw [← h2, ← Real.exp_nat_mul, ← Real.exp_add]
  congr 1; ring

/-- **The slot as a KMS trace over winding sectors.** -/
theorem slot_kms_trace {q delta w : ℝ} {energy : ℝ × ℝ → ℝ}
    [h : DiracZeroModeLine q delta w energy] :
    delta = (2 * π)⁻¹ * ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) *
      ((1 - modularEigen q ^ (n + 1)) *
        (w ^ 2 * ∫ p : ℝ × ℝ, exp (-(((n + 1 : ℕ) : ℝ) * energy p)))) := by
  rw [h.slot_eq]
  congr 2
  funext n
  congr 1
  have hpt : (fun p : ℝ × ℝ => exp (-(((n + 1 : ℕ) : ℝ) * energy p)) -
      exp (-(((n + 1 : ℕ) : ℝ) * (energy p + 2 * Real.log q)))) =
      fun p => (1 - modularEigen q ^ (n + 1)) * exp (-(((n + 1 : ℕ) : ℝ) * energy p)) := by
    funext p
    rw [kms_shift_eq_modular h.q_pos]
    ring
  rw [hpt, integral_const_mul]
  ring

/-- **The slot is a spectral sum over the modular eigenvalue of one winding.** -/
theorem slot_modular_spectral {q delta w : ℝ} {energy : ℝ × ℝ → ℝ}
    [h : DiracZeroModeLine q delta w energy] :
    delta = ∑' n : ℕ, (1 - modularEigen q ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3 ∧
      gibbsDensity q q⁻¹ * windUp = modularEigen q • (windUp * gibbsDensity q q⁻¹) := by
  have hq := h.q_pos
  refine ⟨delta_eq_deltaB3 (q := q) (w := w) (energy := energy), ?_⟩
  have hK := quantumK_modular_end (R := ℝ) (q := q) (qi := q⁻¹) (mul_inv_cancel₀ hq.ne')
  rwa [inv_pow] at hK

end QOU.Transcendental.Realisation.ModularSlotRealisation
