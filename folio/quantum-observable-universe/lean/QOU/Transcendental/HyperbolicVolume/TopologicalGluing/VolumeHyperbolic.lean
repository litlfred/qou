import QOU.Transcendental.HyperbolicVolume.Smearing.Connected
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspNbhds
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.VolumeOfRepresentation
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.NullPlanes
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Symmetry
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientChart

/-!
# The volume of a representation of a hyperbolic manifold

Archimedean step: T3 CuspSystem.sum_iVol_eq_triangulations
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Finsupp Set QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics TopologicalGluing MathlibExt.OrbitChains
  MathlibExt.LinearSimplices

/-- **The volume of a representation does not depend on the ideal triangulation or the ideal points**, when `H³` covers the
manifold. -/
theorem CuspSystem.sum_iVol_eq_triangulations {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) [T2Space (GluedSimplices G)]
    {p : C(H3, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    {s : Fin n → IdealSimplex → H3} (hsc : ∀ i, Continuous (s i)) (hps : ∀ i x, p (s i x) = Quot.mk _ (i, x))
    {c : Fin n → Fin 4 → S}
    (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c i v)) (s i x) < 0)
    {n' : ℕ} {G' : Gluing n'} (hG' : G'.WellFormed)
    {p' : C(H3, GluedSimplices G')} (hc' : IsCoveringMap p') (hs' : Function.Surjective p')
    (hp' : ∀ y y', p' y = p' y' ↔ ∃ γ : Γ, γ • y = y')
    {s' : Fin n' → IdealSimplex → H3} (hsc' : ∀ i, Continuous (s' i)) (hps' : ∀ i x, p' (s' i x) = Quot.mk _ (i, x))
    {c' : Fin n' → Fin 4 → S}
    (hend' : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c' i v)) (s' i x) < 0) :
    ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ ∀ (φ' : Γ → SL2) (pt₁ pt₂ : S → Option ℂ), (∀ γ c, pt₁ (γ • c) = smulB (φ' γ) (pt₁ c)) →
      (∀ γ c, pt₂ (γ • c) = smulB (φ' γ) (pt₂ c)) → ∑ i, iVol (pt₁ ∘ c i) = ε * ∑ j, iVol (pt₂ ∘ c' j) := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  haveI : ConnectedSpace (GluedSimplices G) :=
    { isPreconnected_univ := by rw [← range_eq_univ.2 hs]; exact isPreconnected_range p.continuous
      toNonempty := ⟨p basePt⟩ }
  exact TopologicalGluing.sum_iVol_eq_triangulations h.cuspNbhds hfree hG (E := EuclideanSpace ℝ (Fin 3)) (by simp)
    (MathlibExt.StraightDegree.Hyperbolic.full.exists_chart_quot hc.isLocalHomeomorph hs) hc hs hp hsc hps hend hG' hc' hs' hp' hsc' hps' hend'

end QOU.HyperbolicVolume

end
