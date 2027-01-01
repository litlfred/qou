import QOU.Transcendental.MathlibExt.StokesLie.Lie.HomConstLEq

/-!
# The sheaf of Lie algebras of the Stokes sheaf: `zpow_eq_one`

A step of `Lie`.

Archimedean step: T2 zpow_eq_one
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

theorem zpow_eq_one {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) (k : ℤ) (h : q ^ k = 1) : k = 0 := by
  have h2 : ‖(q : ℂ)‖ ^ k = 1 := by
    rw [← norm_zpow, ← Units.val_zpow_eq_zpow_val, h]; simp
  exact (zpow_eq_one_iff_right₀ (norm_nonneg _) hq.ne').1 h2

end Graded

end MathlibExt.StokesLie
