import QOU.Transcendental.HyperbolicVolume.Smearing.Connected
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspNbhds
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HomologousTriangulations
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.NullPlanes
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Symmetry
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientChart

/-!
# Two ideal triangulations of a hyperbolic manifold have homologous cycles

Archimedean step: T3 CuspSystem.exists_unit_homologous
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Finsupp Set QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics TopologicalGluing MathlibExt.OrbitChains
  MathlibExt.LinearSimplices

/-- **The cycles of two ideal triangulations are homologous, up to a unit**, when `H³` covers the manifold. -/
theorem CuspSystem.exists_unit_homologous (R : Type) [CommRing R] {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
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
    ∃ ε : Rˣ, (∑ i, single (c i) 1 - (ε : R) • ∑ j, single (c' j) 1 : C R S 4) ∈ bd R Γ S 4 := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  haveI : ConnectedSpace (GluedSimplices G) :=
    { isPreconnected_univ := by rw [← range_eq_univ.2 hs]; exact isPreconnected_range p.continuous
      toNonempty := ⟨p basePt⟩ }
  exact TopologicalGluing.exists_unit_homologous R h.cuspNbhds hfree hG (E := EuclideanSpace ℝ (Fin 3)) (by simp)
    (MathlibExt.StraightDegree.Hyperbolic.full.exists_chart_quot hc.isLocalHomeomorph hs) hc hs hp hsc hps hend hG' hc' hs' hp' hsc' hps' hend'

end QOU.HyperbolicVolume

end
