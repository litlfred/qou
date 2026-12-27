import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DivCorner
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxFacesOfDiv

/-!
# The density over a tetrahedron as a sum over the four faces

Archimedean step: T3 integral_density_faces
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The density over a tetrahedron is a sum over the faces.** -/
theorem integral_density_faces {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} (hU : IsOpen U) (hS : corner ℝ 3 ⊆ U)
    (hβ : ∀ i j, ContDiffOn ℝ 2 (fun q => β q i j) U) {x : Fin 2 → ℂ} (hx : ∀ q ∈ U, columnForm x β q ≠ 0) {l : (Fin 3 → ℝ) → ℂ}
    (hl : ContDiffOn ℝ 2 l U) (h : ∀ q ∈ U, Complex.exp (2 * l q) = columnForm x β q ^ 2) :
    ∫ p in corner ℝ 3, density β p = faceInt (fun r => β (face 0 r)) (fun r => l (face 0 r)) - faceInt (fun r => β (face 1 r)) (fun r => l (face 1 r)) +
      faceInt (fun r => β (face 2 r)) (fun r => l (face 2 r)) - faceInt (fun r => β (face 3 r)) (fun r => l (face 3 r)) := by
  exact density_faces_of_div hU (diff_subset.trans hS) hβ hx hl h fun hW _ => integral_div_corner hU hS hW

end QOU.HyperbolicVolume.Neumann
