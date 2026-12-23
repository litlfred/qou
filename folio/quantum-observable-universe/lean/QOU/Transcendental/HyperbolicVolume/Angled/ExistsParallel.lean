import QOU.Transcendental.HyperbolicVolume.Angled.NoDevelopment
import QOU.Transcendental.HyperbolicVolume.Angled.Parallel

/-!
# A flat surface has a parallel vector field

Suppose there is none except `0`. Then the count of dimensions shows that the sides of the
triangles come from a development with a fixed centre, which `no_development` excludes.

Archimedean step: T3 exists_parallel
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled.FlatLink

open Module

variable {D : Type*} (F : FlatLink D)

/-- The sum over the sides of a triangle. -/
noncomputable def triangleSum : (D → ℂ) →ₗ[ℂ] (D → ℂ) :=
  LinearMap.id + LinearMap.funLeft ℂ ℂ F.rot + LinearMap.funLeft ℂ ℂ (F.rot ∘ F.rot)

theorem triangleSum_apply (f : D → ℂ) (d : D) :
    F.triangleSum f d = f d + f (F.rot d) + f (F.rot (F.rot d)) := rfl

/-- The differences along the sides of a triangle. -/
noncomputable def sideDiff : (D → ℂ) →ₗ[ℂ] (D → ℂ) :=
  LinearMap.funLeft ℂ ℂ (F.rot ∘ F.rot) - LinearMap.funLeft ℂ ℂ F.rot

theorem sideDiff_apply (f : D → ℂ) (d : D) :
    F.sideDiff f d = f (F.rot (F.rot d)) - f (F.rot d) := rfl

/-- The jump of a function on the triangles across the sides. -/
noncomputable def jump : (D → ℂ) →ₗ[ℂ] (D → ℂ) :=
  LinearMap.id - LinearMap.pi fun d => (F.c d)⁻¹ • LinearMap.proj (F.cross d)

theorem jump_apply (g : D → ℂ) (d : D) :
    F.jump g d = g d - (F.c d)⁻¹ * g (F.cross d) := rfl

theorem jump_mem (g : D → ℂ) : F.jump g ∈ F.sideFns := fun d => by
  have := F.c_ne d
  rw [jump_apply, jump_apply, F.cross_cross, F.c_cross, inv_inv]
  field_simp
  ring

theorem triangleSum_mem (f : D → ℂ) : F.triangleSum f ∈ F.triangleFns := fun d => by
  simp only [triangleSum_apply, F.rot_rot_rot]
  ring

