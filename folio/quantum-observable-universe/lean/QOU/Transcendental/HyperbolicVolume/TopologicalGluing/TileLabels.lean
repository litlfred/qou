import MathlibExt.CuspChains.LabelClass
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.CuspLabels
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileCycle
import QOU.Transcendental.MathlibExt.SubdivisionCorners

/-!
# The labels of a triangulated space are those of its tetrahedra

Give each singular simplex of `M = Γ\H³` the cusps of the vertices of a lift. For the relative cycle of a fine subdivision of
an ideal triangulation the chain of these labels is homologous, modulo `Γ`, to the sum over the tetrahedra of the
triangulation, each with its own ideal vertices. The coefficients are in any commutative ring.

**Why.** The small simplices at an ideal vertex have only one label, so they count zero. Subdivision does not change the class
of the labels.

Archimedean step: T3 labels_tileCycle
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.OrbitChains
  MathlibExt.SingularSubdivision MathlibExt.LabelledSubdivision MathlibExt.PuncturedChains MathlibExt.SingularAffine
  MathlibExt.StraightDegree MathlibExt.CuspChains

theorem labels_tileCycle (R : Type) [CommRing R] {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) {n : ℕ} {G : Gluing n} (hG : G.WellFormed)
    {p : C(H3, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {s : Fin n → IdealSimplex → H3} (hsc : ∀ i, Continuous (s i))
    (hps : ∀ i x, p (s i x) = Quot.mk _ (i, x)) {c : Fin n → Fin 4 → S}
    (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c i v)) (s i x) < 0)
    {k : H3 → S} (hk : ∀ (γ : Γ) y, k (γ • y) = γ • k y) (hkB : ∀ c y, horo (cuspVec pt κ c) y < 0 → k y = c)
    {l : C(Δ 3, GluedSimplices G) → C(Δ 3, H3)} (hl : ∀ σ, p.comp (l σ) = σ) :
    d R S 3 (∑ i, single (c i) 1) ∈ rel R Γ S 3 ∧
      ∃ r₀, ∀ r ≥ r₀, labels R k l (tileCycle R G r) - ∑ i, single (c i) 1 ∈ bd R Γ S 4 := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  obtain ⟨L, e, he, hL1, hL2, hL3⟩ := exists_cuspLabels h hG hc hs hp hsc hps hend hk hkB
  let F : SC (singular (GluedSimplices G)) R 3 →ₗ[R] C R S 4 := labels R k l
  have hF : ∀ σ : C(Δ 3, GluedSimplices G), F (single (α := (singular (GluedSimplices G)).S 3) σ 1) =
      single (k ∘ vts (l σ)) 1 := fun σ => labels_single k l σ
  obtain ⟨r₀, hr₀⟩ := exists_corner R 3 he
  -- the labels of the small simplices
  have key : ∀ i (v : Fin 4 → Δ 3), ((∀ t (j : Fin 4), ((MathlibExt.LinearSimplices.lin v t).1 j : ℝ) ≠ 1) ∨
      ∃ w : Fin 4, ∀ t, 1 - e < ((MathlibExt.LinearSimplices.lin v t).1 w : ℝ)) →
      F (drop 3 (ev (tile G i) 3 (single v 1))) - vtx 3 (ev (L i) 3 (single v 1)) ∈ rel R Γ S 4 := by
    intro i v hv
    have e2 : vtx 3 (ev (L i) 3 (single v (1 : R))) = single ((show Δ 3 → S from L i) ∘ v) 1 := by
      rw [ev_single]
      refine (vtx_single _).trans ?_
      congr 1
      funext m
      exact congrArg (show Δ 3 → S from L i) (lin_vert_apply v m)
    rw [e2, ev_single]
    by_cases hv1 : ∀ t (j : Fin 4), ((MathlibExt.LinearSimplices.lin v t).1 j : ℝ) ≠ 1
    · -- a simplex that is defined everywhere
      have hcont : Continuous fun t => toIdeal (MathlibExt.LinearSimplices.lin v t) (hv1 t) :=
        Continuous.subtype_mk (continuous_pi fun j => by
          have h : Continuous fun s : Δ 3 => ((s.1 j : NNReal) : ℝ) :=
            NNReal.continuous_coe.comp ((continuous_apply j).comp continuous_subtype_val)
          exact h.comp (linC v).continuous) _
      let τ : C(Δ 3, H3) := ⟨fun t => s i (toIdeal (MathlibExt.LinearSimplices.lin v t) (hv1 t)), (hsc i).comp hcont⟩
      have hg : (lab (Option (GluedSimplices G))).act v (tile G i) = inc 3 (p.comp τ : C(Δ 3, GluedSimplices G)) := by
        funext t
        show tile G i (MathlibExt.LinearSimplices.lin v t) = some (p (s i (toIdeal (MathlibExt.LinearSimplices.lin v t) (hv1 t))))
        rw [hps]
        exact dif_pos (hv1 t)
      have hlift : ∀ t, p (τ t) = p (l (p.comp τ) t) := fun t => (DFunLike.congr_fun (hl (p.comp τ)) t).symm
      obtain ⟨γ, hγ⟩ := (hp _ _).1 (hlift (vert 3 0))
      have hγ' : ∀ t, γ • τ t = l (p.comp τ) t := congrFun (hc.eq_of_comp_eq
        ((isometry_smul H3 γ).continuous.comp τ.continuous) (l (p.comp τ)).continuous
        (funext fun t => ((hp _ _).2 ⟨γ, rfl⟩).symm.trans (hlift t)) (vert 3 0) hγ)
      have e3 : k ∘ vts (l (p.comp τ)) = γ • ((show Δ 3 → S from L i) ∘ v) := by
        funext m
        show k (l (p.comp τ) (vert 3 m)) = γ • (show Δ 3 → S from L i) (v m)
        rw [← hγ', hk]
        congr 1
        refine (hL1 i (MathlibExt.LinearSimplices.lin v (vert 3 m)) (hv1 _)).symm.trans ?_
        exact congrArg (show Δ 3 → S from L i) (lin_vert_apply v m)
      have e4 : F (drop 3 (single ((lab (Option (GluedSimplices G))).act v (tile G i)) 1)) =
          single (γ • ((show Δ 3 → S from L i) ∘ v)) 1 := by
        rw [hg, ← e3]
        exact (congrArg F (drop_inc _)).trans (hF _)
      rw [e4]
      exact smul_mem_rel _ γ
    · -- a simplex at an ideal vertex
      obtain ⟨w, hw⟩ := hv.resolve_left hv1
      have hno : (lab (Option (GluedSimplices G))).act v (tile G i) ∉ range (inc (M := GluedSimplices G) 3) := by
        rintro ⟨g, hg⟩
        refine hv1 fun t => ?_
        by_contra ht
        have h1 : tile G i (MathlibExt.LinearSimplices.lin v t) = none := dif_neg ht
        exact absurd ((congrFun hg t).trans h1) (by simp [inc])
      have e4 : F (drop 3 (single ((lab (Option (GluedSimplices G))).act v (tile G i)) 1)) = 0 :=
        (congrArg F (drop_of_notMem hno)).trans (map_zero F)
      rw [e4, zero_sub]
      refine Submodule.neg_mem _ (single_mem_rel fun hi => ?_)
      have h2 : ∀ m, (show Δ 3 → S from L i) (v m) = c i w := fun m => by
        refine hL2 i w (v m) ?_
        rw [← lin_vert_apply v m]; exact hw _
      have h3 : (0 : Fin 4) = 1 := hi ((h2 0).trans (h2 1).symm)
      exact absurd h3 (by decide)
  let Z : SC (lab S) R 3 := ∑ i, single (L i) 1
  have hz : sbd 2 Z ∈ glue R Γ S 2 := sbd_sum_mem_glue hG L hL3
  have h3 : vtx 3 Z = ∑ i, single (c i) 1 := by
    simp only [Z, map_sum]
    refine Finset.sum_congr rfl fun i _ => (vtx_single _).trans ?_
    congr 1
    funext v
    exact hL2 i v (vert 3 v) (by simp [vert, he])
  refine ⟨by rw [← h3, ← vtx_sbd]; exact vtx_mem_rel hz, r₀, fun r hr => ?_⟩
  set Y := ((MathlibExt.ConeSubdivisionChains.S (k := R) (bΔ 3) 3) ^ r) (single (vert 3) 1) with hY
  -- the labels of the subdivided tetrahedra
  have h1 : F (tileCycle R G r) - vtx 3 ((sS 3 ^ r) Z) ∈ rel R Γ S 4 := by
    have e1 : ∀ i, F (drop 3 (ev (tile G i) 3 Y)) - vtx 3 (ev (L i) 3 Y) ∈ rel R Γ S 4 := fun i => by
      have hsum : Y = ∑ v ∈ Y.support, Y v • single v (1 : R) := by
        conv_lhs => rw [← Finsupp.sum_single Y]
        simp [Finsupp.sum]
      rw [hsum]
      simp only [map_sum, map_smul]
      rw [← Finset.sum_sub_distrib]
      refine Submodule.sum_mem _ fun v hv => ?_
      rw [← smul_sub]
      exact Submodule.smul_mem _ _ (key i v (hr₀ r hr v hv))
    simp only [tileCycle, Z, map_sum, sS_pow_single]
    rw [← Finset.sum_sub_distrib]
    exact Submodule.sum_mem _ fun i _ => e1 i
  rw [← h3, ← sub_add_sub_cancel _ (vtx 3 ((sS 3 ^ r) Z))]
  exact Submodule.add_mem _ (rel_le_bd _ h1) (vtx_sS_pow_sub_mem hz r)

end QOU.HyperbolicVolume.TopologicalGluing

end
