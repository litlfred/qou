import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.IsLoopInvOfZeta

/-!
# Milnor's invariant of a three-component link exists and is unique: `exists_isLoopInv`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap`.

Archimedean step: T2 `exists_isLoopInv`

-- Ref: J. Milnor, *Link groups*, §5; [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The integer `ζ` exists and is even.** -/
theorem exists_isLoopInv {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) (b : Off X Y)
    {P Q : PathHom (Off X Y) ℤ} (lk : IsLk X Y r P Q) : ∃ ζ, IsLoopInv X Y r D b P Q ζ := by
  obtain ⟨⟨c, c1, c2⟩, c', c1', c2'⟩ := exists_meridians h hr lk b
  have dx := lk.degs c
  have dy := lk.degs c'
  rw [c1, c2] at dx
  rw [c1', c2'] at dy
  obtain ⟨ζ, hζ, z1, z2⟩ := exists_zeta hD h.curves hr (baseLoop_pLoop c) dx (baseLoop_pLoop c') dy
  exact ⟨ζ, .of_zeta h hr lk hζ c1 c2 c1' c2' z1 z2⟩

end QOU.TripleLinking
