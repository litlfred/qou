import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsDegrees
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.VolumeOriented

/-!
# The volume of a representation, up to orientation

The statement of `mul_sum_iVol_eq` for a manifold on which no orientation is chosen. The manifold is the space glued by the
first triangulation. The sums of the signed volumes of the two triangulations agree for every representation of `Γ`, up to one
sign that does not depend on the representation. It is `1` when the two triangulations give the same orientation.

Archimedean step: T3 sum_iVol_eq_triangulations
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Set QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics MathlibExt.CuspChains

/-- **The volume of a representation does not depend on the ideal triangulation or the ideal points, up to one sign.** -/
theorem sum_iVol_eq_triangulations {Γ S Y : Type} [Group Γ] [MulAction Γ S] [TopologicalSpace Y]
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
    ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ ∀ (φ' : Γ → SL2) (pt₁ pt₂ : S → Option ℂ), (∀ γ c, pt₁ (γ • c) = smulB (φ' γ) (pt₁ c)) →
      (∀ γ c, pt₂ (γ • c) = smulB (φ' γ) (pt₂ c)) → ∑ i, iVol (pt₁ ∘ c i) = ε * ∑ j, iVol (pt₂ ∘ c' j) := by
  obtain ⟨e, o, i, i', δ', he, hδ, hδ'⟩ := exists_homeomorph_hasDegree ℤ hG hE hloc hc hs hp hc' hs' hp'
  have hε : ((δ' : ℤ) : ℝ) = 1 ∨ ((δ' : ℤ) : ℝ) = -1 := by
    rcases Int.units_eq_one_or δ' with h | h <;> simp [h]
  refine ⟨((δ' : ℤ) : ℝ), hε, fun φ' pt₁ pt₂ h₁ h₂ => ?_⟩
  have h3 := mul_sum_iVol_eq h hfree hE hloc o hc hs hp hG (Homeomorph.refl _) hδ hsc hps hend hG' e hδ' hsc'
    (fun i x => (he _).symm.trans (congrArg e (hps' i x))) hend' φ' h₁ h₂
  rw [Int.cast_one, one_mul] at h3
  rw [← h3]
  rcases hε with h | h <;> rw [h] <;> ring

end QOU.HyperbolicVolume.TopologicalGluing

end
