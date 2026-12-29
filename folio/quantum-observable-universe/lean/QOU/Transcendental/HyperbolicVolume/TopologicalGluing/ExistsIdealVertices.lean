import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsEnd
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsLift
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.SignedVolume

/-!
# Every ideal triangulation has ideal vertices, and its volumes add up

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps, glued from ideal tetrahedra. The tetrahedra lift to `H³`, the ends of
each lift converge to four cusps, and the signed volumes of the ideal tetrahedra at these cusps add up to the volume of `M`,
up to one sign for the orientation of the gluing. So every topological ideal triangulation computes the volume.

Archimedean step: T3 CuspSystem.exists_idealVertices
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics TopologicalGluing MathlibExt.StraightDegree

/-- **Every ideal triangulation of a hyperbolic 3-manifold with cusps computes its volume.** -/
theorem CuspSystem.exists_idealVertices {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) [T2Space (GluedSimplices G)] [MeasurableSpace (GluedSimplices G)]
    [BorelSpace (GluedSimplices G)] {p : C(H3, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {μ : Measure (GluedSimplices G)} (hμ : Descends p H3.vol μ) :
    ∃ (s : Fin n → IdealSimplex → H3) (c : Fin n → Fin 4 → S), (∀ i, Continuous (s i)) ∧
      (∀ i x, p (s i x) = Quot.mk _ (i, x)) ∧
      (∀ i, ∀ r : ℝ, ∃ e > 0, ∀ v (x : IdealSimplex), 1 - e < x.1 v → horo (cuspVec pt κ (c i v)) (s i x) < -r) ∧
      μ univ ≠ ⊤ ∧ (∑ i, iVol (pt ∘ c i) = (μ univ).toReal ∨ ∑ i, iVol (pt ∘ c i) = -(μ univ).toReal) := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  have hq : IsHyperbolicCover p :=
    { cov := hc, surj := hs
      deck := fun y y' hyy => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 hyy
        exact ⟨fun z => γ • z, isometry_smul H3 γ, fun z => ((hp z _).2 ⟨γ, rfl⟩).symm, hγ⟩ }
  choose y hy using fun i : Fin n => hs (Quot.mk _ (i, centre))
  choose s hsc _ hps using fun i => exists_simplex_lift hq.cov i centre (y i) (hy i)
  have hK : ∀ r (y : H3), p y ∉ cuspCore p pt κ r → ∃ c, horo (cuspVec pt κ c) y < -r := fun r y hy => by
    by_contra hne
    push_neg at hne
    exact hy ⟨y, hne, rfl⟩
  choose c hend using fun i => exists_end h.toHoro.1 hG (h.cuspCore_props hc hs hp).1 hK (hsc i) (hps i)
  refine ⟨s, c, hsc, hps, hend, h.sum_iVol_triangulation hfree hG hc hs hp hμ hsc hps fun i v => ?_⟩
  obtain ⟨e, he, h0⟩ := hend i 0
  exact ⟨e, he, fun x hx => (h0 v x hx).trans_eq neg_zero⟩

end QOU.HyperbolicVolume

end
