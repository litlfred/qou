# Preregistration — word-length histogram of the quotient atom, Z = 1..6

Date 2027-01-01, written before the first run. Bean `qou-cjl3`.

## Question

`conj:palindromicity-orbital-type` says the word-length histogram of the
quotient-atom normal form is a palindrome exactly for Z ≤ 4. The shells session
(branch `claude/conj-shells-words-2027-01-01`, audit
`docs/audits/2027-01-01-shells-normal-forms-braid-words-conjectures.md`)
reports the histogram 1, 3, 5, 6, 5, 3, 1 at Z = 5, a palindrome. This probe
re-computes it independently. I have seen their reported histogram and their
term counts 2, 2, 6, 6, 24, 24; I have not seen or run their code.

## Object (fixed before the run)

Hecke algebra on strands 0..Z over ℤ[q, q⁻¹], generators σ₀..σ_{Z−1},
σ² = hσ + 1 with h = q − q⁻¹, so σ⁻¹ = σ − h. Standard basis T_w, w in the
symmetric group on Z + 1 points, with length ℓ(w).

P_Z = ∏_{k=1}^{Z} ( N · σ₁σ₂⋯σ_{k−1} ), N = (σ₀⁻¹)^Z, factors multiplied left
to right in increasing k. This is the definition in the header of the shells
session's `QuotientAtomTermCount.lean`, which says it is the order of the
block's own helium computation.

Histogram: for each length ℓ, the number of w with ℓ(w) = ℓ whose coefficient
in P_Z is a nonzero Laurent polynomial. Palindrome: the list from the least to
the greatest length with a nonzero count reads the same reversed.

## Arithmetic

Exact: integer-coefficient Laurent polynomials, no floating point.

## What decides what

- If the Z = 5 histogram is a palindrome, the conjecture's "only if" fails at
  Z = 5 for this model and order: a counterexample.
- If it is not, the shells session's report is not reproduced, and the
  difference is reported.
- Also recorded, no decision attached: the histograms for Z = 1..6 against
  the page's table (Z = 1: 1,1; Z = 2: 1,1; Z = 3: 1,2,2,1; Z = 4: 1,2,2,1;
  Z = 5: 1,3,5,…; Z = 6: 1,3,5,…) and the term counts.

## Limits stated in advance

The page gives no definition of the order of the factors beyond its helium
case, so a result here is about the order above. One order is run; no search
over orders.
