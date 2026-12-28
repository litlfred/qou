import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.BddF

/-!
# Families of forms: `isFam_F`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `isFam_F`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics Equiv
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k l : ℕ} {c d e c' d' e' : ℂ} {G H : Fin 3 → ℂ → ℂ}

/-- The Schottky forms at `(5τ, τ)`. -/
theorem isFam_F : IsFam 32 1 1 1 fun i τ => F i (5 * τ) τ where
  diff i τ h := by
    have h5 : 0 < (5 * τ).im := by simpa using h
    have m : DifferentiableAt ℂ (fun τ : ℂ => 5 * τ) τ := by fun_prop
    have d2 := (diff_th2 h5).comp τ (f := fun τ : ℂ => 5 * τ) m
    have d3 := (diff_th3 h5).comp τ (f := fun τ : ℂ => 5 * τ) m
    have d4 := (diff_th4 h5).comp τ (f := fun τ : ℂ => 5 * τ) m
    fin_cases i
    · exact diff_rel d3 d4 d2 (diff_th3 h) (diff_th4 h) (diff_th2 h)
    · exact diff_rel d3 d2 d4 (diff_th3 h) (diff_th2 h) (diff_th4 h)
    · exact diff_rel d2 d4 d3 (diff_th2 h) (diff_th4 h) (diff_th3 h)
  add_one i τ _ := by rw [mul_add, mul_one, (F_shift _ _ _).1, one_mul]
  low i τ h := by
    obtain ⟨l1, l2, l3, l4, l5, l6⟩ := low_eq h
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    have hs : ∀ y x : ℂ, ∀ j, F j (y - 1) (x - 5) = F (swap 1 2 j) y x := fun y x j => by
      have := (F_shift (y - 1) (x - 5) (swap 1 2 j)).2
      rw [sub_add_cancel, sub_add_cancel, swap_apply_self] at this
      exact this.symm
    have hp : swap 0 1 (swap 1 2 (swap 0 1 i)) = swap 0 2 i := by revert i; decide
    rw [← l2, ← l1, F_inv l4 l3, hs, F_inv (by simpa using h0) h0, hp, ← mul_assoc]
    congr 1
    rw [show ((-1 / (5 * τ) - 1) ^ 24 * (-1 / τ - 5) ^ 8 * ((5 * τ) ^ 24 * τ ^ 8)) =
      ((-1 / (5 * τ) - 1) * (5 * τ)) ^ 24 * ((-1 / τ - 5) * τ) ^ 8 by ring, l5, l6]
    ring
  ell i τ h := by
    rw [show 5 * ((-2 * τ - 1) / (5 * τ + 2)) = (-2 * (5 * τ) - 5) / (5 * τ + 2) by ring,
      (F_ell h i).1, one_mul]
  bdd i := by simpa using bdd_F (r := 5) (s := 1) (by norm_num) one_pos i
  bdd_zero i := by
    have h1 := (bdd_F (r := 1 / 5) (s := 1) (by norm_num) one_pos (swap 0 1 i)).const_mul_left
      ((1 / 5 : ℂ) ^ 24)
    refine h1.congr' ?_ .rfl
    filter_upwards [eventually_im_pos] with τ h
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    rw [show 5 * (-1 / τ) = -1 / (((1 / 5 : ℝ) : ℂ) * τ) by push_cast; field_simp,
      F_inv (by push_cast; simpa using h0) h0]
    push_cast
    rw [one_mul]
    field_simp

end

end MathlibExt.BringSchottkyZeros
