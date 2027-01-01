/-
# Which channel can carry an additive charge

On `V ⊗ V` the braiding has two eigen-channels (Hecke type): `Sym²V` (eigenvalue `x`) and
`Λ²V ≅ 𝟙` (eigenvalue `y`). The closed rung `T(2,2k)` reads `f k = A x^k + B y^k`, with `A`, `B`
the channel weights (in the Markov trace both nonzero) and `x = q²`, `y = q⁻²` up to scale. Each
channel alone gives a character of `k`. The whole trace is a character only if one weight is zero:
`f 0 * f 2 = f 1 ^ 2` already forces `A B (x - y)² = 0` (`character_forces_one_channel`).
-/
import Mathlib.Tactic

namespace QOU.StandardModel.ChannelCharacter

variable {R : Type*} [CommRing R] [IsDomain R]

def twoChannel (A B x y : R) (k : ℕ) : R := A * x ^ k + B * y ^ k

omit [IsDomain R] in
theorem defect (A B x y : R) :
    twoChannel A B x y 0 * twoChannel A B x y 2 - twoChannel A B x y 1 ^ 2 = A * B * (x - y) ^ 2 := by
  simp [twoChannel]; ring

/-- **A two-channel trace is a character only if one channel is absent.** -/
theorem character_forces_one_channel (A B x y : R) (hxy : x ≠ y)
    (h : twoChannel A B x y 0 * twoChannel A B x y 2 = twoChannel A B x y 1 ^ 2) :
    A = 0 ∨ B = 0 := by
  have h0 : A * B * (x - y) ^ 2 = 0 := by rw [← defect]; exact sub_eq_zero.mpr h
  have hne : (x - y) ^ 2 ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr hxy)
  exact mul_eq_zero.mp ((mul_eq_zero.mp h0).resolve_right hne)

omit [IsDomain R] in
/-- **Each channel alone is a character.** -/
theorem one_channel_character (A x : R) (k l : ℕ) :
    twoChannel A 0 x 0 (k + l) * A = twoChannel A 0 x 0 k * twoChannel A 0 x 0 l := by
  simp [twoChannel, pow_add]; ring

end QOU.StandardModel.ChannelCharacter
