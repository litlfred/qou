import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.RootNormBounds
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
# `TwistFillingNZ`, step 9 of 14: `nz_twist_bound`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 nz_twist_bound
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- **Neumann–Zagier, effective, for the twist family.** With `k = 4n + 1`,
`Q = (k² + 1)/4` and `x_k` the filling root, for `k² + 1 ≥ 800` (i.e. `Q ≥ 200`):

  `|V(0) − V(x_k) − π²/Q| ≤ 2500/Q²`.

Here `V(0) = 2D(1 + i) + 2D(i)` and `V(x_k)` are read as the Whitehead volume and the volume of the
`(1, n)` filling by Thurston's hyperbolic Dehn filling and Neumann–Zagier; those readings are not proved here. -/
theorem nz_twist_bound {k : ℤ} (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    |Vx 0 - Vx (fillRoot k) - Real.pi ^ 2 / (((k : ℝ) ^ 2 + 1) / 4)|
      ≤ 2500 / (((k : ℝ) ^ 2 + 1) / 4) ^ 2 := by
  obtain ⟨hx, _⟩ := fillRoot_spec hk
  set x := fillRoot k
  obtain ⟨hA, hB⟩ := root_norm_bounds hk
  have hV := volume_quadratic_bound hx
  set K := (k : ℝ) ^ 2 + 1 with hKdef
  have hK : 0 < K := by linarith
  set ρ := ‖x‖
  have hρ := norm_nonneg x
  -- ρ² ≤ 49/K, ρ³ ≤ 49/(4K)
  have hρ2 : ρ ^ 2 ≤ 49 / K := by rw [le_div_iff₀ hK]; linarith
  have hρ3 : ρ ^ 3 ≤ 49 / (4 * K) := by
    rw [le_div_iff₀ (by positivity)]
    have : ρ ^ 3 * (4 * K) = 4 * ρ * (ρ ^ 2 * K) := by ring
    rw [this]; nlinarith
  have hρ4 : ρ ^ 4 ≤ (49 / K) ^ 2 := by
    have : ρ ^ 4 = (ρ ^ 2) ^ 2 := by ring
    rw [this]; exact pow_le_pow_left₀ (by positivity) hρ2 2
  -- split
  have hsplit : Vx 0 - Vx x - Real.pi ^ 2 / (K / 4)
      = -(Vx x - Vx 0 + ρ ^ 2) + (ρ ^ 2 * K - 4 * Real.pi ^ 2) / K := by
    field_simp; ring
  rw [hsplit]
  refine (abs_add_le _ _).trans ?_
  rw [abs_neg, abs_div, abs_of_pos hK]
  have t1 : |Vx x - Vx 0 + ρ ^ 2| ≤ 16 * (49 / K) ^ 2 := by
    refine hV.trans ?_; nlinarith
  have t2 : |ρ ^ 2 * K - 4 * Real.pi ^ 2| / K ≤ 56 * (49 / (4 * K)) / K := by
    apply div_le_div_of_nonneg_right _ hK.le
    refine hB.trans ?_; nlinarith
  have target : 16 * (49 / K) ^ 2 + 56 * (49 / (4 * K)) / K ≤ 2500 / (K / 4) ^ 2 := by
    rw [show (K / 4) ^ 2 = K ^ 2 / 16 by ring]
    field_simp
    nlinarith [sq_nonneg K]
  linarith

end QOU.Transcendental.TwistFillingNZ
