import MathlibExt.CuspChains.CuspMap
import QOU.Transcendental.MathlibExt.CompactConnectedSuperset
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileCycleClass

/-!
# Two ideal triangulations of an oriented manifold have homologous cycles

Let `M = Γ\Y` be a connected 3-manifold with cusps and an orientation over a commutative ring `R`, with two ideal
triangulations: homeomorphisms from two spaces glued from ideal tetrahedra. Outside a set that is compact modulo `Γ`, the
space `Y` is a union of disjoint neighbourhoods of cusps (`CuspNbhds`). Each tetrahedron of either triangulation has four
cusps, the ends of a lift. Let `δ` and `δ'` be the degrees of one tetrahedron of each triangulation, for instance `1` when the
numbering of its vertices agrees with the orientation of `M`. Then `δ'` times the sum of the quadruples of cusps of the first
triangulation is homologous modulo `Γ` to `δ` times that of the second. So triangulations with the same orientation have
homologous cycles, with no sign. The manifold need not be hyperbolic, and `Y` need not be simply connected.

**Why.** On a compact connected subset of `M` the two triangulations represent `δ` and `δ'` times one class
(`exists_relCyc_labels`). The labels of a relative cycle depend only on its class.

Archimedean step: T3 smul_sub_smul_mem_bd
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.Core.IdealGluingCombinatorics MathlibExt.OrbitChains MathlibExt.CuspChains MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.StraightDegree MathlibExt.LocalHomology
  MathlibExt.MayerVietorisChains MathlibExt.CycleClass MathlibExt.FundamentalClass

