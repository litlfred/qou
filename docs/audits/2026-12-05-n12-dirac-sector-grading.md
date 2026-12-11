# N12: does the equivariant Dirac operator on SU_q(2) separate the carriers k = 2, 3, 4?

Date 2026-12-05. Follow-up to `2026-12-05-states-and-electroweak-attack-N13-N12-N15.md`.

## Literature first

Dąbrowski, Landi, Sitarz, van Suijlekom, Várilly, *The Dirac operator on SU_q(2)*, Commun. Math.
Phys. 259 (2005), [arXiv math/0411609](https://arxiv.org/pdf/math/0411609); see also
[arXiv math/0501019](https://arxiv.org/pdf/math/0501019).
Facts used (read from the paper, section 4 and Lemma 5.1; I read the first 100,000 of 102,988
characters): the spinor space is `H↑ ⊕ H↓`; `W_j↑ ≅ V_{j+1/2} ⊗ V_j` of dimension `(2j+1)(2j+2)`
and `W_j↓ ≅ V_{j-1/2} ⊗ V_j` of dimension `2j(2j+1)`; each is a D-eigenspace; the left Casimir on
`W_j` is `q^{2j+1} + q^{-(2j+1)}`; the admissible spectrum is linear in `j`, with the classical
values `2j + 3/2` on `W_j↑` and `-(2j + 1/2)` on `W_j↓`. The paper defines no grading operator
and its notation does not say which tensor factor is the "left" spin; I took the first index `j`
(the `λ'` spin) as the left spin.

## Assertion tested

The sector grading `A = A_+ ⊕ A_-` of the carriers `T(2,2k)` (carrier `V_{2k-1}`, left spin
`j = k - 1/2`) is given by the Dirac eigenspaces, and it distinguishes `k = 2, 3, 4`.

## Result (negative, scope (a))

| k | link | left spin j | ↑ eigenvalue, multiplicity | ↓ eigenvalue, multiplicity | Casimir `q^{2k}+q^{-2k}` |
|---|---|---|---|---|---|
| 2 | T(2,4) | 3/2 | 9/2, 20 | -7/2, 12 | matches bar-even part of `σ^{4}` |
| 3 | T(2,6) | 5/2 | 13/2, 42 | -11/2, 30 | matches bar-even part of `σ^{6}` |
| 4 | T(2,8) | 7/2 | 17/2, 72 | -15/2, 56 | matches bar-even part of `σ^{8}` |

Every carrier has exactly one ↑ and one ↓ eigenspace with opposite eigenvalue signs, so the
chirality pattern is the same for all three. All k-dependence is linear in k (eigenvalues
`2k + 1/2` and `-(2k - 1/2)`, multiplicity gap `4k`). Ordering the carriers by these numbers
would be ordering by k, i.e. by crossing number, which is the mass ordering the register already
uses; it adds no non-empirical rule. The window `0 < g < 4` is not a feature of the Dirac spectrum.
The Casimir identification is the ribbon-twist identity already known (the bar-even part of
`σ^{2k}` is `cosh(2kλ)`), so it is consistent, not new.

Not established: the ↑/↓ split could still be the A_+/A_- grading of a *single* carrier (it
is available for every k); that question needs a grading operator the paper does not define,
and I did not construct one. Which tensor factor is the fibre spin was read, not derived; the
other reading shifts every row by one in j and does not change the conclusion.

## Classification

N12 stays a Reading. Missing input: a non-empirical rule that selects `k ∈ {2,3,4}` from the
three sectors; neither the spectrum of `σ`, the bar-parity, nor the Dirac spectrum supplies it.
