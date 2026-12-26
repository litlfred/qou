import QOU.Transcendental.MathlibExt.SiegelCutoff.ContDiffOnBumpSum

/-!
# A cutoff function of controlled growth from reduction theory, step 8 of 9: `exists_norm_iteratedFDeriv_bumpSum_le`

The overview is in `QOU.Transcendental.MathlibExt.SiegelCutoff`.

Archimedean step: T3 `GramCoordinates.exists_norm_iteratedFDeriv_bumpSum_le`
-/

namespace MathlibExt.GramCoordinates

open Set SmoothForms HermitianSquares
open scoped ContDiff Topology

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ} {A : Type}
  [NormedRing A] [NormOneClass A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))
  {Γ : Type} [Group Γ] (f : Γ →* Aˣ) (F : Finset Aˣ) (β : ContDiffBump (0 : ℝ))

variable {F β}

include hπ hs

/-- The growth of the derivatives of the sum of the translates, near a translate of `g`. -/
theorem exists_norm_iteratedFDeriv_bumpSum_le (h : Aˣ) (n : ℕ) : ∃ C, 0 ≤ C ∧ ∀ g : Aˣ,
    ‖iteratedFDeriv ℝ n (fun x : Herm A => bumpSum (π := π) F β
      ((action A).act h ((action A).act g x))) 1‖ ≤
        C * (‖(g : A)‖ * ‖(↑g⁻¹ : A)‖) ^ n := by
  refine exists_norm_iteratedFDeriv_sum_le F (X := Aˣ) (o := (1 : Herm A))
    (H := fun g => ‖(g : A)‖ * ‖(↑g⁻¹ : A)‖)
    (u := fun t g x => siegelBump π β ((action A).act t⁻¹ ((action A).act h ((action A).act g x)) :
      Herm A)) (fun t _ g => ?_) (fun t _ n => ?_) n
  · refine ((contDiffOn_siegelBump hπ hs β).comp ((((action A).contDiffOn t⁻¹).comp
      ((action A).contDiffOn h) ((action A).mapsTo h)).comp ((action A).contDiffOn g)
        ((action A).mapsTo g)) fun x hx => ?_).contDiffAt ((cone A).isOpen.mem_nhds one_mem_squares)
    exact (action A).mapsTo _ ((action A).mapsTo _ ((action A).mapsTo _ hx))
  · obtain ⟨C, hC, h₁⟩ := exists_norm_iteratedFDeriv_siegelBump_le hπ hs β n
    let k : Aˣ := t⁻¹ * h
    refine ⟨C * (‖(k : A)‖ * ‖(↑k⁻¹ : A)‖) ^ n, by positivity, fun g => ?_⟩
    have h₂ : (fun x : Herm A => siegelBump π β
        ((action A).act t⁻¹ ((action A).act h ((action A).act g x)) : Herm A)) =ᶠ[𝓝 1]
          fun x => siegelBump π β
            (sandwich (↑(k * g) : A) (star (↑(k * g) : A)) x : Herm A) := by
      filter_upwards [(cone A).isOpen.mem_nhds one_mem_squares] with x hx
      rw [← (action A).mul_act _ _ _ ((action A).mapsTo _ hx), ← (action A).mul_act _ _ _ hx]
      rfl
    rw [(h₂.iteratedFDeriv ℝ n).eq_of_nhds]
    refine (h₁ (k * g)).trans ?_
    change _ ≤ C * (‖(k : A)‖ * ‖(↑k⁻¹ : A)‖) ^ n * (‖(g : A)‖ * ‖(↑g⁻¹ : A)‖) ^ n
    rw [mul_assoc C, ← mul_pow]
    refine mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) ?_ n) hC
    rw [mul_inv_rev, Units.val_mul, Units.val_mul]
    refine (mul_le_mul (norm_mul_le _ _) (norm_mul_le _ _) (norm_nonneg _)
      (by positivity)).trans_eq ?_
    ring

end MathlibExt.GramCoordinates
