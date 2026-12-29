import MathlibExt.CompactQuantum.Coamenable
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# Compact quantum groups over the complex numbers

A compact quantum group is given here by its algebra `A` of matrix coefficients: a `PositiveHaarAlgebra` over `ℂ`, that is, a bialgebra
with an involution, a basis of coefficients of irreducible unitary corepresentations, and an invariant faithful state `h` (the Haar
state). Orthogonality, fusion and finiteness are in `MathlibExt.CompactQuantum.HaarAlgebra`, over a commutative ring. The seminorm of `h`,
the fusion graph and the algebraic form of Banica's theorem are in `MathlibExt.CompactQuantum.Coamenable`, over an ordered field.

Archimedean step: T3 normSq_eq

-- Ref: Woronowicz, Compact matrix pseudogroups (1987); Dijkhuizen–Koornwinder, CQG algebras (1994);
-- [banica1998-quantum-subfactors].
-/

set_option autoImplicit false

namespace MathlibExt

universe u v w

/-- The real part of a complex number. -/
noncomputable instance : RealPart ℝ ℂ where
  re := Complex.reLm
  re_one := Complex.one_re
  re_star := Complex.conj_re
  star_algebraMap := Complex.conj_ofReal
  star_mul_self z := by
    change star z * z = (((starRingEnd ℂ) z * z).re : ℂ)
    rw [← Complex.normSq_eq_conj_mul_self, Complex.ofReal_re]
    exact (Complex.normSq_eq_conj_mul_self).symm

/-- A compact quantum group, given by its algebra of matrix coefficients. -/
abbrev CompactQuantumGroup (A : Type u) [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A] :=
  PositiveHaarAlgebra.{u, v, w} ℝ ℂ A

/-- `|z|² = z* z` is the square of the absolute value. -/
theorem CompactQuantumGroup.normSq_eq (z : ℂ) : RealPart.normSq ℝ z = ‖z‖ ^ 2 := by
  change ((starRingEnd ℂ) z * z).re = _
  rw [← Complex.normSq_eq_conj_mul_self, Complex.ofReal_re, Complex.normSq_eq_norm_sq]

end MathlibExt
