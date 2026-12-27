import QOU.Transcendental.HyperbolicVolume.Cusped.Levels
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspCore
import QOU.Transcendental.HyperbolicVolume.Cusped.ExistsCuspMap
import QOU.Transcendental.HyperbolicVolume.Cusped.HoroHull
import QOU.Transcendental.HyperbolicVolume.Cusped.IdealVertices
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.FundamentalCusps
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.NullPlanes
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.FinHull

/-!
# The ideal volume of a relative fundamental cycle

Let `M = Γ\H³` have cusps, and let `k` be a map from the points of `H³` to the cusps that commutes with `Γ` and takes
each horoball to its cusp. Replace each singular simplex of `M` by the ideal tetrahedron at the cusps of the vertices of a
lift. For a cycle relative to the cusps that represents the orientation, the signed volumes add up to the volume of `M`, which
is finite.

Archimedean step: T3 CuspSystem.exists_cuspMap_sum_iVol
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics GromovNorm MathlibExt.CuspChains MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.StraightDegree
  MathlibExt.LocalHomology MathlibExt.MayerVietorisChains
  MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.CycleClass MathlibExt.FundamentalClass

/-- **The ideal volume of a relative fundamental cycle is the volume of the manifold.** -/
theorem CuspSystem.exists_cuspMap_sum_iVol {Γ S M : Type} [Group Γ] [MulAction Γ S] [Nonempty S]
    [MulAction Γ H3] [TopologicalSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {μ : Measure M}
    (hμ : Descends p H3.vol μ) {o : Orientation ℝ M 2}
    (ho : ∀ (y : M) (τ : C(Δ 3, H3)) (x : H3) (H : Hyperbolic.geom.Marks p y τ x), o.μ y = H.cls) :
    ∃ k : H3 → S, (∀ (γ : Γ) y, k (γ • y) = γ • k y) ∧ (∀ c y, horo (cuspVec pt κ c) y < 0 → k y = c) ∧
      ∀ l : C(Δ 3, M) → C(Δ 3, H3), (∀ σ, p.comp (l σ) = σ) →
      ∀ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2,
        (∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
          restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x) →
        (u.1.sum fun σ a => a * iVol (pt ∘ k ∘ vts (l σ))) = (μ univ).toReal ∧ μ univ ≠ ⊤ := by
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
  obtain ⟨k, hk, hkB⟩ := h.exists_cuspMap hfree hc hp
  obtain ⟨H, hκ, hB, hQ, hP⟩ := h.exists_levels hfree hc hs hp hk hkB
  let P := fun r => (hP r).some
  obtain ⟨c1, c2, c3, c4⟩ := h.cuspCore_props hc hs hp
  refine ⟨k, hk, hkB, fun l hl => ?_⟩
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

end QOU.HyperbolicVolume
