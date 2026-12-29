import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.Core.TwistedYangMills
import Mathlib.Data.Fintype.Fin

/-!
# The `q`-wedge product of the plane, and the twist in the Yang–Mills equation

Bean `qou-veym`. Woronowicz's wedge product is the quotient of `Ω¹ ⊗ Ω¹` on which the Hecke braiding `σ` acts by
`-q⁻¹` (`QOU.Core.WoronowiczHeckeWedge`). For the standard braiding of the plane, `wedge_relations` gives
`e₁ e₁ = e₂ e₂ = 0` and `e₂ e₁ = -r e₁ e₂`, with `r = q⁻¹`. The ring `Plane r` is the algebra of forms with these relations and
constant coefficients.

* `vol_twist`: moving `A` round the integral costs the twist `e₁ ↦ q e₁`, `e₂ ↦ q⁻¹ e₂`.
* `stokes_forces_one`: the integral vanishes on all covariantly exact forms only if `q = 1`.
* `usual_equation_fails`: for `q ≠ 1`, the constant potential `e₁ + e₂` solves the usual equation
  `D ⋆ F = 0`, but the action is not stationary there.
-/

set_option autoImplicit false

namespace QOU.Core.QuantumPlaneYangMills

open TwistedYangMills

variable {R : Type*} [CommRing R]

/-- The standard Hecke braiding of the plane, seen on the values `w i j = w (eᵢ ⊗ eⱼ)` of a functional. -/
def braid (q r : R) (w : Fin 2 → Fin 2 → R) (i j : Fin 2) : R :=
  if i = j then q * w i j else if i < j then w j i else w j i + (q - r) * w i j

/-- It is a Hecke braiding: `σ² = (q - q⁻¹) σ + 1`. -/
theorem braid_hecke (q r : R) (h : q * r = 1) (w : Fin 2 → Fin 2 → R) (i j : Fin 2) :
    braid q r (braid q r w) i j = (q - r) * braid q r w i j + w i j := by
  fin_cases i <;> fin_cases j <;> simp [braid] <;>
    first | linear_combination (w 0 0) * h | linear_combination (w 1 1) * h | ring1

/-- **The `q`-wedge relations.** They are what `σ w = -q⁻¹ w` says, when `q + q⁻¹` is not a zero divisor. -/
theorem wedge_relations (q r : R) (h : q * r = 1) (h2 : ∀ x : R, (q + r) * x = 0 → x = 0)
    (w : Fin 2 → Fin 2 → R) :
    (∀ i j, braid q r w i j = -r * w i j) ↔ w 0 0 = 0 ∧ w 1 1 = 0 ∧ w 1 0 = -r * w 0 1 := by
  constructor
  · intro e
    have e0 := e 0 0
    have e1 := e 1 1
    have e2 := e 0 1
    simp [braid] at e0 e1 e2
    exact ⟨h2 _ (by linear_combination e0), h2 _ (by linear_combination e1), by linear_combination e2⟩
  · rintro ⟨a, b, c⟩ i j
    fin_cases i <;> fin_cases j <;> simp [braid, a, b, c]
    linear_combination (-w 0 1) * h

/-- Forms on the plane with constant coefficients: `n + x e₁ + y e₂ + v e₁e₂`. -/
@[ext] structure Plane (r : R) where
  n : R
  x : R
  y : R
  v : R

namespace Plane

variable {r : R}

instance : Zero (Plane r) := ⟨⟨0, 0, 0, 0⟩⟩
instance : One (Plane r) := ⟨⟨1, 0, 0, 0⟩⟩
instance : Add (Plane r) := ⟨fun a b => ⟨a.n + b.n, a.x + b.x, a.y + b.y, a.v + b.v⟩⟩
instance : Neg (Plane r) := ⟨fun a => ⟨-a.n, -a.x, -a.y, -a.v⟩⟩
instance : Mul (Plane r) := ⟨fun a b => ⟨a.n * b.n, a.n * b.x + a.x * b.n, a.n * b.y + a.y * b.n,
  a.n * b.v + a.v * b.n + a.x * b.y - r * (a.y * b.x)⟩⟩

