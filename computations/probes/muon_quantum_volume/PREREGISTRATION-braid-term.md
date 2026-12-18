# Pre-registration: a missing braid term in the proton pin (2026-12-07)

Owner card 21:10Z, verbatim option *"A missing braid term in F_Bor"*. Nothing is wired; no
measured value enters a proof.

## Target, in additive form

Write the pin as 2·(Vol/ħ_q²)·F_Bor − 12 + w = m_p/m_e. At the muon root q_μ the muon relation
holds exactly when w = m_p/m_e + 12 − 2·(m_μ/m_e)·F_Bor(q_μ) = **+4.4776 × 10⁻⁴** (in m_e).
As a relative change of F_Bor this is 2.42 × 10⁻⁷ (≈ 0.066·h⁸), but as an additive term it is of
order (q² − 1)⁴ ≈ 2.9 × 10⁻³: the order of the connected Borromean traces already in the corpus.

## Corpus (read first)

`qou_substrate._constants_mp` and Lean `QOU/BraidsAndKnots/NucleonWeightSpaceQTrace.lean`:
connected Borromean charge traces on V³ = (σ₁σ₂⁻¹)³ with the pivotal weight K^{⊗3}/[2]_q³,

- t_p = −2(q² − 1)⁴(q⁴ + q² + 1)/(9q²(q² + 1)³) (adjacent insertion Q₁₂ + Q₂₃ on W_p),
- t_n = +(q² − 1)⁴(2q⁴ − q² + 2)/(9q⁴(q² + 1)³),
- Δt = t_n − t_p.

The all-pairs insertion gives 0 on W_p (Q₁₂ + Q₂₃ + Q₁₃ = 0), and the code's default follows
it (owner ruling 2026-11-20 16:44, cited in `q_two_term_borromean_at`); the adjacent insertion
is a comparison only. **Disclosure:** I read these closed forms, and estimated |t_p| ≈ 1.8 × 10⁻⁴
by hand at q₀, before writing this file.

## Candidates (fixed now)

w ∈ { |t_p|, t_n, Δt, |t_p| + t_n } at q_μ, each with its sign as written (added on the model
side). No other candidates and no rescaling.

## Predictions

- **W1.** None of the four is within 1 % of +4.4776 × 10⁻⁴. The closest is Δt or |t_p| + t_n,
  about 2.5 × 10⁻⁴, roughly half the target.
- **W2.** All four are positive (the right sign), unlike every quantum-volume candidate.

## Bar

A hit is |w − 4.4776 × 10⁻⁴| ≤ 4.5 × 10⁻⁶. Even a hit uses the adjacent insertion, which the
code's default (all-pairs) excludes, so it would go to the owner, not into the pin.
