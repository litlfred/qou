import QOU.Transcendental.HyperbolicVolume.Cusped.RelativeNorm
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspCore
import QOU.Transcendental.HyperbolicVolume.Cusped.HoroHull
import QOU.Transcendental.HyperbolicVolume.Cusped.IdealVertices
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.FundamentalCusps
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.NullPlanes
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.FinHull
import QOU.Transcendental.MathlibExt.CuspSmearing.CuspMap

/-!
# The theorem of Gromov and Thurston for hyperbolic 3-manifolds with cusps

Let `M = Γ\H³` be a hyperbolic 3-manifold with at least one cusp, let `K` be the compact complement of the open
horoball neighbourhoods of the cusps (`cuspCore`), and let `M` have its hyperbolic orientation. Then `M` has
finite volume, and there are real chains of `M` with boundary off `K` that restrict to the orientation at each
point of `K`: the relative fundamental cycles. For each of them the infimum of the `ℓ¹` norms in its class modulo
boundaries and chains off `K`, the relative simplicial volume of `M`, is `Vol(M) / v₃`, where `v₃ = Cl₂(π/3)` is the
volume of the regular ideal tetrahedron.

**Why.** The infimum is `|vol u| / v₃`, where `vol u` is the volume of the ideal tetrahedra on the cusps of the
vertices of `u` (`CuspSystem.isGLB_relative`). And `vol u` is the volume of `M` (`Geom.Quot.sum_vol_cusps`).

Archimedean step: T3 CuspSystem.relative_simplicialVolume
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics GromovNorm MathlibExt.CuspChains MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.StraightDegree
  MathlibExt.LocalHomology MathlibExt.MayerVietorisChains MathlibExt.AmenableCollapse
  MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.CycleClass MathlibExt.FundamentalClass

