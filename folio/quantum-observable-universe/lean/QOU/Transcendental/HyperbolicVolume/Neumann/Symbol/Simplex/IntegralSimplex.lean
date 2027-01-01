import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex

/-!
# The Chern–Simons density over a labelled simplex

Let `β` be a frame on a tetrahedron, and label its vertices by linear forms on `ℂ²` that do not vanish on the second column of `β`. Then the
integral of the density over the tetrahedron is minus the Rogers dilogarithm of the four labels, plus the alternating sum of a term of each
face, modulo `π²`. The term of a face depends only on the restriction of the frame to the face and on the labels of its vertices. So in a
closed manifold the terms of the faces cancel.

Archimedean step: T3 integral_density_simplex
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {A : Type*}

/-- **The density over a labelled simplex.** -/
theorem integral_density_simplex {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {β : (Fin 3 → ℝ) → SL2C} {l : A → (Fin 3 → ℝ) → ℂ} {a : Fin 4 → A}
    {U : Set (Fin 3 → ℝ)} (h : IsLabelled x c β l a U) (hS : corner ℝ 3 ⊆ U) :
    cls (∫ p in corner ℝ 3, density β p) = faceTerm x c (fun r => β (face 0 r)) (fun i r => l i (face 0 r)) (a 1) (a 2) (a 3) -
      faceTerm x c (fun r => β (face 1 r)) (fun i r => l i (face 1 r)) (a 0) (a 2) (a 3) +
      faceTerm x c (fun r => β (face 2 r)) (fun i r => l i (face 2 r)) (a 0) (a 1) (a 3) -
      faceTerm x c (fun r => β (face 3 r)) (fun i r => l i (face 3 r)) (a 0) (a 1) (a 2) - rogQuad (labelP x) c (a 0) (a 1) (a 2) (a 3) := by
  rw [← flux_simplex h, flux, integral_density_faces h.isOpen hS h.smooth (fun q hq => (h.log 0 q hq).1) (h.smooth_log 0) fun q hq => (h.log 0 q hq).2]

end QOU.HyperbolicVolume.Neumann
