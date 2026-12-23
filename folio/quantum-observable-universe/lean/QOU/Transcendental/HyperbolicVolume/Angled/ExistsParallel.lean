import QOU.Transcendental.HyperbolicVolume.Angled.NoDevelopment
import QOU.Transcendental.HyperbolicVolume.Angled.VertexCount

/-!
# A flat surface has a parallel vector field

Suppose there is none except `0`. Then the count of dimensions shows that the sides of the
triangles come from a development with a fixed centre, which `no_development` excludes.

Archimedean step: T3 exists_parallel
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled.FlatLink

open Module

/-- **A nonempty flat surface has a parallel vector field that is not `0`.** -/
theorem exists_parallel {D : Type*} (F : FlatLink D) [Finite D] [Nonempty D] :
    ∃ g : D → ℂ, g ≠ 0 ∧ F.Parallel g := by
  obtain ⟨n, ⟨eq⟩⟩ := Finite.exists_equiv_fin D
  letI : DecidableEq D := eq.decidableEq
  letI : Fintype D := Fintype.ofEquiv _ eq.symm
  by_contra! hno
  have hp : ∀ g, F.Parallel g → g = 0 := fun g hg => by
    by_contra h
    exact hno g h hg
  -- rank and nullity on a subspace
  have rk : ∀ (T : (D → ℂ) →ₗ[ℂ] (D → ℂ)) (S : Submodule ℂ (D → ℂ)),
      finrank ℂ (S.map T) + finrank ℂ ↥(S ⊓ LinearMap.ker T) = finrank ℂ S := fun T S => by
    have h := (T.domRestrict S).finrank_range_add_finrank_ker
    rw [LinearMap.range_domRestrict] at h
    rw [← h, LinearMap.ker_domRestrict, ← Submodule.map_comap_subtype,
      Submodule.finrank_map_subtype_eq]
  have ri : ∀ (T : (D → ℂ) →ₗ[ℂ] (D → ℂ)) (S : Submodule ℂ (D → ℂ)),
      (∀ f ∈ S, T f = 0 → f = 0) → finrank ℂ (S.map T) = finrank ℂ S := fun T S h => by
    have h1 : S ⊓ LinearMap.ker T = ⊥ := (Submodule.eq_bot_iff _).2 fun f hf => h f hf.1 hf.2
    have h2 := rk T S
    rwa [h1, finrank_bot, add_zero] at h2
  have hpos : ∀ g : D → ℂ, ∑ d, star (g d) * g d = 0 → g = 0 := fun g hg => by
    have h : ∑ d, Complex.normSq (g d) = 0 := by
      have : ((∑ d, Complex.normSq (g d) : ℝ) : ℂ) = 0 := by
        rw [Complex.ofReal_sum, ← hg]
        exact Finset.sum_congr rfl fun d _ => Complex.normSq_eq_conj_mul_self
      exact_mod_cast this
    ext d
    exact Complex.normSq_eq_zero.1 ((Finset.sum_eq_zero_iff_of_nonneg fun d _ =>
      Complex.normSq_nonneg _).1 h d (Finset.mem_univ d))
  have hν : ∀ d, star (F.ν d : ℂ) * F.ν d = 1 := fun d => by
    have := Complex.normSq_eq_conj_mul_self (z := F.ν d)
    rw [Complex.normSq_eq_norm_sq, F.ν_norm] at this
    simpa using this.symm
  have hs : F.sideFns.map F.triangleSum = F.triangleFns := by
    have h1 : F.sideFns.map F.triangleSum ≤ F.triangleFns :=
      Submodule.map_le_iff_le_comap.2 fun f _ => F.triangleSum_mem f
    refine Submodule.eq_of_le_of_finrank_le h1 ?_
    have h2 : F.triangleFns.map (F.triangleSum ∘ₗ F.jump) ≤ F.sideFns.map F.triangleSum := by
      rintro _ ⟨g, -, rfl⟩
      exact ⟨_, F.jump_mem g, rfl⟩
    refine le_trans (le_of_eq ?_) (Submodule.finrank_mono h2)
    refine (ri _ _ fun g hg h => ?_).symm
    exact hp g (F.parallel_of_triangleSum_jump hpos hν hg h)
  have hk : F.vertexFns.map F.sideDiff = F.sideFns ⊓ LinearMap.ker F.triangleSum := by
    refine Submodule.eq_of_le_of_finrank_eq ?_ ?_
    · rintro _ ⟨f, hf, rfl⟩
      exact ⟨F.sideDiff_mem hf, F.triangleSum_sideDiff f⟩
    · have d1 := ri _ _ fun f hf h => hp f (F.parallel_of_sideDiff hf h)
      have d2 := rk F.triangleSum F.sideFns
      rw [hs] at d2
      have := F.finrank_vertexFns
      have := F.finrank_sideFns
      have := F.finrank_triangleFns
      omega
  have hE : (fun d => (F.r d : ℂ) * F.ν d) ∈ F.vertexFns.map F.sideDiff := by
    rw [hk]
    refine ⟨fun d => ?_, ?_⟩
    · simp only [F.r_cross, F.ν_cross, Units.val_neg, Units.val_mul]
      ring
    · ext d
      exact F.closed d
  obtain ⟨f, hf, h⟩ := hE
  exact F.no_development f hf fun d => congrFun h d

end QOU.HyperbolicVolume.Angled.FlatLink
