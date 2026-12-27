import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.BraidsAndKnots.NeumannFrames.TurnSectionPointMem

/-!
# `TurnSection.continuous_point`

Archimedean step: T1 TurnSection.continuous_point
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **A section that turns once around finitely many closed curves.** -/
structure TurnSection (Γ : Subgroup SL2C) where
  /-- The number of curves. -/
  r : ℕ
  /-- The frame along the lift of a curve. -/
  E : Fin r → ℝ → SL2C
  smooth : ∀ j a b, ContDiff ℝ 2 fun x => E j x a b
  /-- The element of `Γ` that closes the curve. -/
  deck : Fin r → SL2C
  deck_mem : ∀ j, deck j ∈ Γ
  closed : ∀ j x, SameFrame (E j (x + 1)) (deck j * E j x)
  embedded : ∀ (j k : Fin r) (x y : ℝ), ∀ γ ∈ Γ, γ • (E j x • origin) = E k y • origin → j = k ∧ ∃ m : ℤ, y = x + m
  /-- The section. -/
  s : (Fin 3 → ℝ) → SL2C
  /-- The lift of the curves. -/
  link : Set (Fin 3 → ℝ)
  mem_link : ∀ p, p ∈ link ↔ ∃ j x, ∃ γ ∈ Γ, p = γ • (E j x • origin)
  base : ∀ p ∈ upperHalfSpace, s p • origin = p
  lift : ∀ p ∈ upperHalfSpace \ link, ∃ β, IsLift s p β
  equivariant : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace \ link, SameFrame (s (γ • p)) (γ * s p)
  chart : ∀ j x, Nonempty (TurnChart s link (E j) x)

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

/-- The sum of the complex torsions of the curves. -/
noncomputable def torsion : ℂ := ∑ j, 2 * ∫ x in (0 : ℝ)..1, formH (S.E j x) (pathDeriv (S.E j) x)

theorem continuous_point (j : Fin S.r) : Continuous fun x => S.E j x • origin := (contDiff_smul_origin (S.smooth j)).continuous

end TurnSection

end QOU.HyperbolicVolume.Neumann
