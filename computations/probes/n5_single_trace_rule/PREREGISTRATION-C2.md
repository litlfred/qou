# Pre-registration — N5 class C2: the logarithm of the parameter-free Markov trace

Bean `qou-mqag`. Owner card tap 2026-12-31 (relayed): "A Land, then test log (Recommended)" — one
pre-registered test of the logarithm of the braid trace, with no free weights; look for an
algebraic obstruction first, a proof beats the evaluation. Committed before any proof attempt or
evaluation is recorded. Companion to `PREREGISTRATION.md` (class C1) in this folder.

## Fixed in advance

- **Trace.** The normalised Markov trace on the two-strand Hecke algebra, tr(1) = 1, at the
  rank-two parameter tr(σ) = z₂ = q²/[2]_q. With σ acting by q and −q⁻¹ this is
  tr(σⁿ) = A·qⁿ + B·(−q⁻¹)ⁿ, A = [3]_q/[2]_q², B = 1/[2]_q² (A + B = 1, A·q − B·q⁻¹ = z₂).
  No weight is free.
- **Rung words.** σ^{2g}, g = 1, 2, 3, the charged-lepton words already in the corpus. No search.
- **Functional.** t_g = tr(σ^{2g}) = ([3]_q·q^{2g} + q^{−2g})/[2]_q², and m_g = λ·ℓ(t_g) for any
  λ > 0 and any ℓ that is monotone on positives with ℓ(a³) = 3ℓ(a): the logarithm to any base. The
  sign is the one for which the three m_g are positive; the Koide relation does not see λ.
- **Comparison.** The Koide relation for an ordered positive triple only (`koideDefect3 = 0` with
  0 < √m₁ < √m₂ < √m₃). The measured masses are not used.
- **Sign and zeros of the trace.** To be settled before anything else: t_g > 0 for the q in scope.
  For q ≥ 1 every term of the numerator is positive, so the trace neither vanishes nor changes sign;
  this is to be part of the formal statement, not an observation at q₀.

## Order of work and what counts as an answer

1. **Proof first.** Target: t₃ ≤ t₂³ for every q ≥ 1, in cleared form
   N₃·D² ≤ N₂³ with N_g = [3]·q^{2g} + q^{−2g}, D = [2]². Then m₃ ≤ 3m₂ for every such ℓ, while an
   ordered positive Koide triple needs m₃ > 13.69·m₂. If this compiles sorry-free, the answer is
   **no for class C2 for every q ≥ 1**, scope (a) for the class, and **no evaluation is run**.
2. **Only if step 1 fails:** one evaluation at the proton-pinned q₀ of the corpus, 85 decimal
   digits, mpmath, reporting m₃/m₂ and the Koide quotient with no selection; it gets its own
   addendum to this file before it runs.

## Guards

- ℓ and the trace are not defined from the Koide relation or from any mass.
- No class, weight or word is added after the fact.
- Disclosure: the inequality t₂ ≥ q² (defect (q⁶ − 1)(q⁴ − 1)/([2]²q⁴)) and t₃ ≤ q⁶ were found by
  hand before this file was written. Nothing was evaluated numerically.
