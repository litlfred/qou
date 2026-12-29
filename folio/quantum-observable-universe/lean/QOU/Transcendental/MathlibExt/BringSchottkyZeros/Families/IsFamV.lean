import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamU

/-!
# Families of forms: `isFam_V`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `isFam_V`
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

theorem isFam_V : IsFam 3 I (-I) I fun _ τ => thT τ where
  diff i τ h := ((((diff_th3 h).mul (diff_th4 h)).mul (diff_th2 h)).pow 2)
  add_one i τ _ := thT_add_one τ
  low i τ h := by
    obtain ⟨l1, l2, l3, l4, l5, l6⟩ := low_eq h
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    rw [← l1, thT_inv l3, thT_sub_five, thT_inv h0, show 5 * τ + 1 =
      -((-1 / τ - 5) * τ) by rw [l5, neg_neg]]
    linear_combination -(I * (-1 / τ - 5) ^ 3 * τ ^ 3) * thT τ * I_sq
  ell i τ h := by
    obtain ⟨v, hv, b1, b2, b3⟩ := th_ell h
    simp only [thT]
    rw [b1, b2, b3, show ∀ a b c : ℂ, (v * a * (v * (I * b)) * (v * -(I * c))) ^ 2 =
      (v ^ 2) ^ 3 * (I ^ 2 * (a * c * b)) ^ 2 from fun a b c => by ring, hv, I_sq]
    linear_combination -I * (5 * τ + 2) ^ 3 * (th3 τ * th4 τ * th2 τ) ^ 2 * I_sq
  bdd i := by simpa using bdd_thT (r := 1) one_pos
  bdd_zero i := by
    refine ((bdd_thT (r := 1) one_pos).const_mul_left I).congr' ?_ .rfl
    filter_upwards [eventually_im_pos] with τ h
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    rw [thT_inv h0, ofReal_one, one_mul]
    field_simp

end

end MathlibExt.BringSchottkyZeros
