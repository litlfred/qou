# Pre-registration: braided all-pairs charge insertion (2026-12-08)

Owner, 2026-12-08 00:04Z, verbatim: *"Address gaps"*; coordinator: resume the muon hunt with the
most structural candidate left. Nothing is wired; no measured value enters a proof. No number
for this candidate has been computed before this file.

## Why this candidate

The additive target is w = +4.4776 × 10⁻⁴ m_e (`two_pin_offset_target`), the order (q² − 1)⁴ of
the connected Borromean charge traces. The adjacent insertion Q₁₂ + Q₂₃ gives 0.39 of it; the
production all-pairs insertion gives 0, because the **static** Q₁₃ = (3Q) ⊗ 1 ⊗ (3Q) makes
Q₁₂ + Q₂₃ + Q₁₃ = 0 on W_p. But in a braided tensor category a non-adjacent pair operator is not
static: it is transported next to its partner by a crossing. So Q₁₃ has braided forms

- Q₁₃^{1±} = σ₁^{±1}·Q₂₃·σ₁^{∓1} (strand 1 carried across strand 2),
- Q₁₃^{2±} = σ₂^{∓1}·Q₁₂·σ₂^{±1} (strand 3 carried across strand 2),

all equal to the static Q₁₃ at q = 1. This is the noncommutative evaluation the owner asked
for (every vertex operator evaluated noncommutatively), applied to the charge insertion, and it
is not a weight chosen to fit.

## Candidates (fixed now)

t_br = q·tr((Q₁₂ + Q₂₃ + Q₁₃^{br})·V³)/(9·[2]_q³) on W_p, same normalisation as the corpus t_p,
for each of the four forms, and for the bar-symmetric average of the four (primary candidate).
w = |t_br| added on the model side, evaluated at q_μ.

## Predictions

- **B1 (structure).** Each t_br vanishes at q = 1 and is O((q − 1)^k) with k ≥ 2.
- **B2 (null).** The primary candidate is not within 1 % of 4.4776 × 10⁻⁴.

## Bar

Hit: |w − 4.4776 × 10⁻⁴| ≤ 4.5 × 10⁻⁶. A hit by one of the four non-averaged forms counts only
as a lead (four tries), not a hit.
