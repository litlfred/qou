import HeckeTemperleyLieb.IwahoriHeckeAlgebra
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# `QOU.IwahoriHecke.AvgCrossing` — Foundational identity for inter-nucleon Avg crossings

**Sprint 6 follow-up to the Sprint 2 IwahoriHecke infrastructure.**

This file contributes the **algebraic core** of PR-D Step 4 (the
load-bearing categorical claim for the atom-braid exterior-algebra
conjecture, `conj:atom-braid-exterior-algebra`):

  > For the canonical atom-braid `T_w(Z, N) ∈ H_{3A}(q)`, every
  > inter-nucleon Avg crossing `σ_{3k+2} − h/2` acts by left/right-
  > multiplication on the Coxeter-length filtration preserving the
  > Boolean grading.

The full claim requires Sprint 5+ infrastructure (Coxeter-length
filtration accessor + Hoefsmit basis to make Boolean grading
concrete) per
[`docs/audits/2026-05-30-atom-braid-categorical-proof-feasibility.md`](../../../../docs/audits/2026-05-30-atom-braid-categorical-proof-feasibility.md).
But the **algebraic essence** — that each averaged Hecke generator
satisfies a Clifford-like scalar-squaring identity — is provable
*directly* from the Hecke quadratic relation alone, with no
filtration or basis machinery.

## The foundational identity

In the Iwahori–Hecke algebra `HeckeAlgebra R q M`, every generator
`T_i` satisfies `(T_i - q)(T_i + 1) = 0` (`T_quadratic`). From this we derive:

  `(2 · T_s - (q - 1))² = (q + 1)²`

This is the *scaled* form of "`σ_i − h/2` squares to a scalar", where
`h = q − 1` in the standard form (vs `h = q − q⁻¹` in the symmetric
form). The identity holds in any `CommRing R` and is structurally
the reason inter-nucleon Avg crossings generate a **Clifford-type
Z/2Z-graded sub-algebra** — which is the algebraic source of the
Boolean grading in PR-D Step 4.

## Status

- `T_avg_squares_to_scalar` — fully proved, `sorry`-free, depends
  only on `T_quadratic`.
- The opaque `AvgCrossingPreservesGradeHolds` in
  [`conj-atom-braid-exterior-algebra.lean`](../../mass-archimedean-realisation/conj-atom-braid-exterior-algebra.lean)
  is **not** discharged by this lemma — that would require the
  filtration accessor + combinatorial argument linking the algebraic
  identity to grading preservation. This file contributes the
  algebraic prerequisite that any future discharge must cite.

Refs:
- [bourbaki1968] Bourbaki, "Groupes et Algèbres de Lie" Ch IV-VI
- [humphreys1990] Humphreys, "Reflection Groups and Coxeter Groups"
- [leitner2026] docs/audits/2026-05-30-atom-braid-categorical-proof-feasibility.md
-/


namespace QOU.IwahoriHecke.AvgCrossing

universe u v

variable (R : Type v) [CommRing R] (q : R)

/-! ## The identity in the braid-complete Iwahori–Hecke algebra

Stated in `QOU.MathlibExt.IwahoriHecke.HeckeAlgebra R q M`, the canonical T-form presentation
(owner ruling 2026-12-07), for an arbitrary Coxeter matrix `M`. The proof uses only the
quadratic relation. The earlier statement over the quadratic-only quotient `IwahoriHeckeQuot`
was retired to fsh-guts with that quotient. -/

section BraidComplete

open QOU.MathlibExt.IwahoriHecke

variable {B : Type u} (M : B → B → ℕ)

/-- `(2 · T_i − (q − 1))² = (q + 1)²` in `HeckeAlgebra R q M`. -/
theorem T_avg_squares_to_scalar (i : B) :
    (2 * T R q M i - (algebraMap R _ q - 1))^2 = (algebraMap R _ q + 1)^2 := by
  have h := T_quadratic (R := R) (q := q) (M := M) i
  have hc : T R q M i * algebraMap R (HeckeAlgebra R q M) q
      = algebraMap R (HeckeAlgebra R q M) q * T R q M i :=
    (Algebra.commute_algebraMap_left q (T R q M i)).symm.eq
  have key : (2 * T R q M i - (algebraMap R _ q - 1))^2 - (algebraMap R _ q + 1)^2
      = 4 * ((T R q M i - algebraMap R _ q) * (T R q M i + 1)) := by
    simp only [pow_two, sub_mul, mul_sub, add_mul, mul_add, mul_one, one_mul, mul_assoc, hc]
    noncomm_ring
  rw [← sub_eq_zero, key, h, mul_zero]

/-- `(2 · T_i − (q − 1))² − (q + 1)² = 0` in `HeckeAlgebra R q M`. -/
theorem T_avg_centered_squared_eq_zero (i : B) :
    (2 * T R q M i - (algebraMap R _ q - 1))^2 - (algebraMap R _ q + 1)^2 = 0 := by
  rw [T_avg_squares_to_scalar R q M i, sub_self]

end BraidComplete

end QOU.IwahoriHecke.AvgCrossing
