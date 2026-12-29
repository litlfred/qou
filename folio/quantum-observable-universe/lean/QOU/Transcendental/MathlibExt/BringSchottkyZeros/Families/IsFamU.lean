import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.BddThT

/-!
# Families of forms: `isFam_U`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `isFam_U`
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

theorem isFam_U : IsFam 3 I (-I) I fun _ τ => thT (5 * τ) where
  diff i τ h := by
    have h5 : 0 < (5 * τ).im := by simpa using h
    exact ((((diff_th3 h5).mul (diff_th4 h5)).mul (diff_th2 h5)).pow 2).comp τ
      (f := fun τ : ℂ => 5 * τ) (by fun_prop)
  add_one i τ _ := by rw [mul_add, mul_one, thT_add_five]
  low i τ h := by
    obtain ⟨l1, l2, l3, l4, l5, l6⟩ := low_eq h
    have h0 : 5 * τ ≠ 0 := fun e => by simp at e; simp [e] at h
    rw [← l2, thT_inv l4, thT_sub_one, thT_inv h0, show 5 * τ + 1 =
      -((-1 / (5 * τ) - 1) * (5 * τ)) by rw [l6, neg_neg]]
    linear_combination -(I * (-1 / (5 * τ) - 1) ^ 3 * (5 * τ) ^ 3) * thT (5 * τ) * I_sq
  ell i τ h := by
    obtain ⟨v, hv, b1, b2, b3⟩ := th_ell' (τ := 5 * τ) (by simpa using h)
    rw [show 5 * ((-2 * τ - 1) / (5 * τ + 2)) = (-2 * (5 * τ) - 5) / (5 * τ + 2) by ring]
    simp only [thT]
    rw [b1, b2, b3, show ∀ a b c : ℂ, (v * a * (v * (I * b)) * (v * -(I * c))) ^ 2 =
      (v ^ 2) ^ 3 * (I ^ 2 * (a * c * b)) ^ 2 from fun a b c => by ring, hv, I_sq]
    linear_combination -I * (5 * τ + 2) ^ 3 * (th3 (5 * τ) * th4 (5 * τ) * th2 (5 * τ)) ^ 2 * I_sq
  bdd i := by simpa using bdd_thT (r := 5) (by norm_num)
  bdd_zero i := by
    refine ((bdd_thT (r := 1 / 5) (by norm_num)).const_mul_left (I * (1 / 5 : ℂ) ^ 3)).congr'
      ?_ .rfl
    filter_upwards [eventually_im_pos] with τ h
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    rw [show 5 * (-1 / τ) = -1 / (((1 / 5 : ℝ) : ℂ) * τ) by push_cast; field_simp,
      thT_inv (by push_cast; simpa using h0)]
    push_cast
    field_simp

end

end MathlibExt.BringSchottkyZeros
