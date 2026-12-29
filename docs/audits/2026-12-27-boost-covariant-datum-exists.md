# A boost-covariant operator exists for every element (2026-12-27)

**Bean:** `qou-2k68` (stays open). **Issue:** #20372. **Scope:** one Lean file, this note, and one sentence of `conj:braid-boost-inertial-equivalence`.
No number, scorecard row or postulate changes. No measured value is used.

**Lean:** `MathlibExt/DoubledDirac.lean`. No `sorry`; axioms at most `propext`, `Classical.choice`, `Quot.sound`.

## Verdict

The block asked for an operator pair (horizontal part, Reeb part) whose traced square is a multiple of the cone form for every q, and called its existence open.
**It exists, for every element x of any algebra A.** On two copies of A, with c the cone speed:

    nabla(a, b) = (-x b, a),     iota(a, b) = c (x b, a)

| Statement | Lean |
|---|---|
| nabla^2 = -x, iota^2 = c^2 x, and the two anticommute | `nabla_sq`, `iota_sq`, `anticomm` |
| (h nabla + r iota)^2 = (c^2 r^2 - h^2) x, for all h and r | `dirac_sq` |
| Every linear functional of the square is a multiple of the cone form | `traced_dirac_sq` |
| With a functional of A summed over the two copies, the coefficient is twice its value at x | `dtr_mulBoth` |
| The operator of s x has the same form, s times as large | `dirac_sq_smul` |

## What it does not prove

**The conjecture stays open.** The coefficient can be any number, so covariance does not single out the mass. The pair is built from x and c; it is not derived from the paper's
Dirac operator. The two steps that the block lists can therefore always be met, and carry no information until the operator is tied to the braid by a definition. The question with
content is whether the categorical Dirac operator of a braid is of this form.

The exclusions in `QOU/Core/HeckeDiracCovarianceObstructions.lean` are not contradicted. The horizontal part here does not satisfy the Leibniz rule and does not act on A itself (F5, F6), it is
not zero (F2), and c depends on q in the Reeb part only (F3).

## Use for the energy of motion

`QOU/Core/ConeDispersionUnique.lean` proves that an energy on the cone has inertia equal to its rest energy over c^2. So the size of the energy of slow motion follows from the rest energy, once
the energy of a braid is known to lie on the cone. That is assumed for a worldline (`prop:mass-energy`) and is not derived for a braid.

## Literature

The construction is a two-by-two factorisation of x, in the manner of Dirac's square root of a quadratic form (Dirac 1928) and of matrix factorisations (Eisenbud 1980). Nothing here is claimed as new
mathematics. Prior work in this repository: `computations/probes/hecke_dirac_datum/RESULTS.md`, `computations/probes/braid_boost_inertial_clock/`. This is cited from memory; the
papers were not reread for this note.
