# Pre-registration: higher energy readouts against the ħ⁶ target (2026-12-07)

Owner, 20:58Z, verbatim: *"keep pusing. where come from exactly? can we derive?"* Nothing is
wired; no measured value enters a proof. No E_n with n ≥ 2 has been evaluated before this file.

## Where the gap comes from (exact, already computed)

With one carrier in both relations (`two_pin_elimination_div`), the model asserts the
volume-free identity (m_p + 12·m_e)/m_μ = 2·F_Bor(q) at the common q. At the muon root q_μ the
two sides are 8.938279359 (data) and 8.938277194 (model): 2·F_Bor is short by 2.4228 × 10⁻⁷
relative, about 0.066·h⁸ with h = q − q⁻¹. Equivalent targets: offset 11.99955224, or a common
volume V = Vol·(1 − 1.6469 × 10⁻⁶) ≈ Vol·(1 − 1.74·ħ_q⁶).

## Why first-order objects miss

Every quantum correction tested so far starts at ħ or ħ² with coefficients 0.01–0.1, so it
moves V by 10⁻⁴–10⁻³: two to three orders too big, and always upward. A derivation needs a
reason for orders ħ¹…ħ⁵ to cancel.

## The object

E_n[Q] := Π_{k=1}^{n} (1 − ħ∂_ħ/k) Q = ((−1)ⁿ ħ^{n+1}/n!)·∂_ħⁿ(Q/ħ) (Lean target), which removes
the ħ¹…ħⁿ terms of Q exactly; E_1 is the energy readout. **Disclosure:** n = 5 is singled out
because the target is of order ħ⁶, which was known before this file; that choice is post hoc,
so a hit at n = 5 would be a candidate for the owner, not a derivation.

## Predictions

- **H1 (structure).** (E_n[Q_J] − Vol)/ħ_q^{n+1} tends to a finite nonzero limit as q → 1,
  for n = 1, 2, 3 (checked at q = 1.01, 1.001).
- **H2 (null).** At q₀, no n in 1…7 gives E_n[Q_J]/Vol − 1 within 1 % of −1.6469 × 10⁻⁶
  (two-pin target), nor within 1 % of −2.112 × 10⁻⁷ / 1 (muon-only target, relative change
  of V that cancels the muon-only residual).

## Bar

A hit is |E_n/Vol − 1 − target| ≤ 1 % of |target| for some n. Then the n and the mechanism go
to the owner as a candidate, flagged post hoc.
