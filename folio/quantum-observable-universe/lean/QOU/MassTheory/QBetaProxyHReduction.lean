import Mathlib.Algebra.Group.Invertible.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.Core.QStep

/-!
# QOU.Mass.QBetaProxyHReduction — the CAL-2 proxy `1/h`-scale exact reduction

Formalize-first result behind the deuteron "`1/h` scale" probe
(`computations/probes/probe_d_qbeta_h_invariant.py`, part (i); audit
`docs/audits/2026-07-03-deuteron-from-scratch-error-ledger.md`).

With the bandwidth `h = q − q⁻¹`, the categorical scale `E₀ = 1/(q(q−1))`
(in `m_e` units, cheat-sheet step 11), and the CAL-2 proxy closed form
`Q_β = m_e·|q²−2q−1|(q+1)/(2q³)` — whose numerator resolves to
`2q − q² + 1` on the substrate branch `1 < q < 1+√2` — the following is an
**algebraic identity in the fraction field** (sympy-proved in ℚ(q); here
proved over a generic `[CommRing R]` per AGENTS.md §7c, no `ℝ`-specific
construct):

```
  Q_β_proxy = E₀ · h · (2 − h) / 2        ⟺        Q_β_proxy / h = E₀ · (2 − h)/2.
```

Structural reading (observation tier, not wired — Δ_λ gate): the mysterious
`1/h` binding scale is exactly `E₀` dressed by `(1 − h/2)`, the bar-average
of the smoothed crossing pair `{1, 1−h}` (from `σ⁻¹ = σ − h`) at the
deuteron's single p–n interface.

-- Ref: [leitner2026] quantum-observable-universe — CAL-2 proxy cheat-sheet (step 11)
-/

namespace QOU.Mass.QBetaProxyHReduction

variable {R : Type*} [CommRing R] [Invertible (2 : R)]

/-- The bandwidth `h = q − q⁻¹` (`q : Rˣ`). -/
def hOf (q : Rˣ) : R := QStep.stepTwo (q : R) (↑q⁻¹ : R)

/-- The categorical scale `E₀ = 1/(q(q−1))` (in `m_e` units), for `q1 : Rˣ` witnessing `q − 1`. -/
def E0 (q q1 : Rˣ) : R := (↑q⁻¹ : R) * (↑q1⁻¹ : R)

/-- The CAL-2 proxy `Q_β` closed form `(2q − q² + 1)(q + 1)/(2q³)`, in `m_e` units. -/
def QbetaProxy (q : Rˣ) : R :=
  (2 * (q : R) - (q : R) ^ 2 + 1) * ((q : R) + 1) * ⅟(2 : R) * (↑q⁻¹ : R) ^ 3

/-- **Exact reduction over `[CommRing R] [Invertible (2 : R)]`.** -/
theorem qbeta_proxy_eq_E0_h_reduction (q q1 : Rˣ) (hq1 : (q1 : R) = (q : R) - 1) :
    QbetaProxy q = E0 q q1 * hOf q * (2 - hOf q) * ⅟(2 : R) := by
  unfold QbetaProxy E0 hOf QStep.stepTwo
  have h1 : (q : R) - (↑q⁻¹ : R) = ((q : R) - 1) * ((q : R) + 1) * (↑q⁻¹ : R) := by
    linear_combination -(q : R) * q.mul_inv
  have h2 : 2 - ((q : R) - (↑q⁻¹ : R)) = (2 * (q : R) - (q : R) ^ 2 + 1) * (↑q⁻¹ : R) := by
    linear_combination ((q : R) - 2) * q.mul_inv
  rw [h2, h1, ← hq1]
  calc (2 * (q : R) - (q : R) ^ 2 + 1) * ((q : R) + 1) * ⅟(2 : R) * (↑q⁻¹ : R) ^ 3
      = ((↑q1⁻¹ : R) * (q1 : R)) *
          ((2 * (q : R) - (q : R) ^ 2 + 1) * ((q : R) + 1) * ⅟(2 : R) * (↑q⁻¹ : R) ^ 3) := by
        rw [q1.inv_mul, one_mul]
    _ = (↑q⁻¹ : R) * (↑q1⁻¹ : R) * ((q1 : R) * ((q : R) + 1) * (↑q⁻¹ : R)) *
          ((2 * (q : R) - (q : R) ^ 2 + 1) * (↑q⁻¹ : R)) * ⅟(2 : R) := by ring

/-- **Scale form.** Multiplying by `h⁻¹` (`h : Rˣ` witnessing `hOf q`): the `1/h`-scale is
    `E₀·(2−h)/2`. -/
theorem qbeta_proxy_over_h_eq_E0_reduction (q q1 h : Rˣ)
    (hq1 : (q1 : R) = (q : R) - 1) (hh : (h : R) = hOf q) :
    QbetaProxy q * (↑h⁻¹ : R) = E0 q q1 * (2 - hOf q) * ⅟(2 : R) := by
  rw [qbeta_proxy_eq_E0_h_reduction q q1 hq1, ← hh]
  calc E0 q q1 * (h : R) * (2 - (h : R)) * ⅟(2 : R) * (↑h⁻¹ : R)
      = E0 q q1 * (2 - (h : R)) * ⅟(2 : R) * ((h : R) * (↑h⁻¹ : R)) := by ring
    _ = E0 q q1 * (2 - (h : R)) * ⅟(2 : R) := by rw [h.mul_inv, mul_one]

end QOU.Mass.QBetaProxyHReduction
