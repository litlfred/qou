# Preregistration: degree-2 Hecke symbol of every pure three-strand word (2026-12-30)

Epic `qou-fst0` (owner, 2026-12-17: "work filtration story. keep chipping away"; "can we prove
iteratively all L?"). Degrees 0 and 1 are proved for every word length (#15416, #15429, #17107);
degree 2 is proved only on zero-linking pure words (#17466). This probe looks for the degree-2
part of an **arbitrary** pure three-strand word. It had not been run when this file was committed.

## Fixed inputs

- Freely reduced words in `σ₀^{±1}, σ₁^{±1}` of even length `L ≤ 8` that are pure braids.
- `H₃` over `ℤ[h]`, `T² = 1 + hT`, basis `T_w`; `F₂(w)` = coefficient of `h²` of the image of `w`.
- Per word: linking numbers `a = lk₀₁, b = lk₀₂, c = lk₁₂`; signed ordered pair counts
  `G_{PQ} = Σ_{k<l} ε_k ε_l [pair_k = P][pair_l = Q]`, `A_{PQ} = G_{PQ} − G_{QP}`; the three-term
  Gauss count `m` of #15425 (`gaussTriple`). Python integers and `sympy` rationals only.

## Tests, expected outcome, what refutes it

| # | Statement | Expected (prediction) | Refuted by |
|---|---|---|---|
| D1 | `F₂(w)` is supported on `{1, s₀s₁, s₁s₀}` for pure `w` | holds (two deleted crossings of a pure word leave the identity or a 3-cycle) | any other support |
| D2 | coefficient of `1` is a word-independent polynomial of degree ≤ 2 in `(a, b, c)` | `C(a,2) + C(b,2) + C(c,2)` plus possibly a linear term | no such polynomial on `L ≤ 8` |
| D3 | sum of the two 3-cycle coefficients is a word-independent polynomial in `(a, b, c)` | `ab + ac + bc` | no such polynomial |
| D4 | difference of the two 3-cycle coefficients is word-independent in `(a,b,c)`, the `A_{PQ}` and `m` | `m` plus a quadratic in the linking numbers | no such formula: then the degree-2 symbol needs a finer word invariant, and that is the result |

A negative on D4 is reported with scope: (a) it rules out a formula in these features only;
(b) it does not rule out a formula in other degree-2 Gauss counts.

## Literature

Milnor 1954 (`μ̄(123)` is defined modulo the pairwise linking numbers); Polyak 1997
(Gauss-diagram formula); Kohno 1985 and Bar-Natan 1995 (degree-2 part of the pure braid group
ring is spanned by products of chords); Magnus–Karrass–Solitar §5.7. Corpus: `gaussTriple`
(`BraidLengthFiltrationComponentsAndBrunnianBirth`), `trace_h4_law_of_generators` (#17466),
`ThreeStrandPureBraidMilnor` (`mag2`, Magnus degree-two coefficient).

## Addendum 2026-12-31 (bean `qou-fst8`), committed before the run

| # | Statement | Expected | Refuted by |
|---|---|---|---|
| D5 | For **every** word (pure or not) of length ≤ 6, with `π` its arrangement, the coefficient of `F₂(w)` at `x·π` (for each of the six `x`) is a polynomial of degree ≤ 2, depending only on `π` and `x`, in the three signed crossing counts `c_P`, the six oriented (over→under) signed counts and the Gauss count `m` | holds; this is the invariant the all-length induction needs | no such polynomial: then a further degree-2 counter is needed |
| D6 | The four counters defined by the letter recursion of the Lean module `HeckeSecondOrderThreeStrands` (mirrored in Python) equal, on every word of length ≤ 6, the oriented counts `o₀₁, o₀₂, o₁₂` and the Gauss count `m` used in D5; on pure words `a, b, c` are the linking numbers | holds | any word where they differ: then the Lean theorem is about different counters than the audit says |
