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
3. its pole set is `Ω = −2πi CS*_ℂ(X)` modulo `2πiℤ`.

## The data, and what is proved

Mathlib has no WRT invariants and no moduli space of flat `SL₂ℂ` connections with its
Chern–Simons action. `SeifertWRTData` carries them as data: the integers
`p_j`, the sequence `k ↦ Z̃_k(X)` and a finite set of representatives of `CS*_ℂ(X) ⊂ ℂ/ℤ`.
`AndersenMistegardThm2` is the theorem, relative to any such data; it is a `def … : Prop`.
**It is proved** (`andersenMistegardThm2`) for `seifertSphere p`, for all pairwise coprime
`p_j ≥ 2`, `n ≥ 3`, where both are explicit:

* the invariant is the finite surgery sum of Lawrence and Rozansky,
  `Z̃_k(X) = k⁻¹ Σ F(2πim/k) e^{−πim²/(2Pk)}` over `0 < m < 2Pk` with `k ∤ m` (`surgerySum`). That
  this sum is the invariant defined by surgery on the link of `X` is their computation; the source
  quotes it as an integral plus residues, and `exists_level_polys` proves that form from the sum;
* the Chern–Simons values are `[−m²/4P]`, `m` divisible by at most `n − 3` of the `p_j` (`csSet`),
  the source's Theorem 1.

The proof: the sum is a sum of residues in a strip, so it is a Gaussian integral minus the residues at
`2πim` (`diag_integral_eq`); each of these is a phase times a polynomial in `k` plus a multiple of `1/k`
(`exists_residue_poly_of_laurent`); the multiples of `1/k` cancel in each phase class, because the sum of
`F(2πim + y)` over a class is a multiple of `F(y)` (`Phi_class_sum`); Watson's lemma expands the integral
(`gauss_expansion`); and the phases are independent (`phases_independent`), which gives uniqueness.

For general data no field is constrained beyond the topological setting; a wrong instance makes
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
  `−2πi CS*_ℂ = {iπm²/(2P)}` modulo `2πiℤ`, i.e. `CS*_ℂ(X) = {[−m²/4P]}` (the source's Thm 1).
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

(c) *Clause 3, equality modulo `2πiℤ`.* Printed: `Ω = −2πi CS*_ℂ(X) + 2πiℤ`. As an equality of subsets
of `ℂ` this fails for every `X`: the poles `iπm²/(2P)` lie on the positive imaginary axis, and the
right-hand side is invariant under `ζ ↦ ζ − 2πi` (`pole_set_ne_literal`, proved). Used: the two sets
agree modulo `2πiℤ`, the form in which the source uses it (`WRTSeifert.tex` l. 547, `θ ∈ (i/2π) Ω mod ℤ`).
Used in `PoleClause`.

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
exactly that `−2πi CS*_ℂ(X)` and `{iπm²/(2P) : m ≠ 0 divisible by at most n − 3 of the p_j}` agree
modulo `2πiℤ`, i.e. `CS*_ℂ(X) = {[−m²/4P]}` (the source's Theorem 1). -/
theorem thm2_poles_iff (X : SeifertWRTData) :
    X.PoleClause ↔
      {ζ : ℂ | ∃ m : ℤ, m ≠ 0 ∧ divCount X.p m + 3 ≤ X.n ∧
          ∃ k : ℤ, ζ = (m : ℂ) ^ 2 * π * I / (2 * X.P) + 2 * π * I * k} =
        {ζ : ℂ | ∃ θ ∈ X.csStar, ∃ k : ℤ, ζ = -2 * π * I * θ + 2 * π * I * k} := by
  have hp : ∀ j, X.p j ≠ 0 := fun j => by have := X.two_le j; omega
  have hP : X.P ≠ 0 := Finset.prod_ne_zero_iff.mpr fun j _ => hp j
  have h := fun ζ : ℂ => Set.ext_iff.1 (pole_set_eq X.p hp X.κ_sq hP) ζ
  simp only [Set.mem_setOf_eq] at h
  have e : {ζ : ℂ | ∃ w ≠ 0, meromorphicOrderAt (borelCore X.p) w < 0 ∧ ∃ k : ℤ, ζ = (w / X.κ) ^ 2 + 2 * π * I * k} =
      {ζ : ℂ | ∃ m : ℤ, m ≠ 0 ∧ divCount X.p m + 3 ≤ X.n ∧
          ∃ k : ℤ, ζ = (m : ℂ) ^ 2 * π * I / (2 * X.P) + 2 * π * I * k} := by
    ext ζ
    constructor
    · rintro ⟨w, hw, ho, k, rfl⟩
      obtain ⟨m, hm, hd, e⟩ := (h _).1 ⟨w, hw, rfl, ho⟩
      exact ⟨m, hm, hd, k, by rw [e]⟩
    · rintro ⟨m, hm, hd, k, rfl⟩
      obtain ⟨w, hw, e, ho⟩ := (h _).2 ⟨m, hm, hd, rfl⟩
      exact ⟨w, hw, ho, k, by rw [e]⟩
  unfold SeifertWRTData.PoleClause
  rw [e]

end QOU.Mass.AndersenMistegard
