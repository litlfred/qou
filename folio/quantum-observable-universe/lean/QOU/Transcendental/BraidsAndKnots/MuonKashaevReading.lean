/-
Copyright (c) 2026 litlfred. All rights reserved.

# The muon carrier as the leading saddle of the 4₁ Kashaev series

Bean `qou-6gf9` (lepton self-energy front, owner 2026-11-20).
Audit: `docs/audits/2026-11-20-lepton-self-energy-front.md`.
Probe: `computations/probes/mu_kashaev_reading_probe.py`.

## The question

The CAL-2 relation `m_μ/m_e = Vol(4₁)/ℏ_q²` (with `ℏ_q = 1 − q⁻¹`) is
described in the corpus as "the Kashaev limit". If that is meant literally,
the relation is the **leading term** of the 4₁ Kashaev asymptotic series and
its first correction is **fixed by that series** — no free coefficient. This
file states what "literally" forces and proves what the forced correction does.

## The series (literature, cited — not proved here)

Andersen–Hansen (quoted in the held source `[murakami-h2011]` Thm 1.2):

  `J_N(4₁; e^{2πi/N}) ∼ 3^{-1/4} · N^{3/2} · exp(N·Vol(4₁)/2π)`,

with twisted Reidemeister torsion `2/√−3` and Chern–Simons invariant
`i·Vol(4₁)` (so `CS(4₁) = 0`: no phase term). The full Ohtsuki expansion is

  `log J_N = N·Vol/2π + (3/2)·log N − (1/4)·log 3 + Σ_{n ≥ 1} κ_n / N^n`,

with the corpus's exact identifications (`2026-07-12-ohtsuki-higher-rungs-exact`,
numerically exact, 19–36 digits; **not** Lean-proved):
`κ₁ = 11√3π/108`, `κ₂ = 2π²/27`, `κ₃ = 1081√3π³/21870`, `κ₄ = 98π⁴/729`,
`κ₅ = 110011√3π⁵/688905`.

## What this file proves (sorry-free)

1. `leading_match_forces_hbar_sq` (any commutative ring, in `QOU.Core.KashaevLevelProduct`;
   over a field the units are the non-zero hypotheses): matching the leading
   term `Vol/ℏ_K` of the Kashaev exponent to `Vol/ℏ_q²` forces
   `ℏ_K = ℏ_q²` — the reading is not free. (With `ℏ_K = ℏ_q` the leading term
   would be `Vol/ℏ_q ≈ 20.5`, not `≈ 206.8`.)
2. `kashaevTrunc_sub_leading_ge`: for `N ≥ 1` and non-negative rungs, every
   finite truncation exceeds the leading term by at least the one-loop piece
   `(3/2)·log N + c₀`.
3. `one_loop_4_1_gt`: for the 4₁ constant `c₀ = −(1/4)·log 3` and `N ≥ 2`,
   the one-loop piece exceeds `log 2 > 0.693`; `two_thirds_lt_one_loop_4_1`.
4. `kappa_4_1_nonneg`: the five identified Ohtsuki rungs are positive.
5. `kashaev_reading_excluded` (capstone): if the measured ratio `r` lies
   **below** `Vol/ℏ_q²` — which is the measured sign of the μ–p residual at
   the proton pin (+211 ppb high) — then **no** finite truncation of the 4₁
   series with non-negative rungs can equal `r`; and the gap is at least
   `2/3` in absolute units (`kashaev_reading_gap`).

## Scope

(b) relative to the stated class: "`m_μ/m_e` is a finite truncation of the
4₁ Kashaev log-series at `N = 2π/ℏ_q²`, with non-negative Ohtsuki rungs".
Named invariant: the sign of the one-loop term (`log 3 < 6·log 2`). The
measured sign of the residual enters as the hypothesis `hr`, not as a fact
proved here. For the actual 4₁ rungs the hypothesis `hκ` is discharged at
`m ≤ 5` by `kappa_4_1_nonneg`; beyond `m = 5` it is carried (κ₆ is measured
positive, unproved).

Not covered: readings in which the relation is *not* the Kashaev exponent
(multiplicative-amplitude readings are covered by the monomial order window in
`MuPCarrierOrderWindow.lean`), and evaluations off the root of unity (the
Murakami `ξ = 2πi + u` deformation, `[murakami-h2011]` Thm 1.3).

Archimedean step: T2 kashaev_reading_excluded (the truncated Kashaev series excludes the muon reading).

Archimedean step: T3 `leading_term_eq`. The remaining 8 statement(s) of this file are one per module in the `MuonKashaevReading/` chain; import `QOU.Transcendental.BraidsAndKnots.MuonKashaevReading.KashaevReadingExcluded41` for all of them.
-/
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Complex.ExponentialBounds
import QOU.Core.KashaevLevelProduct

namespace QOU.BraidKnot.MuonKashaev

open Real Finset

/-! ## §1  Generic: the leading-term identification is forced -/

-- `leading_match_forces_hbar_sq` lives in `QOU.Core.KashaevLevelProduct` (any field).
export QOU.Core.KashaevLevelProduct (leading_match_forces_hbar_sq)

/-- With `N := 2π/ℏ_K`, the Kashaev leading term `N·V/(2π)` is `V/ℏ_K`. -/
theorem leading_term_eq {V hK : ℝ} (hK0 : hK ≠ 0) :
    (2 * π / hK) * V / (2 * π) = V / hK := by
  have : (2 * π) ≠ 0 := by positivity
  field_simp

/-! ## §2  The truncated 4₁ Kashaev log-series -/

/-- Finite truncation at order `m` of the Kashaev log-series
`N·V/2π + (3/2)·log N + c₀ + Σ_{n=1}^{m} κ_n / N^n`. -/
noncomputable def kashaevTrunc (V c0 : ℝ) (κ : ℕ → ℝ) (m : ℕ) (N : ℝ) : ℝ :=
  N * V / (2 * π) + 3 / 2 * Real.log N + c0 + ∑ n ∈ Icc 1 m, κ n / N ^ n

/-- The 4₁ one-loop constant `c₀ = log 3^{-1/4} = −(1/4)·log 3`
(Andersen–Hansen prefactor). -/
noncomputable def c0_4_1 : ℝ := -(Real.log 3) / 4

/-! ## §3  The identified 4₁ Ohtsuki rungs are positive -/

/-- The five identified 4₁ Ohtsuki rungs (corpus PSLQ identifications,
19–40 confirmed digits: κ₁–κ₄ in `2026-07-12-ohtsuki-higher-rungs-exact`, κ₅ in
`2026-07-12-kappa5-exact-identification`). Zero beyond `n = 5` (κ₆ ≈ 676.9 is
measured positive but has no closed form; it is not entered here). -/
noncomputable def kappa_4_1 : ℕ → ℝ
  | 1 => 11 * Real.sqrt 3 * π / 108
  | 2 => 2 * π ^ 2 / 27
  | 3 => 1081 * Real.sqrt 3 * π ^ 3 / 21870
  | 4 => 98 * π ^ 4 / 729
  | 5 => 110011 * Real.sqrt 3 * π ^ 5 / 688905
  | _ => 0

/-! ## §4  Capstone: the Kashaev reading of CAL-2 moves m_μ the wrong way -/

end QOU.BraidKnot.MuonKashaev
