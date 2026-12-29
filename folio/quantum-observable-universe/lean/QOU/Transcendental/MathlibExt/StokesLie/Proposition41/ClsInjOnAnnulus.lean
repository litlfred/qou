import QOU.Transcendental.MathlibExt.StokesLie.Sections

/-!
# Sauloy, Proposition 4.1: `cls_injOn_annulus`

A step of `Proposition41`.

Archimedean step: T2 cls_injOn_annulus
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

/-- **Local triviality.** Over the image of the annulus `r < |z| < r |q|` the bundle is the product
of the annulus and of the fibre. -/
theorem cls_injOn_annulus {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) (S : ι → ι → Prop) {r : ℝ} (hr : 0 < r) :
    Set.InjOn (fun x : ℂˣ × M.Fib S => M.cls q S x.1 x.2)
      {x | r < ‖(x.1 : ℂ)‖ ∧ ‖(x.1 : ℂ)‖ < r * ‖(q : ℂ)‖} := by
  rintro ⟨z, X⟩ ⟨hz1, hz2⟩ ⟨w, Y⟩ ⟨hw1, hw2⟩ h
  obtain ⟨k, hk⟩ := Quotient.exact h
  have h1 : q ^ k * z = w := by
    have := congrArg Prod.fst hk
    rwa [step_zpow_fst] at this
  have hq0 : 0 < ‖(q : ℂ)‖ := one_pos.trans hq
  have h2 : ‖(w : ℂ)‖ = ‖(q : ℂ)‖ ^ k * ‖(z : ℂ)‖ := by
    rw [← h1, Units.val_mul, norm_mul, Units.val_zpow_eq_zpow_val, norm_zpow]
  dsimp only at hz1 hz2 hw1 hw2
  have hz0 : 0 < ‖(z : ℂ)‖ := hr.trans hz1
  have h3 : ‖(q : ℂ)‖ ^ k < ‖(q : ℂ)‖ ^ (1 : ℤ) := by
    rw [zpow_one]
    by_contra hn
    have := mul_le_mul (not_lt.1 hn) hz1.le hr.le (by positivity)
    rw [← h2] at this
    linarith
  have h4 : ‖(q : ℂ)‖ ^ (-1 : ℤ) < ‖(q : ℂ)‖ ^ k := by
    rw [zpow_neg_one, inv_lt_iff_one_lt_mul₀ hq0]
    by_contra hn
    have h5 : ‖(w : ℂ)‖ * ‖(q : ℂ)‖ ≤ ‖(z : ℂ)‖ := by
      rw [h2]
      nlinarith [mul_le_mul_of_nonneg_right (not_lt.1 hn) hz0.le]
    nlinarith
  have h5 := (zpow_lt_zpow_iff_right₀ hq).1 h3
  have h6 := (zpow_lt_zpow_iff_right₀ hq).1 h4
  obtain rfl : k = 0 := by omega
  exact hk

end Graded

end MathlibExt.StokesLie
