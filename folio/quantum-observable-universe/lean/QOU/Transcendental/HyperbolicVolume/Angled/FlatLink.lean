import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import QOU.Core.LinkFrame

/-!
# Flat triangulated surfaces

A closed surface made of Euclidean triangles, with total angle `2π` at every vertex: a framed
triangulated surface over `ℂ` whose directions have norm `1` and whose turns are `exp (i p)`, where
`p d` is the angle opposite the side `d`. The triangle of `d` closes up with side lengths `r`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.AngledGluing

/-- A flat triangulated surface. -/
structure FlatLink (D : Type*) extends LinkFrame D ℂ where
  /-- The angle opposite a side. -/
  p : D → ℝ
  /-- The length of a side. -/
  r : D → ℝ
  E_eq : ∀ d, (E d : ℂ) = Complex.exp (p d * Complex.I)
  p_pos : ∀ d, 0 < p d
  p_sum : ∀ d, p d + p (rot d) + p (rot (rot d)) = Real.pi
  r_pos : ∀ d, 0 < r d
  r_cross : ∀ d, r (cross d) = r d
  ν_norm : ∀ d, ‖(ν d : ℂ)‖ = 1
  closed : ∀ d, r d * (ν d : ℂ) + r (rot d) * (ν (rot d) : ℂ) +
    r (rot (rot d)) * (ν (rot (rot d)) : ℂ) = 0
  angle : ∀ e, ∑ j ∈ Finset.range (Function.minimalPeriod toSides.around e),
    p (toSides.around^[j] e) = 2 * Real.pi

/-- The part of the surface that is closed under the moves. -/
def FlatLink.restrict {D : Type*} (F : FlatLink D) (P : D → Prop)
    (h1 : ∀ d, P d → P (F.rot d)) (h2 : ∀ d, P d → P (F.cross d)) : FlatLink {d // P d} where
  toLinkFrame := F.toLinkFrame.restrict P h1 h2
  p d := F.p d
  r d := F.r d
  E_eq d := F.E_eq d
  p_pos d := F.p_pos d
  p_sum d := F.p_sum d
  r_pos d := F.r_pos d
  r_cross d := F.r_cross d
  ν_norm d := F.ν_norm d
  closed d := F.closed d
  angle e := by
    rw [LinkFrame.restrict, F.toSides.restrict_minimalPeriod h1 h2, ← F.angle e]
    exact Finset.sum_congr rfl fun j _ => congrArg F.p (F.toSides.restrict_iterate h1 h2 j e)

end QOU.HyperbolicVolume.Angled
