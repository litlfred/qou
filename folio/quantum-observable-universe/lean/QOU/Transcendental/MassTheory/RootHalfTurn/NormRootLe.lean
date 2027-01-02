import QOU.MassTheory.ColourCubicRootMotion
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.Maps.Proper.CompactlyGenerated

/-!
# `norm_root_le`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.RootCover`,
where the overview is.

Archimedean step: T3 norm_root_le
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set

/-- The roots of the colour cubic, for all values of the parameter. -/
abbrev Curve : Type := {e : ℂ × ℂ // P e.1 e.2 = 0}

/-- The projection of the curve to the parameter, a continuous map. -/
def rootProj : ContinuousMap Curve ℂ := ⟨fun e => e.1.2, continuous_snd.comp continuous_subtype_val⟩

/-- A bound for the roots. -/
lemma norm_root_le {x z : ℂ} (h : P x z = 0) :
    ‖x‖ ≤ 1 + ‖z + 1‖ + ‖z ^ 2 + z + 1‖ + ‖z ^ 3 + z ^ 2 + z + 1‖ := by
  by_contra! hc
  have ha := norm_nonneg (z + 1)
  have hb := norm_nonneg (z ^ 2 + z + 1)
  have hd := norm_nonneg (z ^ 3 + z ^ 2 + z + 1)
  have h1 : 1 ≤ ‖x‖ := by linarith
  have e : x ^ 3 = -((z + 1) * x ^ 2 + (z ^ 2 + z + 1) * x + (z ^ 3 + z ^ 2 + z + 1)) := by
    unfold P at h; linear_combination h
  have hn : ‖x‖ ^ 3 ≤ ‖z + 1‖ * ‖x‖ ^ 2 + ‖z ^ 2 + z + 1‖ * ‖x‖ + ‖z ^ 3 + z ^ 2 + z + 1‖ := by
    rw [← norm_pow, e, norm_neg, ← norm_pow, ← norm_mul, ← norm_mul]
    exact norm_add₃_le
  have h2 : ‖x‖ ≤ ‖x‖ ^ 2 := by nlinarith
  have h3 : 1 ≤ ‖x‖ ^ 2 := h1.trans h2
  nlinarith [mul_le_mul_of_nonneg_left h2 hb, mul_le_mul_of_nonneg_left h3 hd,
    mul_pos (show 0 < ‖x‖ ^ 2 by linarith)
      (show 0 < ‖x‖ - (‖z + 1‖ + ‖z ^ 2 + z + 1‖ + ‖z ^ 3 + z ^ 2 + z + 1‖) by linarith)]

end QOU.Mass.RootHalfTurn
