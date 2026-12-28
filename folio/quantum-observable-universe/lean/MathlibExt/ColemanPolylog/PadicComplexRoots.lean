/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import QOU.Transcendental.MathlibExt.ColemanPolylog.PadicComplexField

/-!
# Roots of unity in `ℂ_p`

The algebraic closure of `ℚ_p` contains the roots of the cyclotomic polynomials, and it embeds in
`ℂ_p`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime]

/-- The field `ℂ_p` contains primitive roots of unity of every order. -/
theorem complex_roots (N : ℕ) (hN : 0 < N) : ∃ ζ : ℂ_[p], IsPrimitiveRoot ζ N := by
  haveI : CharZero (PadicAlgCl p) := Algebra.charZero_of_charZero ℚ_[p] _
  haveI : NeZero ((N : ℕ) : PadicAlgCl p) := ⟨by exact_mod_cast hN.ne'⟩
  obtain ⟨ζ, hζ⟩ := IsAlgClosed.exists_root (Polynomial.cyclotomic N (PadicAlgCl p))
    (Polynomial.degree_cyclotomic_pos N _ hN).ne'
  exact ⟨_, ((Polynomial.isRoot_cyclotomic_iff.1 hζ).map_of_injective
    (f := algebraMap (PadicAlgCl p) ℂ_[p]) (algebraMap (PadicAlgCl p) ℂ_[p]).injective)⟩

end MathlibExt.ColemanPolylog
