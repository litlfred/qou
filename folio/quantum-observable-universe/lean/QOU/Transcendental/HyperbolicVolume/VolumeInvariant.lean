import MathlibExt.CoveringCompHomeomorph
import QOU.Transcendental.HyperbolicVolume.Cusped.VolumeComparison
import QOU.Transcendental.HyperbolicVolume.Smearing.VolumeComparison
import QOU.Transcendental.HyperbolicVolume.ThickThin.ExistsCuspSystem
import QOU.Transcendental.MathlibExt.Smearing.FiniteDisplacement
import QOU.Transcendental.MathlibExt.StraightDegree.ExistsSection
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientMeasure

/-!
# The volume of a hyperbolic 3-manifold is a topological invariant

Let `Γ` and `Γ'` be groups that act freely on `H³` through `SL₂(ℂ)`, with quotients `M` and `M'` that `H³` covers. Let
fundamental domains of both groups have finite volume. If `M` and `M'` are homeomorphic, then the two volumes are equal.
The homeomorphism need not preserve the orientations.

**Why.** The volume divided by `v₃ = Cl₂(π/3)` is the simplicial volume of `M`, if `M` is compact, and the simplicial
volume of `M` relative to its cusps otherwise. The first depends only on the topology of `M`. The second also does,
because the cusp neighbourhoods of one structure contain cusp neighbourhoods of the other.

Archimedean step: T3 volume_eq_of_homeomorph
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics MathlibExt.StraightDegree

