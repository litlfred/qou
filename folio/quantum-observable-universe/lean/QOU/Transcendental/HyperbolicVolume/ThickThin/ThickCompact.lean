import QOU.Transcendental.HyperbolicVolume.ThickThin.Frame
import QOU.Transcendental.HyperbolicVolume.ThickThin.DevNhds
import QOU.Transcendental.HyperbolicVolume.ThickThin.Kleinian
import QOU.Transcendental.MathlibExt.CuspSmearing.Packing
import Mathlib.MeasureTheory.Measure.Haar.Basic

/-!
# The thick part is compact modulo the group

Let `Γ` be discrete, act freely on `H³`, and have finite covolume. The points that every element of `Γ` other than
the identity moves by a deviation of at least `δ` lie in the translates of one compact set.

Archimedean step: T3 Kleinian.exists_isCompact_thick
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics MeasureTheory Topology

/-- **The thick part is compact modulo the group.** -/
theorem Kleinian.exists_isCompact_thick {Γ : Type*} [Group Γ] {φ : Γ →* SL2} (h : Kleinian φ) {F : Set H3}
    (hF : MeasurableSet F) (hFt : H3.vol F ≠ ⊤) (hcov : ∀ y, ∃ γ, smulH (φ γ) y ∈ F) {δ : ℝ} (hδ : 0 < δ) :
    ∃ A : Set H3, IsCompact A ∧ ∀ y, (∀ γ ≠ 1, δ ≤ dev (φ γ) y) → ∃ γ, smulH (φ γ) y ∈ A := by
  have hcount : Countable Γ := by
    rw [← Set.countable_univ_iff]
    refine (Set.countable_iUnion fun n : ℕ => (h.fin n).countable).mono fun γ _ => ?_
    obtain ⟨n, hn⟩ := exists_nat_ge (dist basePt (smulH (φ γ) basePt))
    exact Set.mem_iUnion.2 ⟨n, hn⟩
  have hU := devE_lt_mem_nhds hδ
  obtain ⟨V₀, hV₀, hV₀U⟩ := exists_nhds_split_inv hU
  have hW : {g : SL2 | dist (smulH g basePt) basePt < 1} ∈ 𝓝 (1 : SL2) :=
    (isOpen_lt ((continuous_smulH_left basePt).dist continuous_const) continuous_const).mem_nhds (by
      show dist (smulH 1 basePt) basePt < 1
      rw [smulH_one, dist_self]; exact one_pos)
  obtain ⟨V, hVsub, hVo, hV1⟩ := mem_nhds_iff.1 (Filter.inter_mem hV₀ hW)
  let μ : MeasureTheory.Measure SL2 := MeasureTheory.Measure.haar
  haveI : μ.IsMulRightInvariant := isMulRightInvariant_SL2 μ
  obtain ⟨s, hs⟩ := MathlibExt.CuspChains.exists_finset_forall_mul_mem μ φ
    (F := {g : SL2 | g • basePt ∈ F}) (T := {g | ∀ γ ≠ 1, δ ≤ dev (φ γ) (smulH g basePt)}) hVo
    (hVo.measure_pos μ ⟨1, hV1⟩).ne' ((continuous_smulH_left basePt).measurable hF)
    (measure_smulH_mem_ne_top μ hF hFt)
    (fun x => by
      obtain ⟨γ, hγ⟩ := hcov (smulH x basePt)
      refine ⟨γ, ?_⟩
      show smulH (φ γ * x) basePt ∈ F
      rwa [smulH_mul])
    (fun g hg γ v hv v' hv' e => by
      by_contra hne
      refine absurd (hg γ hne) (not_le.2 ?_)
      have e1 : v' / v = g⁻¹ * φ γ * g := by
        rw [div_eq_mul_inv, eq_comm, eq_mul_inv_iff_mul_eq, mul_assoc, mul_assoc, ← mul_assoc (φ γ), e]; group
      have h1 : devE (ent (v' / v)) < δ := hV₀U _ (hVsub hv').1 _ (hVsub hv).1
      rw [e1, ← dev_basePt, ← dev_smulH g] at h1
      rwa [show g * (g⁻¹ * φ γ * g) * g⁻¹ = φ γ by group] at h1)
  refine ⟨⋃ g ∈ s, Metric.closedBall (smulH g basePt) 2,
    s.isCompact_biUnion fun g _ => isCompact_closedBall _ _, fun y hy => ?_⟩
  obtain ⟨k, hk, -⟩ := exists_frame y
  obtain ⟨γ, g, hg, v, hv, v', hv', e⟩ := hs k (by rw [← hk] at hy; exact hy)
  refine ⟨γ, Set.mem_iUnion₂.2 ⟨g, hg, ?_⟩⟩
  have h1 : dist (smulH v basePt) basePt < 1 := (hVsub hv).2
  have h2 : dist (smulH v' basePt) basePt < 1 := (hVsub hv').2
  have h3 := dist_triangle (smulH (φ γ) y) (smulH (φ γ * k * v) basePt) (smulH g basePt)
  rw [show smulH (φ γ) y = smulH (φ γ * k) basePt by rw [smulH_mul, hk], smulH_mul _ v, dist_smulH, ← smulH_mul,
    e, smulH_mul g, dist_smulH, dist_comm basePt] at h3
  rw [← hk, ← smulH_mul]
  exact h3.trans (by linarith)

end QOU.HyperbolicVolume
