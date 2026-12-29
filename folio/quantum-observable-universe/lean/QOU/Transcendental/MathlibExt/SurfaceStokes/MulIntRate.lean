import QOU.Transcendental.MathlibExt.SurfaceStokes.MulInt
import QOU.Transcendental.MathlibExt.SurfaceStokes.ExistsTransport
import QOU.Core.CutLimit

/-!
# The multiplicative integral with an explicit error

The ordered product with `n` factors differs from the multiplicative integral by at most
`M² exp(2M) / n` when `‖X‖ ≤ M` on `[0, 1]`.

Step of `QOU.Transcendental.MathlibExt.StokesInstance`; bean qou-6ers.

Archimedean step: T3 mulInt_rate
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology MulOpposite
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

variable [CompleteSpace A]

/-- **The ordered products converge to the multiplicative integral at the rate `1/n`.** -/
theorem mulInt_rate [NormOneClass A] {X : ℝ → A} (hX : ContinuousOn X I) {M : ℝ} (hM : 0 ≤ M)
    (hb : ∀ t ∈ I, ‖X t‖ ≤ M) :
    (∀ n : ℕ, ‖mulInt X - orderedProd X (n + 1)‖ ≤ M ^ 2 * Real.exp (2 * M) / ((n : ℝ) + 1)) ∧
      QOU.Core.CutLimit.ConvergesTo (fun n : ℕ => ‖mulInt X - orderedProd X (n + 1)‖) 0 := by
  have h : ∀ n : ℕ,
      ‖mulInt X - orderedProd X (n + 1)‖ ≤ M ^ 2 * Real.exp (2 * M) / ((n : ℝ) + 1) := fun n => by
    obtain ⟨U, hU⟩ := exists_isTransport hX
    haveI : NormOneClass Aᵐᵒᵖ := inferInstance
    have hL : IsLinearFundSol (fun t => op (X t)) (fun t => op (U t)) := isTransport_iff.1 hU
    have := eulerOrderedProd_error_bound (continuous_op.comp_continuousOn hX) hL hM hb n.succ_pos
    rw [mulInt_eq hX hU fun _ _ => rfl, ← unop_eulerOrderedProd hX n.succ_pos]
    have e : ‖U 1 - unop (eulerOrderedProd (fun t => op (X t)) (n + 1))‖ =
        ‖op (U 1) - eulerOrderedProd (fun t => op (X t)) (n + 1)‖ := by
      rw [← MulOpposite.norm_op, MulOpposite.op_sub, MulOpposite.op_unop]
    rw [e]
    simpa [Function.comp_def] using this
  exact ⟨h, QOU.Core.CutLimit.convergesTo_of_rate fun n => by simpa using h n⟩

end SurfaceStokes
