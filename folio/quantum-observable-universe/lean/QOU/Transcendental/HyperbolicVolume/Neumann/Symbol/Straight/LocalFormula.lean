import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralSimplex

/-!
# The local formula for a small straight simplex

Archimedean step: T3 LabelSystem.local_formula
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {u : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- **The local formula.** Let the straight simplex with the vertices `a` lie in an open set where the frame has a smooth choice of the sign, and
where the logarithms of the four labels are defined. Then the integral of the density, plus the Rogers dilogarithm of the labels, is the
alternating sum of the terms of the faces. -/
theorem LabelSystem.local_formula (L : LabelSystem u A) {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} (h : IsSheet u U β) {a : Fin 4 → A}
    (hr : ∀ q ∈ corner ℝ 3, 0 < rad (L.pos ∘ a) q) (hU : ∀ q ∈ corner ℝ 3, straightPt (L.pos ∘ a) q ∈ U)
    (hN : ∀ i, ∀ q ∈ corner ℝ 3, straightPt (L.pos ∘ a) q ∈ L.N (a i)) (hc : ∀ i j, i < j → IsLogPair (labelP L.x) L.c (a i) (a j)) :
    cls (∫ q in corner ℝ 3, density (fun q => β (straightPt (L.pos ∘ a) q)) q) + rogQuad (labelP L.x) L.c (a 0) (a 1) (a 2) (a 3) =
      L.triTerm β (a ∘ Fin.succAbove 0) - L.triTerm β (a ∘ Fin.succAbove 1) + L.triTerm β (a ∘ Fin.succAbove 2) -
        L.triTerm β (a ∘ Fin.succAbove 3) := by
  let P := straightPt (L.pos ∘ a)
  obtain ⟨hVo, hP, hf⟩ := contDiffOn_straightPt (L.pos ∘ a)
  let O : Set (Fin 3 → ℝ) := {q | 0 < rad (L.pos ∘ a) q} ∩ P ⁻¹' (U ∩ ⋂ i, L.N (a i))
  have hO : IsOpen O := hP.continuousOn.isOpen_inter_preimage hVo (h.isOpen.inter (isOpen_iInter_of_finite fun i => L.isOpen (a i)))
  have hS : corner ℝ 3 ⊆ O := fun q hq => ⟨hr q hq, hU q hq, Set.mem_iInter.2 fun i => hN i q hq⟩
  have hP2 : ContDiffOn ℝ 2 P O := (hP.of_le (by exact WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤))).mono fun q hq => hq.1
  have H : IsLabelled L.x L.c (fun q => β (P q)) (fun i q => L.l i (P q)) a O :=
    { isOpen := hO
      subset := fun r hr => hS (face_mem 0 hr)
      smooth := fun i j => (h.smooth i j).comp hP2 fun q hq => hq.2.1
      smooth_log := fun i => (L.smooth (a i)).comp hP2 fun q hq => Set.mem_iInter.1 hq.2.2 i
      log := fun i q hq => L.log (a i) _ (Set.mem_iInter.1 hq.2.2 i) β (h.same _ hq.2.1)
      pair := hc }
  have e : ∀ i r, P (face i r) = straightPt (L.pos ∘ (a ∘ i.succAbove)) r := fun i r => hf (L.pos ∘ a) i r
  have e1 : ∀ i, (fun r => β (P (face i r))) = fun r => β (straightPt (L.pos ∘ (a ∘ i.succAbove)) r) := fun i => funext fun r => by rw [e]
  have e2 : ∀ i : Fin 4, (fun k r => L.l k (P (face i r))) = fun k r => L.l k (straightPt (L.pos ∘ (a ∘ i.succAbove)) r) := fun i =>
    funext fun k => funext fun r => by rw [e]
  rw [show cls (∫ q in corner ℝ 3, density (fun q => β (straightPt (L.pos ∘ a) q)) q) = _ from integral_density_simplex H hS, sub_add_cancel, e1, e1, e1, e1, e2, e2, e2, e2]
  rfl

end QOU.HyperbolicVolume.Neumann
