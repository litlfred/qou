import QOU.Transcendental.QCalculus.ComplexRogersDilog.ArgLePiDivTwoOfReNonneg

/-
# The Rogers dilogarithm on `ℂ`, and its derivative

`cRogersL z = Li₂(z) + ½·log z·log(1−z)`, built on the corpus's own
`cLiTwoExt` — the integral continuation of `Li₂` off the unit disc — rather
than on a series, so it is defined on all of `notCut = ℂ ∖ [1,∞)`.

## Why this module exists

The five-term (pentagon) identity for a complex dilogarithm is the analytic
input the 5₂ sum-rule lane is missing (bean `qou-xblo`). Its standard proof is:
differentiate in one variable, show the derivative vanishes identically, then
pin the constant. The algebraic half of step one is
`FiveTwo.pentagon_deriv_x_eq_zero`; **this module supplies the
analytic half**, namely that `cRogersL` really has the derivative that lemma
assumes:

    L′(z) = −½·( log(1−z)/z + log z/(1−z) )

Everything here is unconditional given its hypotheses — no branch choice is
smuggled in. The hypotheses are exactly the four the pieces need: `z ∈ notCut`
and `z ≠ 0` for `cLiTwoExt`, and `z`, `1−z ∈ slitPlane` for the two logarithms.

## ⚠ What this does NOT do

It does not prove the five-term identity. Assembling it still needs the
chain-rule bookkeeping at the three composite pentagon arguments and — the
delicate part — the **branch conditions** under which
`log a₃ = log(1−x) − log(1−xy)` and its two companions hold. Those expansions
are where flattening enters, so that is Neumann's `ker ν` again, not a
formality.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, Prop 2.5 (Rogers `R`, and `R(z;p,q)`)

-/

/-!

The earlier steps of this file are a chain of modules under `ComplexRogersDilog/`, one
archimedean step each (issue #12834).

Archimedean step: T1 branch_im
-/

namespace QOU.MathlibExt
open Complex

/-- A point off the real axis is in `invDomain`. -/
theorem mem_invDomain_of_im_ne_zero {z : ℂ} (h : z.im ≠ 0) : z ∈ invDomain :=
  mem_invDomain_iff.mpr (Or.inr h)

/-- **Rogers inversion, with the `log(−z)` eliminated.**

    L(z) + L(1/z) = π²/3 + (iπ/2)·log z          for `Im z > 0`

The `log²` terms cancel *completely* against the ones in `cRogersL_add_inv`, so
an inversion pair above the real axis is `π²` plus `π` times a single logarithm —
no quadratic term at all. This is the form Route 58's link G3 uses, and it is why
that link's value has no `log²` in it. -/
theorem cRogersL_add_inv_of_im_pos {z : ℂ} (h : 0 < z.im) :
    cRogersL z + cRogersL z⁻¹
      = ((Real.pi ^ 2 / 3 : ℝ) : ℂ) + ((Real.pi : ℂ) * Complex.I / 2) * Complex.log z := by
  have hne : z.im ≠ 0 := ne_of_gt h
  rw [cRogersL_add_inv (mem_invDomain_of_im_ne_zero hne) (arg_ne_pi_of_im_ne_zero hne),
    clog_neg_of_im_pos h]
  have hI : Complex.I ^ 2 = -1 := Complex.I_sq
  push_cast
  linear_combination (-((Real.pi : ℂ) ^ 2) / 2) * hI

/-! ## The branch equation, from a multiplicative relation

`exp u = 1` puts `Im u` in `2πℤ`; a window of width `2π` pins which one. This is
the same window argument as `im_eq_pi_of_exp_eq_neg_ofReal`, in the form the
saddle branch equation needs. -/

end QOU.MathlibExt
