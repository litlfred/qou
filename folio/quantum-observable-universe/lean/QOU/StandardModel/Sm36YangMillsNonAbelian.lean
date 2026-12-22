/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.Sm36YangMillsU1
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Classical
import Mathlib.Data.Complex.Basic

/-!
# SM-36 rows 2-3 (`ymSu2Kinetic`, `ymSu3Kinetic`): non-abelian field strength

Potential `A : V → V → L` with values in a Lie algebra `L` over `R`; the field strength on an
oriented triangle is the abelian curvature of `Sm36YangMillsU1` plus the commutator
`g ⁅A x y, A y z⁆` (Maurer-Cartan, `F = dA + g [A, A]`), with `g` the gauge coupling convention
(the factor `1/2` of the Baker-Campbell-Hausdorff expansion is absorbed into `g`, keeping the
statement fraction-free). `L` is mathlib's Lie ring structure; `su(2)`, `su(3)` enter as
`sl_2`, `sl_3` (their complexifications) with the matrix commutator.

Proved: for `g = 0`, or when the potential's values commute, `F` is the abelian curvature (so
row 1 is the abelian sector of rows 2-3), and the bracket term is antisymmetric under swapping the
two edges. **Not proved here:** gauge covariance (needs group-valued links) and the Bianchi
identity for the non-abelian `F`. The self-coupling reading of the bracket `⁅X, -⁆` is the one used
by the gauge self-coupling vertex words thread (issue #14090).

`0 sorry`, no axiom, no measured value.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Sm36YangMillsNonAbelian

open QOU.StandardModel.Sm36YangMillsU1

variable {V R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]

/-- Non-abelian curvature of a Lie-algebra-valued potential on an oriented triangle. -/
def Fna (g : R) (A : V → V → L) (x y z : V) : L :=
  A y z - A x z + A x y + g • ⁅A x y, A y z⁆

/-- Without the commutator term this is the abelian curvature. -/
theorem Fna_zero_coupling (A : V → V → L) (x y z : V) :
    Fna (0 : R) A x y z = A y z - A x z + A x y := by
  simp [Fna]

/-- Commuting values give the abelian curvature for every coupling. -/
theorem Fna_of_commute (g : R) (A : V → V → L) (x y z : V)
    (h : ⁅A x y, A y z⁆ = 0) : Fna g A x y z = A y z - A x z + A x y := by
  simp [Fna, h]

/-- Compatibility with row 1: scalar-valued potentials (`L = R` with the zero bracket would be
abelian); here, the abelian curvature of the same potential read in `L`. -/
theorem Fna_sub_abelian (g : R) (A : V → V → L) (x y z : V) :
    Fna g A x y z - (A y z - A x z + A x y) = g • ⁅A x y, A y z⁆ := by
  simp [Fna]

/-- The commutator contribution flips sign when the two edges are swapped. -/
theorem bracket_antisymm (A B : L) : ⁅A, B⁆ = -⁅B, A⁆ := (lie_skew A B).symm

/-- `sl_2` and `sl_3` over `ℂ`: the complexified `su(2)`, `su(3)` with the matrix commutator. -/
abbrev Su2C := LieAlgebra.SpecialLinear.sl (Fin 2) ℂ
abbrev Su3C := LieAlgebra.SpecialLinear.sl (Fin 3) ℂ

/-- Curvature of an `su(2)`-valued potential (row 2 sector). -/
noncomputable def Fsu2 (g : ℂ) (A : V → V → Su2C) (x y z : V) : Su2C := Fna g A x y z

/-- Curvature of an `su(3)`-valued potential (row 3 sector). -/
noncomputable def Fsu3 (g : ℂ) (A : V → V → Su3C) (x y z : V) : Su3C := Fna g A x y z

/-- A concrete non-abelian value: for `e, f ∈ sl_2` with `[e, f] = h`, a triangle with
`A x y = e`, `A y z = f` and `A x z = 0` has curvature `e + f + g h`. -/
theorem Fsu2_triangle (g : ℂ) (e f : Su2C) :
    Fsu2 g (fun a b => if a = 0 ∧ b = 1 then e else if a = 1 ∧ b = 2 then f else 0)
      (0 : Fin 3) 1 2 = f + e + g • ⁅e, f⁆ := by
  simp [Fsu2, Fna]

end QOU.StandardModel.Sm36YangMillsNonAbelian
