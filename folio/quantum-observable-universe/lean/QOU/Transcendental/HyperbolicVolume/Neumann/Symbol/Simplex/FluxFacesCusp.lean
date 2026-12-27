import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DivCornerCusp
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxFacesOfDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex

/-!
# The density over a labelled simplex with an ideal vertex

The first vertex is a singular point of the frame, for example an ideal point. Only its linear form has to be nonzero on the whole simplex. The
other three forms have to be nonzero near the opposite face only.

Archimedean step: T3 integral_density_cusp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {A : Type*}

/-- The field of `h ∧ dl` is integrable on the simplex and its faces, and is `O(s^(-2 + δ))` at the first vertex. -/
structure IsTame (β : (Fin 3 → ℝ) → SL2C) (l : (Fin 3 → ℝ) → ℂ) : Prop where
  bound : ∃ C δ : ℝ, 0 < δ ∧ δ ≤ 2 ∧ ∀ q ∈ corner ℝ 3 \ {0}, ∀ i, ‖logField β l q i‖ ≤ C * (∑ j, q j) ^ (-2 + δ : ℝ)
  density : IntegrableOn (density β) (corner ℝ 3)
  face₁ : IntegrableOn (fun r : Fin 2 → ℝ => logField β l ![0, r 0, r 1] 0) (corner ℝ 2)
  face₂ : IntegrableOn (fun r : Fin 2 → ℝ => logField β l ![r 0, 0, r 1] 1) (corner ℝ 2)
  face₃ : IntegrableOn (fun r : Fin 2 → ℝ => logField β l ![r 0, r 1, 0] 2) (corner ℝ 2)

/-- **The density over a labelled simplex with an ideal vertex.** -/
theorem integral_density_cusp {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {β : (Fin 3 → ℝ) → SL2C} {l : A → (Fin 3 → ℝ) → ℂ} {a : Fin 4 → A}
    {V : Set (Fin 3 → ℝ)} (h : IsLabelled x c β l a V) {U : Set (Fin 3 → ℝ)} (hU : IsOpen U) (hS : corner ℝ 3 \ {0} ⊆ U)
    (hβ : ∀ i j, ContDiffOn ℝ 2 (fun q => β q i j) U) (hl : ContDiffOn ℝ 2 (l (a 0)) U)
    (hx : ∀ q ∈ U, columnForm (x (a 0)) β q ≠ 0 ∧ Complex.exp (2 * l (a 0) q) = columnForm (x (a 0)) β q ^ 2) (ht : IsTame β (l (a 0))) :
    cls (∫ p in corner ℝ 3, density β p) = faceTerm x c (fun r => β (face 0 r)) (fun i r => l i (face 0 r)) (a 1) (a 2) (a 3) -
      faceTerm x c (fun r => β (face 1 r)) (fun i r => l i (face 1 r)) (a 0) (a 2) (a 3) +
      faceTerm x c (fun r => β (face 2 r)) (fun i r => l i (face 2 r)) (a 0) (a 1) (a 3) -
      faceTerm x c (fun r => β (face 3 r)) (fun i r => l i (face 3 r)) (a 0) (a 1) (a 2) - rogQuad (labelP x) c (a 0) (a 1) (a 2) (a 3) := by
  obtain ⟨C, δ, h1, h2, hC⟩ := ht.bound
  rw [← flux_simplex h, flux, density_faces_of_div hU hS hβ (fun q hq => (hx q hq).1) hl (fun q hq => (hx q hq).2) fun hW hd =>
    integral_div_corner_cusp hU hS hW h1 h2 hC (ht.density.congr hd) ht.face₁ ht.face₂ ht.face₃]

end QOU.HyperbolicVolume.Neumann
