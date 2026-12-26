import QOU.Core.TripleLinking.CommutatorPairing
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift

/-!
# The composition law for Pontryagin's invariant: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- `W` is a lift of the loop `c` that ends at `exp (2π (a·x) f)`. -/
structure LoopLift (X Y : ℝ → S3) (b : S3) (c : ℝ → S3) (a : Fin 3 → ℤ) (W : pathGroup (chB X Y b)) : Prop where
  start : ∀ x, W.1 (0, x) = 1
  stop : ∀ x, (W.1 (1, x) : ℍ[ℝ]) = expMap a (chB X Y b) x
  lift : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x, (W.1 (t, x) : ℍ[ℝ]) * chB X Y b x = chB X Y (c t) x * W.1 (t, x)
  flat : a 2 = 0

/-- A member of a lifted family. -/
noncomputable def IsParamLift.at {X Y : ℝ → S3} {b : S3} {C : ℝ × ℝ → S3} {a : Fin 3 → ℤ} {K : ℝ × (ℝ × E3) → UQ} (h : IsParamLift X Y b C a K)
    (τ : ℝ) : pathGroup (chB X Y b) :=
  ⟨⟨fun q => K (τ, q), h.cont.comp (continuous_const.prodMk continuous_id)⟩, h.per τ, fun x => by
    show (K (τ, (0, x)) : ℍ[ℝ]) * _ = _ * (K (τ, (0, x)) : ℍ[ℝ])
    rw [h.start]; simp, fun x => by
    show (K (τ, (1, x)) : ℍ[ℝ]) * _ = _ * (K (τ, (1, x)) : ℍ[ℝ])
    rw [h.stop]; exact circ_comm _ _ _⟩

/-- A periodic loop in the complement of `X` and `Y` with the base point `b`. -/
structure BaseLoop (X Y : ℝ → S3) (b : S3) (c : ℝ → S3) : Prop where
  per : PerCurve c
  off : ∀ s, c s ∈ Off X Y
  base : c 0 = b

/-- The exponential `exp (2π (a·x) f)` as an element of the group. -/
noncomputable def expU {f : E3 → ℍ[ℝ]} (hf : ∀ x, IsUI (f x)) (x : E3) : Multiplicative (Fin 3 → ℤ) →* UQ :=
  MonoidHom.mk' (fun a => toUQ (expMap a.toAdd f x) (norm_circ (hf x).im (hf x).unit (cos_sq_add_sin_sq _))) fun a a' => Subtype.ext (by
    show expMap (a.toAdd + a'.toAdd) f x = expMap a.toAdd f x * expMap a'.toAdd f x
    rw [expMap, expMap, expMap, circ_mul (hf x).sq, ← cos_add, ← sin_add]
    have : linAng (a.toAdd + a'.toAdd) x = linAng a.toAdd x + linAng a'.toAdd x := by simp [linAng, Fin.sum_univ_three]; ring
    rw [this])

end QOU.TripleLinking
