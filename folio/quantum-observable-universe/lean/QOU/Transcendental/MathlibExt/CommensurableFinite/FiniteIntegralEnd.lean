import QOU.Transcendental.MathlibExt.CommensurableFinite.PlaceMapApply

/-!
# Bounded sets in an arithmetic group are finite, step 2 of 3: `finite_integralEnd`

The overview is in `QOU.Transcendental.MathlibExt.CommensurableFinite`.

Archimedean step: T3 `GeneralLinear.finite_integralEnd`
-/

namespace MathlibExt.GeneralLinear

open NumberField DiscreteLinearGroup

variable (K : Type) [Field K] [NumberField K] {κ : Type} [Fintype κ] [DecidableEq κ]

theorem finite_integralEnd (B : ℝ) : {x : (κ → K) →ₗ[K] κ → K | x ∈ integralEnd (𝓞 K) K κ ∧
    ∀ w, ‖extend (placeEmbedding K) w x‖ ≤ B}.Finite := by
  have hF : {W : κ → κ → 𝓞 K | ∀ k l, W k l ∈ {x | ∀ w, ‖placeMap K w x‖ ≤ B}}.Finite :=
    Set.Finite.pi' fun _ => Set.Finite.pi' fun _ => finite_placeMap_le K B
  refine (hF.biUnion (t := fun W => {x : (κ → K) →ₗ[K] κ → K |
    ∀ k, x (Pi.single k 1) = fun l => (W k l : K)}) fun W _ => ?_).subset ?_
  · refine Set.Subsingleton.finite fun x hx y hy => (Pi.basisFun K κ).ext fun k => ?_
    rw [Pi.basisFun_apply, hx k, hy k]
  · rintro x ⟨hx, hB⟩
    have h₁ (k : κ) : ∃ w : κ → 𝓞 K, x (Pi.single k 1) = fun i => (w i : K) := by
      obtain ⟨w, hw⟩ := hx (Pi.single k 1)
      refine ⟨w, hw ▸ congrArg x (funext fun i => ?_)⟩
      by_cases h : i = k <;> simp [Pi.single_apply, h]
    choose W hW using h₁
    refine Set.mem_iUnion₂.2 ⟨W, fun k l w => ?_, hW⟩
    have h₂ : placeMap K w (W k l) = vec (placeEmbedding K) w (x (Pi.single k 1)) l := by
      rw [placeMap_apply, hW]
      rfl
    have h₃ : ‖vec (placeEmbedding K) w (Pi.single k 1)‖ = 1 := by
      rw [vec_single, OrthonormalBasis.coe_toBasis]
      exact (EuclideanSpace.basisFun κ (PlaceField w)).orthonormal.1 k
    rw [h₂]
    refine (PiLp.norm_apply_le _ l).trans ?_
    rw [← extend_vec]
    refine (ContinuousLinearMap.le_opNorm _ _).trans ?_
    rw [h₃, mul_one]
    exact hB w

end MathlibExt.GeneralLinear
