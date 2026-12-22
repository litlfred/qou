import QOU.Transcendental.MassTheory.AndersenMistegardBorel.KappaSq

/-!
# Andersen–Mistegård, Theorem 2: the Borel transform of the Ohtsuki series of `Σ(p₁,…,pₙ)`

-- Ref: [andersen-mistegard2020] J. E. Andersen, W. E. Mistegård, *Resurgence analysis of quantum
--   invariants of Seifert fibered homology spheres*, Thm 2 (= `thm 2.1` of the source),
--   eqs. (3)–(5), `source/files/Intro.tex` l. 87–103; proof `WRTSeifert.tex` l. 20–50, 489–518.

## Scope modelled

`X = Σ(p₁,…,pₙ)`, `n ≥ 3`, the `p_j ≥ 2` pairwise coprime, `P = ∏ p_j`, `κ = √(2πiP)`
(principal root). The theorem has three clauses:

1. unique polynomials `Z_θ` (`θ ∈ CS*_ℂ(X)`) of degree `≤ n − 3` and a series
   `Z₀ ∈ x^{-1/2} ℂ[[x^{-1}]]` with `Z̃_k(X) ∼ Σ_θ e^{2πikθ} Z_θ(k)` (Poincaré sense);
2. the Borel transform of `Z₀` is the explicit function of `√ζ` in eq. (4);
3. its pole set is `Ω = −2πi CS*_ℂ(X) + 2πiℤ`.

## What is a named hypothesis

Mathlib has no WRT invariants, no moduli space of flat `SL₂ℂ` connections with its
Chern–Simons action, and no resurgence. `SeifertWRTData` carries them as data: the integers
`p_j`, the sequence `k ↦ Z̃_k(X)` and a finite set of representatives of `CS*_ℂ(X) ⊂ ℂ/ℤ`.
`AndersenMistegardThm2` is the theorem, relative to any such data; it is a `def … : Prop`,
not an axiom. No field is constrained beyond the topological setting; a wrong instance makes
the Prop false, never vacuously true: clause 3 forces `csStar` to be the explicit non-empty
set of `pole_set_eq` (`m = 1` always qualifies), and clause 2 forces the coefficients `c_l`,
hence (by clause 1) the asymptotics of `wrt`, to be non-zero.

## Proved here (unconditional)

* `meromorphicOrderAt_borelCore` — in the variable `w = κ√ζ`, the function
  `h(w) = ∏_j sinh(w/p_j) / (w · sinh(w)^{n−2})` has order exactly
  `#{j : p_j ∣ m} − (n − 2)` at `w = iπm`, `m ≠ 0`.
