/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The algebra of Schläfli's formula

Over a commutative ring. The inverses of the two face determinants `T X C D` and `T X A B` are the arguments `p` and `q`.
-/

namespace MathlibExt.SchlafliAlgebra

variable {R : Type*} [CommRing R]

/-- the determinant of a face -/
def T (x y z : R) : R := 1 + 2 * x * y * z - x ^ 2 - y ^ 2 - z ^ 2

/-- solving the three equations of a face for the middle moment -/
theorem face_solve {x y z u₀ u₁ u₂ d₀ d₁ d₂ : R} (e₀ : 2 * (u₀ + x * u₁ + y * u₂) = d₀) (e₁ : 2 * (x * u₀ + u₁ + z * u₂) = d₁)
    (e₂ : 2 * (y * u₀ + z * u₁ + u₂) = d₂) :
    2 * T x y z * u₁ = (y * z - x) * d₀ + (1 - y ^ 2) * d₁ + (x * y - z) * d₂ := by
  unfold T
  linear_combination (y * z - x) * e₀ + (1 - y ^ 2) * e₁ + (x * y - z) * e₂

/-- the Gram determinant, with the sign that makes it positive -/
def gr (X F A B C D : R) : R := -(1 - (X ^ 2 + A ^ 2 + C ^ 2 + B ^ 2 + D ^ 2 + F ^ 2) + 2 * (X * B * A + X * D * C + A * F * C + B * F * D) +
    ((X * F) ^ 2 + (A * D) ^ 2 + (C * B) ^ 2) - 2 * (X * F * (A * D) + X * F * (C * B) + A * D * (C * B)))

/-- half its derivative in `X` -/
def grX (X F A B C D : R) : R := X - (B * A + D * C) - X * F ^ 2 + F * (A * D) + F * (C * B)

/-- two cofactors of the first row -/
def a₂ (X F A B C D : R) : R := A * D ^ 2 - A - B * C * D + B * X + C * F - D * F * X
def a₃ (X F A B C D : R) : R := -A * B * D + A * F + B ^ 2 * C - B * F * X - C + D * X

/-- solving the four equations of the tetrahedron for the mixed moment -/
theorem tet_solve {X F A B C D m₀ m₁ m₂ m₃ G J₀ J₂ J₃ : R} (e₀ : 2 * (m₀ + X * m₁ + A * m₂ + C * m₃) = J₀)
    (e₁ : 2 * (X * m₀ + m₁ + B * m₂ + D * m₃) = G) (e₂ : 2 * (A * m₀ + B * m₁ + m₂ + F * m₃) = J₂)
    (e₃ : 2 * (C * m₀ + D * m₁ + F * m₂ + m₃) = J₃) :
    grX X F A B C D * G - 2 * gr X F A B C D * m₀ =
      T B D F * J₀ + a₂ X F A B C D * J₂ + a₃ X F A B C D * J₃ := by
  unfold grX gr T a₂ a₃
  linear_combination (1 + 2 * B * D * F - B ^ 2 - D ^ 2 - F ^ 2) * e₀ - (X - (B * A + D * C) - X * F ^ 2 + F * (A * D) + F * (C * B)) * e₁ +
    (A * D ^ 2 - A - B * C * D + B * X + C * F - D * F * X) * e₂ + (-A * B * D + A * F + B ^ 2 * C - B * F * X - C + D * X) * e₃

/-- the rates of the six exterior angles -/
def Rx (X F A B C D p q : R) : R := a₂ X F A B C D * (X * C - D) * p + a₃ X F A B C D * (X * A - B) * q
def Rf (F : R) : R := 1 - F ^ 2
def Ra (X F A B C D q : R) : R := a₃ X F A B C D * (1 - A ^ 2) * q
def Rb (X F A B C D q : R) : R := B * F - D + a₃ X F A B C D * (A * B - X) * q
def Rc (X F A B C D p : R) : R := a₂ X F A B C D * (1 - C ^ 2) * p
def Rd (X F A B C D p : R) : R := F * D - B + a₂ X F A B C D * (C * D - X) * p

variable {X F A B C D p q : R}

