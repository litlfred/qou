import QOU.Core.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# QOU.ParticleInteractions.ConfinementSDP

Confinement as a semidefinite program with matrix Frobenius
positivity. Primal: `min ⟨T, Φ⟩` s.t. `Φ ⪰ 0`, per-block Frobenius
positivity, 2×2 pair PSD. Dual matrix inequality
`y₀ I + Σ y_λ π_λ − T ⪯ 0`. The scalar LP
(`prop:confinement-lp`) is the diagonal rank-1 projection.

LaTeX: `\label{prop:confinement-sdp}`
-/

set_option autoImplicit false

namespace QOU.ParticleInteractions

class ConfinementSDPData where
  /-- The ambient space of the primal variable `Φ`.  A field because this
      class held three real optima and no primal variable at all, so there
      was nothing for Slater's condition to quantify over. -/
  Primal : Type
  /-- Strict positive-definiteness `Φ ≻ 0`. -/
  PosDef : Primal → Prop
  /-- The primal feasible set. -/
  Feasible : Primal → Prop
  primalOpt : ℝ
  nTarget : ℝ
  y0Star : ℝ
  /-- Strong duality, hypothesised on **Slater's condition itself** rather
      than on a proposition the instance picks.

      `slaterStrictFeasible : Prop` was a field typed with the universe
      `Prop`, so `strong_duality` read as Slater-conditional while its
      antecedent was whatever the instance chose — `True` included, which
      makes the implication unconditional.

      (Needs abstract LP/SDP duality infrastructure that does not exist in
      Mathlib; kept as an honest assumption for models without
      certificates.) -/
  strong_duality : (∃ Φ : Primal, PosDef Φ ∧ Feasible Φ) →
    primalOpt = nTarget * y0Star

/-- **Slater's condition** for a given SDP context: a strictly feasible
    point exists.  Restores the name `slaterStrictFeasible` as a definition
    over the carried cone, so call sites read as before while the
    proposition is now fixed rather than chosen. -/
def ConfinementSDPData.slaterStrictFeasible (ctx : ConfinementSDPData) : Prop :=
  ∃ Φ : ctx.Primal, ctx.PosDef Φ ∧ ctx.Feasible Φ

/-- **Confinement SDP primal–dual**.
    At any `(P, q)` with Slater-strict feasibility, strong duality holds
    between the primal matrix-Frobenius SDP and the dual matrix shadow prices. -/
-- Ref: [leitner2026] prop:confinement-sdp
theorem confinement_sdp [ctx : ConfinementSDPData] (h : ctx.slaterStrictFeasible) :
    ctx.primalOpt = ctx.nTarget * ctx.y0Star := by
  exact ctx.strong_duality h

/-- Concrete $2 \times 2$ Sylvester-PSD matrix SDP model (`T = !![3, -1; -1, 3]`,
`nTarget = 2`, `y0Star = 2`, `primalOpt = 4`), with genuine positive-definiteness and
spectrahedral feasibility (`¬ PosDef 0`, `¬ Feasible 0`). -/
def twoByTwoSylvesterSDP : ConfinementSDPData where
  Primal := Fin 2 → Fin 2 → ℝ
  PosDef Φ := Φ 0 1 = Φ 1 0 ∧ 0 < Φ 0 0 ∧ 0 < Φ 0 0 * Φ 1 1 - Φ 0 1 * Φ 1 0
  Feasible Φ :=
    Φ 0 1 = Φ 1 0 ∧ 0 ≤ Φ 0 0 ∧ 0 ≤ Φ 1 1 ∧
      Φ 0 1 ^ 2 ≤ Φ 0 0 * Φ 1 1 ∧ Φ 0 0 + Φ 1 1 = 2
  primalOpt := 4
  nTarget := 2
  y0Star := 2
  strong_duality _ := by norm_num

/-- Non-degeneracy of `twoByTwoSylvesterSDP`: `0` is excluded, `I_2` is strictly Slater-feasible,
every feasible `Φ` has Frobenius objective `3 Φ₀₀ + 3 Φ₁₁ - 2 Φ₀₁ ≥ 4`, and the rank-1 PSD
projector `Φ* = !![1, 1; 1, 1]` attains `primalOpt = 4 = nTarget * y0Star`. -/
theorem twoByTwoSylvesterSDP_certified :
    ¬ twoByTwoSylvesterSDP.PosDef (fun _ _ => 0) ∧
      twoByTwoSylvesterSDP.slaterStrictFeasible ∧
      (∀ Φ : twoByTwoSylvesterSDP.Primal,
        twoByTwoSylvesterSDP.Feasible Φ → 4 ≤ 3 * Φ 0 0 + 3 * Φ 1 1 - 2 * Φ 0 1) ∧
      twoByTwoSylvesterSDP.Feasible (fun _ _ => 1) ∧
      (3 * (1 : ℝ) + 3 * 1 - 2 * 1 =
        twoByTwoSylvesterSDP.nTarget * twoByTwoSylvesterSDP.y0Star) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro h
    simp [twoByTwoSylvesterSDP] at h
  · refine ⟨fun i j => if i = j then 1 else 0, ?_, ?_⟩
    · simp [twoByTwoSylvesterSDP]
    · simp [twoByTwoSylvesterSDP]; norm_num
  · rintro Φ ⟨_, _, _, hdet, htr⟩
    have hsq : 0 ≤ (Φ 0 0 - Φ 1 1) ^ 2 := sq_nonneg _
    have hle1 : Φ 0 1 ≤ 1 := by nlinarith
    linarith
  · simp [twoByTwoSylvesterSDP]; norm_num
  · simp [twoByTwoSylvesterSDP]; norm_num

end QOU.ParticleInteractions