/-- **The theorem of Gromov and Thurston with cusps:** the relative simplicial volume is `Vol(M) / v₃`. -/
theorem CuspSystem.relative_simplicialVolume {Γ S M : Type} [Group Γ] [MulAction Γ S] [Nonempty S]
    [MulAction Γ H3] [TopologicalSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {μ : Measure M}
    (hμ : Descends p H3.vol μ) {o : Orientation ℝ M 2}
    (ho : ∀ (y : M) (τ : C(Δ 3, H3)) (x : H3) (H : Hyperbolic.geom.Marks p y τ x), o.μ y = H.cls) :
    μ univ ≠ ⊤ ∧
    (∃ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2, ∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
      restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x) ∧
    ∀ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2, (∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
      restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x) →
      IsGLB (l1 '' {v : SC (singular M) ℝ 3 | v - u.1 ∈ relBd (cuspCore p pt κ 0) 3})
        ((μ univ).toReal / ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  have hinv : ∀ (γ : Γ) y, p (γ • y) = p y := fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm
  have hq : Hyperbolic.geom.Quot H3.vol p :=
    { cov := hc, surj := hs
      deck := fun y y' he => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 he
        exact ⟨Hyperbolic.act (φ γ), Hyperbolic.sym (φ γ),
          fun z => (congrArg p (h.act γ z)).trans (hinv γ z), (h.act γ y).trans hγ⟩ }
  have hH := h.toHoro.1
  have hcau : ∀ c, Causal (cuspVec pt κ c) := fun c => (causal_liftB _).smul (h.pos c).le
  have hne : ∀ c, cuspVec pt κ c ≠ 0 := fun c => smul_ne_zero (h.pos c).ne' (liftB_ne_zero _)
  have hnull : ∀ c, Q (cuspVec pt κ c) = 0 := fun c => by rw [cuspVec, Q_smul, Q_liftB, mul_zero]
  have hcont : ∀ c, Continuous (horo (cuspVec pt κ c)) := fun c =>
    (LipschitzWith.of_le_add fun y y' => hH.lip c y y').continuous
  have hinj : ∀ y, ∃ r > 0, InjOn p (Metric.ball y r) := fun y => by
    obtain ⟨e, hy, he⟩ := hc.isLocalHomeomorph y
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.1 e.open_source y hy
    exact ⟨r, hr, by rw [he]; exact e.injOn.mono hsub⟩
  have hd := MathlibExt.Smearing.finite_dist_le hinj hinv hfree basePt
  -- the group and the set of cusps are countable
  haveI : Countable Γ := by
    refine countable_univ_iff.1 ((countable_iUnion fun n : ℕ => (hd n).countable).mono fun γ _ => ?_)
    obtain ⟨n, hn⟩ := exists_nat_ge (dist basePt (γ • basePt))
    exact mem_iUnion.2 ⟨n, hn⟩
  haveI : Countable S := by
    refine countable_univ_iff.1 ((countable_iUnion fun n : ℕ =>
      (hH.finite_of_isCompact (isCompact_closedBall basePt n)).countable).mono fun c _ => ?_)
    obtain ⟨y, -, hy⟩ := hH.ray c basePt (-1 - horo (cuspVec pt κ c) basePt)
    obtain ⟨n, hn⟩ := exists_nat_ge (dist y basePt)
    exact mem_iUnion.2 ⟨n, y, hn, by rw [hy]; linarith⟩
  haveI : Nonempty H3 := ⟨basePt⟩
  obtain ⟨k, hk, hkB, -⟩ := hH.exists_cuspMap hinj hinv hfree fun c => (hcont c).measurable
  obtain ⟨H, hκ, hB, hQ, hP⟩ := h.exists_levels hfree hc hs hp hk hkB
  let P := fun r => (hP r).some
  obtain ⟨c1, c2, c3, c4⟩ := h.cuspCore_props hc hs hp
  choose l hl using fun σ : C(Δ 3, M) =>
    MathlibExt.LinearSimplices.exists_lift hc hs σ
  have hvol : ∀ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2,
      (∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
        restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x) →
      (u.1.sum fun σ a => a * iVol (pt ∘ k ∘ vts (l σ))) = (μ univ).toReal ∧ μ univ ≠ ⊤ := by
    let K : ℕ → Set M := fun r => cuspCore p pt κ r
    have h0 : K 0 = cuspCore p pt κ 0 := by simp only [K, Nat.cast_zero]
    rw [← h0]
    rintro ⟨u, hu⟩ hcl
    have := hq.sum_vol_cusps Hyperbolic.full Hyperbolic.nullPlanes Hyperbolic.finHull hμ h.ideal ho hκ
      (K := K) hQ P (fun r => c1 r) (fun r r' hr => c2 (Nat.cast_le.2 hr)) c3
      (fun r c => by rw [hB]; exact c4 r c)
      (fun r c ι _ v hv y hy => by
        rw [hB] at hv ⊢
        exact horo_lt_of_mem_cone (hcau c) (hne c) (hnull c) (fun i => Or.inl ⟨v i, hv i, rfl⟩) hy)
      (fun r c w hw y hy => by
        rw [hB] at hw ⊢
        refine horo_lt_of_mem_cone (hcau c) (hne c) (hnull c) (fun i => ?_) hy
        rcases hw i with ⟨z, hz, e⟩ | e
        · exact Or.inl ⟨z, hz, by rw [Function.comp_apply, ← e]; rfl⟩
        · refine Or.inr ⟨(κ c)⁻¹, (inv_pos.2 (h.pos c)).le, ?_⟩
          rw [Function.comp_apply, mem_singleton_iff.1 e, cuspVec, inv_smul_smul₀ (h.pos c).ne']
          rfl)
      hl hu hcl
    refine ⟨?_, this.2⟩
    rw [← this.1]
    exact Finset.sum_congr rfl fun σ _ => congrArg _ (h.vol_ideal _).symm
  have hex : ∃ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2,
      ∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
        restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x := by
    obtain ⟨α, hα⟩ := MathlibExt.CompactExtends.extends_of_isCompact (k := ℝ)
      (E := EuclideanSpace ℝ (Fin 3)) (n := 2) (by simp)
      (Hyperbolic.full.exists_chart_quot hc.isLocalHomeomorph hs) (c1 0) fun x _ => o.locallyConsistent x
    obtain ⟨u, rfl⟩ := relCls_surjective (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2 α
    exact ⟨u, hα⟩
  obtain ⟨u₀, hu₀⟩ := hex
  refine ⟨(hvol u₀ hu₀).2, ⟨u₀, hu₀⟩, fun u hu => ?_⟩
  have := h.isGLB_relative hfree hd hc hs hp hk hkB hl u.2
  rwa [(hvol u hu).1, abs_of_nonneg ENNReal.toReal_nonneg] at this

end QOU.HyperbolicVolume
