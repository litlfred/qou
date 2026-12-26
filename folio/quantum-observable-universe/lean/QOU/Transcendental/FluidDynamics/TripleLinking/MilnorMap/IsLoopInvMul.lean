import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.Defs

/-!
# Milnor's invariant of a three-component link exists and is unique: `mul`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap`.

Archimedean step: T2 `mul`

-- Ref: J. Milnor, *Link groups*, §5; [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple
open scoped Quaternion

namespace QOU.TripleLinking

lemma IsLoopInv.mul {X Y : ℝ → S3} {r : ℤ} {D : (E3 → ℍ[ℝ]) → ℤ} {b : Off X Y} {P Q : PathHom (Off X Y) ℤ} {ζ : (ℝ → S3) → ℤ} (lk : IsLk X Y r P Q)
    (h : IsZeta X Y b r D ζ) (γ γ' : Path b b) : 2 * r ∣ ζ (pLoop (γ.trans γ')) - (ζ (pLoop γ) + ζ (pLoop γ') - 2 * (Q.val γ * P.val γ')) :=
  (h.mul (baseLoop_pLoop γ) (baseLoop_pLoop γ') (baseLoop_pLoop _) (lk.degs γ) (lk.degs γ') (isConcat_pLoop γ γ')).2

end QOU.TripleLinking
