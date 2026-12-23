import QOU.Transcendental.MathlibExt.BostConnes.CStar

/-!
# Uniqueness of the cyclic representation of a state

Two `*`-representations of a `*`-algebra on Hilbert spaces with cyclic vectors that give the same functional are
unitarily equivalent (`exists_unitary_of_cyclic`).
-/

set_option autoImplicit false

namespace BostConnes

variable {A K K' : Type*} [Ring A] [StarRing A] [Algebra ℂ A]
  [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]
  [NormedAddCommGroup K'] [InnerProductSpace ℂ K'] [CompleteSpace K']

/-- `x ↦ π(x) ω`. -/
def orbitMap (π : A →⋆ₐ[ℂ] (K →L[ℂ] K)) (ω : K) : A →ₗ[ℂ] K where
  toFun x := π x ω
  map_add' x y := by rw [map_add]; rfl
  map_smul' c x := by rw [map_smul]; rfl

theorem inner_orbitMap (π : A →⋆ₐ[ℂ] (K →L[ℂ] K)) (ω : K) (x y : A) :
    inner ℂ (orbitMap π ω x) (orbitMap π ω y) = inner ℂ ω (π (star x * y) ω) := by
  show inner ℂ (π x ω) (π y ω) = _
  rw [map_mul, map_star, ContinuousLinearMap.star_eq_adjoint]
  exact (ContinuousLinearMap.adjoint_inner_right (π x) ω (π y ω)).symm

/-- **Uniqueness of the cyclic representation.** -/
theorem exists_unitary_of_cyclic {π : A →⋆ₐ[ℂ] (K →L[ℂ] K)} {π' : A →⋆ₐ[ℂ] (K' →L[ℂ] K')} {ω : K} {ω' : K'}
    (hd : Dense (Set.range fun x => π x ω)) (hd' : Dense (Set.range fun x => π' x ω'))
    (h : ∀ x, inner ℂ ω (π x ω) = inner ℂ ω' (π' x ω')) :
    ∃ V : K ≃ₗᵢ[ℂ] K', V ω = ω' ∧ ∀ x v, V (π x v) = π' x (V v) := by
  replace hd : DenseRange (orbitMap π ω) := hd
  replace hd' : DenseRange (orbitMap π' ω') := hd'
  have hin : ∀ x y, inner ℂ (orbitMap π ω x) (orbitMap π ω y) =
      inner ℂ (orbitMap π' ω' x) (orbitMap π' ω' y) := fun x y => by
    rw [inner_orbitMap, inner_orbitMap, h]
  have hn : ∀ x, ‖orbitMap π ω x‖ = ‖orbitMap π' ω' x‖ := fun x => by
    rw [@norm_eq_sqrt_re_inner ℂ, @norm_eq_sqrt_re_inner ℂ, hin]
  obtain ⟨V, hV⟩ := exists_factor (orbitMap π ω) (orbitMap π' ω') hd 1 fun x => by rw [one_mul, hn]
  obtain ⟨W, hW⟩ := exists_factor (orbitMap π' ω') (orbitMap π ω) hd' 1 fun x => by rw [one_mul, hn]
  have h1 : ∀ v, W (V v) = v := fun v =>
    congrFun (hd.equalizer (W.comp V).continuous continuous_id (by
      funext x; exact (congrArg W (hV x)).trans (hW x))) v
  have h2 : ∀ v, V (W v) = v := fun v =>
    congrFun (hd'.equalizer (V.comp W).continuous continuous_id (by
      funext x; exact (congrArg V (hW x)).trans (hV x))) v
  have h3 : ∀ v, ‖V v‖ = ‖v‖ := fun v =>
    congrFun (hd.equalizer (continuous_norm.comp V.continuous) continuous_norm (by
      funext x; exact (congrArg norm (hV x)).trans (hn x).symm)) v
  refine ⟨{ toLinearEquiv := LinearEquiv.ofLinear V.toLinearMap W.toLinearMap (LinearMap.ext h2) (LinearMap.ext h1)
            norm_map' := h3 }, ?_, fun x v => ?_⟩
  · have h4 := hV 1
    have h5 : orbitMap π ω 1 = ω := by show π 1 ω = ω; rw [map_one]; rfl
    have h6 : orbitMap π' ω' 1 = ω' := by show π' 1 ω' = ω'; rw [map_one]; rfl
    rwa [h5, h6] at h4
  · refine congrFun (hd.equalizer (V.comp (π x)).continuous ((π' x).comp V).continuous (funext fun y => ?_)) v
    show V (π x (orbitMap π ω y)) = π' x (V (orbitMap π ω y))
    have h7 : π x (orbitMap π ω y) = orbitMap π ω (x * y) := by
      show π x (π y ω) = π (x * y) ω; rw [map_mul]; rfl
    have h8 : π' x (orbitMap π' ω' y) = orbitMap π' ω' (x * y) := by
      show π' x (π' y ω') = π' (x * y) ω'; rw [map_mul]; rfl
    rw [hV, h7, hV, h8]

end BostConnes
