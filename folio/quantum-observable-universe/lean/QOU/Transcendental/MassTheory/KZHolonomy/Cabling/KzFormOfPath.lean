import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.Mover

/-!
# The KZ coefficient along a moving family of clusters

Along the path of a mover the KZ form is, for `ε ≠ 0`, the expression `Mover.coef`: inside a cluster `ε`
cancels, and across clusters the denominators do not vanish for `ε` near `0`. So the coefficient makes
sense at `ε = 0`, although the points collide there.

Archimedean step: T3 `Mover.kzFormOf_path`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}

namespace Mover

variable (μ : Mover b ζ)

/-- The logarithmic derivative of the difference of the points `x` and `y`. -/
noncomputable def dlog (ε : ℂ) (t : ℝ) (x y : Fin N) : ℂ :=
  if b x = b y then (μ.w' t x - μ.w' t y) / (μ.w t x - μ.w t y)
  else (μ.path' ε t x - μ.path' ε t y) / (μ.path ε t x - μ.path ε t y)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- The KZ coefficient along the motion, extended to `ε = 0`. -/
noncomputable def coef (Ω : Fin N → Fin N → A) (κ : ℂ) (t : ℝ) (ε : ℂ) : A :=
  κ • General.kzOpOf Ω (μ.dlog ε t)

/-- **The KZ form along the motion** is `coef`, for `ε ≠ 0`. -/
theorem kzFormOf_path (Ω : Fin N → Fin N → A) (κ : ℂ) {ε : ℂ} (hε : ε ≠ 0) (t : ℝ) :
    kzFormOf Ω κ (μ.path ε t) (μ.path' ε t) = μ.coef Ω κ t ε := by
  have h : dlogPair (μ.path ε t) (μ.path' ε t) = μ.dlog ε t := by
    funext x y
    unfold dlogPair dlog
    split_ifs with h
    · simp only [path, path', h, add_sub_add_left_eq_sub, ← mul_sub]
      exact mul_div_mul_left _ _ hε
    · rfl
  rw [kzFormOf_apply, h, coef]

end Mover

end KZHolonomy.Cabling
