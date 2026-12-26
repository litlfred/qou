import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkInvariants

/-!
# Milnor's invariant of a three-component link exists and is unique: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap`.

-- Ref: J. Milnor, *Link groups*, §5; [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple
open scoped Quaternion

namespace QOU.TripleLinking

/-- The path of a closed curve in the complement. -/
noncomputable def pathOf {X Y : ℝ → S3} {a : Off X Y} {C : ℝ → S3} (h : BaseLoop X Y a C) : Path a a where
  toFun t := ⟨C t, h.off t⟩
  continuous_toFun := (h.per.cont.comp continuous_subtype_val).subtype_mk _
  source' := Subtype.ext h.base
  target' := Subtype.ext h.one

/-- The linking numbers and the integer `ζ` of the loops at `b`; `ζ` takes even values. -/
structure IsLoopInv (X Y : ℝ → S3) (r : ℤ) (D : (E3 → ℍ[ℝ]) → ℤ) (b : Off X Y) (P Q : PathHom (Off X Y) ℤ) (ζ : (ℝ → S3) → ℤ) : Prop where
  lk : IsLk X Y r P Q
  zeta : IsZeta X Y b r D ζ
  even : ∀ γ : Path b b, 2 ∣ ζ (pLoop γ)

end QOU.TripleLinking
