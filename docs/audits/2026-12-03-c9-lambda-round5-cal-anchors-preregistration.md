# C9-Λ round 5: one temperature checked against all three calibration anchors (preregistration)

User, 2026-12-03 22:54Z: *"keep trying to derive and close compute / error gaps"*. The scored
nine-strand row now uses the ruled electron unit (−63.10 %). This round asks whether one KMS
temperature is consistent across the calibration anchors at all. Written and pushed before any
computation. Readings only; nothing is wired.

## 1. Literature first

- One KMS state at inverse temperature β gives every sector the Gibbs weight `p = e^{−βE}`, so
  `E = −β⁻¹ ln p` and energy ratios are log-weight ratios: `E_X/E_Y = ln p_X/ln p_Y`
  (Bratteli–Robinson II §5.3; Haag–Hugenholtz–Winnink). The corpus Lean form is
  `NineStrandC9LambdaAnchor.two_anchors_same_log`: two anchors in one temperature force equal logs
  per unit energy.
- In the corpus the energy is linear in the log of a Markov trace (`cal1_unique`, wired
  2026-11-27 for log-of-trace energies). Convention-D Markov traces of short braids at `q₀` are of
  order 1 (0.6–2), so their logs differ by small factors. The usual answer is that a Gibbs state
  with order-one weights cannot carry a large mass ratio (`m_μ/m_e = 206.77`) without a weight of
  order `τ_e^{206.77}`.

## 2. Candidates (fixed now; words from the owner rulings)

Anchor words: electron `e = σ₁σ₂σ₁` (Hopf closure), muon `μ = σ₁⁴σ₂⁻¹` (T(2,4); least-crossing
ladder, ruling 2026-11-28), tau `τ = σ₁²σ₂⁻¹σ₁σ₂⁻¹` (Whitehead), pion `π = σ₁²` (Hopf meson word,
ruling 2026-12-01).

- **K1** the predicted `m_μ/m_e = ln tr_D(μ)/ln tr_D(e)` against 206.768 (CAL-2 proxy).
- **K2** `Q_β` with Λ anchored on the muon: `Λ = m_μ/(−ln tr_D(μ))` (CAL-2 anchor, uses `m_μ/m_e`).
- **K3** `Q_β` with Λ anchored on the pion: `Λ = m_π/(−ln tr_D(π))` (CAL-3 anchor).
- **K4** the predicted `m_τ/m_e`, for completeness.

## 3. Predictions

K1 misses by orders of magnitude, or the muon weight exceeds 1 and gives a negative energy. K2 and K3
disagree with the electron anchor and with each other. That would exclude one temperature with
linear log-trace energies across the calibration anchors at scope (a). It is a negative about the
anchor principle, not about the 9-strand release.