/-- A function on the triangles is parallel if the sums of its jumps vanish. -/
theorem parallel_of_triangleSum_jump [Fintype D] {g : D → ℂ} (hg : ∀ d, g (F.rot d) = g d)
    (h : F.triangleSum (F.jump g) = 0) : F.Parallel g := by
  have hrot : Function.Bijective F.rot :=
    ⟨fun a b h => by rw [← F.rot_rot_rot a, h, F.rot_rot_rot], fun d => ⟨_, F.rot_rot_rot d⟩⟩
  have hcr : Function.Bijective F.cross :=
    ⟨fun a b h => by rw [← F.cross_cross a, h, F.cross_cross], fun d => ⟨_, F.cross_cross d⟩⟩
  have e0 : ∑ d, (starRingEnd ℂ) (g d) * F.jump g d = 0 := by
    have e1 := hrot.sum_comp fun d => (starRingEnd ℂ) (g d) * F.jump g d
    have e2 := hrot.sum_comp fun d => (starRingEnd ℂ) (g (F.rot d)) * F.jump g (F.rot d)
    have e3 : ∑ d, (starRingEnd ℂ) (g d) * F.triangleSum (F.jump g) d = 0 := by simp [h]
    simp only [triangleSum_apply, mul_add, Finset.sum_add_distrib] at e3
    simp only [hg] at e1 e2
    rw [e1] at e2
    rw [e1, e2] at e3
    linear_combination e3 / 3
  have e4 : ∑ d, (starRingEnd ℂ) ((F.c d)⁻¹ * g (F.cross d)) * F.jump g d = 0 := by
    rw [← hcr.sum_comp, ← neg_eq_zero, ← Finset.sum_neg_distrib, ← e0]
    refine Finset.sum_congr rfl fun d _ => ?_
    have := F.jump_mem g d
    have hc : (starRingEnd ℂ) (F.c d) * F.c d = 1 := by
      rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, F.c_norm]
      simp
    rw [this, F.cross_cross, F.c_cross, inv_inv, map_mul]
    linear_combination (starRingEnd ℂ) (g d) * F.jump g d * hc
  have e5 : ∑ d, Complex.normSq (F.jump g d) = 0 := by
    have : ((∑ d, Complex.normSq (F.jump g d) : ℝ) : ℂ) = 0 := by
      rw [Complex.ofReal_sum, ← sub_zero (0 : ℂ)]
      nth_rewrite 1 [← e0]
      rw [← e4, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun d _ => ?_
      rw [Complex.normSq_eq_conj_mul_self]
      nth_rewrite 1 [jump_apply]
      rw [map_sub, sub_mul]
    exact_mod_cast this
  refine ⟨hg, fun d => ?_⟩
  have := (Finset.sum_eq_zero_iff_of_nonneg fun d _ => Complex.normSq_nonneg _).1 e5 d
    (Finset.mem_univ d)
  rw [Complex.normSq_eq_zero, jump_apply, sub_eq_zero] at this
  rw [this, mul_inv_cancel_left₀ (F.c_ne d)]

theorem sideDiff_mem {f : D → ℂ} (hf : f ∈ F.vertexFns) : F.sideDiff f ∈ F.sideFns := fun d => by
  have hf : ∀ e, f (F.around e) = F.c (F.rot e) * f e := hf
  have a : ∀ d, f (F.rot (F.cross d)) = F.c d * f (F.rot (F.rot d)) := fun d => by
    have := hf (F.rot (F.rot d))
    rwa [around, F.rot_rot_rot] at this
  have b := a (F.cross d)
  rw [F.cross_cross, F.c_cross, eq_inv_mul_iff_mul_eq₀ (F.c_ne d)] at b
  rw [sideDiff_apply, sideDiff_apply, a, ← b]
  ring

theorem finrank_map_add_inf_ker [Finite D] (T : (D → ℂ) →ₗ[ℂ] (D → ℂ))
    (S : Submodule ℂ (D → ℂ)) :
    finrank ℂ (S.map T) + finrank ℂ ↥(S ⊓ LinearMap.ker T) = finrank ℂ S := by
  have h := (T.domRestrict S).finrank_range_add_finrank_ker
  rw [LinearMap.range_domRestrict] at h
  rw [← h, LinearMap.ker_domRestrict, ← Submodule.map_comap_subtype]
  rw [Submodule.finrank_map_subtype_eq]

theorem finrank_map_of_ker [Finite D] (T : (D → ℂ) →ₗ[ℂ] (D → ℂ)) (S : Submodule ℂ (D → ℂ))
    (h : ∀ f ∈ S, T f = 0 → f = 0) : finrank ℂ (S.map T) = finrank ℂ S := by
  have h1 : S ⊓ LinearMap.ker T = ⊥ := (Submodule.eq_bot_iff _).2 fun f hf => h f hf.1 hf.2
  have h2 := finrank_map_add_inf_ker T S
  rw [h1, finrank_bot, add_zero] at h2
  exact h2

/-- **A nonempty flat surface has a parallel vector field that is not `0`.** -/
theorem exists_parallel [Finite D] [Nonempty D] : ∃ g : D → ℂ, g ≠ 0 ∧ F.Parallel g := by
  obtain ⟨n, ⟨eq⟩⟩ := Finite.exists_equiv_fin D
  letI : DecidableEq D := eq.decidableEq
  letI : Fintype D := Fintype.ofEquiv _ eq.symm
  by_contra! hno
  have hp : ∀ g, F.Parallel g → g = 0 := fun g hg => by
    by_contra h
    exact hno g h hg
  have hs : F.sideFns.map F.triangleSum = F.triangleFns := by
    have h1 : F.sideFns.map F.triangleSum ≤ F.triangleFns :=
      Submodule.map_le_iff_le_comap.2 fun f _ => F.triangleSum_mem f
    refine Submodule.eq_of_le_of_finrank_le h1 ?_
    have h2 : F.triangleFns.map (F.triangleSum ∘ₗ F.jump) ≤ F.sideFns.map F.triangleSum := by
      rintro _ ⟨g, -, rfl⟩
      exact ⟨_, F.jump_mem g, rfl⟩
    refine le_trans (le_of_eq ?_) (Submodule.finrank_mono h2)
    refine (finrank_map_of_ker _ _ fun g hg h => ?_).symm
    exact hp g (F.parallel_of_triangleSum_jump hg h)
  have hd : ∀ f ∈ F.vertexFns, F.sideDiff f = 0 → f = 0 := fun f hf h => by
    have h0 : ∀ d, f (F.rot (F.rot d)) = f (F.rot d) := fun d => sub_eq_zero.1 (congrFun h d)
    have h1 : ∀ d, f (F.rot d) = f d := fun d => by
      have := h0 (F.rot (F.rot d))
      rwa [F.rot_rot_rot, F.rot_rot_rot] at this
    refine hp f ⟨h1, fun d => ?_⟩
    have hf : ∀ e, f (F.around e) = F.c (F.rot e) * f e := hf
    have := hf (F.rot (F.rot d))
    rwa [around, F.rot_rot_rot, h1, h1, h1] at this
  have hk : F.vertexFns.map F.sideDiff = F.sideFns ⊓ LinearMap.ker F.triangleSum := by
    refine Submodule.eq_of_le_of_finrank_eq ?_ ?_
    · rintro _ ⟨f, hf, rfl⟩
      refine ⟨F.sideDiff_mem hf, ?_⟩
      ext d
      simp only [triangleSum_apply, sideDiff_apply, F.rot_rot_rot, Pi.zero_apply]
      ring
    · have d1 := finrank_map_of_ker _ _ hd
      have d2 := finrank_map_add_inf_ker F.triangleSum F.sideFns
      rw [hs] at d2
      have := F.finrank_vertexFns
      have := F.finrank_sideFns
      have := F.finrank_triangleFns
      omega
  have hE : (fun d => (F.r d : ℂ) * F.ν d) ∈ F.vertexFns.map F.sideDiff := by
    rw [hk]
    refine ⟨fun d => ?_, ?_⟩
    · simp only [F.r_cross, F.ν_cross]
      ring
    · ext d
      exact F.closed d
  obtain ⟨f, hf, h⟩ := hE
  exact F.no_development f hf fun d => congrFun h d

end QOU.HyperbolicVolume.Angled.FlatLink
