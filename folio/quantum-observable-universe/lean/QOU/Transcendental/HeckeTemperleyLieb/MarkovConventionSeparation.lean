/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Sqrt
import QOU.Core.MarkovConventionKernel

/-!
# Conventions C and D are separated by the range of the Markov kernel

Bean `qou-cxjq` step 3. Before migrating any convention-C definition, this file
settles the structural question that governs how the migration must be done.

## The two conventions share one rational kernel

Write `g u = u / (u ^ 2 + 1)`. Then, exactly,

* **convention C**  `z_C q = √q / (q + 1) = g (√q)`,
* **convention D**  `z_D q = q ^ 3 / (q ^ 2 + 1) = q ^ 2 * g q`.

So D is *not* C with a different letter in it: C is `g` **evaluated** at a square
root, D is `g` evaluated at `q` and then **rescaled** by `q ^ 2`.

## The separation

`g` is bounded: `g u ≤ 1 / 2` for every real `u`, with equality exactly at
`u = 1` (immediately from `0 ≤ (u - 1) ^ 2`). Meanwhile
`z_D q - 1 / 2 = (q - 1) * (2 * q ^ 2 + q + 1) / (2 * (q ^ 2 + 1))`, whose
second factor is positive for every real `q`, so

    1 < q  →  1 / 2 < z_D q .

Hence for every `q > 1` there is **no** real `u` at all with `g u = z_D q`
(`no_kernel_instantiation_is_conventionD`). At `q = 1` the two coincide, both
equal to `1 / 2` — the classical coincidence, and the *only* point of contact.

## Why this is the gate on the migration, not a remark

Three consequences, in increasing order of how much work they save:

1. **"Never substitute `s ^ 2 = q`" is now a theorem, not a caution.** The
   substitution cannot work, because it asks for a `u` that provably does not
   exist above `q = 1`. The substrate sits at `q₀ ≈ 1.11 > 1`.

2. **The Tier-2 migration baked convention C in structurally.** Replacing
   `Real.sqrt q` by a generic `markovZ (u : R) := u / (u ^ 2 + 1)` was carried
   out to remove the square root, and it did. But the *shape* it migrated to has
   a real range of `[-1/2, 1/2]`, which excludes `z_D q` for every `q > 1`. So
   the generic form is not convention-neutral: no choice of `u` makes it D.
   It removed the square root and made the convention harder to see, which is
   the opposite of what a convention migration should do.

3. **Therefore the 9 `C-sqrtvar` sites cannot be repaired by re-instantiating.**
   The definition *shape* has to change — from `g` to `q ^ 2 * g q`. A site that
   merely re-parameterises stays in C no matter what is passed to it.

The kernel, convention D and the separation are ordered-field algebra and live in
`QOU.Core.MarkovConventionKernel` (bean `qou-tnz3`); their names are re-exported here.
Only convention C, which needs the real square root `√q`, stays in this file.

Archimedean step: T2 markovZC_eq_kernel_sqrt (the real square root `√q`; the kernel separation itself is ordered-field algebra).
-/

namespace QOU.BraidKnot

export QOU.Core.MarkovConventionKernel (markovKernel markovZD markovZD_eq_sq_mul_kernel
  two_mul_markovZD_one sq_add_one_pos inverse_pos two_mul_markovKernel_le_one
  neg_one_le_two_mul_markovKernel one_lt_two_mul_markovZD no_kernel_instantiation_is_conventionD)

/-- Convention **C**, excised. Kept here only as the object being separated. -/
noncomputable def markovZC (q : ℝ) : ℝ := Real.sqrt q / (q + 1)

/-- Convention C at `q = 1` is `1/2`, the only point of contact with convention D. -/
theorem markovZC_one : markovZC 1 = 1 / 2 := by
  norm_num [markovZC]

/-- Convention C **is** the kernel evaluated at `√q` — the exact statement of
what the Tier-2 generic form is, for `0 ≤ q`. -/
theorem markovZC_eq_kernel_sqrt {q : ℝ} (hq : 0 ≤ q) :
    markovZC q = markovKernel (Real.sqrt q) := by
  rw [markovZC, markovKernel, Real.sq_sqrt hq, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **Corollary for the migration.** At any substrate point above `q = 1` the
two conventions are unequal, so a file that defines its Markov parameter through
the kernel is convention C and stays convention C however it is instantiated. -/
theorem markovZC_ne_markovZD {q : ℝ} (hq : 1 < q) (hq0 : 0 ≤ q) :
    markovZC q ≠ markovZD q := by
  intro h
  exact no_kernel_instantiation_is_conventionD hq (sq_add_one_pos q).ne'.isUnit
    ⟨Real.sqrt q, (sq_add_one_pos _).ne'.isUnit, by
      rw [← markovZC_eq_kernel_sqrt hq0, h]⟩

end QOU.BraidKnot
