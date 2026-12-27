import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Equivariant
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.ThetaReparam

/-!
# The straight edge between two points

Archimedean step: T3 edgePt_props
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

/-- **The edges of a straight triangle** are the straight edges between its vertices, and they start and end at the vertices. -/
theorem edgePt_props : (∀ (v : Fin 3 → Fin 3 → ℝ) (t : ℝ), straightPt v ![t, 0] = edgePt (v 0) (v 1) t ∧ straightPt v ![0, t] = edgePt (v 0) (v 2) t ∧
      straightPt v ![1 - t, t] = edgePt (v 1) (v 2) t) ∧
    (∀ P Q : Fin 3 → ℝ, 0 ≤ P 2 → edgePt P Q 0 = P) ∧ (∀ P Q : Fin 3 → ℝ, 0 ≤ Q 2 → edgePt P Q 1 = Q) ∧
    ∀ (v : Fin 3 → Fin 3 → ℝ) (t : ℝ), rad v ![t, 0] = edgeRad (v 0) (v 1) t ∧ rad v ![0, t] = edgeRad (v 0) (v 2) t ∧
      rad v ![1 - t, t] = edgeRad (v 1) (v 2) t := by
  have hs : ∀ (v : Fin 3 → Fin 3 → ℝ) (q : Fin 2 → ℝ) (F : (Fin 3 → ℝ) → ℝ), ∑ i, baryCoord q i * F (v i) =
      (1 - (q 0 + q 1)) * F (v 0) + q 0 * F (v 1) + q 1 * F (v 2) := fun v q F => by
    rw [Fin.sum_univ_three]
    show (1 - ∑ j, q j) * F (v 0) + q 0 * F (v 1) + q 1 * F (v 2) = _
    rw [Fin.sum_univ_two]
  have hp : ∀ (P : Fin 3 → ℝ) (v : Fin 3 → Fin 3 → ℝ) (q : Fin 2 → ℝ), 0 ≤ P 2 → (∀ F : (Fin 3 → ℝ) → ℝ, ∑ i, baryCoord q i * F (v i) = F P) → straightPt v q = P :=
    fun P v q h0 h => by
      have h1 : ∀ k, meanCoord v q k = P k := fun k => h fun P => P k
      have h2 : rad v q = P 2 ^ 2 := by
        simp only [rad, h1, h fun P => P 0 ^ 2 + P 1 ^ 2 + P 2 ^ 2]; ring
      funext k
      fin_cases k
      exacts [h1 0, h1 1, (congrArg Real.sqrt h2).trans (Real.sqrt_sq h0)]
  refine ⟨fun v t => ⟨(straightPt_congr fun F => ?_).1, (straightPt_congr fun F => ?_).1, (straightPt_congr fun F => ?_).1⟩, fun P Q h0 => hp P _ _ h0 fun F => ?_,
    fun P Q h0 => hp Q _ _ h0 fun F => ?_,
    fun v t => ⟨(straightPt_congr fun F => ?_).2, (straightPt_congr fun F => ?_).2, (straightPt_congr fun F => ?_).2⟩⟩
  all_goals simp only [hs, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; ring

end QOU.HyperbolicVolume.Neumann
