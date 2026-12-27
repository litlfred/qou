import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.ProjTriangle
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.Face
import Mathlib.MeasureTheory.Function.Jacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralCornerProj

/-!
# The integral of `h ∧ dl` over a triangle, for a projective change of the parameters

Archimedean step: T3 faceInt_proj
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The integral does not change** when the parameters change by a projective map. -/
theorem faceInt_proj {w : Fin 3 → ℝ} (hw : ∀ i, 0 < w i) {B : (Fin 2 → ℝ) → SL2C} {l : (Fin 2 → ℝ) → ℂ}
    (hB : ∀ r ∈ corner ℝ 2 \ {0}, (∀ i j, DifferentiableAt ℝ (fun q => B q i j) r) ∧ DifferentiableAt ℝ l r) :
    faceInt (fun r => B (proj w r)) (fun r => l (proj w r)) = faceInt B l := by
  have hm : MeasurableSet (corner ℝ 2) := (isCompact_corner 2).isClosed.measurableSet
  let L' : (Fin 2 → ℝ) → (Fin 2 → ℝ) →L[ℝ] Fin 2 → ℝ := fun r => fderiv ℝ (proj w) r
  obtain ⟨hL', key⟩ := integral_corner_proj hw
  let G : (Fin 2 → ℝ) → ℂ := fun r => diagAt B r (Pi.single 0 1) * fderiv ℝ l r (Pi.single 1 1) - diagAt B r (Pi.single 1 1) * fderiv ℝ l r (Pi.single 0 1)
  refine Eq.trans (integral_congr_ae ?_) (key G)
  have h0 : ∀ᵐ r ∂(volume.restrict (corner ℝ 2)), r ≠ 0 := ae_restrict_of_ae (compl_mem_ae_iff.2 (measure_singleton _))
  filter_upwards [ae_restrict_mem hm, h0] with r hr hr0
  obtain ⟨a, b, c, d, e⟩ := hL' r hr
  obtain ⟨hB1, hl1⟩ := hB _ ⟨d, e hr0⟩
  have hv : ∀ v : Fin 2 → ℝ, v = v 0 • (Pi.single 0 1 : Fin 2 → ℝ) + v 1 • (Pi.single 1 1 : Fin 2 → ℝ) := fun v => by funext j; fin_cases j <;> simp
  have hdl : ∀ v, fderiv ℝ (fun r => l (proj w r)) r v = fderiv ℝ l (proj w r) (L' r v) := fun v =>
    congrArg (fun T : (Fin 2 → ℝ) →L[ℝ] ℂ => T v) (hl1.hasFDerivAt.comp r a).fderiv
  have hdA : ∀ s v : Fin 2 → ℝ, diagAt B s v = v 0 * diagAt B s (Pi.single 0 1) + v 1 * diagAt B s (Pi.single 1 1) := fun s v => by
    conv_lhs => rw [hv v]
    simp only [diagAt, formH, map_add, map_smul, Complex.real_smul]; ring
  have hlA : ∀ s v : Fin 2 → ℝ, fderiv ℝ l s v = v 0 * fderiv ℝ l s (Pi.single 0 1) + v 1 * fderiv ℝ l s (Pi.single 1 1) := fun s v => by
    conv_lhs => rw [hv v]
    simp only [map_add, map_smul, Complex.real_smul]
  show diagAt (fun r => B (proj w r)) r (Pi.single 0 1) * _ - diagAt (fun r => B (proj w r)) r (Pi.single 1 1) * _ = ((L' r).det : ℂ) * G (proj w r)
  rw [show (L' r).det = _ from c, diagAt_comp a hB1, diagAt_comp a hB1, hdl, hdl, hdA _ (L' r (Pi.single 0 1)), hdA _ (L' r (Pi.single 1 1)),
    hlA _ (L' r (Pi.single 0 1)), hlA _ (L' r (Pi.single 1 1))]
  simp only [G, L']; push_cast; ring

end QOU.HyperbolicVolume.Neumann
