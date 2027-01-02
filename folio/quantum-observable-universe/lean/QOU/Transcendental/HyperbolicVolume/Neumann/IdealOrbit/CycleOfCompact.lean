import MathlibExt.CuspChains.CuspMap
import MathlibExt.CuspChains.LabelClass
import MathlibExt.CuspChains.Proportional
import MathlibExt.CuspChains.PushHomologous
import MathlibExt.SingularBaseChange
import QOU.Transcendental.HyperbolicVolume.Cusped.IdealVertices
import QOU.Transcendental.HyperbolicVolume.Cusped.SumVolume
import QOU.Transcendental.MathlibExt.StraightDegree.SumVolume

/-!
# A cycle of ideal tetrahedra for every compact hyperbolic manifold

Let `Γ` permute ideal points. A compact hyperbolic 3-manifold `M = ℍ³/Γ` has an integral cycle of ideal tetrahedra at these points, modulo the group, whose
signed volume over every measurable set `A` of `M` is the volume of `A`. No triangulation of the manifold is used.

**Why.** The fundamental class is represented by an integral singular cycle. Its simplices are lifted to `ℍ³`, and each vertex is moved to an ideal point in
an equivariant way. The signed volume over an invariant set is an invariant cocycle on the tuples of points and ideal points, and the two cycles are
homologous there. For the straight simplices with the lifted vertices, the volume over `A` is known (`Geom.Quot.sum_svol_eq`).

