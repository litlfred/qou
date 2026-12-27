import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsDegrees
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HomologousOriented

/-!
# Two ideal triangulations have homologous cycles, up to a unit

The statement of `smul_sub_smul_mem_bd` for a manifold on which no orientation is chosen. The manifold is the space glued by
the first triangulation. The sums of the quadruples of cusps, one for each triangulation, are homologous modulo `Γ`, up to a
unit of the coefficient ring. Over `ℤ` the unit is a sign: it is `1` when the two triangulations give the same orientation.

**Why.** The first triangulation orients the manifold, and the degrees of the second one are units
(`exists_homeomorph_hasDegree`).

Archimedean step: T3 exists_unit_homologous
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.Core.IdealGluingCombinatorics MathlibExt.OrbitChains MathlibExt.CuspChains

/-- **The cycles of two ideal triangulations are homologous, up to a unit.** -/
theorem exists_unit_homologous (R : Type) [CommRing R] {Γ S Y : Type} [Group Γ] [MulAction Γ S] [TopologicalSpace Y]
    [MulAction Γ Y] [ContinuousConstSMul Γ Y] {B : S → Set Y} (h : CuspNbhds Γ B)
    (hfree : ∀ (γ : Γ) (y : Y), γ • y = y → γ = 1) {n : ℕ} {G : Gluing n} (hG : G.WellFormed) [T2Space (GluedSimplices G)]
    [ConnectedSpace (GluedSimplices G)] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hE : Module.finrank ℝ E = 3)
    (hloc : ∀ x : GluedSimplices G, ∃ U : Set (GluedSimplices G), IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    {p : C(Y, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    {s : Fin n → IdealSimplex → Y} (hsc : ∀ i, Continuous (s i)) (hps : ∀ i x, p (s i x) = Quot.mk _ (i, x))
    {c : Fin n → Fin 4 → S} (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s i x ∈ B (c i v))
    {n' : ℕ} {G' : Gluing n'} (hG' : G'.WellFormed)
    {p' : C(Y, GluedSimplices G')} (hc' : IsCoveringMap p') (hs' : Function.Surjective p')
    (hp' : ∀ y y', p' y = p' y' ↔ ∃ γ : Γ, γ • y = y')
    {s' : Fin n' → IdealSimplex → Y} (hsc' : ∀ i, Continuous (s' i)) (hps' : ∀ i x, p' (s' i x) = Quot.mk _ (i, x))
    {c' : Fin n' → Fin 4 → S} (hend' : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s' i x ∈ B (c' i v)) :
    ∃ ε : Rˣ, (∑ i, single (c i) 1 - (ε : R) • ∑ j, single (c' j) 1 : C R S 4) ∈ bd R Γ S 4 := by
  obtain ⟨e, o, i, i', δ', he, hδ, hδ'⟩ := exists_homeomorph_hasDegree R hG hE hloc hc hs hp hc' hs' hp'
  have h1 := smul_sub_smul_mem_bd h hfree hE hloc o hc hs hp hG (Homeomorph.refl _) hδ hsc hps hend hG' e hδ' hsc'
    (fun i x => (he _).symm.trans (congrArg e (hps' i x))) hend'
  refine ⟨δ'⁻¹, ?_⟩
  have h2 := Submodule.smul_mem _ ((δ'⁻¹ : Rˣ) : R) h1
  rwa [smul_sub, smul_smul, Units.inv_mul, one_smul, one_smul] at h2

end QOU.HyperbolicVolume.TopologicalGluing

end
