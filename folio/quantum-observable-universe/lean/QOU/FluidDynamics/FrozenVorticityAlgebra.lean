/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Fin

/-!
# The algebra behind frozen vortex lines

Vectors with three entries over a commutative ring. `L j i` stands for the derivative of the
`i`-th velocity component in the `j`-th direction.

* `form_eq`: the antisymmetric part of `L` is the scalar product with the curl.
* `triple_deriv`: the sum of the three triple products in which `L` acts on one factor is the
  divergence times the triple product.
* `triple_smul`: a vector is recovered from its products with the three cross products.
-/

namespace QOU.FluidDynamics.FrozenVortex

variable {A : Type*} [CommRing A]

/-- The scalar product. -/
def dot (a b : Fin 3 → A) : A := a 0 * b 0 + a 1 * b 1 + a 2 * b 2

/-- The vector product. -/
def cross (a b : Fin 3 → A) : Fin 3 → A :=
  ![a 1 * b 2 - a 2 * b 1, a 2 * b 0 - a 0 * b 2, a 0 * b 1 - a 1 * b 0]

/-- The triple product. -/
def triple (a b c : Fin 3 → A) : A := dot a (cross b c)

/-- The curl, from the table of derivatives. -/
def curl (L : Fin 3 → Fin 3 → A) : Fin 3 → A :=
  ![L 1 2 - L 2 1, L 2 0 - L 0 2, L 0 1 - L 1 0]

/-- The divergence. -/
def divergence (L : Fin 3 → Fin 3 → A) : A := L 0 0 + L 1 1 + L 2 2

/-- The derivative in the direction `a`. -/
def along (L : Fin 3 → Fin 3 → A) (a : Fin 3 → A) : Fin 3 → A :=
  fun i => a 0 * L 0 i + a 1 * L 1 i + a 2 * L 2 i

theorem cross_apply (a b : Fin 3 → A) : cross a b 0 = a 1 * b 2 - a 2 * b 1 ∧
    cross a b 1 = a 2 * b 0 - a 0 * b 2 ∧ cross a b 2 = a 0 * b 1 - a 1 * b 0 := ⟨rfl, rfl, rfl⟩

theorem curl_apply (L : Fin 3 → Fin 3 → A) : curl L 0 = L 1 2 - L 2 1 ∧
    curl L 1 = L 2 0 - L 0 2 ∧ curl L 2 = L 0 1 - L 1 0 := ⟨rfl, rfl, rfl⟩

/-- The vorticity form is the scalar product with the vorticity. -/
theorem form_eq (L : Fin 3 → Fin 3 → A) (a b : Fin 3 → A) :
    dot (along L a) b - dot (along L b) a = dot (curl L) (cross a b) := by
  simp only [dot, along, curl_apply, cross_apply]; ring

/-- The derivative of a volume is the divergence times the volume. -/
theorem triple_deriv (L : Fin 3 → Fin 3 → A) (a b c : Fin 3 → A) :
    triple (along L a) b c + triple a (along L b) c + triple a b (along L c)
      = divergence L * triple a b c := by
  simp only [triple, dot, along, divergence, cross_apply]; ring

/-- A vector is determined by its products with `b × c`, `c × a`, `a × b`. -/
theorem triple_smul (w a b c : Fin 3 → A) (i : Fin 3) :
    dot w (cross b c) * a i + dot w (cross c a) * b i + dot w (cross a b) * c i
      = triple a b c * w i := by
  simp only [triple, dot, cross_apply]
  fin_cases i <;> ((try simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]); ring)

end QOU.FluidDynamics.FrozenVortex
