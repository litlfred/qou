/-
Copyright (c) 2026 litlfred. All rights reserved.

# μ–p residual: Garoufalidis–Zagier series cannot match a rational multiple of Vol(4₁) unless Vol(4₁) is algebraic

Beans `qou-6gf9`, `qou-2002`. Audit:
`docs/audits/2026-12-05-mu-p-positive-dressing-no-go.md` (addendum 3).
Route 2 of `docs/audits/2026-11-29-closing-the-muon-carrier-gap.md` asks for a
4₁ perturbative series whose normalised one-loop coefficient equals
`Vol(4₁)/12`. The open lead was the Garoufalidis–Zagier descendant series and
the rational-point series `Φ_α`.

## Literature (cited, not proved here)

Garoufalidis–Zagier, *Knots, perturbative series and quantum modularity*,
arXiv:2111.06645 (held: `library/arxiv-2111.06645v3`), §2.2 and §7.1: for every
`α ∈ ℚ/ℤ`, every `σ ∈ 𝒫_K` and every descendant row, the series is
`(prefactor) · (1 + Σ Aₙ hⁿ)`. The prefactor is a root of unity, a `c`-th root
of a unit of `F_σ` and `δ^{-1/2}`, and every normalised coefficient `Aₙ` lies in
`F_σ(ζ_c)`. For 4₁, `F = ℚ(√−3)`. All of these numbers are algebraic over `ℚ`.

## What this file proves (sorry-free)

`vol_algebraic_of_match`: in any `ℚ`-algebra `A`, if an algebraic number `r`
equals `V / c` for a nonzero natural number `c`, then `V` is algebraic. Applied to
`r = A₁`, any normalised GZ coefficient, with `V = Vol(4₁)` and `c = 12`: a match
`A₁ = Vol(4₁)/12` forces `Vol(4₁)` to be algebraic.

## Scope

**Conditional (b)** for the whole GZ family: every `α`, every `σ`, and every
descendant. It is conditional on two things:

1. the GZ arithmetic of the coefficients, which is literature and not
   formalised here;
2. `Vol(4₁) = 2·Cl₂(π/3)` being transcendental, which is **open**.

Nothing is excluded unconditionally. A non-algebraic object, for example a
ratio involving `Vol` itself or a Borel sum, is outside this class.
-/
import Mathlib.RingTheory.Algebraic.Integral

namespace QOU.Transcendental.BraidKnot.MuPGZDescendantConditional

variable {A : Type*} [Field A] [Algebra ℚ A]

/-- If an algebraic `r` equals `V / c` with `c ≠ 0` a natural number, then `V`
is algebraic over `ℚ`. -/
theorem vol_algebraic_of_match {r V : A} (hr : IsAlgebraic ℚ r) {c : ℕ}
    (hc : (c : A) ≠ 0) (hmatch : r = V / c) : IsAlgebraic ℚ V := by
  have hV : V = c • r := by
    rw [hmatch, nsmul_eq_mul]
    field_simp
  rw [hV]
  exact hr.nsmul c

/-- The Route-2 test with `c = 12`: contrapositive form. If `Vol` is not
algebraic, then no algebraic normalised coefficient equals `Vol / 12`. -/
theorem no_algebraic_match_of_transcendental {V : A}
    (hV : ¬ IsAlgebraic ℚ V) (h12 : (12 : A) ≠ 0) {r : A}
    (hr : IsAlgebraic ℚ r) : r ≠ V / 12 := by
  intro h
  exact hV (vol_algebraic_of_match hr (c := 12) (by exact_mod_cast h12) (by exact_mod_cast h))

end QOU.Transcendental.BraidKnot.MuPGZDescendantConditional
