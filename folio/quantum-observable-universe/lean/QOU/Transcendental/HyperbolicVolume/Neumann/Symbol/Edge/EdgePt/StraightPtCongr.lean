import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Equivariant
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.ThetaReparam

/-!
# The straight edge between two points: `straightPt_congr`

Archimedean step: T3 straightPt_congr
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

open QOU.Core.CornerSimplex QOU.Core.StraightPoint

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets

open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

/-- The point with the parameter `t` on the straight edge from `P` to `Q`. -/
noncomputable def edgePt (P Q : Fin 3 → ℝ) (t : ℝ) : Fin 3 → ℝ := straightPt ![P, Q, Q] ![t, 0]

/-- The square of the height of the point with the parameter `t` on the edge. -/
noncomputable def edgeRad (P Q : Fin 3 → ℝ) (t : ℝ) : ℝ := rad ![P, Q, Q] ![t, 0]

theorem straightPt_congr {n m : ℕ} {v : Fin (n + 1) → Fin 3 → ℝ} {v' : Fin (m + 1) → Fin 3 → ℝ} {q : Fin n → ℝ} {q' : Fin m → ℝ}
    (h : ∀ F : (Fin 3 → ℝ) → ℝ, ∑ i, baryCoord q i * F (v i) = ∑ i, baryCoord q' i * F (v' i)) : straightPt v q = straightPt v' q' ∧ rad v q = rad v' q' := by
  have h1 : ∀ k, meanCoord v q k = meanCoord v' q' k := fun k => h fun P => P k
  have h2 : rad v q = rad v' q' := by
    simp only [rad, h1, h fun P => P 0 ^ 2 + P 1 ^ 2 + P 2 ^ 2]
  exact ⟨by simp only [straightPt, h1, h2], h2⟩

end QOU.HyperbolicVolume.Neumann