Archimedean step: T3 exists_idealCycle_of_compact
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory Finsupp QOU.FluidDynamics GromovNorm MathlibExt.OrbitChains MathlibExt.CuspChains MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.StraightDegree
  MathlibExt.LocalHomology MathlibExt.MayerVietorisChains
  MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.CycleClass MathlibExt.FundamentalClass MathlibExt.LimitSection MathlibExt.SingularBaseChange

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **A cycle of ideal tetrahedra with the right volume over every set.** -/
theorem exists_idealCycle_of_compact {Γ S M : Type} [Group Γ] [MulAction Γ S] [Nonempty S] [MulAction Γ H3] [TopologicalSpace M] [T2Space M]
    [CompactSpace M] [MeasurableSpace M] [BorelSpace M] {φ : Γ → SL2} (act : ∀ γ y, smulH (φ γ) y = γ • y) {pt : S → Option ℂ}
    (hpt : ∀ γ c, pt (γ • c) = smulB (φ γ) (pt c)) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {μ : Measure M} (hμ : Descends p H3.vol μ) :
    ∃ z : C ℤ S 4, d ℤ S 3 z ∈ rel ℤ Γ S 3 ∧ ∀ A : Set M, MeasurableSet A →
      linearCombination ℤ (fun s : Fin 4 → S => (idealVertices act hpt).vol (p ⁻¹' A) (Sum.inr ∘ s)) z = (μ A).toReal := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by rw [← act, ← act, dist_smulH]⟩
  have hq : Hyperbolic.geom.Quot H3.vol p :=
    { cov := hc, surj := hs
      deck := fun y y' he => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 he
        exact ⟨Hyperbolic.act (φ γ), Hyperbolic.sym (φ γ), fun z => (congrArg p (act γ z)).trans ((hp z _).2 ⟨γ, rfl⟩).symm, (act γ y).trans hγ⟩ }
  obtain ⟨o', ho', -⟩ := hq.cover.exists_orientation (k := ℤ) Hyperbolic.full
  obtain ⟨k, hk, -⟩ := exists_cuspMap (Γ := Γ) (S := S) (Y := H3) (B := fun _ => ∅) (fun _ _ _ h => h.elim) (fun h => h.elim) hfree
  choose l₂ hl₂ using fun σ : C(Δ 2, M) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  choose l hl using fun σ : C(Δ 3, M) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  -- an integral cycle in the fundamental class
  obtain ⟨u, hu⟩ := absCls_surjective 2 (fundamentalClass (k := ℤ) (E := EuclideanSpace ℝ (Fin 3)) (n := 2) (by simp)
    (Hyperbolic.full.exists_chart_quot hc.isLocalHomeomorph hs) o')
  have hu0 : sbd 2 u.1 = 0 := LinearMap.mem_ker.1 u.2
  have hlift : ∀ τ τ' : C(Δ 2, H3), p.comp τ = p.comp τ' → ∃ γ : Γ, ∀ t, τ' t = γ • τ t := fun τ τ' ht => by
    obtain ⟨γ, hγ⟩ := (hp _ _).1 (DFunLike.congr_fun ht (vert 2 0))
    exact ⟨γ, fun t => (congrFun (hc.eq_of_comp_eq ((continuous_const_smul γ).comp τ.continuous) τ'.continuous
      (funext fun t => ((hp _ _).2 ⟨γ, rfl⟩).symm.trans (DFunLike.congr_fun ht t)) (vert 2 0) hγ) t).symm⟩
  -- the labels of the cycle, for every equivariant map
  have hlab : ∀ {X : Type} [MulAction Γ X] {κ : H3 → X}, (∀ (γ : Γ) y, κ (γ • y) = γ • κ y) → d ℤ X 3 (labels ℤ κ l u.1) ∈ rel ℤ Γ X 3 :=
    fun {X _ κ} hκ => d_labels_mem_rel (n := 1) hκ hlift (K := univ) (fun τ hτ => (hτ (vert 2 0) (mem_univ _)).elim) hl₂ hl (by
      rw [hu0]; exact Submodule.zero_mem _)
  refine ⟨labels ℤ k l u.1, hlab hk, fun A hA => ?_⟩
  -- the signed volume is an invariant cocycle on the points and the ideal points
  let J := idealVertices act hpt
  have hB : ∀ γ : Γ, ∀ y, γ • y ∈ p ⁻¹' A ↔ y ∈ p ⁻¹' A := fun γ y => by rw [mem_preimage, mem_preimage, ← (hp y _).2 ⟨γ, rfl⟩]
  obtain ⟨a1, a2, a3, a4⟩ := (J.vol_cocycle Hyperbolic.nullPlanes).2 hB
  let F : C ℝ (H3 ⊕ S) 4 →ₗ[ℝ] ℝ := linearCombination ℝ (J.vol (p ⁻¹' A))
  let z : C ℝ (H3 ⊕ S) 4 := labels ℝ (Sum.inl : H3 → H3 ⊕ S) l (scalars ℤ ℝ 3 u.1)
  let r : H3 ⊕ S → H3 ⊕ S := Sum.elim (Sum.inr ∘ k) Sum.inr
  have hr : ∀ (γ : Γ) x, r (γ • x) = γ • r x := by
    rintro γ (y | c)
    · exact congrArg Sum.inr (hk γ y)
    · rfl
  have hz : d ℝ (H3 ⊕ S) 3 z ∈ rel ℝ Γ (H3 ⊕ S) 3 :=
    d_labels_mem_rel (n := 1) (κ := (Sum.inl : H3 → H3 ⊕ S)) (fun _ _ => rfl) hlift (K := univ)
      (fun τ hτ => (hτ (vert 2 0) (mem_univ _)).elim) hl₂ hl (by
        rw [← scalars_sbd, hu0, map_zero]; exact Submodule.zero_mem _)
  have h1 : F (MathlibExt.OrbitChains.push ℝ r 4 z) = F z := by
    have h2 := pairing_eq_zero (F := J.vol (p ⁻¹' A)) a1 a2 a3 a4 (push_sub_mem_bd hr hz)
    rw [map_nsmul, map_sub, nsmul_eq_mul, mul_eq_zero, sub_eq_zero] at h2
    exact h2.resolve_left (by positivity)
  -- the straight simplices
  have h2 : F z = (μ A).toReal := by
    have h3 := (hq.sum_svol_eq Hyperbolic.nullPlanes Hyperbolic.finHull hμ ⟨scalars ℤ ℝ 3 u.1, LinearMap.mem_ker.2 (by
      rw [← scalars_sbd, hu0, map_zero])⟩ (fun x => ?_) l hl hA).1
    · rw [← h3]
      refine LinearMap.congr_fun (f := F ∘ₗ labels ℝ (Sum.inl : H3 → H3 ⊕ S) l)
        (g := linearCombination ℝ fun σ : C(Δ 3, M) => Hyperbolic.geom.svol H3.vol (p ⁻¹' A) (vts (l σ))) ?_ _
      refine Finsupp.lhom_ext' fun σ => LinearMap.ext_ring ?_
      show F (labels ℝ _ l (single σ 1)) = linearCombination ℝ _ (single σ 1)
      rw [labels_single, linearCombination_single, linearCombination_single]
      rfl
    · obtain ⟨y, rfl⟩ := hs x
      obtain ⟨τ, G, -⟩ := Hyperbolic.full.exists_marks hc.isLocalHomeomorph y isOpen_univ (mem_univ _)
      refine ⟨τ, y, G, ?_⟩
      have h4 : (toRelHS ℤ {p y} 3).hom (absCls 2 u) = o'.μ (p y) := by
        rw [hu]; exact toPoint_fundamentalClass _ _ o' _
      rw [ho' _ τ y G, toRelHS_absCls] at h4
      rw [toRelHS_absCls]
      refine (relCls_scalars_eq ℤ ℝ (v := ⟨_, G.mem_cyc (k := ℤ)⟩) h4).trans ?_
      unfold Geom.Marks.cls
      congr 2
      exact scalars_single ℤ ℝ _
  rw [← h2, ← h1]
  refine LinearMap.congr_fun (f := linearCombination ℤ (fun s : Fin 4 → S => J.vol (p ⁻¹' A) (Sum.inr ∘ s)) ∘ₗ labels ℤ k l)
    (g := (F ∘ₗ MathlibExt.OrbitChains.push ℝ r 4 ∘ₗ labels ℝ (Sum.inl : H3 → H3 ⊕ S) l).restrictScalars ℤ ∘ₗ scalars ℤ ℝ 3) ?_ u.1
  refine Finsupp.lhom_ext' fun σ => LinearMap.ext_ring ?_
  show linearCombination ℤ _ (labels ℤ k l (single σ 1)) = F (MathlibExt.OrbitChains.push ℝ r 4 (labels ℝ _ l (scalars ℤ ℝ 3 (single σ 1))))
  rw [scalars_single, labels_single, labels_single, push_single, linearCombination_single, linearCombination_single, one_smul, one_smul]
  rfl

end QOU.HyperbolicVolume

end
