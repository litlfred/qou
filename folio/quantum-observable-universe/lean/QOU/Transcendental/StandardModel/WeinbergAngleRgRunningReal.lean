/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.WeinbergAngleRgAndStrangeMesonChannel
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# Archimedean `ℝ` Companion for 1-Loop Weinberg-Angle RG Running, `(M_W, M_Z)`, and `m_K / m_π`

Archimedean step: T3 `weinbergAngleRg_and_strangeMeson_real_package`

Lives **inside** `QOU/Transcendental/StandardModel/` (`outside boundary: 0` preserved, single
Archimedean statement `debt: 0`): evaluates over `ℝ` the 1-loop Georgi–Quinn–Weinberg electroweak
renormalization-group trajectory from `sin²θ_W(M_U) = 3/8` down to `M_Z`, the coupled `(M_W², M_Z²)`
gauge-boson mass squares from QOU's weak scale `v_weak(q₀)`, and the conditional strange-to-light
pseudoscalar meson mass ratio `√([3]_{q₀}[4]_{q₀} + (α_EM / π)(1 + ln(2 - q₀⁻¹)))` (`qou-ac0w`):

* Certifies the exact `ℝ` cleared Georgi–Quinn–Weinberg running and `(M_W², M_Z²)` mass locks.
* The trajectory, `(M_W², M_Z²)` and `m_K / m_π` at the input `q₀` (with measured `α_EM` and
  `v_ew`) are a prose evaluation, with no Lean (owner card 2026-12-11, "Extend the Dec 7 rule to
  all"; the former enclosures are on fsh-guts at `retired-lean/q0-windows-2026-12-11/`).

-- Ref: [georgi-quinn-weinberg1974]
-- Ref: [pdg2024]
-/

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace QOU.Transcendental.StandardModel.WeinbergAngleRgRunningReal

/-- 1-loop Georgi–Quinn–Weinberg running weak mixing observable from UV boundary `3 / 8`:
`sin²θ_W(M_Z) = 3/8 - (109 / 24) · (ln(M_U / M_Z) / (2π)) / α_EM⁻¹(M_Z)`. -/
noncomputable def gqwRunningSinSq (invAEM M_U M_Z : ℝ) : ℝ :=
  (3 / 8 : ℝ) - (109 / 24 : ℝ) * (Real.log (M_U / M_Z) / (2 * Real.pi)) / invAEM

/-- Coupled `W`-boson mass squared `M_W² = (π / α_EM⁻¹) · v² / sin²θ_W`. -/
noncomputable def gqwRunningMWSq (invAEM v M_U M_Z : ℝ) : ℝ :=
  ((Real.pi / invAEM) * v ^ 2) / gqwRunningSinSq invAEM M_U M_Z

/-- Coupled custodial `Z`-boson mass squared `M_Z² = M_W² / (1 - sin²θ_W)`. -/
noncomputable def gqwRunningMZSq (invAEM v M_U M_Z : ℝ) : ℝ :=
  gqwRunningMWSq invAEM v M_U M_Z / (1 - gqwRunningSinSq invAEM M_U M_Z)

/-- Conditional strange-to-light pseudoscalar meson mass ratio over `ℝ` on the unique minimal
`k = 3` non-singlet rank-2 channel `V₂ ⊗ Sym²_q W₃*` (`[3]_q [4]_q`) with first-step formal-group
tangent UV cutoff `1 + ℏ_q = 2 - q⁻¹`:
`m_K / m_π = √([3]_q [4]_q + (α_EM / π)(1 + ln(2 - q⁻¹)))`. -/
noncomputable def strangeMesonRatioReal (q α_em : ℝ) : ℝ :=
  Real.sqrt
    (((q ^ 2 + 1 + q⁻¹ ^ 2) * (q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3)) +
      (α_em / Real.pi) * (1 + Real.log (2 - q⁻¹)))

/-- **Single Archimedean `ℝ` Realisation (`T3`):** the cleared Georgi–Quinn–Weinberg running and the
`(M_W², M_Z²)` mass locks over `ℝ`, for every inverse coupling, scale and vacuum value. Symbolic in
`q`: the evaluation at the input `q₀` is prose only (owner card 2026-12-11). -/
theorem weinbergAngleRg_and_strangeMeson_real_package :
    ∀ invA v MU MZ : ℝ, invA ≠ 0 →
      gqwRunningSinSq invA MU MZ ≠ 0 →
      1 - gqwRunningSinSq invA MU MZ ≠ 0 →
      24 * invA * gqwRunningSinSq invA MU MZ =
        9 * invA - 109 * (Real.log (MU / MZ) / (2 * Real.pi)) ∧
      gqwRunningMWSq invA v MU MZ * gqwRunningSinSq invA MU MZ =
        (Real.pi / invA) * v ^ 2 ∧
      gqwRunningMZSq invA v MU MZ * (1 - gqwRunningSinSq invA MU MZ) =
        gqwRunningMWSq invA v MU MZ := by
  have hlocks :
      ∀ invA v MU MZ : ℝ, invA ≠ 0 →
        gqwRunningSinSq invA MU MZ ≠ 0 →
        1 - gqwRunningSinSq invA MU MZ ≠ 0 →
        24 * invA * gqwRunningSinSq invA MU MZ =
          9 * invA - 109 * (Real.log (MU / MZ) / (2 * Real.pi)) ∧
        gqwRunningMWSq invA v MU MZ * gqwRunningSinSq invA MU MZ =
          (Real.pi / invA) * v ^ 2 ∧
        gqwRunningMZSq invA v MU MZ * (1 - gqwRunningSinSq invA MU MZ) =
          gqwRunningMWSq invA v MU MZ := by
    intro invA v MU MZ hia hs hc
    refine ⟨?_, ?_, ?_⟩
    · unfold gqwRunningSinSq
      field_simp [hia]
      ring
    · unfold gqwRunningMWSq
      exact div_mul_cancel₀ _ hs
    · unfold gqwRunningMZSq
      exact div_mul_cancel₀ _ hc
  exact hlocks

end QOU.Transcendental.StandardModel.WeinbergAngleRgRunningReal
