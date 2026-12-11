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

/-- **Rogers inversion below the real axis.** The mirror of
`cRogersL_add_inv_of_im_pos`:

    L(z) + L(1/z) = π²/3 − (iπ/2)·log z          for `Im z < 0`

Same cancellation, opposite sign — the two together are the inversion half of the
anharmonic toolkit. -/
theorem cRogersL_add_inv_of_im_neg {z : ℂ} (h : z.im < 0) :
    cRogersL z + cRogersL z⁻¹
      = ((Real.pi ^ 2 / 3 : ℝ) : ℂ) - ((Real.pi : ℂ) * Complex.I / 2) * Complex.log z := by
  have hne : z.im ≠ 0 := ne_of_lt h
  rw [cRogersL_add_inv (mem_invDomain_of_im_ne_zero hne) (arg_ne_pi_of_im_ne_zero hne),
    clog_neg_of_im_neg h]
  have hI : Complex.I ^ 2 = -1 := Complex.I_sq
  push_cast
  linear_combination (-((Real.pi : ℂ) ^ 2) / 2) * hI

/-! ## The branch equation, from a multiplicative relation

`exp u = 1` puts `Im u` in `2πℤ`; a window of width `2π` pins which one. This is
the same window argument as `im_eq_pi_of_exp_eq_neg_ofReal`, in the form the
saddle branch equation needs. -/

/-- **A window pins the branch integer.** `exp u = 1` and
`Im u ∈ (2π(n−1), 2π(n+1))` force `u = n·2πi` — the window has width `4π` and
still contains only one multiple of `2π`, which is what makes the crude bounds
the saddle supplies sufficient. `Re u = 0` comes free; it is not a hypothesis. -/
theorem eq_intMul_two_pi_I_of_exp_eq_one {u : ℂ} {n : ℤ} (h : Complex.exp u = 1)
    (hlo : (2 * (n : ℝ) - 2) * Real.pi < u.im)
    (hhi : u.im < (2 * (n : ℝ) + 2) * Real.pi) :
    u = (n : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  obtain ⟨m, hm⟩ := Complex.exp_eq_one_iff.mp h
  have him : u.im = 2 * (m : ℝ) * Real.pi := by
    rw [hm]
    simp [Complex.mul_im, Complex.ofReal_im, Complex.ofReal_re]
    ring
  rw [him] at hlo hhi
  have hmn : m = n := by
    have h1 : (2 * (n : ℝ) - 2) < 2 * (m : ℝ) := by nlinarith
    have h2 : (2 * (m : ℝ)) < 2 * (n : ℝ) + 2 := by nlinarith
    have h1' : (2 * n - 2 : ℤ) < 2 * m := by exact_mod_cast h1
    have h2' : (2 * m : ℤ) < 2 * n + 2 := by exact_mod_cast h2
    omega
  rw [hm, hmn]

/-- `y² = (1−y)³` gives `exp(2·log y − 3·log(1−y)) = 1`. -/
theorem exp_branch_eq_one {y : ℂ} (hy : y ≠ 0) (h1y : (1 : ℂ) - y ≠ 0)
    (hsq : y ^ 2 = (1 - y) ^ 3) :
    Complex.exp (2 * Complex.log y - 3 * Complex.log (1 - y)) = 1 := by
  have e2 : Complex.exp (2 * Complex.log y) = y ^ 2 := by
    rw [two_mul, Complex.exp_add, Complex.exp_log hy]
    ring
  have e3 : Complex.exp (3 * Complex.log (1 - y)) = (1 - y) ^ 3 := by
    rw [show (3 : ℂ) = 1 + 1 + 1 by norm_num]
    rw [add_mul, add_mul, one_mul, Complex.exp_add, Complex.exp_add,
      Complex.exp_log h1y]
    ring
  rw [Complex.exp_sub, e2, e3, hsq, div_self (pow_ne_zero 3 h1y)]

/-- **The saddle branch equation, with its integer pinned by a window.**

    2·log y − 3·log(1−y) = ε·2πi

from `y² = (1−y)³` alone, plus a `2π`-wide window on the imaginary part. For the
5₂ cubic `y² = (1−y)³` **is** the cubic — `(1−y)³ − y² = −(y³−2y²+3y−1)`
identically — so this is the branch equation with nothing assumed about branches. -/
theorem branch_eq_of_window {y : ℂ} {n : ℤ} (hy : y ≠ 0) (h1y : (1 : ℂ) - y ≠ 0)
    (hsq : y ^ 2 = (1 - y) ^ 3)
    (hlo : (2 * (n : ℝ) - 2) * Real.pi
      < (2 * Complex.log y - 3 * Complex.log (1 - y)).im)
    (hhi : (2 * Complex.log y - 3 * Complex.log (1 - y)).im
      < (2 * (n : ℝ) + 2) * Real.pi) :
    2 * Complex.log y - 3 * Complex.log (1 - y)
      = 2 * (Real.pi : ℂ) * Complex.I * (n : ℂ) := by
  have h := eq_intMul_two_pi_I_of_exp_eq_one (exp_branch_eq_one hy h1y hsq) hlo hhi
  rw [h]
  ring

/-- The imaginary part of the branch expression is `2·arg y − 3·arg(1−y)`. -/
theorem branch_im {y : ℂ} :
    (2 * Complex.log y - 3 * Complex.log (1 - y)).im
      = 2 * y.arg - 3 * ((1 : ℂ) - y).arg := by
  simp [Complex.sub_im, Complex.mul_im, Complex.log_im, Complex.log_re]

end QOU.MathlibExt
