/-
  Proposed boundary term of the quantum pressure (rem:quantum-pressure-remark).

  `boundaryPressure` is the ansatz P_boundary = ℏ_q² · b / V_q, with the
  boundary pairing norm `b` a free parameter.  It is NOT derived from a
  partition function and does NOT define P_q = -∂F_q/∂V_q.  For the free knot
  gas the anomaly correction is zero: see
  `QOU.Information.IdealGasSiteCounting.freeGas_anomaly_iff`.  The theorems
  below are elementary properties of this expression only.

**Ground ring**: archimedean specialisation over `ℝ` (AGENTS.md §7c).
The proofs below use ordering, division, and positivity, so they live
over `ℝ`; the underlying combinatorial content stays generic to any
commutative ring with the same `q`-data.  `R_q := ℝ` is the substrate
specialisation `ι : ℤ[q, q⁻¹] → ℝ, q ↦ q₀`.
-/
import QOU.Core.QuantumObservableUniverse
import QOU.Core.MathConstants
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace QOU.Information

noncomputable section

/-- Ground ring: archimedean specialisation `R_q := ℝ` (AGENTS.md §7c).
    The numerical substrate value `q₀ ≈ 1.1097` lives in `ℝ`. -/
abbrev R_q := ℝ

/-- **Proposed boundary pressure term** (ansatz, not derived).
    P_boundary = ℏ_q² · b / V_q, where `b` stands in for the boundary pairing
    ⟨d_q K, d_q K⟩ and is a free parameter.
    Label: rem:quantum-pressure-remark -/
noncomputable def boundaryPressure {M : Type*} (sp : ArchimedeanAetherField M)
    (p : M) (V_q : R_q) (boundaryNorm : R_q) : R_q :=
  (quantumPlanckConstant sp p) ^ 2 * boundaryNorm / V_q

/-- The boundary pressure vanishes at classicality (q = 1). -/
theorem boundaryPressure_classical {M : Type*} (sp : ArchimedeanAetherField M)
    (p : M) (V_q : R_q) (bN : R_q) (hq : sp.field p = 1) :
    boundaryPressure sp p V_q bN = 0 := by
  unfold boundaryPressure quantumPlanckConstant
  rw [hq]; simp

/-- The boundary pressure is non-negative when inputs are non-negative
    and volume is positive. -/
theorem boundaryPressure_nonneg {M : Type*} (sp : ArchimedeanAetherField M)
    (p : M) (V_q : R_q) (bN : R_q) (hV : 0 < V_q) (hbN : 0 ≤ bN) :
    0 ≤ boundaryPressure sp p V_q bN := by
  unfold boundaryPressure
  apply div_nonneg
  · apply mul_nonneg
    · exact sq_nonneg _
    · exact hbN
  · exact le_of_lt hV

/-- The boundary pressure scales as ℏ_q²: it is a second-order quantum
    correction that vanishes faster than ℏ_q as q → 1. -/
theorem boundaryPressure_order {M : Type*} (sp : ArchimedeanAetherField M)
    (p : M) (V_q : R_q) (bN : R_q) (hV : 0 < V_q)
    (hbN_le : bN ≤ 1) :
    boundaryPressure sp p V_q bN ≤
      (quantumPlanckConstant sp p) ^ 2 / V_q := by
  unfold boundaryPressure
  apply div_le_div_of_nonneg_right _ (le_of_lt hV)
  exact mul_le_of_le_one_right (sq_nonneg _) hbN_le

end

end QOU.Information
