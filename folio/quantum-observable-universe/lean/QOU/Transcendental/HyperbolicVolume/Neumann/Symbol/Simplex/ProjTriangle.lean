import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IsCompactCorner
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Topology.Algebra.Module.Determinant

/-!
# Projective maps of a triangle to itself

For positive weights `w`, the map `r ↦ (w₁ r₀ / D, w₂ r₁ / D)`, `D = w₀ (1 - r₀ - r₁) + w₁ r₀ + w₂ r₁`, maps the triangle to itself and fixes
the vertices and the edges.

Archimedean step: T3 exists_hasFDerivAt_proj
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open Set

/-- The denominator. -/
noncomputable def projDen (w : Fin 3 → ℝ) (r : Fin 2 → ℝ) : ℝ := w 0 * (1 - r 0 - r 1) + w 1 * r 0 + w 2 * r 1

/-- The projective map with the weights `w`. -/
noncomputable def proj (w : Fin 3 → ℝ) (r : Fin 2 → ℝ) : Fin 2 → ℝ := ![w 1 * r 0 / projDen w r, w 2 * r 1 / projDen w r]

/-- **The derivative of the projective map.** -/
theorem exists_hasFDerivAt_proj (w : Fin 3 → ℝ) {r : Fin 2 → ℝ} (h : projDen w r ≠ 0) :
    ∃ L : (Fin 2 → ℝ) →L[ℝ] Fin 2 → ℝ, HasFDerivAt (proj w) L r ∧
      L (Pi.single 0 1) = ![w 1 * (w 0 * (1 - r 1) + w 2 * r 1) / projDen w r ^ 2, -(w 2 * r 1 * (w 1 - w 0)) / projDen w r ^ 2] ∧
      L (Pi.single 1 1) = ![-(w 1 * r 0 * (w 2 - w 0)) / projDen w r ^ 2, w 2 * (w 0 * (1 - r 0) + w 1 * r 0) / projDen w r ^ 2] ∧
      L.det = w 0 * w 1 * w 2 / projDen w r ^ 3 := by
  let X : Fin 2 → (Fin 2 → ℝ) →L[ℝ] ℝ := fun k => ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => ℝ) k
  have hX : ∀ k, HasFDerivAt (fun q : Fin 2 → ℝ => q k) (X k) r := fun k => hasFDerivAt_apply k r
  have hX' : ∀ k l, X k (Pi.single l 1) = if k = l then 1 else 0 := fun k l => Pi.single_apply _ _ _
  have hD : HasFDerivAt (projDen w) (w 0 • (0 - X 0 - X 1) + w 1 • X 0 + w 2 • X 1) r :=
    ((((((hasFDerivAt_const 1 r).sub (hX 0)).sub (hX 1)).const_mul (w 0))).add ((hX 0).const_mul (w 1))).add ((hX 1).const_mul (w 2))
  have hI := (hasDerivAt_inv h).comp_hasFDerivAt r hD
  let N : Fin 2 → ℝ → (Fin 2 → ℝ) →L[ℝ] ℝ := fun k v =>
    (v * r k) • -(projDen w r ^ 2)⁻¹ • (w 0 • (0 - X 0 - X 1) + w 1 • X 0 + w 2 • X 1) + (projDen w r)⁻¹ • v • X k
  have hc : ∀ (k : Fin 2) (v : ℝ), HasFDerivAt (fun q => v * q k / projDen w q) (N k v) r := fun k v => ((hX k).const_mul v).mul hI
  let L : (Fin 2 → ℝ) →L[ℝ] Fin 2 → ℝ := ContinuousLinearMap.pi ![N 0 (w 1), N 1 (w 2)]
  have hL : HasFDerivAt (proj w) L r := hasFDerivAt_pi.2 fun j => by
    fin_cases j
    exacts [hc 0 (w 1), hc 1 (w 2)]
  have e0 : L (Pi.single 0 1) = ![w 1 * (w 0 * (1 - r 1) + w 2 * r 1) / projDen w r ^ 2, -(w 2 * r 1 * (w 1 - w 0)) / projDen w r ^ 2] := by
    funext j
    fin_cases j
    · simp [L, N, hX']; field_simp; simp only [projDen]; ring
    · simp [L, N, hX']; field_simp; try ring
  have e1 : L (Pi.single 1 1) = ![-(w 1 * r 0 * (w 2 - w 0)) / projDen w r ^ 2, w 2 * (w 0 * (1 - r 0) + w 1 * r 0) / projDen w r ^ 2] := by
    funext j
    fin_cases j
    · simp [L, N, hX']; field_simp; try ring
    · simp [L, N, hX']; field_simp; simp only [projDen]; ring
  refine ⟨L, hL, e0, e1, ?_⟩
  have h2 : L.det = L (Pi.single 0 1) 0 * L (Pi.single 1 1) 1 - L (Pi.single 1 1) 0 * L (Pi.single 0 1) 1 := by
    rw [ContinuousLinearMap.det, ← LinearMap.det_toMatrix (Pi.basisFun ℝ (Fin 2)), Matrix.det_fin_two]
    have e : ∀ k : Fin 2, (fun j' : Fin 2 => if j' = k then (1 : ℝ) else 0) = Pi.single k 1 := fun k => by
      funext j; rw [Pi.single_apply]
    simp [e]
  rw [h2, e0, e1]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
  field_simp
  simp only [projDen]; ring

end QOU.HyperbolicVolume.Neumann
