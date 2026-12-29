import Mathlib.Tactic.Ring
import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Star.Pi
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fin.Tuple.Reflection
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.Pi

/-!
# The tangent space of the twistor space `ℂP³`, over a commutative ring with involution

Let `S` be a commutative ring with an involution. On `S⁴` there are the alternating form `om` and
the semilinear map `jhat` with `jhat (jhat x) = -x`. The Hermitian form is `om x (jhat y)`.

A point `u` of `S³` is the point `Z = (1, u₀, u₁, u₂)` of the projective space. The tangent space at
`u` has the linear form `theta u v = om Z (0, v)`, whose kernel is the horizontal space, and the
vertical vector `vert u`, the image of `jhat Z`.

A linear map `B` of `S⁴` that preserves `om` and commutes with `jhat` is an element of the compact
symplectic group. It acts on the points by `actZ` and on the tangent vectors by `dactZ`.

* `theta_dact`: the form `theta` changes by the factor `l²`, where `l` is the inverse of the first
  coordinate of `B Z`.
* `dact_vert`: the vertical vector changes by the factor `l / star l`.
* `herm_dact`: the numerator of the Fubini–Study form changes by the factor `(l star l)²`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.
-/

namespace MathlibExt.TwistorFrame

variable {S : Type*} [CommRing S]

theorem funext4 {α : Type*} {x y : Fin 4 → α} (h0 : x 0 = y 0) (h1 : x 1 = y 1) (h2 : x 2 = y 2)
    (h3 : x 3 = y 3) : x = y := by
  funext i; fin_cases i <;> assumption

/-- The alternating form. -/
def om (x y : Fin 4 → S) : S := x 0 * y 1 - x 1 * y 0 + (x 2 * y 3 - x 3 * y 2)

/-- The point `(1, u)`. -/
def ptZ (u : Fin 3 → S) : Fin 4 → S := ![1, u 0, u 1, u 2]

/-- The vector `(0, v)`. -/
def dZ (v : Fin 3 → S) : Fin 4 → S := ![0, v 0, v 1, v 2]

/-- The form whose kernel is the horizontal space. -/
def theta (u v : Fin 3 → S) : S := v 0 + (u 1 * v 2 - u 2 * v 1)

theorem om_add_right (x y z : Fin 4 → S) : om x (y + z) = om x y + om x z := by
  simp only [om, Pi.add_apply]; ring

theorem om_smul_right (c : S) (x y : Fin 4 → S) : om x (c • y) = c * om x y := by
  simp only [om, Pi.smul_apply, smul_eq_mul]; ring

theorem om_add_left (x y z : Fin 4 → S) : om (x + y) z = om x z + om y z := by
  simp only [om, Pi.add_apply]; ring

theorem om_smul_left (c : S) (x y : Fin 4 → S) : om (c • x) y = c * om x y := by
  simp only [om, Pi.smul_apply, smul_eq_mul]; ring

theorem om_self (x : Fin 4 → S) : om x x = 0 := by simp only [om]; ring

theorem theta_eq (u v : Fin 3 → S) : theta u v = om (ptZ u) (dZ v) := by
  simp [theta, om, ptZ, dZ]

/-! ## The action -/

variable (B : (Fin 4 → S) →ₗ[S] (Fin 4 → S)) (l : S) (u v : Fin 3 → S)

/-- The action on the coordinates; `l` is the inverse of `(B Z)₀`. -/
def actZ : Fin 3 → S := ![l * B (ptZ u) 1, l * B (ptZ u) 2, l * B (ptZ u) 3]

/-- The differential of the action. -/
def dactZ : Fin 3 → S :=
  ![l * (B (dZ v) 1 - actZ B l u 0 * B (dZ v) 0), l * (B (dZ v) 2 - actZ B l u 1 * B (dZ v) 0),
    l * (B (dZ v) 3 - actZ B l u 2 * B (dZ v) 0)]

variable {B l u}

theorem ptZ_act (hl : l * B (ptZ u) 0 = 1) : ptZ (actZ B l u) = l • B (ptZ u) :=
  funext4 hl.symm rfl rfl rfl

theorem dZ_dact :
    dZ (dactZ B l u v) = l • B (dZ v) + (-(l * B (dZ v) 0)) • ptZ (actZ B l u) := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [dZ, dactZ, ptZ] <;> ring

theorem dZ_add (v w : Fin 3 → S) : dZ (v + w) = dZ v + dZ w := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [dZ]

theorem dZ_smul (c : S) (v : Fin 3 → S) : dZ (c • v) = c • dZ v := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [dZ]

theorem dact_add (v w : Fin 3 → S) :
    dactZ B l u (v + w) = dactZ B l u v + dactZ B l u w := by
  funext i
  fin_cases i <;> simp [dactZ, dZ_add] <;> ring

theorem dact_smul (c : S) (v : Fin 3 → S) : dactZ B l u (c • v) = c • dactZ B l u v := by
  funext i
  fin_cases i <;> simp [dactZ, dZ_smul] <;> ring

