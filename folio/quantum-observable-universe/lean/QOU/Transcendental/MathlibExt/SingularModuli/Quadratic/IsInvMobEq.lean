import QOU.Transcendental.MathlibExt.SingularModuli.Quadratic.DifferentiableAtMob

/-!
# The modular invariant at quadratic points: `IsInv.mob_eq`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsInv.mob_eq`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Polynomial MathlibExt.IntegralMobius
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {n : ℤ} {f : ℂ → ℂ}

/-- An invariant function is invariant under all transformations of determinant one. -/
theorem IsInv.mob_eq (hf : IsInv f) (γ : IntMob 1) :
    ∀ τ : ℂ, 0 < τ.im → f (mob γ τ) = f τ := by
  have hT : ∀ (k : ℕ) (τ : ℂ), 0 < τ.im → f (τ + k) = f τ := fun k τ h => by
    induction k with
    | zero => simp
    | succ k ih =>
      push_cast
      rw [← add_assoc, hf.add_one _ (by simpa using h), ih]
  have hZ : ∀ (k : ℤ) (τ : ℂ), 0 < τ.im → f (τ + k) = f τ := fun k τ h => by
    rcases Int.eq_nat_or_neg k with ⟨m, rfl | rfl⟩
    · simpa using hT m τ h
    · have := hT m (τ + ((-m : ℤ) : ℂ)) (by simpa using h)
      rw [← this]; congr 1; push_cast; ring
  induction γ using IntMob.induction_one with
  | h0 M hc =>
    intro τ h
    have hdet := M.det
    rw [hc, mul_zero, sub_zero] at hdet
    rcases Int.mul_eq_one_iff_eq_one_or_neg_one.1 hdet with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [← hZ M.b τ h]; congr 1; simp [mob, hc, h1, h2]
    · rw [← hZ (-M.b) τ h]; congr 1; simp [mob, hc, h1, h2]
      ring
  | hT k M ih =>
    intro τ h
    obtain ⟨-, h1, h2⟩ := differentiableAt_mob one_pos M h
    rw [((differentiableAt_mob one_pos _ h).2.2 _).1 (((h2 _).2 rfl).lmul (γ := IntMob.transl k)
      (τ'' := mob M τ + k) (by simp [IntMob.IsMob, IntMob.transl])), hZ k _ h1, ih τ h]
  | hS M ih =>
    intro τ h
    obtain ⟨-, h1, h2⟩ := differentiableAt_mob one_pos M h
    have h0 : mob M τ ≠ 0 := fun e => by simp [e] at h1
    rw [((differentiableAt_mob one_pos _ h).2.2 _).1 (((h2 _).2 rfl).lmul (γ := IntMob.flip)
      (τ'' := -1 / mob M τ) (by simp [IntMob.IsMob, IntMob.flip]; field_simp)), hf.inv _ h1, ih τ h]

end

end MathlibExt.SingularModuli