/-- **The volume of a hyperbolic 3-manifold depends only on its topology.** -/
theorem volume_eq_of_homeomorph {Γ Γ' M M' : Type} [Group Γ] [Group Γ'] [MulAction Γ H3] [MulAction Γ' H3]
    [TopologicalSpace M] [T2Space M] [TopologicalSpace M'] {φ : Γ →* SL2} {φ' : Γ' →* SL2}
    (act : ∀ γ y, smulH (φ γ) y = γ • y) (act' : ∀ γ y, smulH (φ' γ) y = γ • y)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) (hfree' : ∀ (γ : Γ') (y : H3), γ • y = y → γ = 1)
    {p : C(H3, M)} (hc : IsCoveringMap p) (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    {p' : C(H3, M')} (hc' : IsCoveringMap p') (hs' : Function.Surjective p')
    (hp' : ∀ y y', p' y = p' y' ↔ ∃ γ : Γ', γ • y = y') (e : M ≃ₜ M')
    {D D' : Set H3} (hD : IsFundamentalDomain Γ D H3.vol) (hD' : IsFundamentalDomain Γ' D' H3.vol)
    (hf : H3.vol D ≠ ⊤) (hf' : H3.vol D' ≠ ⊤) : H3.vol D = H3.vol D' := by
  letI : MeasurableSpace M := borel M
  haveI : BorelSpace M := ⟨rfl⟩
  -- the facts on one structure
  have one : ∀ {Γ : Type} [Group Γ] [MulAction Γ H3] {φ : Γ →* SL2}, (∀ γ y, smulH (φ γ) y = γ • y) →
      (∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) → ∀ {p : C(H3, M)}, IsCoveringMap p → Function.Surjective p →
      (∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') → ∀ {D : Set H3}, IsFundamentalDomain Γ D H3.vol → H3.vol D ≠ ⊤ →
      ∃ μ : Measure M, Descends p H3.vol μ ∧ μ univ = H3.vol D ∧ (NoncompactSpace M →
        ∃ (S : Type) (_ : MulAction Γ S) (pt : S → Option ℂ) (κ : S → ℝ), Nonempty S ∧ CuspSystem φ pt κ) := by
    intro Γ _ _ φ act hfree p hc hs hp D hD hf
    have hfin : ∀ r : ℝ, {γ : Γ | dist basePt (γ • basePt) ≤ r}.Finite :=
      MathlibExt.Smearing.finite_dist_le (fun y => by
        obtain ⟨e, he, hpe⟩ := hc.isLocalHomeomorph y
        obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 e.open_source y he
        exact ⟨r, hr, hpe ▸ e.injOn.mono hb⟩) (fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm) hfree basePt
    have hK : Kleinian φ :=
      { free := fun γ y e => hfree γ y ((act γ y).symm.trans e)
        fin := fun r => by simpa only [act] using hfin r }
    haveI : Countable Γ := by
      have hu : (univ : Set Γ) = ⋃ n : ℕ, {γ : Γ | dist basePt (γ • basePt) ≤ n} := by
        ext γ
        simpa using exists_nat_ge (dist basePt (γ • basePt))
      exact countable_univ_iff.1 (hu ▸ countable_iUnion fun n => (hfin n).countable)
    haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
      rw [← act, ← act, dist_smulH]⟩
    letI : MeasurableSpace Γ := ⊤
    haveI : MeasurableSMul Γ H3 :=
      { measurable_const_smul := fun γ => (isometry_smul H3 γ).continuous.measurable
        measurable_smul_const := fun _ => measurable_from_top }
    haveI : SMulInvariantMeasure Γ H3 H3.vol := ⟨fun γ A hA => by
      have := (Hyperbolic.sym (φ γ)).1.measure_preimage hA.nullMeasurableSet
      rw [← this]
      exact congrArg _ (Set.ext fun y => by
        show γ • y ∈ A ↔ smulH (φ γ) y ∈ A
        rw [act])⟩
    have hq := quot_of_act act hc hs hp
    obtain ⟨μ, hμ, hS⟩ := hq.exists_measure
    obtain ⟨T, hT, hi, hu⟩ := hq.exists_section
    have hTu : ∀ y, ∃! γ : Γ, γ • y ∈ T := fun y => by
      obtain ⟨t, ht, hty⟩ : p y ∈ p '' T := hu ▸ mem_univ _
      obtain ⟨γ, rfl⟩ := (hp y t).1 hty.symm
      refine ⟨γ, ht, fun δ hδ => ?_⟩
      have h1 : δ • y = γ • y := hi hδ ht (((hp y _).2 ⟨δ, rfl⟩).symm.trans ((hp y _).2 ⟨γ, rfl⟩))
      have h2 := hfree (γ⁻¹ * δ) y (by rw [mul_smul, h1, inv_smul_smul])
      exact (inv_mul_eq_one.1 h2).symm
    have hTD : H3.vol T = H3.vol D := (IsFundamentalDomain.mk' hT.nullMeasurableSet hTu).measure_eq hD
    refine ⟨μ, hμ, by rw [← hTD, ← hu]; exact hS T hT hi (hu ▸ MeasurableSet.univ), fun _ => ?_⟩
    obtain ⟨S, i, pt, κ, h⟩ := hK.exists_cuspSystem act hT (hTD ▸ hf) fun y => (hTu y).exists
    refine ⟨S, i, pt, κ, ?_, h⟩
    by_contra hS
    obtain ⟨A, hA, hy⟩ := h.thick
    refine noncompact_univ M ((hA.image p.continuous).of_isClosed_subset isClosed_univ fun x _ => ?_)
    obtain ⟨y, rfl⟩ := hs x
    obtain ⟨γ, hγ⟩ := hy y fun c => (hS ⟨c⟩).elim
    exact ⟨γ • y, hγ, ((hp y _).2 ⟨γ, rfl⟩).symm⟩
  -- the second structure, on `M`
  let q : C(H3, M) := (e.symm : C(M', M)).comp p'
  have hqc : IsCoveringMap q := e.symm.comp_isCoveringMap hc'
  have hqs : Function.Surjective q := e.symm.surjective.comp hs'
  have hq : ∀ y y', q y = q y' ↔ ∃ γ : Γ', γ • y = y' := fun y y' => e.symm.injective.eq_iff.trans (hp' y y')
  obtain ⟨μ, hμ, hμD, hcusp⟩ := one act hfree hc hs hp hD hf
  obtain ⟨μ', hμ', hμD', hcusp'⟩ := one act' hfree' hqc hqs hq hD' hf'
  rw [← hμD, ← hμD']
  rcases (em (CompactSpace M)).imp_right not_compactSpace_iff.1 with hM | hM
  · have hr : ∀ x y, p x = p y ↔ ∃ γ ∈ φ.range, smulH γ x = y := fun x y => (hp x y).trans
      ⟨fun ⟨γ, h⟩ => ⟨φ γ, ⟨γ, rfl⟩, (act γ x).trans h⟩, fun ⟨_, ⟨γ, rfl⟩, h⟩ => ⟨γ, (act γ x).symm.trans h⟩⟩
    have hr' : ∀ x y, q x = q y ↔ ∃ γ ∈ φ'.range, smulH γ x = y := fun x y => (hq x y).trans
      ⟨fun ⟨γ, h⟩ => ⟨φ' γ, ⟨γ, rfl⟩, (act' γ x).trans h⟩, fun ⟨_, ⟨γ, rfl⟩, h⟩ => ⟨γ, (act' γ x).symm.trans h⟩⟩
    exact le_antisymm (closed_volume_le hc hs _ hr hqc hqs _ hr' hμ hμ') (closed_volume_le hqc hqs _ hr' hc hs _ hr hμ' hμ)
  · obtain ⟨S, i, pt, κ, hS, h⟩ := hcusp hM
    obtain ⟨S', i', pt', κ', hS', h'⟩ := hcusp' hM
    exact le_antisymm (h.volume_le h' hfree hfree' hc hs hp hqc hqs hq hμ hμ')
      (h'.volume_le h hfree' hfree hqc hqs hq hc hs hp hμ' hμ)

end QOU.HyperbolicVolume
