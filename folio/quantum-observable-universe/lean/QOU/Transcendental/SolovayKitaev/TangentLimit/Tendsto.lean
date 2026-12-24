import QOU.Transcendental.SolovayKitaev.TangentLimit.ConjMemTangentSpaceOfNormal

/-!
# IsTangent.tendsto

The tangent curve and its derivative.

One step of `TangentLimit.lean`.

Archimedean step: T3 `IsTangent.tendsto`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

omit [CStarRing 𝓡] [StarModule ℝ 𝓡] [Nontrivial 𝓡] in
/-- The tangent curve and its derivative. -/
theorem IsTangent.tendsto {K : Subgroup (unitary 𝓡)} {X : 𝓡} (hX : IsTangent K X) :
    ∃ g : ℕ → unitary 𝓡, (∀ j, g j ∈ K) ∧ Tendsto (fun j => (g j : 𝓡)) atTop (𝓝 1) ∧
      Tendsto (fun j : ℕ => ((j : ℝ) + 1) • ((g j : 𝓡) - 1)) atTop (𝓝 X) := by
  obtain ⟨c, hc, H⟩ := hX
  choose g hg hgt using fun j : ℕ => H (1 / ((j : ℝ) + 1))
  have h2 : Tendsto (fun j : ℕ => ((j : ℝ) + 1) • ((g j : 𝓡) - 1)) atTop (𝓝 X) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun _ => norm_nonneg _) (fun j => ?_)
      (by simpa using (tendsto_one_div_add_atTop_nhds_zero_nat : Tendsto (fun j : ℕ => 1 / ((j : ℝ) + 1)) _ _).const_mul c)
    have hj : (0 : ℝ) < (j : ℝ) + 1 := by positivity
    have e : ((j : ℝ) + 1) • ((g j : 𝓡) - 1) - X =
        ((j : ℝ) + 1) • ((g j : 𝓡) - 1 - (1 / ((j : ℝ) + 1)) • X) := by
      rw [smul_sub _ ((g j : 𝓡) - 1), smul_smul, mul_one_div_cancel hj.ne', one_smul]
    rw [e, norm_smul, Real.norm_eq_abs, abs_of_pos hj]
    calc _ ≤ ((j : ℝ) + 1) * (c * (1 / ((j : ℝ) + 1)) ^ 2) := by gcongr; exact hgt j
      _ = _ := by field_simp
  refine ⟨g, hg, ?_, h2⟩
  have h3 := (tendsto_one_div_add_atTop_nhds_zero_nat : Tendsto (fun j : ℕ => 1 / ((j : ℝ) + 1)) _ _).smul h2
  rw [zero_smul] at h3
  have h4 := h3.add_const (1 : 𝓡)
  rw [zero_add] at h4
  refine h4.congr fun j => ?_
  have hj : (0 : ℝ) < (j : ℝ) + 1 := by positivity
  rw [smul_smul, one_div_mul_cancel hj.ne', one_smul, sub_add_cancel]

end QOU.InformationTheory
