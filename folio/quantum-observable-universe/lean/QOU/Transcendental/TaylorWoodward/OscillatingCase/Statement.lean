/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.TetrahedronLabels
import QOU.Transcendental.TaylorWoodward.TetrahedronPoints
import QOU.Transcendental.TaylorWoodward.LevelLimits

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a)

The spins `k j_ab` on the edges of a tetrahedron are taken at `q = exp (π / r(k))`, `r(k) = k (r - 2) + 2`. If the
hyperbolic tetrahedron `τ` with the edge lengths `2π j_ab / (r - 2)` has positive volume, the `6j` symbol is
asymptotic to `2π cos (φ + π / 4) / (r(k)^(3/2) |det|^(1/4))`, where `φ = r(k) / (2π) (∑ θ l - 2 Vol)` for the
tetrahedron with the shifted edge lengths `2π (k j_ab + 1/2) / r(k)` and its exterior dihedral angles `θ`
(`oscillating_case`).

The paper prints `+ 2 Vol` in the phase. With exterior angles Schläfli's formula is `2 dVol = ∑ l dθ`, so only the
minus sign gives a phase whose derivative in `l` is the angle.

-- Ref: [arxiv-math-0305113v3] Taylor, Woodward, Theorem 9.0.6 (a)
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

/-- the points `p` have the distances `l` -/
def HasEdges (l : Fin 4 → Fin 4 → ℝ) (p : Fin 4 → H3) : Prop := ∀ a b, dist (p a) (p b) = l a b

/-- the determinant of `(cosh l_ab)` for `a, b` in a face -/
def faceDet (l : Fin 4 → Fin 4 → ℝ) (a b c : Fin 4) : ℝ :=
  1 + 2 * Real.cosh (l a b) * Real.cosh (l b c) * Real.cosh (l a c) -
    Real.cosh (l a b) ^ 2 - Real.cosh (l b c) ^ 2 - Real.cosh (l a c) ^ 2

/-- the determinant of `(-cosh l_ab)` for `a, b` in the tetrahedron -/
def gramDet (l : Fin 4 → Fin 4 → ℝ) : ℝ := LinearMap.det (MathlibExt.LightCone.comb fun a b => -Real.cosh (l a b))

/-- the exterior dihedral angle at the edge `ab`, where the faces `abc` and `abd` meet -/
def extAngle (l : Fin 4 → Fin 4 → ℝ) (a b c d : Fin 4) : ℝ :=
  let h := fun a b => Real.cosh (l a b)
  Real.arccos (((h a b ^ 2 - 1) * h c d + h a c * h a d + h b c * h b d
      - h a b * (h a c * h b d + h b c * h a d)) / √(faceDet l a b c * faceDet l a b d))

/-- `∑ θ_ab x_ab` over the six edges -/
def angleSum (l x : Fin 4 → Fin 4 → ℝ) : ℝ :=
  extAngle l 0 1 2 3 * x 0 1 + extAngle l 0 2 1 3 * x 0 2 + extAngle l 0 3 1 2 * x 0 3 +
    extAngle l 1 2 0 3 * x 1 2 + extAngle l 1 3 0 2 * x 1 3 + extAngle l 2 3 0 1 * x 2 3

/-- the shifted edge lengths `2π (k j_ab + 1/2) / r(k)` -/
def edgeAt (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) (k : ℕ) (a b : Fin 4) : ℝ :=
  if a = b then 0 else Real.pi * (k * n a b + 1) / level r k

/-- the phase of the tetrahedron with vertices `p` and edge lengths `l` -/
def phase (R : ℝ) (l : Fin 4 → Fin 4 → ℝ) (p : Fin 4 → H3) : ℝ :=
  R / (2 * Real.pi) * (angleSum l l - 2 * (H3.vol (tet p)).toReal)

/-- (a): a tetrahedron with positive volume -/
def CaseA (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) : Prop :=
  gramDet (edge r n) ≠ 0 →
    (∀ᶠ k in atTop, ∃ p, HasEdges (edgeAt r n k) p) ∧
    ∀ p : ℕ → Fin 4 → H3, (∀ᶠ k in atTop, HasEdges (edgeAt r n k) (p k)) →
      Tendsto (fun k => symbolAt r n k * level r k ^ (3 / 2 : ℝ) -
        2 * Real.pi * Real.cos (phase (level r k) (edgeAt r n k) (p k) + Real.pi / 4) /
          |gramDet (edge r n)| ^ (1 / 4 : ℝ)) atTop (𝓝 0)

end

end QOU.TaylorWoodward
