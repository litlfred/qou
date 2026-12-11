# Preregistration 2: commutator search for a Hecke-kernel braid in B₅

Committed before `commutator_search.py` exists or runs. Follows RESULTS.md of the first probe
(owner card 2026-12-07 01:29Z: "Do all of these").

## Question

β₅ (Bigelow 1999) is trivial on every hook of H₅(q) and non-trivial on (3,2) and (2,2,1).
For any γ ∈ B₅ the commutator [γ, β₅] is again in ker Burau, hence trivial on all hooks.
It is trivial in all of H₅(q) iff ρ_λ(γ) commutes with ρ_λ(β₅) for λ = (3,2) and (2,2,1).
This is the n = 5 analogue of Bigelow's B₄ device [(σ₁σ₂)³, β] (arXiv:math/0012086 §3).
A γ with this property that does not commute with β₅ in B₅ would give a non-trivial element of
ker(B₅ → H₅(q)), i.e. refute faithfulness at n = 5.

## Search (bounded, exact)

- Family F1: every freely reduced word γ in σ₁^{±1}, …, σ₄^{±1} of length 1 … 6
  (8·7^{k−1} words of length k; 137,256 in all).
- Family F2: γ = g⁻¹β₅g for every freely reduced g of length 0 … 4 (other Burau-kernel elements).

## Arithmetic and certificate rules

- Screen: seminormal matrices of (3,2) and (2,2,1) specialised at q = 2 in 𝔽_p,
  p = 268435399 (prime); integer arithmetic only. q = 2 keeps every seminormal denominator
  2^d − 1 (|d| ≤ 4) non-zero mod p.
- A non-commuting pair mod p certifies non-commutation over ℚ(q) (a specialisation of an
  identity is an identity). So every screened-out γ is excluded rigorously.
- A screen hit is re-tested at q = 3 mod a second prime, then over ℚ(q) exactly with the
  code of the first probe. Only a ℚ(q)-exact hit counts.
- A ℚ(q)-exact hit is a refutation candidate only if γβ₅ ≠ β₅γ in B₅; that is to be
  checked separately (for example in the faithful Lawrence–Krammer representation) before any claim.

## Prediction and decision rule (fixed before running)

- Expected: no hits beyond γ that commute with β₅ already in B₅ (none expected at these
  lengths). That is a bounded negative result: it says nothing about longer γ.
- Any exact hit with γβ₅ ≠ β₅γ in B₅ is reported to the owner before any content change.
