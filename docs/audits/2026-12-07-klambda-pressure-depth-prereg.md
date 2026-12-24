# Preregistration: the pressure-derived cut depth `k⋆ = q/(q − 1)` (qou-9f4h)

Frozen 2026-12-07, before any tower is computed. Owner tap 2026-12-07T02:58Z on the card
"Preregister and test a pressure-derived cut depth k = q/(q−1)?" → "Yes, preregister and test it".

## Where the rule comes from (no data)

`MTower/PressureDepth.lean`: with the quantum pressure `P = (q − 1)²/q`, the renewal weights
`q⁻ʲ` have depth mass `Σ j q⁻ʲ = 1/P` and weight mass `Σ_{j≥1} q⁻ʲ = 1/(q − 1)`, so the mean
renewal depth is `k⋆ = q/(q − 1)`. It is fixed by `q` alone, the same for every atom and block.

`MTower/TruncationRenewal.lean` (`phiTrunc_eq_div`): an integer cut is `Φ(μ)/Φ(q⁻ᵏμ)`. That
quotient is defined for real `k`, so the cut at `k⋆` needs no rounding.

## Rules, all frozen now

- **P1 (primary).** `Φ^{[≤k⋆]}(μ) := Φ(μ)/Φ(q^{−k⋆}μ)`, `Φ` the untruncated product.
- **P2.** Integer cut at `⌊k⋆⌋`.  **P3.** Integer cut at `⌈k⋆⌉`.
- **Reference rows, not rules:** `k = 1` and `k = ∞`.

## Object and setup

The May operator-valued tower (`probe_phiq_operator_valued.py`, `981b0218^`):
`tower(k) = Σ_{λ ⊢ 3A} y_λ(q) · Σ_a Φ^{[≤k]}(μ_a^{(λ)})`, `μ_a^{(λ)}` the eigenvalues of
`ρ_λ(β_atom)` (Hoefsmit seminormal), for D, T, ³He. Current production word
`atom_braid_word_3A` defaults (borromean, colour-weighted), `y_lambda_at` defaults, proton pin
`Q0_PROTON`, mpmath at 60 dps. No AME value enters the rule or its derivation.

## What is reported, and the predicted outcome

Reported: the signed complex tower for each rule and atom, and `k⋆` at the pin.
Diagnostic only, never a selection criterion: whether `|tower|` is O(1) (the May criterion
`|tower| < 2`), and the conjecture's own AME comparison is **not** scored here because the
dimensionless → MeV map is unspecified (`qou-f1wk`).

**Predicted: fails.** `k⋆ ≈ 10` at the pin, inside the 2–22 range where every q-only rule gave
towers of 1e2–1e9 (bean Finding 1). A failure is scope (a), for this rule only.
