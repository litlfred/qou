import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# QOU.Transcendental.Nuclear.WeylLevelLaw — the Weyl counting law for the single-particle levels (conjecture carrier)

Conjecture carrier for the curved Fermi-gas level law behind the discrete-ladder arms of the
heavy-drift audit (`docs/audits/2026-12-06-discrete-ladder-heavy-drift.md`, arms W0, W1, W2).
This file states the law as hypotheses and proves what follows from it. It contains no measured
value and no instance.

The class `WeylLevelLaw` says: for a nucleus with mass number `A` made of cells of total volume
`vol A` and outer-face area `area A`, the `j`-th single-particle level (counted from zero) is
`kappa * k^2` where the wave number `k = kmode A j > 0` solves the Weyl counting law

  `vol A * k^3 / (6 π²) + sigma * area A * k^2 / (16 π) = j + 1/2`,

with a boundary sign `sigma` (`1` for the natural / Neumann condition of the cochain Laplacian,
`-1` for a hard (Dirichlet) wall, `0` for the volume term alone). The boundary sign and the
volume and area functions are fields; which value `sigma` takes is NOT decided here (that is the
content of the complex-side argument in the audit, not of this file). The kinetic scale `kappa`
is a field; no value of it is used.

Proved from the class, with the base ring `ℝ` because the statement uses `π`, `k^3` and the
order (§7c: archimedean construct):

* `kmode_cubed_of_sigma_zero`: with `sigma = 0` the law is the pure volume law
  `k^3 = 6 π² (j + 1/2) / vol A`.

Archimedean step: T3 kmode_cubed_of_sigma_zero   volume law from the Weyl counting equation
-/

namespace QOU.Nuclear.WeylLaw

open Real

/-- **Conjecture (no instance).** The single-particle levels of a nucleus follow the Weyl counting
law with boundary sign `sigma`. Hypotheses only: the counting equation fixes each `kmode A j`
among the positive reals through the law, and the levels are `kappa * kmode^2`. -/
class WeylLevelLaw where
  /-- total cell volume at mass number `A` -/
  vol : ℕ → ℝ
  /-- total outer-face area at mass number `A` -/
  area : ℕ → ℝ
  /-- boundary sign (`1` natural, `-1` hard wall, `0` volume term only) -/
  sigma : ℝ
  /-- kinetic scale (a positive constant; its value is not used here) -/
  kappa : ℝ
  /-- wave number of the `j`-th level at mass number `A` -/
  kmode : ℕ → ℕ → ℝ
  /-- the `j`-th level -/
  level : ℕ → ℕ → ℝ
  vol_pos : ∀ A, 0 < vol A
  area_nonneg : ∀ A, 0 ≤ area A
  kappa_pos : 0 < kappa
  kmode_pos : ∀ A j, 0 < kmode A j
  /-- the Weyl counting law, level index counted from zero at count `j + 1/2` -/
  counting : ∀ A j, vol A * kmode A j ^ 3 / (6 * π ^ 2)
      + sigma * area A * kmode A j ^ 2 / (16 * π) = (j : ℝ) + 1 / 2
  level_eq : ∀ A j, level A j = kappa * kmode A j ^ 2

variable [L : WeylLevelLaw]

/-- With `sigma = 0` the law is the volume law `k^3 = 6 π² (j + 1/2) / vol`. -/
theorem kmode_cubed_of_sigma_zero (h : L.sigma = 0) (A j : ℕ) :
    L.kmode A j ^ 3 = 6 * π ^ 2 * ((j : ℝ) + 1 / 2) / L.vol A := by
  have hc := L.counting A j
  have hv := L.vol_pos A
  rw [h] at hc
  have hpi2 : (0 : ℝ) < 6 * π ^ 2 := by positivity
  have h1 : L.vol A * L.kmode A j ^ 3 / (6 * π ^ 2) = (j : ℝ) + 1 / 2 := by simpa using hc
  rw [div_eq_iff hpi2.ne'] at h1
  rw [eq_div_iff hv.ne']
  linarith

end QOU.Nuclear.WeylLaw
