import QOU.Transcendental.SolovayKitaev.TangentLimit.StarEqNegOfMemTangentSpace

/-!
# IsTangent.lie

**The tangent space is closed under brackets.**

One step of `TangentLimit.lean`.

Archimedean step: T3 `IsTangent.lie`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

/-- **The tangent space is closed under brackets.** -/
theorem IsTangent.lie [FiniteDimensional ℝ 𝓡] {K : Subgroup (unitary 𝓡)} {X Y : 𝓡}
    (hX : IsTangent K X) (hY : IsTangent K Y) : IsTangent K (X * Y - Y * X) := by
  have hsk := star_eq_neg_of_mem_tangentSpace hX
  obtain ⟨g, hg, h1, h2⟩ := IsTangent.tendsto hX
  have hcl : IsClosed ((tangentSpace K : Submodule ℝ 𝓡) : Set 𝓡) :=
    Submodule.closed_of_finiteDimensional _
  have h3 : Tendsto (fun j : ℕ => ((j : ℝ) + 1) • ((g j : 𝓡) - 1) * Y * star (g j : 𝓡) +
      Y * star (((j : ℝ) + 1) • ((g j : 𝓡) - 1))) atTop (𝓝 (X * Y - Y * X)) := by
    have := ((h2.mul_const Y).mul ((continuous_star.tendsto _).comp h1)).add
      (((continuous_star.tendsto _).comp h2).const_mul Y)
    rwa [star_one, mul_one, hsk, mul_neg, ← sub_eq_add_neg] at this
  change X * Y - Y * X ∈ tangentSpace K
  refine hcl.mem_of_tendsto h3 (Eventually.of_forall fun j => ?_)
  have e : ((j : ℝ) + 1) • ((g j : 𝓡) - 1) * Y * star (g j : 𝓡) +
      Y * star (((j : ℝ) + 1) • ((g j : 𝓡) - 1)) =
      ((j : ℝ) + 1) • ((g j : 𝓡) * Y * star (g j : 𝓡) - Y) := by
    rw [star_smul, star_trivial ((j : ℝ) + 1), star_sub, star_one, smul_mul_assoc, smul_mul_assoc,
      mul_smul_comm, ← smul_add]
    congr 1; noncomm_ring
  rw [e]
  exact Submodule.smul_mem _ _ (Submodule.sub_mem _ (conj_mem_tangentSpace hY (hg j)) hY)

end QOU.InformationTheory
