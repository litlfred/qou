import MathlibExt.OrbitChainsBaseChange
import QOU.Transcendental.HyperbolicVolume.Ideal.RepresentationVolume
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HomologousTriangulations

/-!
# The volume of a representation

Let `M = Γ\Y` be a connected 3-manifold with cusps and two ideal triangulations, and let `φ' : Γ → SL₂(ℂ)` be a representation
with points at infinity `pt c` for the cusps, compatible with `φ'`. The signed volumes of the ideal tetrahedra at these
points, summed over a triangulation, do not depend on the triangulation, up to one sign for its orientation, nor on the
points. This is the volume of the representation (Francaviglia). The manifold need not be hyperbolic, and `φ'` need not be
discrete or faithful.

**Why.** The two sums of quadruples of cusps are homologous modulo `Γ`, and the signed volume is a cocycle.

Archimedean step: T3 sum_iVol_eq_triangulations
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics MathlibExt.OrbitChains MathlibExt.CuspChains
  MathlibExt.LinearSimplices

/-- **The volume of a representation does not depend on the ideal triangulation or the ideal points.** -/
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
  obtain ⟨m₀⟩ : Nonempty (GluedSimplices G) := inferInstance
  obtain ⟨⟨i, -⟩, -⟩ := Quot.exists_rep m₀
  haveI : Nonempty S := ⟨c i 0⟩
  obtain ⟨ε, hε⟩ := exists_unit_homologous ℤ h hfree hG hE hloc hc hs hp hsc hps hend hG' hc' hs' hp' hsc' hps' hend'
  refine ⟨((ε : ℤ) : ℝ), ?_, fun φ' pt₁ pt₂ h₁ h₂ => ?_⟩
  · rcases Int.units_eq_one_or ε with h | h <;> simp [h]
  have h1 := baseChange_mem_bd ℤ ℝ hε
  have h2 : baseChange ℤ ℝ 4 (∑ i, single (c i) 1 - (ε : ℤ) • ∑ j, single (c' j) 1 : C ℤ S 4) =
      ∑ i, single (c i) 1 - ((ε : ℤ) : ℝ) • ∑ j, single (c' j) 1 := by
    simp only [map_sub, map_smul, map_sum, baseChange_single, map_one, one_smul, Int.cast_smul_eq_zsmul]
  rw [h2] at h1
  obtain ⟨k, hk, hkB⟩ := h.exists_cuspMap hfree
  choose l hl using fun σ : C(Δ 3, GluedSimplices G') => MathlibExt.LinearSimplices.exists_lift hc' hs' σ
  obtain ⟨hz, -⟩ := labels_tileCycle ℝ h hG' hc' hp' hsc' hps' hend' hk hkB hl
  have h3 := sum_iVol_eq_of_homologous h₂ h₁ (z := ((ε : ℤ) : ℝ) • ∑ j, single (c' j) 1)
    (by rw [map_smul]; exact Submodule.smul_mem _ _ hz) h1
  have key : ∀ {m : ℕ} (q : S → Option ℂ) (w : Fin m → Fin 4 → S) (a : ℝ),
      ((a • ∑ i, single (w i) 1 : C ℝ S 4).sum fun t b => b * iVol (q ∘ t)) = a * ∑ i, iVol (q ∘ w i) := fun q w a => by
    refine ((linearCombination ℝ fun t : Fin 4 → S => iVol (q ∘ t)).map_smul a _).trans ?_
    rw [map_sum, smul_eq_mul]
    exact congrArg _ (Finset.sum_congr rfl fun i _ => by rw [linearCombination_single, one_smul])
  rw [key, ← one_smul ℝ (∑ i, single (c i) 1), key, one_mul] at h3
  exact h3

end QOU.HyperbolicVolume.TopologicalGluing

end
