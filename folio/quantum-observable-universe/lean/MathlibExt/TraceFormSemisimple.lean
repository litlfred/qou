import MathlibExt.TraceNilpotent
import Mathlib.RingTheory.Artinian.Ring
import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Jacobson.Ideal

/-!
# QOU.MathlibExt.TraceFormSemisimple — the abstract semisimplicity theorem

Brick B3d (epic `qou-hnhg`, track 3): the keystone of Wenzl's
semisimplicity criterion, as a general Mathlib statement.

> **Theorem.**  A finite algebra `A` over a reduced Artinian commutative ring `K` whose
> **regular trace form** `regTraceForm K A x y = trace(L_{xy})` is
> nondegenerate is a semisimple ring.

Proof (assembled from the `TraceNilpotent` core):

1. `A` is Artinian (finite over an Artinian ring), so its Jacobson
   radical `Ring.jacobson A = Ideal.jacobson ⊥` is a **nilpotent** ideal
   (`IsArtinianRing.isNilpotent_jacobson_bot`).
2. For `x` in that radical and any `y`, `y * x` lies in the radical (a
   *left* ideal), hence is nilpotent, so
   `regTraceForm K A y x = trace(L_{yx}) = 0`
   (`regTraceForm_eq_zero_of_mul_isNilpotent`).  By trace cyclicity
   `regTraceForm K A x y = regTraceForm K A y x = 0` — note we never
   need the radical to be two-sided.
3. Nondegeneracy forces `x = 0`, so `Ring.jacobson A = ⊥`, i.e. `A` is
   semisimple (`isSemisimpleRing_iff_jacobson`).

In characteristic `0` and for `q ≠ 0`, the regular trace form of the Iwahori–Hecke
algebra `H_n(q)` is nondegenerate exactly when `[n]_q! ≠ 0`, which would give Wenzl's
criterion there. The criterion in every characteristic is proved in
`BraidKnotOctonion.HeckeSemisimpleCriterion`.
-/

namespace MathlibExt

open Algebra

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- **The regular trace form is symmetric/cyclic (sorry-free).**
    `B(x, y) = trace(L_x L_y) = trace(L_y L_x) = B(y, x)`. -/
theorem regTraceForm_comm (x y : A) :
    regTraceForm K A x y = regTraceForm K A y x := by
  unfold regTraceForm
  rw [map_mul (lmul K A) x y, map_mul (lmul K A) y x]
  exact LinearMap.trace_mul_comm K (lmul K A x) (lmul K A y)

/-- **Abstract semisimplicity from a nondegenerate regular trace form
    (sorry-free).**  Over a reduced Artinian commutative ring `K` (a finite product of
    fields), a finite `K`-algebra whose regular trace
    form is nondegenerate is a semisimple ring. Both conditions on `K` are needed: with
    `A = K` the form is `xy`, nondegenerate, while `ℤ` (not Artinian) and `ℤ/4` (not reduced)
    are not semisimple.  This is the general
    engine behind Wenzl's / Geck–Pfeiffer's criterion. -/
theorem isSemisimpleRing_of_regTraceForm_nondegenerate
    [IsArtinianRing K] [IsReduced K] [Module.Finite K A]
    (h : ∀ x : A, (∀ y : A, regTraceForm K A x y = 0) → x = 0) :
    IsSemisimpleRing A := by
  -- A finite algebra over an Artinian ring is an Artinian ring.
  haveI : IsArtinianRing A := IsArtinianRing.of_finite K A
  rw [IsArtinianRing.isSemisimpleRing_iff_jacobson, eq_bot_iff]
  -- The Jacobson radical is nilpotent (A is Artinian).
  obtain ⟨n, hn⟩ :
      IsNilpotent (Ring.jacobson A) :=
    Ideal.jacobson_bot (R := A) ▸ IsArtinianRing.isNilpotent_jacobson_bot
  intro x hx
  rw [Ideal.mem_bot]
  apply h x
  intro y
  -- Move to `y * x`, which lies in the (left ideal) radical.
  rw [regTraceForm_comm]
  have hyx : y * x ∈ Ring.jacobson A := Ideal.mul_mem_left _ y hx
  -- Every element of the nilpotent radical is nilpotent.
  have hnil : IsNilpotent (y * x) := by
    refine ⟨n, ?_⟩
    have hmem : (y * x) ^ n ∈ (Ring.jacobson A) ^ n := Ideal.pow_mem_pow hyx n
    rw [hn] at hmem
    exact Ideal.mem_bot.mp hmem
  exact regTraceForm_eq_zero_of_mul_isNilpotent hnil

end MathlibExt
