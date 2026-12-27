import QOU.Transcendental.MathlibExt.StableTraceForm.LevelFormMul

/-!
# The trace forms on the homology of `GL(R)`, step 6 of 10: `eq_zero_of_trivialMap`

The overview is in `QOU.Transcendental.MathlibExt.StableTraceForm`.

Archimedean step: T3 `BorelRegulator.eq_zero_of_trivialMap`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

variable (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

/-- A basic form is zero if its class is, when the classes of the basic forms are independent for a
group `Γ'` that maps to `Γ`. -/
theorem eq_zero_of_trivialMap {κ : Type} [Fintype κ] {Γ Γ' : Type} [Group Γ] [Group Γ']
    (f : Γ →* (RealPoints 𝕜 κ)ˣ) (hf : ∀ B : ℝ, {γ : Γ | ‖(f γ : RealPoints 𝕜 κ)‖ ≤ B}.Finite)
    (f' : Γ' →* (RealPoints 𝕜 κ)ˣ) (hf' : ∀ B : ℝ, {γ : Γ' | ‖(f' γ : RealPoints 𝕜 κ)‖ ≤ B}.Finite)
    (α : Γ' →* Γ) (h : ∀ γ, f (α γ) = f' γ) {p : ℕ}
    (hi : Function.Injective (basicFormsMap (F := ℝ) f' hf' p))
    {β : (action (RealPoints 𝕜 κ)).isotropyInvariants (1 : (RealPoints 𝕜 κ)ˣ →* (ℝ →L[ℝ] ℝ)) (p + 1) 1}
    (hβ : β ∈ basicForms 𝕜 κ ℝ p) (h₀ : trivialMap f hf (starConvex_realPoints κ) (p + 1) β = 0) :
    β = 0 := by
  have h₁ := map_basicFormsMap f hf f' hf' (g := 1)
    (fun γ => by rw [one_mul, mul_one, h]) p ⟨β, hβ⟩
  have h₂ : basicFormsMap f hf p ⟨β, hβ⟩ = 0 := h₀
  rw [h₂, map_zero] at h₁
  exact congrArg Subtype.val ((map_eq_zero_iff _ hi).1 h₁.symm)

end MathlibExt.BorelRegulator