/-- **The linear algebra of Schläfli's formula.** -/
theorem solve {m₀ m₁ m₂ m₃ G J₀ J₂ J₃ Dx Df Da Db Dc Dd : R} (t₂ : T X C D * p = 1) (t₃ : T X A B * q = 1)
    (e₀ : 2 * (m₀ + X * m₁ + A * m₂ + C * m₃) = J₀) (e₁ : 2 * (X * m₀ + m₁ + B * m₂ + D * m₃) = G)
    (e₂ : 2 * (A * m₀ + B * m₁ + m₂ + F * m₃) = J₂) (e₃ : 2 * (C * m₀ + D * m₁ + F * m₂ + m₃) = J₃)
    (j₀ : 2 * T B D F * J₀ = (F * D - B) * Dd + (1 - F ^ 2) * Df + (B * F - D) * Db)
    (j₂ : 2 * T X C D * J₂ = (C * D - X) * Dd + (1 - C ^ 2) * Dc + (X * C - D) * Dx)
    (j₃ : 2 * T X A B * J₃ = (A * B - X) * Db + (1 - A ^ 2) * Da + (X * A - B) * Dx) :
    2 * (grX X F A B C D * G - 2 * gr X F A B C D * m₀) =
      Rx X F A B C D p q * Dx + Rf F * Df + Ra X F A B C D q * Da + Rb X F A B C D q * Db + Rc X F A B C D p * Dc + Rd X F A B C D p * Dd := by
  rw [tet_solve e₀ e₁ e₂ e₃]
  unfold Rx Rf Ra Rb Rc Rd
  linear_combination j₀ + a₂ X F A B C D * p * j₂ + a₃ X F A B C D * q * j₃ - 2 * a₂ X F A B C D * J₂ * t₂ -
    2 * a₃ X F A B C D * J₃ * t₃

/-! ### The numerators of the angles -/

/-- `-(N' D - N D') = R * D` at the six edges; the derivatives are in `X` -/
theorem rate_x (t₂ : T X C D * p = 1) (t₃ : T X A B * q = 1) :
    -((2 * X * F - (A * D + B * C)) * (T X A B * T X C D) - ((X ^ 2 - 1) * F + A * C + B * D - X * (A * D + B * C)) *
      ((A * B - X) * T X C D + T X A B * (C * D - X))) = Rx X F A B C D p q * (T X A B * T X C D) := by
  have h : Rx X F A B C D p q * (T X A B * T X C D) =
      a₂ X F A B C D * (X * C - D) * T X A B + a₃ X F A B C D * (X * A - B) * T X C D := by
    unfold Rx
    linear_combination a₂ X F A B C D * (X * C - D) * T X A B * t₂ + a₃ X F A B C D * (X * A - B) * T X C D * t₃
  rw [h]; unfold a₂ a₃ T; ring

theorem rate_a (t₃ : T X A B * q = 1) :
    -((C - A * F) * T X A B - ((A ^ 2 - 1) * D + X * C + B * F - A * (X * F + B * C)) * (A * B - X)) =
      Ra X F A B C D q * T X A B := by
  have h : Ra X F A B C D q * T X A B =
      a₃ X F A B C D * (1 - A ^ 2) := by
    unfold Ra
    linear_combination a₃ X F A B C D * (1 - A ^ 2) * t₃
  rw [h]; unfold a₃ T; ring

theorem rate_b (t₃ : T X A B * q = 1) :
    -((D - B * F) * T X A B - ((B ^ 2 - 1) * C + A * F + X * D - B * (A * D + X * F)) * (A * B - X)) =
      Rb X F A B C D q * T X A B := by
  have h : Rb X F A B C D q * T X A B =
      (B * F - D) * T X A B + a₃ X F A B C D * (A * B - X) := by
    unfold Rb
    linear_combination a₃ X F A B C D * (A * B - X) * t₃
  rw [h]; unfold a₃ T; ring

theorem rate_c (t₂ : T X C D * p = 1) :
    -((A - C * F) * T X C D - ((C ^ 2 - 1) * B + X * A + D * F - C * (X * F + D * A)) * (C * D - X)) =
      Rc X F A B C D p * T X C D := by
  have h : Rc X F A B C D p * T X C D =
      a₂ X F A B C D * (1 - C ^ 2) := by
    unfold Rc
    linear_combination a₂ X F A B C D * (1 - C ^ 2) * t₂
  rw [h]; unfold a₂ T; ring

theorem rate_d (t₂ : T X C D * p = 1) :
    -((B - D * F) * T X C D - ((D ^ 2 - 1) * A + C * F + X * B - D * (C * B + X * F)) * (C * D - X)) =
      Rd X F A B C D p * T X C D := by
  have h : Rd X F A B C D p * T X C D =
      (F * D - B) * T X C D + a₂ X F A B C D * (C * D - X) := by
    unfold Rd
    linear_combination a₂ X F A B C D * (C * D - X) * t₂
  rw [h]; unfold a₂ T; ring

end MathlibExt.SchlafliAlgebra
