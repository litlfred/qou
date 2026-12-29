import QOU.Transcendental.HyperbolicVolume.Cusped.CuspNbhds
import QOU.Transcendental.HyperbolicVolume.Ideal.RepresentationVolume
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileLabels

/-!
# The ideal volume of a triangulated space is that of its tetrahedra

Give each singular simplex of `M = Γ\H³` the signed volume of the ideal tetrahedron at the cusps of the vertices of a lift.
For the relative cycle of a fine subdivision of an ideal triangulation the sum of these volumes is the sum over the
tetrahedra of the triangulation, each with its own ideal vertices.

**Why.** The labels of the cycle are homologous to those of the tetrahedra (`labels_tileCycle`), and the signed volume is a
cocycle.

Archimedean step: T3 sum_iVol_tileCycle
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.CuspChains
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.StraightDegree

theorem sum_iVol_tileCycle {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) {n : ℕ} {G : Gluing n} (hG : G.WellFormed)
    {p : C(H3, GluedSimplices G)} (hc : IsCoveringMap p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {s : Fin n → IdealSimplex → H3} (hsc : ∀ i, Continuous (s i))
    (hps : ∀ i x, p (s i x) = Quot.mk _ (i, x)) {c : Fin n → Fin 4 → S}
    (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c i v)) (s i x) < 0)
    {k : H3 → S} (hk : ∀ (γ : Γ) y, k (γ • y) = γ • k y) (hkB : ∀ c y, horo (cuspVec pt κ c) y < 0 → k y = c)
    {l : C(Δ 3, GluedSimplices G) → C(Δ 3, H3)} (hl : ∀ σ, p.comp (l σ) = σ) :
    ∃ r₀, ∀ r ≥ r₀, ((tileCycle ℝ G r).sum fun σ a => a * iVol (pt ∘ k ∘ vts (l σ))) = ∑ i, iVol (pt ∘ c i) := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  have hpt : ∀ γ c, pt (γ • c) = smulB (φ γ) (pt c) := h.toHoro.2.1
  obtain ⟨hz, r₀, H⟩ := labels_tileCycle ℝ h.cuspNbhds hG hc hp hsc hps hend hk hkB hl
  refine ⟨r₀, fun r hr => ?_⟩
  have h1 := sum_iVol_eq_of_homologous hpt hpt hz (H r hr)
  have h2 : ((∑ i, single (c i) 1 : MathlibExt.OrbitChains.C ℝ S 4).sum fun w a => a * iVol (pt ∘ w)) = ∑ i, iVol (pt ∘ c i) := by
    refine (map_sum (linearCombination ℝ fun w : Fin 4 → S => iVol (pt ∘ w)) _ _).trans ?_
    exact Finset.sum_congr rfl fun i _ => by rw [linearCombination_single, one_smul]
  rw [← h2, ← h1, labels_eq_mapDomain]
  exact (Finsupp.sum_mapDomain_index (h := fun w a => a * iVol (pt ∘ w)) (fun _ => zero_mul _) fun _ _ _ => add_mul _ _ _).symm

end QOU.HyperbolicVolume.TopologicalGluing

end
