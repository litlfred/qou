import QOU.Transcendental.MathlibExt.GeneralLinearCohomology.FinrankUnitaryInvariantsBasic
import QOU.Transcendental.MathlibExt.RealPointsCohomology

/-!
# The dimension of the space of basic forms, step 1 of 2: `mem_range_basicToAlternating`

The overview is in `QOU.Transcendental.MathlibExt.BasicFormsDimension`.

Archimedean step: T3 `HermitianSquares.mem_range_basicToAlternating`
-/

namespace MathlibExt.HermitianSquares

open SmoothForms

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  (F : Type) [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A basic form as an alternating map. -/
noncomputable def basicToAlternating (q : ℕ) :
    basicInvariants A F q →ₗ[ℝ] (Herm A [⋀^Fin (q + 1)]→ₗ[ℝ] F) :=
  (unitaryInvariants A F (q + 1)).subtype ∘ₗ unitaryInvariantsEquiv.toLinearMap ∘ₗ
    (basicInvariants A F q).subtype

variable {A F}

/-- The basic forms are the fixed alternating maps that vanish if one argument is the identity. -/
theorem mem_range_basicToAlternating {q : ℕ} (α : Herm A [⋀^Fin (q + 1)]→ₗ[ℝ] F) :
    α ∈ LinearMap.range (basicToAlternating A F q) ↔ α ∈ unitaryInvariants A F (q + 1) ∧
      ∀ v i, (v i : A) = 1 → α v = 0 := by
  constructor
  · rintro ⟨β, rfl⟩
    refine ⟨(unitaryInvariantsEquiv β.1).2, fun v i hv => ?_⟩
    have h₁ : v ∘ Equiv.swap 0 i = Fin.cons 1 (Fin.tail (v ∘ Equiv.swap 0 i)) := by
      refine (Fin.cons_self_tail _).symm.trans (congrArg (Fin.cons · _) (Subtype.ext ?_))
      rw [Function.comp_apply, Equiv.swap_apply_left, hv]
      rfl
    have h₂ := (basicToAlternating A F q β).map_perm v (Equiv.swap 0 i)
    have h₃ : basicToAlternating A F q β (v ∘ Equiv.swap 0 i) = 0 := by
      rw [h₁]
      exact β.2 _
    exact (smul_eq_zero_iff_eq _).1 (h₂.symm.trans h₃)
  · rintro ⟨h₁, h₂⟩
    exact ⟨⟨unitaryInvariantsEquiv.symm ⟨α, h₁⟩, fun w => h₂ _ 0 rfl⟩, rfl⟩

end MathlibExt.HermitianSquares