@[simp] theorem zero_n : (0 : Plane r).n = 0 := rfl
@[simp] theorem zero_x : (0 : Plane r).x = 0 := rfl
@[simp] theorem zero_y : (0 : Plane r).y = 0 := rfl
@[simp] theorem zero_v : (0 : Plane r).v = 0 := rfl
@[simp] theorem one_n : (1 : Plane r).n = 1 := rfl
@[simp] theorem one_x : (1 : Plane r).x = 0 := rfl
@[simp] theorem one_y : (1 : Plane r).y = 0 := rfl
@[simp] theorem one_v : (1 : Plane r).v = 0 := rfl
@[simp] theorem add_n (a b : Plane r) : (a + b).n = a.n + b.n := rfl
@[simp] theorem add_x (a b : Plane r) : (a + b).x = a.x + b.x := rfl
@[simp] theorem add_y (a b : Plane r) : (a + b).y = a.y + b.y := rfl
@[simp] theorem add_v (a b : Plane r) : (a + b).v = a.v + b.v := rfl
@[simp] theorem neg_n (a : Plane r) : (-a).n = -a.n := rfl
@[simp] theorem neg_x (a : Plane r) : (-a).x = -a.x := rfl
@[simp] theorem neg_y (a : Plane r) : (-a).y = -a.y := rfl
@[simp] theorem neg_v (a : Plane r) : (-a).v = -a.v := rfl
@[simp] theorem mul_n (a b : Plane r) : (a * b).n = a.n * b.n := rfl
@[simp] theorem mul_x (a b : Plane r) : (a * b).x = a.n * b.x + a.x * b.n := rfl
@[simp] theorem mul_y (a b : Plane r) : (a * b).y = a.n * b.y + a.y * b.n := rfl
@[simp] theorem mul_v (a b : Plane r) :
    (a * b).v = a.n * b.v + a.v * b.n + a.x * b.y - r * (a.y * b.x) := rfl

instance : Ring (Plane r) where
  add_assoc a b c := by ext <;> simp <;> ring
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> ring
  neg_add_cancel a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  nsmul := nsmulRec
  zsmul := zsmulRec

/-- The integral: the coefficient of `e₁e₂`. -/
def vol : Plane r →+ R where
  toFun a := a.v
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The `q`-Hodge star on two-forms and functions: `x · ⋆y = c (x, y) e₁e₂`, for the pairing of the coefficients. -/
def star (c : R) : Plane r →+ Plane r where
  toFun a := ⟨c * a.v, 0, 0, c * a.n⟩
  map_zero' := by ext <;> simp
  map_add' a b := by ext <;> simp <;> ring

/-- The one-form `x e₁ + y e₂`. -/
def form (x y : R) : Plane r := ⟨0, x, y, 0⟩

/-- **The twist.** Moving a one-form round the integral multiplies `e₁` by `q` and `e₂` by `q⁻¹`, besides the sign. -/
theorem vol_twist (q : R) (h : q * r = 1) (x y x' y' : R) :
    vol (form x y * form x' y' : Plane r) = -vol (form x' y' * form (q * x) (r * y) : Plane r) := by
  simp [vol, form]
  linear_combination (-(x * y')) * h

/-- **The Stokes property for all connections forces `q = 1`.** The covariantly exact forms of degree two are
`A ω + ω A` here. -/
theorem stokes_forces_one (h : ∀ A ω : Plane r, A.n = 0 → A.v = 0 → ω.n = 0 → ω.v = 0 →
    vol (A * ω + ω * A) = 0) : r = 1 := by
  have := h (form 1 0) (form 0 1) rfl rfl rfl rfl
  simp [vol, form] at this
  linear_combination -this

/-- The pairing `∫ x ⋆y` is symmetric on forms of even degree. -/
theorem star_symm (c : R) (x y : Plane r) (hx : x.x = 0) (hx' : x.y = 0) (hy : y.x = 0) (hy' : y.y = 0) :
    vol (x * star c y) = vol (y * star c x) := by
  simp [vol, star, hx, hx', hy, hy']
  ring

/-- **The usual equation is not the equation of motion.** At `A = e₁ + e₂`, with `d = 0` on constants, the form `⋆F`
is covariantly constant. But the change of the action under `A ↦ A + t e₁` is
`c (1 - r)² (2t + t²)`: its first-order part is not zero if `q ≠ 1`. -/
theorem usual_equation_fails (c t : R) :
    (form 1 1 * star c (curv 0 (form 1 1)) - star c (curv 0 (form 1 1)) * form 1 1 : Plane r) = 0 ∧
      ym 0 (star c) vol (form 1 1 + form t 0 : Plane r) - ym 0 (star c) vol (form 1 1 : Plane r) =
        c * (1 - r) ^ 2 * (2 * t + t ^ 2) := by
  constructor
  · rw [sub_eq_add_neg]
    ext <;> simp [curv, star, form]
  · simp [ym, curv, star, form, vol]
    ring

end Plane

#print axioms wedge_relations
#print axioms Plane.vol_twist
#print axioms Plane.stokes_forces_one
#print axioms Plane.usual_equation_fails
end QOU.Core.QuantumPlaneYangMills
