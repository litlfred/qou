# F10l pre-registration: a stabilisation-invariant fidelity chart (no numbers)

Owner card "Keep, record defect, fix (Recommended)" on F10k H3.3 (relayed by the lead, 2026-11-30). Epic
`qou-mfx2`. Committed BEFORE any computation. Probe only; no production change; a fix returns as a card.

Defect (F10k H3.3): R̂_k(W) = ω̂_k(W†W)/ω̂_k(W)² with σ† = σ changes under stabilisation. At k = 1,
R̂₁(Wσ^{±1}) = c(±)·R̂₁(W) with c(+) = 3.0051383, c(−) = 5.6202037 on the words tested.

Words tested: the nucleon words p, n (mixed Hecke letters cσ + d), the γγ word G (a genuine braid), ²H's
(p ⊗ n)·R33² word, and two small genuine braids (σ₀σ₁⁻¹σ₀, σ₀²σ₁). The def's per-letter unframing is used
throughout (σ → q⁻²σ, σ⁻¹ → q²σ⁻¹). k = 1 is computed exactly by the TL route, and k = 2, 3 by F7's engine on n ≤ 4.

## Candidates and pre-registered PASS/FAIL tests

- **(a) Writhe-style normalisation,** R̂_k^norm = R̂_k · c_k(+)^{−n₊} c_k(−)^{−n₋}.
  - T-a1: is the stabilisation factor c_k(±) universal at each k (the same for every W tested), for k = 1, 2, 3?
    Prediction: yes (stabilisation is a connected sum with closure(σ^{±1}), and R̂ is multiplicative over pieces).
  - T-a2: is n₊, n₋ a braid-class function? It must change by exactly +1 under the matching stabilisation and be
    conjugation-invariant. For a genuine braid on n strands with writhe w, n₊ = (n + w)/2 and n₋ = (n − w)/2 up to a
    constant do this. **For mixed Hecke letters the writhe is undefined.** Prediction: (a) is well defined on genuine
    braids only; on the nucleon words (Hecke-algebra elements, not braids) it is not.
  - T-a3: conjugation: is R̂_k(yWy⁻¹) = R̂_k(W) for y = σ_i^{±1}? With σ† = σ,
    (yWy⁻¹)†(yWy⁻¹) = y⁻¹†W†y†yWy⁻¹, which is not a conjugate of W†W. Prediction: NOT invariant, so (a) alone cannot
    give a braid-class function, because conjugation is the other Markov move.
  - Lean: the k = 1 factor identity c(±) as an exact closed form in q, if one is found.
- **(b) Unitary dagger, σ† = σ⁻¹.**
  - For genuine braids W†W = 1, so R̂ = 1/ω̂(W)². Tests: stabilisation and conjugation invariance (prediction:
    invariant on genuine braids, because ω̂ is a Markov-normalised state of the unframed braid); Cauchy–Schwarz
    (prediction: FAILS at real q > 1, because the state is not positive for this dagger; check whether 1/R̂ = ω̂(W)² ≤ 1);
    base ring (ω̂ divides by [k+1]ⁿ, and R̂ = ω̂(W)^{−2} keeps [k+1]^{2n} only in the numerator); the def's dagger
    (the def states σ† = σ implicitly via the real-coefficient reversal; changing it is a change to the def).
- **(c) Minimal-strand / reduced presentation.** Canonical in principle. The braid index is not computable in
  general, and it is undefined for Hecke-algebra elements (the nucleon words). Prediction: not usable as a
  definition; reported, not computed.

## Reporting

For each candidate: Markov-invariant (both moves, framed)? keeps Cauchy–Schwarz (1/R̂ ≤ 1)? in the base ring? Then the
²H and ⁴He numbers (ratios first) for any candidate that passes invariance, at K = 1 (whole word, F10j(c) set-up).
Exact arithmetic or mpmath; no float64. Lean for each finite identity used.
