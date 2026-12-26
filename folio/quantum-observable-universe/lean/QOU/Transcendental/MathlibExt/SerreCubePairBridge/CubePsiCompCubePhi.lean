import QOU.Transcendental.MathlibExt.SerreCubePairBridge.CubePhiApply
import MathlibExt.HomotopyLifting
import QOU.Transcendental.MathlibExt.FibrationExactness
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `SerreCubePairBridge`, step 8 of 9: `cubePsi_comp_cubePhi`

Split from `QOU.Transcendental.MathlibExt.SerreCubePairBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cubePsi_comp_cubePhi
-/

set_option autoImplicit false


namespace HomotopyLifting

open unitInterval ContinuousMap Set FibrationExactness HomotopyGroupFunctor
section RadialCubeRetraction
variable {N : Type*}
variable [Fintype N] [Nonempty N]

/-- **Right-Inverse Identity `Ψ (Φ (t, y)) = (t, y)` everywhere on `I × (N → I)`:** -/
theorem cubePsi_comp_cubePhi (ty : I × (N → I)) :
    cubePsi (cubePhi ty) = ty := by
  have h1sub_ne : 1 - rayStart (phiSpace ty) ≠ 0 :=
    (one_sub_rayStart_pos (phiSpace ty)).ne'
  have hu_eq : rayU (cubePhi ty) = (ty.1 : ℝ) / 2 := by
    simp only [rayU, cubePhi_apply, phiTime]
    field_simp [h1sub_ne]
    ring
  apply Prod.ext
  · apply Subtype.ext
    show min 1 (2 * rayU (cubePhi ty)) = (ty.1 : ℝ)
    rw [hu_eq]
    have ht1 : (ty.1 : ℝ) ≤ 1 := ty.1.2.2
    have h2 : 2 * ((ty.1 : ℝ) / 2) = (ty.1 : ℝ) := by ring
    rw [h2, min_eq_right ht1]
  · funext i
    apply Subtype.ext
    show (((2 - rayU (cubePhi ty)) / 2) * wCoord (phiSpace ty) i + 1) / 2 = (ty.2 i : ℝ)
    rw [hu_eq, wCoord_phiSpace]
    have hden_ne : 4 - (ty.1 : ℝ) ≠ 0 := by linarith [ty.1.2.2]
    field_simp [hden_ne]
    ring

end RadialCubeRetraction


/-! ## §3 — Automatic Middle-Spot Homotopy Exactness for Every `IsSerreFibration` -/



end HomotopyLifting