/-- **The horizontal space is invariant.** -/
theorem theta_dact (hB : ∀ x y, om (B x) (B y) = om x y) (hl : l * B (ptZ u) 0 = 1) :
    theta (actZ B l u) (dactZ B l u v) = l * l * theta u v := by
  rw [theta_eq, theta_eq, dZ_dact, om_add_right, om_smul_right, om_smul_right, om_self,
    ptZ_act hl, om_smul_left, hB]
  ring

theorem dZ_injective {v w : Fin 3 → S} (h : dZ v = dZ w) : v = w := by
  funext i
  fin_cases i
  · exact congrFun h 1
  · exact congrFun h 2
  · exact congrFun h 3

/-! ## The involution -/

variable [StarRing S]

/-- The semilinear map with square `-1`. -/
def jhat (x : Fin 4 → S) : Fin 4 → S := ![-star (x 1), star (x 0), -star (x 3), star (x 2)]

/-- The vertical tangent vector. -/
def vert (u : Fin 3 → S) : Fin 3 → S :=
  ![1 + star (u 0) * u 0, -star (u 2) + star (u 0) * u 1, star (u 1) + star (u 0) * u 2]

/-- The numerator of the Fubini–Study form. -/
def herm (z v w : Fin 4 → S) : S :=
  om z (jhat z) * om v (jhat w) - om v (jhat z) * om z (jhat w)

theorem jhat_add (x y : Fin 4 → S) : jhat (x + y) = jhat x + jhat y := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [jhat] <;> ring

theorem jhat_smul (c : S) (x : Fin 4 → S) : jhat (c • x) = star c • jhat x := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [jhat]

theorem dZ_vert (u : Fin 3 → S) : dZ (vert u) = jhat (ptZ u) + star (u 0) • ptZ u := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [dZ, vert, jhat, ptZ]

theorem theta_vert (u : Fin 3 → S) : theta u (vert u) = om (ptZ u) (jhat (ptZ u)) := by
  rw [theta_eq, dZ_vert, om_add_right, om_smul_right, om_self, mul_zero, add_zero]

/-- **The vertical space is invariant.** -/
theorem dact_vert (hj : ∀ x, B (jhat x) = jhat (B x)) (hl : l * B (ptZ u) 0 = 1) :
    star l • dactZ B l u (vert u) = l • vert (actZ B l u) := by
  refine dZ_injective ?_
  have h1 : jhat (ptZ (actZ B l u)) = star l • jhat (B (ptZ u)) := by rw [ptZ_act hl, jhat_smul]
  have h2 : B (dZ (vert u)) = jhat (B (ptZ u)) + star (u 0) • B (ptZ u) := by
    rw [dZ_vert, map_add, map_smul, hj]
  have h3 : star (actZ B l u 0) = -(star l * jhat (B (ptZ u)) 0) := by
    simp [jhat, actZ]
  rw [dZ_smul, dZ_smul, dZ_dact, h2, dZ_vert, h1, h3, ptZ_act hl]
  have h4 (i : Fin 4) : (star l • (l • (jhat (B (ptZ u)) + star (u 0) • B (ptZ u)) +
      (-(l * (jhat (B (ptZ u)) + star (u 0) • B (ptZ u)) 0)) • l • B (ptZ u))) i =
      (l • (star l • jhat (B (ptZ u)) +
        (-(star l * jhat (B (ptZ u)) 0)) • l • B (ptZ u))) i := by
    simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul]
    linear_combination (-(star l * l * star (u 0) * B (ptZ u) i)) * hl
  exact funext h4

/-- **The Fubini–Study form is invariant** up to the factor of the norm. -/
theorem herm_dact (hB : ∀ x y, om (B x) (B y) = om x y) (hj : ∀ x, B (jhat x) = jhat (B x))
    (hl : l * B (ptZ u) 0 = 1) (v w : Fin 3 → S) :
    herm (ptZ (actZ B l u)) (dZ (dactZ B l u v)) (dZ (dactZ B l u w)) =
      (l * star l) * (l * star l) * herm (ptZ u) (dZ v) (dZ w) := by
  have h (x y : Fin 4 → S) : om (B x) (jhat (B y)) = om x (jhat y) := by rw [← hj, hB]
  rw [dZ_dact, dZ_dact, ptZ_act hl]
  simp only [herm, jhat_add, jhat_smul, om_add_left, om_add_right, om_smul_left, om_smul_right, h]
  ring

/-- The norm of the point changes by the factor `l star l`. -/
theorem norm_act (hB : ∀ x y, om (B x) (B y) = om x y) (hj : ∀ x, B (jhat x) = jhat (B x))
    (hl : l * B (ptZ u) 0 = 1) :
    om (ptZ (actZ B l u)) (jhat (ptZ (actZ B l u))) =
      l * star l * om (ptZ u) (jhat (ptZ u)) := by
  rw [ptZ_act hl, jhat_smul, om_smul_left, om_smul_right, ← hj, hB]
  ring

end MathlibExt.TwistorFrame
