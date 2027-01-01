import Mathlib

/-! # A turn read additively is not a Coulomb strength

`F` is any reading that turns composition into addition, such as a multiple of the logarithm.
Going round the other way is the inverse turn. -/

namespace QOU.Observations.TurnIsNotStrength

/-- The opposite sense gives the opposite reading. -/
theorem reverse_reading {G A : Type*} [Group G] [AddGroup A] (F : G →* Multiplicative A) (M : G) :
    (F M⁻¹).toAdd = -(F M).toAdd := by
  rw [map_inv, toAdd_inv]

/-- If both senses give the same strength, and doubling loses nothing, the strength is zero. -/
theorem strength_zero {G A : Type*} [Group G] [AddGroup A]
    (h2 : ∀ a : A, a + a = 0 → a = 0) (F : G →* Multiplicative A) (M : G)
    (same : (F M⁻¹).toAdd = (F M).toAdd) : (F M).toAdd = 0 := by
  apply h2
  have h := reverse_reading F M
  rw [same] at h
  calc (F M).toAdd + (F M).toAdd = -(F M).toAdd + (F M).toAdd := by rw [← h]
    _ = 0 := neg_add_cancel _

/-- A strength that depends only on the turn, and is zero for the trivial turn, does not satisfy
`n * a = 1`, the form of `[9][10] a = 1/q` at `q = 1`. -/
theorem trivial_turn_no_strength {G R : Type*} [Group G] [CommRing R] [Nontrivial R]
    (S : G → R) (h1 : S 1 = 0) (n : R) : n * S 1 ≠ 1 := by
  rw [h1, mul_zero]; exact zero_ne_one

/-- Circular orbit: force balance `μ v² = κ / r`, one quantum `μ v r = ħ`, and `κ = a ħ c`.
Then `μ v (v - a c) = 0` after clearing `r`, so the speed is `a c`; at speed `c` the strength is one. -/
theorem orbit_speed {R : Type*} [CommRing R] [IsDomain R] (μ v r ħ κ a c : R) (hħ : ħ ≠ 0)
    (force : μ * v ^ 2 * r = κ) (quantum : μ * v * r = ħ) (size : κ = a * ħ * c) :
    v = a * c := by
  have h : ħ * (v - a * c) = 0 := by rw [← quantum] at size ⊢; linear_combination force + size
  exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left hħ)

theorem speed_c_forces_one {R : Type*} [CommRing R] [IsDomain R] (a c : R) (hc : c ≠ 0)
    (h : c = a * c) : a = 1 :=
  mul_right_cancel₀ hc (by rw [← h, one_mul])

end QOU.Observations.TurnIsNotStrength
