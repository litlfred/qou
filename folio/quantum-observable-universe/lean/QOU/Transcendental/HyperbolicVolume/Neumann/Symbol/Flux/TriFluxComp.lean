import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriFlux
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralCornerProj

/-!
# The flux through a triangle under a map

Archimedean step: T3 triFlux_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.CornerSimplex

/-- **The flux does not change** under a map `φ` that preserves the 2-form of `W`, together with a projective change of the parameters. -/
theorem triFlux_comp {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {P P' : (Fin 2 → ℝ) → Fin 3 → ℝ} {φ : (Fin 3 → ℝ) → Fin 3 → ℝ} {w : Fin 3 → ℝ} (hw : ∀ i, 0 < w i)
    (hP : ∀ r ∈ corner ℝ 2, DifferentiableAt ℝ P r) (hP' : ∀ r ∈ corner ℝ 2, DifferentiableAt ℝ P' r)
    (hφ : ∀ r ∈ corner ℝ 2, DifferentiableAt ℝ φ (P r)) (hd : ∀ r ∈ corner ℝ 2, (fderiv ℝ φ (P r)).det ≠ 0)
    (he : ∀ r ∈ corner ℝ 2, ∀ᶠ q in 𝓝 r, φ (P q) = P' (proj w q))
    (hW : ∀ r ∈ corner ℝ 2, ∀ i, ((fderiv ℝ φ (P r)).det : ℂ) * W (φ (P r)) i = ∑ j, (fderiv ℝ φ (P r) (Pi.single j 1) i : ℂ) * W (P r) j) :
    triFlux W P' = triFlux W P := by
  obtain ⟨h1, h2⟩ := integral_corner_proj hw
  rw [triFlux, ← h2]
  refine setIntegral_congr_fun (isCompact_corner 2).isClosed.measurableSet fun r hr => ?_
  obtain ⟨a, -, c, d, -⟩ := h1 r hr
  let L := fderiv ℝ φ (P r)
  let M := fderiv ℝ (proj w) r
  have e1 := (hφ r hr).hasFDerivAt.comp r (hP r hr).hasFDerivAt
  have e2 := (hP' _ d).hasFDerivAt.comp r a
  have e3 : L.comp (fderiv ℝ P r) = (fderiv ℝ P' (proj w r)).comp M := e1.unique (e2.congr_of_eventuallyEq (he r hr))
  have e4 : ∀ k i, L (partialPt P r k) i = M (Pi.single k 1) 0 * partialPt P' (proj w r) 0 i + M (Pi.single k 1) 1 * partialPt P' (proj w r) 1 i := fun k i => by
    have h := congrFun (congrArg (fun T : (Fin 2 → ℝ) →L[ℝ] Fin 3 → ℝ => T (Pi.single k 1)) e3) i
    have h3 : M (Pi.single k 1) = M (Pi.single k 1) 0 • (Pi.single 0 1 : Fin 2 → ℝ) + M (Pi.single k 1) 1 • (Pi.single 1 1 : Fin 2 → ℝ) := by
      funext j; fin_cases j <;> simp
    have h4 : L (partialPt P r k) i = fderiv ℝ P' (proj w r) (M (Pi.single k 1)) i := h
    rw [h4]
    conv_lhs => rw [h3, map_add, map_smul, map_smul]
    rfl
  have hdet : (L.det : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (hd r hr)
  have hM : (M.det : ℂ) = M (Pi.single 0 1) 0 * M (Pi.single 1 1) 1 - M (Pi.single 1 1) 0 * M (Pi.single 0 1) 1 := by rw [show M.det = _ from c]; push_cast; ring
  have hφP : φ (P r) = P' (proj w r) := (he r hr).self_of_nhds
  -- both sides after multiplication by the determinant
  have s1 : triDet (W (P' (proj w r))) (L (partialPt P r 0)) (L (partialPt P r 1)) =
      (M.det : ℂ) * triDet (W (P' (proj w r))) (partialPt P' (proj w r) 0) (partialPt P' (proj w r) 1) := by
    simp only [triDet, e4, hM]; push_cast; ring
  show (M.det : ℂ) * _ = _
  rw [← s1, ← hφP]
  exact mul_left_cancel₀ hdet (triDet_map L (hW r hr) _ _)

end QOU.HyperbolicVolume.Neumann
