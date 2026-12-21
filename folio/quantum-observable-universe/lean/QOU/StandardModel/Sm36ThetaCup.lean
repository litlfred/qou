/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.Sm36YangMillsU1

/-!
# SM-36 row 4 (`qcdThetaPontryagin`): the theta density is a coboundary (abelian lattice)

On a 4-simplex `(v0, ..., v4)` the discrete Pontryagin density is the cup product of the field
strength with itself, `F(v0 v1 v2) * F(v2 v3 v4)`. With the Chern-Simons 3-cochain
`CS A (x0, x1, x2, x3) = A x0 x1 * F x1 x2 x3`, this density is the coboundary
`CS(1234) - CS(0234) + CS(0134) - CS(0124) + CS(0123)`: the theta term is a total derivative, so it
sums to zero over any closed chain of 4-simplices (topological, no dynamics).

Scope: abelian (row 1's `F`). The non-abelian density needs an invariant form and the non-abelian
Bianchi identity, not proved here. `[CommRing R]`, `0 sorry`, no measured value.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Sm36ThetaCup

open QOU.StandardModel.Sm36YangMillsU1

variable {V R : Type*} [CommRing R]

/-- Discrete Pontryagin density `F ∪ F` on an oriented 4-simplex. -/
def pontryagin (A : V → V → R) (v0 v1 v2 v3 v4 : V) : R :=
  F A v0 v1 v2 * F A v2 v3 v4

/-- Chern-Simons 3-cochain `A ∪ F`. -/
def CS (A : V → V → R) (x0 x1 x2 x3 : V) : R := A x0 x1 * F A x1 x2 x3

/-- The Pontryagin density is the coboundary of the Chern-Simons cochain. -/
theorem pontryagin_eq_dCS (A : V → V → R) (v0 v1 v2 v3 v4 : V) :
    pontryagin A v0 v1 v2 v3 v4 =
      CS A v1 v2 v3 v4 - CS A v0 v2 v3 v4 + CS A v0 v1 v3 v4 - CS A v0 v1 v2 v4
        + CS A v0 v1 v2 v3 := by
  simp only [pontryagin, CS, F]; ring

/-- Gauge invariance of the density. -/
theorem pontryagin_gauge (A : V → V → R) (φ : V → R) (v0 v1 v2 v3 v4 : V) :
    pontryagin (fun a b => A a b + dZero φ a b) v0 v1 v2 v3 v4 = pontryagin A v0 v1 v2 v3 v4 := by
  simp only [pontryagin, F_gauge]

end QOU.StandardModel.Sm36ThetaCup
