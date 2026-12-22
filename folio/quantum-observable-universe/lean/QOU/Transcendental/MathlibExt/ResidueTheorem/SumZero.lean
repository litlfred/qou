/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.ResidueTheorem.Decomposition
import Mathlib.Analysis.Complex.Liouville

/-!
# The residues of a meromorphic form on the projective line sum to zero

Archimedean step: T3 `sum_residues_eq_zero`

-- Ref: [forster1981] Thm. 10.21.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.ResidueTheorem

open Filter Topology

/-- `f(z) dz` is holomorphic at infinity: in the coordinate `w = 1/z` it is `-f(1/w) w⁻² dw`, and
this extends analytically to `w = 0`. -/
def HolomorphicAtInfinity (f : ℂ → ℂ) : Prop :=
  ∃ g : ℂ → ℂ, AnalyticAt ℂ g 0 ∧ ∀ᶠ w in 𝓝[≠] (0 : ℂ), f w⁻¹ * w⁻¹ ^ 2 = g w

/-- **The residues of a meromorphic form on `ℙ¹(ℂ)` sum to zero**, for a form `f(z) dz` whose poles
are the points of the finite set `P` of the plane. -/
theorem sum_residues_eq_zero {f : ℂ → ℂ} {P : Finset ℂ} {r : ℂ → ℂ}
    (hd : ∀ z ∉ P, DifferentiableAt ℂ f z) (hr : ∀ p ∈ P, IsResidue f p (r p))
    (hinf : HolomorphicAtInfinity f) : ∑ p ∈ P, r p = 0 := by
  obtain ⟨N, c, G, hG, hc, hfG⟩ := exists_decomposition hd hr
  have h0 : Tendsto (fun z : ℂ => z⁻¹) (cocompact ℂ) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · rw [← Metric.cobounded_eq_cocompact]; exact tendsto_inv₀_cobounded
    · filter_upwards [(isCompact_singleton (x := (0 : ℂ))).compl_mem_cocompact] with z hz
      exact inv_ne_zero hz
  have h0' : Tendsto (fun z : ℂ => z⁻¹) (cocompact ℂ) (𝓝 0) := h0.mono_right nhdsWithin_le_nhds
  -- `z f(z) → 0`
  have hzf : Tendsto (fun z => z * f z) (cocompact ℂ) (𝓝 0) := by
    obtain ⟨g, hg, he⟩ := hinf
    have h₁ : Tendsto (fun z : ℂ => z⁻¹ * g z⁻¹) (cocompact ℂ) (𝓝 (0 * g 0)) :=
      h0'.mul (hg.continuousAt.tendsto.comp h0')
    rw [zero_mul] at h₁
    refine h₁.congr' ?_
    filter_upwards [h0.eventually he, (isCompact_singleton (x := (0 : ℂ))).compl_mem_cocompact]
      with z hz hz0
    rw [← hz, inv_inv]
    have : z⁻¹ * z = 1 := inv_mul_cancel₀ hz0
    linear_combination (f z * z) * this
  -- `z / (z - p) → 1`
  have hq : ∀ p : ℂ, Tendsto (fun z : ℂ => (z - p)⁻¹) (cocompact ℂ) (𝓝 0) := fun p => by
    have := h0'.comp (Homeomorph.subRight p).isClosedEmbedding.tendsto_cocompact
    exact this
  have hone : ∀ p : ℂ, Tendsto (fun z : ℂ => z * (z - p)⁻¹) (cocompact ℂ) (𝓝 1) := fun p => by
    have h₁ : Tendsto (fun z : ℂ => 1 + p * (z - p)⁻¹) (cocompact ℂ) (𝓝 (1 + p * 0)) :=
      tendsto_const_nhds.add ((hq p).const_mul p)
    rw [mul_zero, add_zero] at h₁
    refine h₁.congr' ?_
    filter_upwards [(isCompact_singleton (x := p)).compl_mem_cocompact] with z hz
    have : (z - p) * (z - p)⁻¹ = 1 := mul_inv_cancel₀ (sub_ne_zero.mpr hz)
    linear_combination -this
  have hprin : ∀ p, Tendsto (fun z => z * principal p (N p) (c p) z) (cocompact ℂ)
      (𝓝 (c p 0)) := fun p => by
    have e : ∀ z, z * principal p (N p) (c p) z =
        ∑ k ∈ Finset.range (N p + 1), c p k * (z * (z - p)⁻¹ * (z - p)⁻¹ ^ k) := fun z => by
      rw [principal, Finset.mul_sum]
      exact Finset.sum_congr rfl fun k _ => by ring
    have hs : Tendsto (fun z => ∑ k ∈ Finset.range (N p + 1),
        c p k * (z * (z - p)⁻¹ * (z - p)⁻¹ ^ k)) (cocompact ℂ)
        (𝓝 (∑ k ∈ Finset.range (N p + 1), c p k * (1 * 0 ^ k))) :=
      tendsto_finset_sum _ fun k _ => ((hone p).mul ((hq p).pow k)).const_mul _
    rw [Finset.sum_range_succ', Finset.sum_eq_zero fun k _ => by simp] at hs
    simpa only [e, zero_add, pow_zero, mul_one] using hs
  have hzG : Tendsto (fun z => z * G z) (cocompact ℂ) (𝓝 (0 - ∑ p ∈ P, c p 0)) := by
    refine (hzf.sub (tendsto_finset_sum P fun p _ => hprin p)).congr' ?_
    filter_upwards [P.finite_toSet.isCompact.compl_mem_cocompact] with z hz
    rw [← hfG z hz, mul_sub, Finset.mul_sum]
  have hG0 : Tendsto G (cocompact ℂ) (𝓝 0) := by
    have := h0'.mul hzG
    rw [zero_mul] at this
    refine this.congr' ?_
    filter_upwards [(isCompact_singleton (x := (0 : ℂ))).compl_mem_cocompact] with z hz
    rw [← mul_assoc, inv_mul_cancel₀ hz, one_mul]
  have hGz : ∀ z, G z = 0 := fun z => hG.apply_eq_of_tendsto_cocompact z hG0
  have h00 : Tendsto (fun z => z * G z) (cocompact ℂ) (𝓝 0) := by
    simp only [hGz, mul_zero]; exact tendsto_const_nhds
  have := tendsto_nhds_unique hzG h00
  rw [Finset.sum_congr rfl hc] at this
  simpa using this

end QOU.MathlibExt.ResidueTheorem
