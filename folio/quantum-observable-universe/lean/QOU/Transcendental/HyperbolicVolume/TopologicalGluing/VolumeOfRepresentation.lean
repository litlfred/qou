import MathlibExt.OrbitChainsBaseChange
import QOU.Transcendental.HyperbolicVolume.Ideal.RepresentationVolume
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HomologousTriangulations

/-!
# Every ideal triangulation computes the volume of a representation

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps and two ideal triangulations. Let `φ' : Γ → SL₂(ℂ)` be a representation,
or any map, that need not be the one of the hyperbolic structure, and let `pt₁` and `pt₂` send the cusps of `H³` to points of
the sphere at infinity such that `pt₁ (γ c) = φ' γ · pt₁ c`, and the same for `pt₂`. Straighten the tetrahedra of one
triangulation with vertices at the points `pt₁`, and those of the other at the points `pt₂`. The two sums of signed volumes are
equal up to a sign, which does not depend on `φ'`, `pt₁` or `pt₂`: it compares the two orientations. So the sum depends only on
the representation, and it is its volume. Such a map `pt₁` exists when the image of the stabiliser of each cusp fixes a point at
infinity.

**Why.** The cycles of the two triangulations are homologous over `ℤ` up to a unit (`exists_unit_homologous`), and the signed
volume is a cocycle (`sum_iVol_eq_of_homologous`).

Archimedean step: T3 CuspSystem.sum_iVol_eq_triangulations
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Finsupp Set QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics TopologicalGluing MathlibExt.OrbitChains
  MathlibExt.CuspChains MathlibExt.LinearSimplices

/-- **The volume of a representation does not depend on the ideal triangulation or the ideal points.** -/
theorem CuspSystem.sum_iVol_eq_triangulations {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) [T2Space (GluedSimplices G)]
    {p : C(H3, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    {s : Fin n → IdealSimplex → H3} (hsc : ∀ i, Continuous (s i)) (hps : ∀ i x, p (s i x) = Quot.mk _ (i, x))
    {c : Fin n → Fin 4 → S}
    (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c i v)) (s i x) < 0)
    {n' : ℕ} {G' : Gluing n'} (hG' : G'.WellFormed) [T2Space (GluedSimplices G')]
    {p' : C(H3, GluedSimplices G')} (hc' : IsCoveringMap p') (hs' : Function.Surjective p')
    (hp' : ∀ y y', p' y = p' y' ↔ ∃ γ : Γ, γ • y = y')
    {s' : Fin n' → IdealSimplex → H3} (hsc' : ∀ i, Continuous (s' i)) (hps' : ∀ i x, p' (s' i x) = Quot.mk _ (i, x))
    {c' : Fin n' → Fin 4 → S}
    (hend' : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c' i v)) (s' i x) < 0) :
    ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ ∀ (φ' : Γ → SL2) (pt₁ pt₂ : S → Option ℂ), (∀ γ c, pt₁ (γ • c) = smulB (φ' γ) (pt₁ c)) →
      (∀ γ c, pt₂ (γ • c) = smulB (φ' γ) (pt₂ c)) → ∑ i, iVol (pt₁ ∘ c i) = ε * ∑ j, iVol (pt₂ ∘ c' j) := by
  obtain ⟨⟨i, -⟩, -⟩ := Quot.exists_rep (p basePt)
  haveI : Nonempty S := ⟨c i 0⟩
  obtain ⟨ε, hε⟩ := h.exists_unit_homologous ℤ hfree hG hc hs hp hsc hps hend hG' hc' hs' hp' hsc' hps' hend'
  refine ⟨((ε : ℤ) : ℝ), ?_, fun φ' pt₁ pt₂ h₁ h₂ => ?_⟩
  · rcases Int.units_eq_one_or ε with h | h <;> simp [h]
  have h1 := baseChange_mem_bd ℤ ℝ hε
  have h2 : baseChange ℤ ℝ 4 (∑ i, single (c i) 1 - (ε : ℤ) • ∑ j, single (c' j) 1 : C ℤ S 4) =
      ∑ i, single (c i) 1 - ((ε : ℤ) : ℝ) • ∑ j, single (c' j) 1 := by
    simp only [map_sub, map_smul, map_sum, baseChange_single, map_one, one_smul, Int.cast_smul_eq_zsmul]
  rw [h2] at h1
  obtain ⟨k, hk, hkB⟩ := h.exists_cuspMap hfree hc' hp'
  choose l hl using fun σ : C(Δ 3, GluedSimplices G') => MathlibExt.LinearSimplices.exists_lift hc' hs' σ
  obtain ⟨hz, -⟩ := labels_tileCycle ℝ h hG' hc' hs' hp' hsc' hps' hend' hk hkB hl
  have h3 := sum_iVol_eq_of_homologous h₂ h₁ (z := ((ε : ℤ) : ℝ) • ∑ j, single (c' j) 1)
    (by rw [map_smul]; exact Submodule.smul_mem _ _ hz) h1
  have key : ∀ {m : ℕ} (q : S → Option ℂ) (w : Fin m → Fin 4 → S) (a : ℝ),
      ((a • ∑ i, single (w i) 1 : C ℝ S 4).sum fun t b => b * iVol (q ∘ t)) = a * ∑ i, iVol (q ∘ w i) := fun q w a => by
    refine ((linearCombination ℝ fun t : Fin 4 → S => iVol (q ∘ t)).map_smul a _).trans ?_
    rw [map_sum, smul_eq_mul]
    exact congrArg _ (Finset.sum_congr rfl fun i _ => by rw [linearCombination_single, one_smul])
  rw [key, ← one_smul ℝ (∑ i, single (c i) 1), key, one_mul] at h3
  exact h3

end QOU.HyperbolicVolume

end