* `borelCore_pole_iff` — so for `w ≠ 0`, `h` has a pole at `w` iff `w = iπm` with `m ≠ 0`
  divisible by at most `n − 3` of the `p_j` (Mathlib's `meromorphicOrderAt`). Coprimality is
  not used.
* `pole_set_eq` — the pole set in `ζ = (w/κ)²` is `{iπm²/(2P) : m ≠ 0, …}`;
  `thm2_poles_iff` — so clause 3 is equivalent to
  `−2πi CS*_ℂ + 2πiℤ = {iπm²/(2P)}`, i.e. `CS*_ℂ(X) = {[−m²/4P]}` (the source's Thm 1).
* `G_exp_eq` and `borel_constant_mismatch` — the source error below.

## Source error (eq. (4); found by the triage, confirmed here)

With `z = e^x`, `G(z) = 4 ∏ sinh(Px/p_j) / sinh(Px)^{n−2}` (`G_exp_eq`), so the middle
expression of eq. (4) is `(−4iκ/π) ∏ sinh(κ√ζ/p_j)/(√ζ sinh(κ√ζ)^{n−2})`, while the printed
right-hand side has `iκ/(4π)`: a factor `−16` (`borel_constant_mismatch`). Neither agrees with
the paper's own definition of `Z₀` (`WRTSeifert.tex` l. 43, `Z₀ = (2πi)^{-1} √(8πiP) Σ
F^{(2l)}(0)(8πiP)^l Γ(l+½)/((2l)! x^{l+½})` with `F(y) = ¼ sinh(y/2)^{2−n} ∏ sinh(y/2p_j)`)
and with its eq. (BORELLO) `B₀(ζ) = √(2P)/√(πiζ) · F(√(8πiPζ))`: these give
`B(Z₀)(ζ) = κ/(πi√ζ) · F(2κ√ζ) = (κ/(4πi)) ∏ sinh(κ√ζ/p_j)/(√ζ sinh(κ√ζ)^{n−2})`,
i.e. `1/16` of the middle expression and `−1` times the right-hand one. The steepest-descent
substitution `y = 2κ√t` in `Z^I(k) = (2πi)^{-1}∫_γ F e^{kg}` gives the same constant.
**Reading chosen:** clause 2 below uses `κ/(4πi)`, the constant consistent with the paper's
definition of `Z₀` and with its proof. The pole set (5) does not depend on the constant.

## Other readings

* `Z_θ ∈ ℂ[z]` is evaluated at `z = k` (`WRTSeifert.tex` l. 25), and `CS*_ℂ(X) ⊂ ℂ/ℤ` is
  represented by a finite set of complex numbers, distinct mod `ℤ` and not in `ℤ`.
* `Z₀ = Σ_l c_l x^{-l-1/2}`; its Borel transform is `Σ_l c_l ζ^{l−1/2}/Γ(l+½)`
  (Definition `def:Bor`). Clause 2 is stated after multiplying by `√ζ = s`, where both sides
  are even in `s`, so no branch of `√ζ` is chosen. "Is the resurgent function" is read as
  equality of germs near `0` (the series converges there, eq. `zetanearzero`); the continuation
  is the explicit meromorphic function of `√ζ`.
* Clause 3 is stated in `w = κ√ζ`, `ζ = (w/κ)²`, where the explicit function is single-valued;
  `w = 0` (the branch point `ζ = 0`) is excluded. "The Ohtsuki series" clause is not modelled:
  the normalisation of Ohtsuki's series is not available; `Z₀` is the series of clause 1.

## Errata (departures from the source)

Every place this file departs from the printed source is listed here, and is marked
`-- Erratum (x)` at the declaration that uses it.
**Status of every entry: unconfirmed reading.** The owner ruled on 2026-11-29 that these are
flagged as unconfirmed until the source PDF is checked. A statement here that rests on an
entry is the source's result *under that reading*, not the result as printed.

(a) *Eq. (4), the constant on the right.* Printed: `iκ/(4π)`. Used: `κ/(4πi)`, the constant
given by the paper's own definition of `Z₀` (`WRTSeifert.tex` l. 43) and its eq. (BORELLO); the
printed middle expression is a further factor `−16` off (`borel_constant_mismatch`, proved).
Used in `BorelClause` (clause 2). Clause 3, the pole set, does not depend on it.

(b) *Clause 3, a missing hypothesis.* Printed for every Seifert homology sphere, with
`CS*_ℂ(X) = CS_ℂ(X) ∖ {[0]}`. For `X = Σ(9, 25, 49)` and `m = 210` one has `m² = 4P` and no `p_j`
divides `m`, so `ζ = iπm²/(2P) = 2πi` is a pole while its Chern–Simons value is `[−1] = [0]`,
which `CS*_ℂ(X)` omits. Used: the hypothesis `NoIntegralCS`. Used in `AndersenMistegardThm2`.

## Provenance

Source: Andersen–Mistegård, arXiv:1811.05376v4, from the TeX source held at
`library/arxiv-1811.05376v4/source/` (`files/Intro.tex` l. 87–103, `WRTSeifert.tex`). The
statement follows that text. Every change from it is the erratum above or a reading under
"Other readings". Added 2026-11-29.

## Base ring (§7c)

`ℂ`: WRT invariants, Chern–Simons values and the Borel plane are complex in the source.

The earlier steps of this file are a chain of modules under `AndersenMistegardBorel/`, one
archimedean step each (issue #12834).

Archimedean step: T3 thm2_poles_iff
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real

/-- **Clause 3 reduces to number theory.** With the proved pole set, the pole clause says
exactly that `−2πi CS*_ℂ(X) + 2πiℤ = {iπm²/(2P) : m ≠ 0 divisible by at most n − 3 of the
p_j}`, i.e. `CS*_ℂ(X) = {[−m²/4P]}` (the source's Theorem 1). -/
theorem thm2_poles_iff (X : SeifertWRTData) :
    X.PoleClause ↔
      {ζ : ℂ | ∃ m : ℤ, m ≠ 0 ∧ divCount X.p m + 3 ≤ X.n ∧
          ζ = (m : ℂ) ^ 2 * π * I / (2 * X.P)} =
        {ζ : ℂ | ∃ θ ∈ X.csStar, ∃ k : ℤ, ζ = -2 * π * I * θ + 2 * π * I * k} := by
  have hp : ∀ j, X.p j ≠ 0 := fun j => by have := X.two_le j; omega
  have hP : X.P ≠ 0 := Finset.prod_ne_zero_iff.mpr fun j _ => hp j
  unfold SeifertWRTData.PoleClause
  rw [pole_set_eq X.p hp X.κ_sq hP]

end QOU.Mass.AndersenMistegard
