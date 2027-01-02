import QOU.Transcendental.HyperbolicVolume.Smearing.ActQuotient
import QOU.Transcendental.HyperbolicVolume.Cusped.Rescale
import QOU.Transcendental.HyperbolicVolume.Cusped.CoreExhaustion
import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2PiDivThreePos
import QOU.Transcendental.HyperbolicVolume.Cusped.RelativeVolume
import MathlibExt.LimitSection
import MathlibExt.StraightDegree.OrientationSign

/-!
# Two hyperbolic structures with cusps on one manifold: comparison of the volumes

Let a manifold `M` be a quotient `Γ\H³` and a quotient `Γ'\H³`, both by groups that act freely through `SL₂(ℂ)` and
have at least one cusp. Then the volume of the first quotient is at most the volume of the second.

**Why.** The compact core `K` of the first structure lies in a compact core `K'` of the second structure. A chain of `M`
that represents the second orientation relative to the complement of `K'` also represents it relative to the complement
of `K`. The two orientations agree up to one sign. So up to sign each relative fundamental cycle for `K'` is one for
`K`, and the infimum of the `ℓ¹` norms, which is the volume divided by `v₃`, can only be smaller for `K`.

Archimedean step: T3 CuspSystem.volume_le
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics GromovNorm MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.StraightDegree
  MathlibExt.LocalHomology MathlibExt.MayerVietorisChains MathlibExt.AmenableCollapse
  MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.CycleClass MathlibExt.FundamentalClass MathlibExt.LimitSection

/-- **The volume of one structure is at most the volume of the other.** -/
theorem CuspSystem.volume_le {Γ S Γ' S' M : Type} [Group Γ] [MulAction Γ S] [Nonempty S] [MulAction Γ H3]
    [Group Γ'] [MulAction Γ' S'] [Nonempty S'] [MulAction Γ' H3] [TopologicalSpace M] [T2Space M] [MeasurableSpace M]
    [BorelSpace M] {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    {φ' : Γ' → SL2} {pt' : S' → Option ℂ} {κ' : S' → ℝ} (h' : CuspSystem φ' pt' κ')
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) (hfree' : ∀ (γ : Γ') (y : H3), γ • y = y → γ = 1)
    {p p' : C(H3, M)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') (hc' : IsCoveringMap p') (hs' : Function.Surjective p')
    (hp' : ∀ y y', p' y = p' y' ↔ ∃ γ : Γ', γ • y = y') {μ μ' : Measure M} (hμ : Descends p H3.vol μ)
    (hμ' : Descends p' H3.vol μ') : μ univ ≤ μ' univ := by
  haveI : PreconnectedSpace M := ⟨by
    rw [← hs.range_eq]; exact isPreconnected_range p.continuous⟩
  haveI : Nonempty M := ⟨p basePt⟩
  have hcov : Hyperbolic.geom.Cover p := (quot_of_act h.act hc hs hp).cover
  have hcov' : Hyperbolic.geom.Cover p' := (quot_of_act h'.act hc' hs' hp').cover
  obtain ⟨o, ho, -⟩ := hcov.exists_orientation (k := ℝ) Hyperbolic.full
  obtain ⟨o', ho', -⟩ := hcov'.exists_orientation (k := ℝ) Hyperbolic.full
  obtain ⟨r, hr⟩ := h'.exists_subset_cuspCore hc' hs' hp' ((h.cuspCore_props hc hs hp).1 0)
  obtain ⟨h₂, hcore⟩ := h'.rescale p' (Nat.cast_nonneg r)
  obtain ⟨hf, -, hglb⟩ := h.relative_simplicialVolume hfree hc hs hp hμ ho
  have hrel := h₂.relative_simplicialVolume hfree' hc' hs' hp' hμ' ho'
  rw [← hcore] at hr
  set K := cuspCore p pt κ 0
  generalize cuspCore p' pt' (fun c => Real.exp r * κ' c) 0 = K' at hrel hr
  obtain ⟨hf', ⟨u, hu⟩, hglb'⟩ := hrel
  replace hglb' := hglb' u hu
  have hc0 : K'ᶜ ⊆ Kᶜ := compl_subset_compl.2 hr
  have hbd : relBd K' 3 ≤ relBd K 3 := sup_le_sup_left (onSet_le hc0 3) _
  -- the cycle `u`, as a cycle relative to the complement of `K`
  let w : relCyc (onSetCpx ℝ (inS Kᶜ)) 2 := ⟨u.1, relCyc_mono hc0 u.2⟩
  have hw : ∀ (x : M) (hx : x ∈ K), restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 w) = o'.μ x := fun x hx => by
    rw [← hu x (hr hx), restrict_relCls, restrict_relCls]
  -- up to sign it represents the first orientation
  obtain ⟨s, hs1, hsw⟩ : ∃ s : ℝ, |s| = 1 ∧ ∀ (x : M) (hx : x ∈ K),
      restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 (s • w)) = o.μ x := by
    rcases eq_or_eq_neg_of_marks Hyperbolic.full Hyperbolic.full hcov hcov' ho ho' with e | e
    · exact ⟨1, abs_one, fun x hx => by rw [map_smul, map_smul, hw x hx, e, one_smul]⟩
    · exact ⟨-1, by simp, fun x hx => by rw [map_smul, map_smul, hw x hx, e, neg_smul, one_smul, Pi.neg_apply]⟩
  have h1 : (μ univ).toReal / ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) ≤
      (μ' univ).toReal / ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
    refine hglb'.2 ?_
    rintro _ ⟨v, hv, rfl⟩
    have h2 : l1 (s • v) = l1 v := by rw [l1_smul, hs1, one_mul]
    rw [← h2]
    refine (hglb (s • w) hsw).1 ⟨s • v, ?_, rfl⟩
    show s • v - s • u.1 ∈ relBd K 3
    rw [← smul_sub]
    exact Submodule.smul_mem _ s (hbd hv)
  have h3 : 0 < ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := QOU.Knot.Cl_2_pi_div_three_pos
  exact (ENNReal.toReal_le_toReal hf hf').1 ((div_le_div_iff_of_pos_right h3).1 h1)

end QOU.HyperbolicVolume
