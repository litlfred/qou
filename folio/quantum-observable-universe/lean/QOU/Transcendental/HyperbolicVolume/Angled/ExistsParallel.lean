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
  -- functions on the vertices, on the sides and on the triangles, and the maps between them
  let U := Submodule.twistedInvariants F.around fun e => F.c (F.rot e)
  let S := Submodule.twistedInvariants F.cross fun d => -F.c d
  let T := Submodule.twistedInvariants F.rot fun _ => (1 : ℂˣ)
  let sum : (D → ℂ) →ₗ[ℂ] (D → ℂ) :=
    LinearMap.id + LinearMap.funLeft ℂ ℂ F.rot + LinearMap.funLeft ℂ ℂ (F.rot ∘ F.rot)
  let diff : (D → ℂ) →ₗ[ℂ] (D → ℂ) :=
    LinearMap.funLeft ℂ ℂ (F.rot ∘ F.rot) - LinearMap.funLeft ℂ ℂ F.rot
  let jump : (D → ℂ) →ₗ[ℂ] (D → ℂ) :=
    LinearMap.id - LinearMap.pi fun d => ((F.c d)⁻¹ : ℂˣ).1 • LinearMap.proj (F.cross d)
  have hsum : ∀ f d, sum f d = f d + f (F.rot d) + f (F.rot (F.rot d)) := fun _ _ => rfl
  have hdiff : ∀ f d, diff f d = f (F.rot (F.rot d)) - f (F.rot d) := fun _ _ => rfl
  have hjump : ∀ g, jump g ∈ S := fun g d => by
    rw [Units.val_neg, neg_mul]
    exact F.jump_cross g d
  have hS : 2 * finrank ℂ S = Fintype.card D := by
    have p2 : ∀ d, Function.minimalPeriod F.cross d = 2 := fun d =>
      Function.minimalPeriod_eq_prime (F.cross_cross d) (F.cross_ne d)
    have := Submodule.mul_finrank_twistedInvariants (R := ℂ) F.cross_bijective.1
      (a := fun d => -F.c d) (fun d => by
        rw [p2]
        simp [Finset.prod_range_succ, F.c_cross]) (p := fun _ => 1) (w := 2) (fun d => by
        rw [p2]
        norm_num)
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one] at this
    exact_mod_cast this
  have hT : 3 * finrank ℂ T = Fintype.card D := by
    have p3 : ∀ d, Function.minimalPeriod F.rot d = 3 := fun d =>
      Function.minimalPeriod_eq_prime (F.rot_rot_rot d) (F.rot_ne d)
    have := Submodule.mul_finrank_twistedInvariants (R := ℂ) F.rot_bijective.1
      (a := fun _ => 1) (fun d => by simp) (p := fun _ => 1) (w := 3) (fun d => by
        rw [p3]
        norm_num)
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one] at this
    exact_mod_cast this
  have hs : S.map sum = T := by
    have h1 : S.map sum ≤ T := Submodule.map_le_iff_le_comap.2 fun f _ d => by
      rw [hsum, hsum, F.rot_rot_rot, Units.val_one]
      ring
    refine Submodule.eq_of_le_of_finrank_le h1 ?_
    have h2 : T.map (sum ∘ₗ jump) ≤ S.map sum := by
      rintro _ ⟨g, -, rfl⟩
      exact ⟨_, hjump g, rfl⟩
    refine le_trans (le_of_eq ?_) (Submodule.finrank_mono h2)
    refine (ri _ _ fun g hg h => ?_).symm
    exact hp g (F.parallel_of_jump hpos hν (fun d => (hg d).trans (one_mul _)) (congrFun h))
  have hk : U.map diff = S ⊓ LinearMap.ker sum := by
    refine Submodule.eq_of_le_of_finrank_eq ?_ ?_
    · rintro _ ⟨f, hf, rfl⟩
      refine ⟨fun d => ?_, ?_⟩
      · rw [Units.val_neg, neg_mul]
        exact F.sideDiff_cross hf d
      · ext d
        simp only [hsum, hdiff, F.rot_rot_rot, Pi.zero_apply]
        ring
    · have d1 := ri diff U fun f hf h => hp f (F.parallel_of_sideDiff hf fun d =>
        sub_eq_zero.1 (congrFun h d))
      have d2 := rk sum S
      rw [hs] at d2
      have hU : 6 * finrank ℂ U = Fintype.card D := F.finrank_vertexFns
      omega
  have hE : (fun d => (F.r d : ℂ) * F.ν d) ∈ U.map diff := by
    rw [hk]
    refine ⟨fun d => ?_, ?_⟩
    · simp only [F.r_cross, F.ν_cross, Units.val_neg, Units.val_mul]
      ring
    · ext d
      exact F.closed d
  obtain ⟨f, hf, h⟩ := hE
  exact F.no_development f hf fun d => congrFun h d

end QOU.HyperbolicVolume.Angled.FlatLink
