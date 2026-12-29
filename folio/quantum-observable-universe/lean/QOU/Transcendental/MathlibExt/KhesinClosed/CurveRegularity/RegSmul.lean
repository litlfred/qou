import QOU.Transcendental.MathlibExt.KhesinClosed.CurveRegularity.RegOfContDiff

/-!
# Curves with a bounded derivative off a countable set, and their straightening: `Reg.smul`

One step towards `exists_straight`; see `CurveRegularity.lean`.

Archimedean step: T1 Reg.smul
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {a : ℝ} {η η' : ℝ → E3}

lemma Reg.smul {χ : ℝ → ℝ} (hχ : ContDiff ℝ 1 χ) (h : Reg a η) : Reg a fun t => χ t • η t := by
  obtain ⟨h1, C, hC, B, hB⟩ := h
  obtain ⟨A, hA⟩ := (isCompact_Icc (a := 0) (b := a)).exists_bound_of_continuousOn
    hχ.continuous.continuousOn
  obtain ⟨A', hA'⟩ := (isCompact_Icc (a := 0) (b := a)).exists_bound_of_continuousOn
    (hχ.continuous_deriv le_rfl).continuousOn
  obtain ⟨D, hD⟩ := (isCompact_Icc (a := 0) (b := a)).exists_bound_of_continuousOn h1
  refine ⟨hχ.continuous.continuousOn.smul h1, C, hC, A * B + A' * D, fun t ht => ?_⟩
  obtain ⟨d1, b1⟩ := hB t ht
  have hti := Ioo_subset_Icc_self ht.1
  have h3 := ((hχ.differentiable (by simp)) t).hasDerivAt.smul d1.hasDerivAt
  refine ⟨h3.differentiableAt, h3.deriv ▸ (norm_add_le _ _).trans (add_le_add ?_ ?_)⟩
  · rw [norm_smul]
    exact mul_le_mul (hA t hti) b1 (norm_nonneg _) ((norm_nonneg _).trans (hA t hti))
  · rw [norm_smul]
    exact mul_le_mul (hA' t hti) (hD t hti) (norm_nonneg _) ((norm_nonneg _).trans (hA' t hti))

end MathlibExt.KhesinClosed
