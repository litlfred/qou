import QOU.Transcendental.MathlibExt.CechLocalLog
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ShrinkingLemma

/-!
# `CechRealLiftRefinement`, step 1 of 6: `circle_mul_ne_neg`

Split from `QOU.Transcendental.MathlibExt.CechRealLiftRefinement` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 circle_mul_ne_neg
-/

-- Ref: Godement, Topologie algébrique et théorie des faisceaux (1958), II.5.10;
--      Serre, Faisceaux algébriques cohérents (1955), §20. Neither is held in library/.

open CategoryTheory Opposite TopologicalSpace Filter Topology Set

namespace CentralExtension

namespace Cech

/-! ### Two elementary facts -/

/-- If `F, G ∈ U(1)` are within `1/2` of `c, d ∈ U(1)`, then `FG ≠ −cd`. -/
theorem circle_mul_ne_neg (F G c d : _root_.Circle) (hF : ‖(F : ℂ) - c‖ < 1 / 2)
    (hG : ‖(G : ℂ) - d‖ < 1 / 2) :
    F * G ≠ _root_.Circle.exp Real.pi * (c * d) := by
  intro h
  have h' : ((F * G : _root_.Circle) : ℂ) = -((c : ℂ) * d) := by
    rw [h, _root_.Circle.coe_mul, _root_.Circle.coe_exp, Complex.exp_pi_mul_I]
    push_cast; ring
  have e : (F : ℂ) * G - c * d = F * (G - d) + (F - c) * d := by ring
  have hle : ‖(F : ℂ) * G - c * d‖ < 1 := by
    rw [e]
    calc ‖(F : ℂ) * (G - d) + (F - c) * d‖
        ≤ ‖(F : ℂ) * (G - d)‖ + ‖((F : ℂ) - c) * d‖ := norm_add_le _ _
      _ = ‖(G : ℂ) - d‖ + ‖(F : ℂ) - c‖ := by
          rw [norm_mul, norm_mul, _root_.Circle.norm_coe, _root_.Circle.norm_coe, one_mul,
            mul_one]
      _ < 1 / 2 + 1 / 2 := add_lt_add hG hF
      _ = 1 := by norm_num
  rw [← _root_.Circle.coe_mul, h', show -((c : ℂ) * d) - c * d = -2 * (c * d) by ring,
    norm_mul, norm_mul, _root_.Circle.norm_coe, _root_.Circle.norm_coe] at hle
  norm_num at hle
end Cech
end CentralExtension
