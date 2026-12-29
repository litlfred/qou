import MathlibExt.CuspChains.LabelClass
import MathlibExt.OrbitChainsSum
import MathlibExt.SingularBaseChange
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspNbhds
import QOU.Transcendental.HyperbolicVolume.Cusped.SumVolume

/-!
# A cycle of ideal tetrahedra for every manifold with cusps

A hyperbolic 3-manifold with cusps has an integral cycle of ideal tetrahedra at its cusps, modulo the group, whose signed volume is the volume of the manifold.
No triangulation of the manifold is used.

**Why.** The orientation is represented by an integral singular chain relative to the ends of the cusps. The simplices of this chain are lifted to `ℍ³`,
and each vertex is moved to a cusp in an equivariant way. The part of the boundary in the end of a cusp goes to degenerate simplices.

Archimedean step: T3 CuspSystem.exists_integral_cycle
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
/-- **A cycle of ideal tetrahedra at the cusps with the volume of the manifold.** -/
theorem CuspSystem.exists_integral_cycle {Γ S M : Type} [Group Γ] [MulAction Γ S] [Nonempty S]
    [MulAction Γ H3] [TopologicalSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {μ : Measure M}
    (hμ : Descends p H3.vol μ) : ∃ z : C ℤ S 4, d ℤ S 3 z ∈ rel ℤ Γ S 3 ∧
      linearCombination ℤ (fun s : Fin 4 → S => iVol (pt ∘ s)) z = (μ univ).toReal ∧ μ univ ≠ ⊤ := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  have hq : Hyperbolic.geom.Quot H3.vol p :=
    { cov := hc, surj := hs
      deck := fun y y' he => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 he
        exact ⟨Hyperbolic.act (φ γ), Hyperbolic.sym (φ γ),
          fun z => (congrArg p (h.act γ z)).trans ((hp z _).2 ⟨γ, rfl⟩).symm, (h.act γ y).trans hγ⟩ }
  obtain ⟨o, ho, -⟩ := hq.cover.exists_orientation (k := ℝ) Hyperbolic.full
  obtain ⟨o', ho', -⟩ := hq.cover.exists_orientation (k := ℤ) Hyperbolic.full
  obtain ⟨k, hk, hkB, hv⟩ := h.exists_cuspMap_sum_iVol hfree hc hs hp hμ ho
  obtain ⟨c1, -⟩ := h.cuspCore_props hc hs hp
  choose l₂ hl₂ using fun σ : C(Δ 2, M) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  choose l hl using fun σ : C(Δ 3, M) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  -- an integral relative cycle that represents the orientation
  obtain ⟨α, hα⟩ := MathlibExt.CompactExtends.extends_of_isCompact (k := ℤ) (E := EuclideanSpace ℝ (Fin 3)) (n := 2) (by simp)
    (Hyperbolic.full.exists_chart_quot hc.isLocalHomeomorph hs) (c1 0) fun x _ => o'.locallyConsistent x
  obtain ⟨u, rfl⟩ := relCls_surjective (onSetCpx ℤ (inS (cuspCore p pt κ 0)ᶜ)) 2 α
  have hu := hv l hl ⟨_, scalars_mem_relCyc ℤ ℝ u.2⟩ fun x hx => by
    obtain ⟨y, hy⟩ := hs x
    obtain ⟨τ, H, -⟩ := Hyperbolic.full.exists_marks hc.isLocalHomeomorph y isOpen_univ (mem_univ _)
    rw [hy] at H
    have h1 := hα x hx
    rw [ho' x τ y H, restrict_relCls] at h1
    rw [ho x τ y H, restrict_relCls]
    have h2 := relCls_scalars_eq ℤ ℝ (u := ⟨u.1, _⟩) (v := ⟨_, H.mem_cyc (k := ℤ)⟩) h1
    refine h2.trans ?_
    unfold Geom.Marks.cls
    congr 2
    exact scalars_single ℤ ℝ _
  refine ⟨labels ℤ k l u.1, d_labels_mem_rel (n := 1) hk (fun τ τ' ht => ?_) (K := cuspCore p pt κ 0) (fun τ hτ => ?_) hl₂ hl u.2, ?_, hu.2⟩
  · obtain ⟨γ, hγ⟩ := (hp _ _).1 (DFunLike.congr_fun ht (vert 2 0))
    exact ⟨γ, fun t => (congrFun (hc.eq_of_comp_eq ((continuous_const_smul γ).comp τ.continuous) τ'.continuous
      (funext fun t => ((hp _ _).2 ⟨γ, rfl⟩).symm.trans (DFunLike.congr_fun ht t)) (vert 2 0) hγ) t).symm⟩
  · have hB := h.cuspNbhds
    have hcore : ∀ y, p y ∉ cuspCore p pt κ 0 → ∃ a, horo (cuspVec pt κ a) y < 0 := fun y hy => by
      by_contra hne
      push_neg at hne
      exact hy ⟨y, by simpa using hne, rfl⟩
    have hlc : IsLocallyConstant (k ∘ τ) := (IsLocallyConstant.iff_exists_open _).2 fun t => by
      obtain ⟨a, ha⟩ := hcore _ (hτ t)
      exact ⟨τ ⁻¹' {y | horo (cuspVec pt κ a) y < 0}, (hB.isOpen a).preimage τ.continuous, ha,
        fun t' ht' => (hkB a _ ht').trans (hkB a _ ha).symm⟩
    exact fun t t' => hlc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ t) (mem_univ t')
  · rw [← hu.1]
    have e1 : ∀ v : SC (singular M) ℝ 3, (v.sum fun σ a => a * iVol (pt ∘ k ∘ vts (l σ))) =
        linearCombination ℝ (fun σ : C(Δ 3, M) => iVol (pt ∘ k ∘ vts (l σ))) v := fun v => rfl
    rw [e1]
    refine LinearMap.congr_fun (f := linearCombination ℤ (fun s : Fin 4 → S => iVol (pt ∘ s)) ∘ₗ labels ℤ k l)
      (g := (linearCombination ℝ (fun σ : C(Δ 3, M) => iVol (pt ∘ k ∘ vts (l σ)))).restrictScalars ℤ ∘ₗ scalars ℤ ℝ 3) ?_ u.1
    refine Finsupp.lhom_ext' fun σ => LinearMap.ext_ring ?_
    show linearCombination ℤ _ (labels ℤ k l (single σ 1)) = linearCombination ℝ _ (scalars ℤ ℝ 3 (single σ 1))
    rw [scalars_single, labels_single, linearCombination_single, linearCombination_single, one_smul, one_smul]

end QOU.HyperbolicVolume

end
