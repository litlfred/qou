import QOU.Core.TripleLinking.GroupCancellation
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw

/-!
# The integer `ζ` of a loop in the complement of two curves: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant`.

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The linking numbers `p`, `q` of the loop `c` with `Y` and `X`, for curves with the linking number `r`. -/
def LoopDegs (X Y : ℝ → S3) (r : ℤ) (c : ℝ → S3) (p q : ℤ) : Prop := HasDegs (charQ X Y c) ![p, q, r]

/-- `e` runs through `c` and then through `c'`. -/
def IsConcat (c c' e : ℝ → S3) : Prop :=
  (∀ t ∈ Icc (0 : ℝ) 1, t ≤ 1 / 2 → e t = c (2 * t)) ∧ ∀ t ∈ Icc (0 : ℝ) 1, 1 / 2 ≤ t → e t = c' (2 * t - 1)

/-- The loops `c` and `c'` are homotopic in the complement of `X` and `Y` with the base point `b`. -/
def LoopHtp (X Y : ℝ → S3) (b : S3) (c c' : ℝ → S3) : Prop :=
  ∃ C : ℝ × ℝ → S3, Continuous C ∧ (∀ q, C q ∈ Off X Y) ∧ (∀ τ, C (τ, 0) = b) ∧ (∀ τ, C (τ, 1) = b) ∧
    (∀ t ∈ Icc (0 : ℝ) 1, C (0, t) = c t) ∧ ∀ t ∈ Icc (0 : ℝ) 1, C (1, t) = c' t

/-- **The integer of a loop.** -/
structure IsZeta (X Y : ℝ → S3) (b : S3) (r : ℤ) (D : (E3 → ℍ[ℝ]) → ℤ) (ζ : (ℝ → S3) → ℤ) : Prop where
  mul : ∀ {c c' e : ℝ → S3} {p q p' q' : ℤ}, BaseLoop X Y b c → BaseLoop X Y b c' → BaseLoop X Y b e → LoopDegs X Y r c p q →
    LoopDegs X Y r c' p' q' → IsConcat c c' e → LoopDegs X Y r e (p + p') (q + q') ∧ 2 * r ∣ ζ e - (ζ c + ζ c' - 2 * (q * p'))
  htp : ∀ {c c' : ℝ → S3}, BaseLoop X Y b c → BaseLoop X Y b c' → LoopHtp X Y b c c' → 2 * r ∣ ζ c - ζ c'
  conj : ∀ {c c' : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c → BaseLoop X Y b c' → LoopDegs X Y r c p q → LoopDegs X Y r c' p q →
    ∃ w, UMap w ∧ D w = ζ c - ζ c' ∧ ∀ x, w x * charQ X Y c' x = charQ X Y c x * w x

end QOU.TripleLinking
