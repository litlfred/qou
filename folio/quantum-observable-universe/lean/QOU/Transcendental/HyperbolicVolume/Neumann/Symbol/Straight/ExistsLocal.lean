import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.ExistsTerm
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LocalFormula
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SimplexIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Near
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.NearLog

/-!
# The local formula for all labelled points near a given point

Archimedean step: T3 LabelSystem.exists_local
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.FluidDynamics

variable {u : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- The label `a` belongs to a point of `W`, with a good linear form and the logarithm that is normalised at the point. -/
structure LabelSystem.IsPoint (L : LabelSystem u A) (W : Set (Fin 3 → ℝ)) (a : A) : Prop where
  mem : L.pos a ∈ W
  good : GoodForm (L.x a) (u (L.pos a))
  nbhd : L.N a = pointNbhd u W (L.x a) (L.pos a)

/-- **The local formula near a point.** Every point `y` of `W` has a neighbourhood such that the signed integral of the density of the frame over the
simplex with any four labelled points of the neighbourhood, corrected by the dilogarithm of the labels, is the alternating sum of the terms of
the faces. -/
theorem LabelSystem.exists_local (L : LabelSystem u A) {W : Set (Fin 3 → ℝ)} (hWU : W ⊆ upperHalfSpace)
    (hW : ∀ p ∈ W, ∃ U β, p ∈ U ∧ U ⊆ W ∧ IsSheet u U β) {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ U β, U ⊆ W → IsSheet u U β → ∀ p ∈ U, κ p = density β p)
    (hc : ∀ a b, L.pos a ≠ L.pos b → IsLogPair (labelP L.x) L.c a b) {y : Fin 3 → ℝ} (hy : y ∈ W) :
    ∃ B : Set (Fin 3 → ℝ), IsOpen B ∧ y ∈ B ∧ B ⊆ W ∧ ∀ a : Fin 4 → A, (∀ i, L.IsPoint W (a i) ∧ L.pos (a i) ∈ B) → Function.Injective (L.pos ∘ a) →
      ∃ U β, (∀ i : Fin 4, L.Good W U β (a ∘ i.succAbove)) ∧
        cls (-∫ y, (deg Hyperbolic.volForm (hermVec ∘ L.pos ∘ a) (liftH y) : ℂ) * (κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3) ∂H3.vol) +
          rogQuad (labelP L.x) L.c (a 0) (a 1) (a 2) (a 3) =
        L.triTerm β (a ∘ Fin.succAbove 0) - L.triTerm β (a ∘ Fin.succAbove 1) + L.triTerm β (a ∘ Fin.succAbove 2) -
          L.triTerm β (a ∘ Fin.succAbove 3) := by
  obtain ⟨U, β, hyU, hUW, hs, hU⟩ := exists_common_nbhd hW hy
  have hUn := hs.isOpen.mem_nhds hyU
  obtain ⟨B3, o3, y3, s3, h3⟩ := straightPt_near 3 (hWU hy) hUn
  obtain ⟨B2, o2, y2, s2, h2⟩ := straightPt_near 2 (hWU hy) hUn
  refine ⟨B3 ∩ B2, o3.inter o2, ⟨y3, y2⟩, fun p hp => hUW (s3 hp.1), fun a ha hinj => ⟨U, β, fun i => ?_, ?_⟩⟩
  · have h := h2 (L.pos ∘ a ∘ i.succAbove) fun j => (ha (i.succAbove j)).2.2
    refine ⟨hs, hUW, fun r hr => (h r hr).1, fun r hr => (h r hr).2, fun j r hr => ?_⟩
    have hp := (ha (i.succAbove j)).1
    show _ ∈ L.N (a (i.succAbove j))
    rw [hp.nbhd]
    exact (hU _ (s3 (ha _).2.1) _ hp.good).2 (h r hr).2
  · have h := h3 (L.pos ∘ a) fun j => (ha j).2.1
    rw [← vol_integral_straightPt.2.2 (fun q hq => (h q hq.1).1) hs (fun q hq => (h q hq.1).2) fun q hq => hκ U β hUW hs _ (h q hq.1).2]
    exact L.local_formula hs (fun q hq => (h q hq).1) (fun q hq => (h q hq).2)
      (fun i q hq => by rw [(ha i).1.nbhd]; exact (hU _ (s3 (ha i).2.1) _ (ha i).1.good).2 (h q hq).2)
      fun i j hij => hc _ _ fun e => hij.ne (hinj e)

end QOU.HyperbolicVolume.Neumann
