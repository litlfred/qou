import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.XiHolonomyPowTrivial

/-!
# QOU.MassTheory.LiWangRegulatorPeriods — Li–Wang, Theorem 3.3 (periods of the regulator form on the A-polynomial curve)

-- Ref: [arxiv-math-0604057v2] W. Li, Q. Wang, *Volume conjecture, regulator and SL₂(ℂ)-character
-- variety of a knot*, §3.3, Theorem 3.3, pp. 5–6 (with (3.6), Prop. 3.2 and Lemma 3.4).

**Scope.** `K` is a hyperbolic knot, `D_K` the zero locus of its A-polynomial `A(l, m)`, `Y` an
irreducible component of `D_K` through the discrete faithful character `y₀ = χ₀` with `m(y₀) = 1`,
`Ỹ` a smooth projective model, `S(l, m)` the finite set of zeros and poles of `l, m`,
`Y_h = Ỹ ∖ S(l, m)`, and `t₀ = y₀` (or a fixed preimage of `y₀` in `Ỹ` when `y₀` is singular).
Theorem 3.3 says:

* (i) the closed real 1-form `η(l, m) = log|l| d arg m − log|m| d arg l` is **exact** on `Y_h`;
* (ii) for every loop `γ` in `Y_h` based at `t₀`,
  `(1/4π²) ∫_γ (log|m| d log|l| + arg l d arg m) = k / N` for some `k ∈ ℤ`,
  where `N` is the order of the torsion symbol `{l, m} ∈ K₂(ℂ(Y))` (Prop. 3.2).

**What Mathlib lacks, and the foundation structure.** Mathlib has no A-polynomial or character
variety of a knot, no smooth projective model of a plane curve, no Milnor `K₂` of a field, and no
line integrals of 1-forms on a manifold. `APolynomialCurveComponent` therefore bundles, as a
foundation: the A-polynomial (an honest `MvPolynomial (Fin 2) ℤ`), a compact connected Riemann
surface `Ỹ` (Mathlib's `ChartedSpace ℂ` + `IsManifold 𝓘(ℂ) ∞`), the finite set `S`, the
punctured surface `Y_h` (Mathlib's open-subset manifold structure on `Sᶜ`), the functions `l, m`
on `Y_h` (holomorphic and nowhere zero, landing on `A = 0`), the base point `t₀` with `m(t₀) = 1`,
and the **order `N` of `{l, m}` in `K₂(ℂ(Y))` as a positive natural number** — this last field is
data Lean cannot check (no `K₂`); the statement is relative to any instance of the structure.

**Line integrals.** Along a loop `γ : [0,1] → Y_h` the forms pull back through `L = l ∘ γ` and
`M = m ∘ γ` only: `d log|l| = Re(L'/L) dt` and `d arg l = Im(L'/L) dt`. So the two period
integrals are defined here concretely (`etaPeriod`, `xiPeriod`) as Mathlib interval integrals of
the pulled-back integrands. We quantify over loops `γ` for which `l ∘ γ` and `m ∘ γ` are `C¹` on
`[0,1]`; every smooth loop is one, so this is the source's "any loop" restricted to loops along
which the integral is defined.

**Reading of (i).** A closed 1-form on a connected manifold is exact iff all its periods over
loops at one base point vanish (de Rham). Mathlib has no de Rham theory on manifolds, so (i) is
stated as the period condition: `etaPeriod (l ∘ γ) (m ∘ γ) = 0` for every based loop. This is
also exactly what the source's proof shows (`Im = 0` in its display after (3.8)).

**Branch of `arg`.** The source fixes `log z` with `0 ≤ arg z < 2π` (§3.2, after (3.6)); `argLW`
below is that branch. In (ii) changing the branch shifts the integral by a multiple of `(2π)²`
(the source: `Re` "is well-defined up to `(2π)²ℤ`"), i.e. shifts `k/N` by an integer, so the
statement does not depend on the choice; we state it with the source's branch.

**Corpus correction (triage, item 32).** `mass-theory/quantum-bloch-group-framework-connection.md`
(ll. 30–34) says `η` is exact "and its loop integrals, divided by `4π²`, lie in `(1/N)ℤ`". By (i)
the loop integrals of `η` are **zero** (because `η` is exact); the `(1/N)ℤ` statement (ii) is
about the *different* form `log|m| d log|l| + arg l d arg m` (`xiPeriod`). Both clauses are stated
separately below.

**Degenerate instances.** Nothing in Lean ties `symbolOrder` to `K₂`; an instance with
`symbolOrder = 1` makes (ii) say the normalised period is an integer, which is the claim for that
`N`, not a vacuity. `m` is required non-constant (on the geometric component, `m` is a
non-constant function: it is the meridian eigenvalue, which varies under hyperbolic Dehn filling),
which excludes the degenerate constant-curve instance on which every period is `0`.

§7c: the base field is `ℂ` because the character variety is a complex curve and `l, m` are
`ℂ`-valued rational functions on it; the periods are real (`ℝ`), as in the source; the
A-polynomial has integer coefficients (`ℤ`), as for every knot.

The cited result is the named hypothesis `LiWangThm33`; it is not an axiom and has no `sorry`.

The earlier steps of this file are a chain of modules under `LiWangRegulatorPeriods/`, one
archimedean step each (issue #12834).

Archimedean step: T1 argLW_mem_Ico
-/

namespace QOU.MassTheory.LiWangRegulatorPeriods
open scoped Manifold ContDiff
open Real
open APolynomialCurveComponent

/-- The source's branch takes values in `[0, 2π)`. -/
theorem argLW_mem_Ico (z : ℂ) : argLW z ∈ Set.Ico 0 (2 * π) := by
  unfold argLW
  have h1 := Complex.neg_pi_lt_arg z
  have h2 := Complex.arg_le_pi z
  split_ifs with h
  · exact ⟨h, by linarith [Real.pi_pos]⟩
  · push_neg at h
    exact ⟨by linarith, by linarith⟩

end QOU.MassTheory.LiWangRegulatorPeriods