/-- **The cycles of two ideal triangulations of an oriented manifold are homologous, in the ratio of their degrees.** -/
theorem smul_sub_smul_mem_bd {R : Type} [CommRing R] {Γ S Y M : Type} [Group Γ] [MulAction Γ S] [TopologicalSpace Y]
    [MulAction Γ Y] [ContinuousConstSMul Γ Y] {B : S → Set Y} (h : CuspNbhds Γ B)
    (hfree : ∀ (γ : Γ) (y : Y), γ • y = y → γ = 1) [TopologicalSpace M] [T2Space M] [ConnectedSpace M]
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hE : Module.finrank ℝ E = 3) (hloc : ∀ x : M, ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    (o : Orientation R M 2) {q : C(Y, M)} (hc : IsCoveringMap q) (hs : Function.Surjective q)
    (hq : ∀ y y', q y = q y' ↔ ∃ γ : Γ, γ • y = y')
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) (f : GluedSimplices G ≃ₜ M) {i : Fin n} {δ : R} (hδ : HasDegree o f i δ)
    {s : Fin n → IdealSimplex → Y} (hsc : ∀ i, Continuous (s i)) (hqs : ∀ i x, q (s i x) = f (Quot.mk _ (i, x)))
    {c : Fin n → Fin 4 → S} (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s i x ∈ B (c i v))
    {n' : ℕ} {G' : Gluing n'} (hG' : G'.WellFormed) (f' : GluedSimplices G' ≃ₜ M) {i' : Fin n'} {δ' : R}
    (hδ' : HasDegree o f' i' δ')
    {s' : Fin n' → IdealSimplex → Y} (hsc' : ∀ i, Continuous (s' i)) (hqs' : ∀ i x, q (s' i x) = f' (Quot.mk _ (i, x)))
    {c' : Fin n' → Fin 4 → S} (hend' : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s' i x ∈ B (c' i v)) :
    (δ' • ∑ i, single (c i) 1 - δ • ∑ j, single (c' j) 1 : C R S 4) ∈ bd R Γ S 4 := by
  haveI : ProperSpace E := FiniteDimensional.proper ℝ E
  haveI : Nonempty S := ⟨c i 0⟩
  obtain ⟨k, hk, hkB⟩ := exists_cuspMap h.smul_mem h.eq_of_mem hfree
  -- a compact connected set that contains the compact core and the two centres
  obtain ⟨A, hA, hAt⟩ := h.thick
  obtain ⟨K, hAK, hK, hKc⟩ := MathlibExt.CompactConnected.exists_isPreconnected_superset hloc
    (((hA.image q.continuous).insert (f (Quot.mk _ (i, centre)))).insert (f' (Quot.mk _ (i', centre))))
  have hcore : ∀ y, q y ∉ K → ∃ a, y ∈ B a := fun y hy => by
    by_contra hne
    push_neg at hne
    obtain ⟨γ, hγ⟩ := hAt y hne
    exact hy (hAK (mem_insert_of_mem _ (mem_insert_of_mem _ ⟨γ • y, hγ, ((hq y _).2 ⟨γ, rfl⟩).symm⟩)))
  -- lifts, and the class of the orientation
  choose l hl using fun σ : C(Δ 3, M) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  choose l₄ hl₄ using fun σ : C(Δ 4, M) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  obtain ⟨α, hα⟩ := MathlibExt.CompactExtends.extends_of_isCompact hE hloc hK fun x _ => o.locallyConsistent x
  obtain ⟨u, hu, h1, h2⟩ := exists_relCyc_labels h hE hloc o hc hq hG f hδ hsc hqs hend hk hkB hl hK hKc
    (hAK (mem_insert_of_mem _ (mem_insert _ _))) hα
  obtain ⟨u', hu', h1', h2'⟩ := exists_relCyc_labels h hE hloc o hc hq hG' f' hδ' hsc' hqs' hend' hk hkB hl hK hKc
    (hAK (mem_insert _ _)) hα
  let a : relCyc (onSetCpx R (MathlibExt.SingularNaturality.inS Kᶜ)) 2 := ⟨u, hu⟩
  have h5 : relCls _ 2 (δ' • a - δ • ⟨u', hu'⟩) = 0 := by
    rw [map_sub, map_smul, map_smul, h1, h1', smul_comm, sub_self]
  obtain ⟨b, hb⟩ := (relCls_eq_zero_iff _ 2 _).1 h5
  have h6 := labels_sub_mem_bd (Γ := Γ) (R := R) (n := 2) hk (fun τ τ' ht => by
      obtain ⟨γ, hγ⟩ := (hq _ _).1 (DFunLike.congr_fun ht (vert 3 0))
      exact ⟨γ, fun t => (congrFun (hc.eq_of_comp_eq ((continuous_const_smul γ).comp τ.continuous) τ'.continuous
        (funext fun t => ((hq _ _).2 ⟨γ, rfl⟩).symm.trans (DFunLike.congr_fun ht t)) (vert 3 0) hγ) t).symm⟩)
    (K := K) (fun τ hτ => by
      have hlc : IsLocallyConstant (k ∘ τ) := (IsLocallyConstant.iff_exists_open _).2 fun t => by
        obtain ⟨a, ha⟩ := hcore _ (hτ t)
        exact ⟨τ ⁻¹' B a, (h.isOpen a).preimage τ.continuous, ha,
          fun t' ht' => (hkB a _ ht').trans (hkB a _ ha).symm⟩
      exact fun t t' => hlc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ t) (mem_univ t'))
    hl hl₄ (u := δ' • u) (u' := δ • u') (b := b) hb
  rw [map_smul, map_smul] at h6
  have h8 : (δ' • ∑ i, single (c i) 1 - δ • ∑ j, single (c' j) 1 : C R S 4) =
      (δ' • labels R k l u - δ • labels R k l u') - δ' • (labels R k l u - ∑ i, single (c i) 1) +
        δ • (labels R k l u' - ∑ j, single (c' j) 1) := by
    rw [smul_sub, smul_sub]; abel
  rw [h8]
  exact Submodule.add_mem _ (Submodule.sub_mem _ h6 (Submodule.smul_mem _ _ h2)) (Submodule.smul_mem _ _ h2')

end QOU.HyperbolicVolume.TopologicalGluing

end
