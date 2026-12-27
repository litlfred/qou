import MathlibExt.CuspChains.CuspMap
import MathlibExt.OrbitChainsBaseChange
import QOU.Transcendental.HyperbolicVolume.Ideal.RepresentationVolume
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HomologousOriented

/-!
# The volume of a representation of an oriented manifold

Let `M = Γ\Y` be a connected oriented 3-manifold with cusps and two ideal triangulations, and let `φ' : Γ → SL₂(ℂ)` be a
representation with points at infinity `pt c` for the cusps, compatible with `φ'`. Take the signed volumes of the ideal
tetrahedra at these points and add them over a triangulation. Let `δ` and `δ'` be the degrees of one tetrahedron of each
triangulation. Then `δ'` times the first sum is `δ` times the second. So if both triangulations have the orientation of `M`, the
two sums are equal, and they do not depend on the points. This is the volume of the representation (Francaviglia). The
manifold need not be hyperbolic, and `φ'` need not be discrete or faithful.

**Why.** The two sums of quadruples of cusps are homologous modulo `Γ`, and the signed volume is a cocycle.

Archimedean step: T3 mul_sum_iVol_eq
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics MathlibExt.OrbitChains MathlibExt.CuspChains
  MathlibExt.LinearSimplices MathlibExt.FundamentalClass

/-- **The volume of a representation does not depend on the ideal triangulation or the ideal points.** -/
theorem mul_sum_iVol_eq {Γ S Y M : Type} [Group Γ] [MulAction Γ S] [TopologicalSpace Y]
    [MulAction Γ Y] [ContinuousConstSMul Γ Y] {B : S → Set Y} (h : CuspNbhds Γ B)
    (hfree : ∀ (γ : Γ) (y : Y), γ • y = y → γ = 1) [TopologicalSpace M] [T2Space M] [ConnectedSpace M]
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hE : Module.finrank ℝ E = 3) (hloc : ∀ x : M, ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    (o : Orientation ℤ M 2) {q : C(Y, M)} (hc : IsCoveringMap q) (hs : Function.Surjective q)
    (hq : ∀ y y', q y = q y' ↔ ∃ γ : Γ, γ • y = y')
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) (f : GluedSimplices G ≃ₜ M) {i : Fin n} {δ : ℤ} (hδ : HasDegree o f i δ)
    {s : Fin n → IdealSimplex → Y} (hsc : ∀ i, Continuous (s i)) (hqs : ∀ i x, q (s i x) = f (Quot.mk _ (i, x)))
    {c : Fin n → Fin 4 → S} (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s i x ∈ B (c i v))
    {n' : ℕ} {G' : Gluing n'} (hG' : G'.WellFormed) (f' : GluedSimplices G' ≃ₜ M) {i' : Fin n'} {δ' : ℤ}
    (hδ' : HasDegree o f' i' δ')
    {s' : Fin n' → IdealSimplex → Y} (hsc' : ∀ i, Continuous (s' i)) (hqs' : ∀ i x, q (s' i x) = f' (Quot.mk _ (i, x)))
    {c' : Fin n' → Fin 4 → S} (hend' : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s' i x ∈ B (c' i v))
    (φ' : Γ → SL2) {pt₁ pt₂ : S → Option ℂ} (h₁ : ∀ γ c, pt₁ (γ • c) = smulB (φ' γ) (pt₁ c))
    (h₂ : ∀ γ c, pt₂ (γ • c) = smulB (φ' γ) (pt₂ c)) :
    (δ' : ℝ) * ∑ i, iVol (pt₁ ∘ c i) = δ * ∑ j, iVol (pt₂ ∘ c' j) := by
  haveI : Nonempty S := ⟨c i 0⟩
  have h1 := baseChange_mem_bd ℤ ℝ
    (smul_sub_smul_mem_bd h hfree hE hloc o hc hs hq hG f hδ hsc hqs hend hG' f' hδ' hsc' hqs' hend')
  have h2 : baseChange ℤ ℝ 4 (δ' • ∑ i, single (c i) 1 - δ • ∑ j, single (c' j) 1 : C ℤ S 4) =
      (δ' : ℝ) • ∑ i, single (c i) 1 - (δ : ℝ) • ∑ j, single (c' j) 1 := by
    simp only [map_sub, map_smul, map_sum, baseChange_single, map_one, one_smul, Int.cast_smul_eq_zsmul]
  rw [h2] at h1
  obtain ⟨k, hk, hkB⟩ := exists_cuspMap h.smul_mem h.eq_of_mem hfree
  let p' : C(Y, GluedSimplices G') := (f'.symm : C(M, GluedSimplices G')).comp q
  have hc' : IsCoveringMap p' := f'.symm.comp_isCoveringMap hc
  choose l hl using fun σ : C(Δ 3, GluedSimplices G') =>
    MathlibExt.LinearSimplices.exists_lift hc' (f'.symm.surjective.comp hs) σ
  obtain ⟨hz, -⟩ := labels_tileCycle ℝ h hG' hc' (fun y y' => f'.symm.injective.eq_iff.trans (hq y y')) hsc'
    (fun i x => (congrArg f'.symm (hqs' i x)).trans (f'.symm_apply_apply _)) hend' hk hkB hl
  have h3 := sum_iVol_eq_of_homologous h₂ h₁ (z := (δ : ℝ) • ∑ j, single (c' j) 1)
    (by rw [map_smul]; exact Submodule.smul_mem _ _ hz) h1
  have key : ∀ {m : ℕ} (q : S → Option ℂ) (w : Fin m → Fin 4 → S) (a : ℝ),
      ((a • ∑ i, single (w i) 1 : C ℝ S 4).sum fun t b => b * iVol (q ∘ t)) = a * ∑ i, iVol (q ∘ w i) := fun q w a => by
    refine ((linearCombination ℝ fun t : Fin 4 → S => iVol (q ∘ t)).map_smul a _).trans ?_
    rw [map_sum, smul_eq_mul]
    exact congrArg _ (Finset.sum_congr rfl fun i _ => by rw [linearCombination_single, one_smul])
  rwa [key, key] at h3

end QOU.HyperbolicVolume.TopologicalGluing

end
