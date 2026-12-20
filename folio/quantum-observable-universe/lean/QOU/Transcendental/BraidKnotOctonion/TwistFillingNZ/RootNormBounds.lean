import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.VolumeQuadraticBound
import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ
import QOU.Core.TwistFillingQr
import QOU.Core.ImaginaryUnitZpow
import QOU.Core.TwistFillingNZAlgebra
import QOU.Core.FillingContraction
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.CurveVolumeEqTwistVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.CrossingBoundOfVolLe
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `TwistFillingNZ`, step 8 of 14: `root_norm_bounds`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 root_norm_bounds
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-! ## Neumann–Zagier for the twist family -/

/-- At the filling root: `|‖x‖² − 4π²/(k² + 1)| ≤ 14·‖x‖³/((k²+1)/4)` and `‖x‖ ≤ 7/‖k + i‖`. -/
theorem root_norm_bounds {k : ℤ} (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ‖fillRoot k‖ ^ 2 * ((k : ℝ) ^ 2 + 1) ≤ 49 ∧
    |‖fillRoot k‖ ^ 2 * ((k : ℝ) ^ 2 + 1) - 4 * Real.pi ^ 2| ≤ 56 * ‖fillRoot k‖ ^ 3 := by
  obtain ⟨hx, hfix⟩ := fillRoot_spec hk
  set x := fillRoot k
  have hK := norm_k_add_I_ge hk
  have hne : (k : ℂ) + I ≠ 0 := by intro h; rw [h, norm_zero] at hK; linarith
  have heq : x * ((k : ℂ) + I) = 2 * Real.pi * I - phi x := by
    have h := hfix; unfold fillT QOU.Core.FillingContraction.fillGen at h
    rw [div_eq_iff hne] at h
    exact h.symm
  have hn : ‖x‖ * ‖(k : ℂ) + I‖ = ‖2 * Real.pi * I - phi x‖ := by
    rw [← norm_mul, heq]
  have hsq := normSq_k_add_I k
  have h7 := norm_two_pi_I_sub_le hx
  have hx2 : ‖x‖ ^ 2 * ((k : ℝ) ^ 2 + 1) = ‖2 * Real.pi * I - phi x‖ ^ 2 := by
    rw [← hsq, ← mul_pow, hn]
  refine ⟨by rw [hx2]; nlinarith [norm_nonneg (2 * Real.pi * I - phi x)], ?_⟩
  rw [hx2]
  have h2pi : ‖(2 * Real.pi * I : ℂ)‖ = 2 * Real.pi := by
    rw [norm_mul, Complex.norm_I, mul_one, norm_mul]; simp [abs_of_pos Real.pi_pos]
  have hφ := norm_phi_le hx
  have hlo := norm_sub_norm_le (2 * Real.pi * I : ℂ) (phi x)
  have hhi := norm_sub_le (2 * Real.pi * I : ℂ) (phi x)
  rw [h2pi] at hlo hhi
  set a := ‖2 * Real.pi * I - phi x‖
  have hpi := Real.pi_lt_d2
  have hpi0 := Real.pi_pos
  have hx3 : ‖x‖ ^ 3 ≤ (1 / 4) ^ 3 := pow_le_pow_left₀ (norm_nonneg _) hx 3
  have hφ' : ‖phi x‖ ≤ 1 / 16 := by nlinarith
  have hfac : a ^ 2 - 4 * Real.pi ^ 2 = (a - 2 * Real.pi) * (a + 2 * Real.pi) := by ring
  rw [hfac, abs_mul]
  have h1 : |a - 2 * Real.pi| ≤ ‖phi x‖ := by
    rw [abs_le]; constructor <;> linarith
  have h2 : |a + 2 * Real.pi| ≤ 14 := by
    rw [abs_of_nonneg (by positivity)]; linarith
  calc |a - 2 * Real.pi| * |a + 2 * Real.pi| ≤ ‖phi x‖ * 14 :=
        mul_le_mul h1 h2 (abs_nonneg _) (norm_nonneg _)
    _ ≤ 4 * ‖x‖ ^ 3 * 14 := by nlinarith [norm_nonneg (phi x)]
    _ = 56 * ‖x‖ ^ 3 := by ring

end QOU.Transcendental.TwistFillingNZ
