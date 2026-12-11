# Pre-registration: the Dirac (balanced q-number) chart for the muon relation (2026-12-07)

Owner card 19:17Z, "All three, in that order" (third item). Nothing is wired; no measured value
enters a proof. No number for this candidate has been computed before this file; the
predictions use only closed forms.

## Literature

Dąbrowski–Sitarz 2003 (arXiv math/0209048; cited in the corpus at
`QCltQBesselAndLittleQJacobiBridge.lean`): the Dirac operator on the standard Podleś sphere has
balanced q-number eigenvalues ±[l + ½]_q. The reading tested here is that the muon relation's
q-numbers and its ħ should both be balanced, as the Dirac spectrum is. A reading, not a
derivation.

## Candidate (fixed now)

s = q^{1/2}, [n]_s = (sⁿ − s⁻ⁿ)/(s − s⁻¹), ħ_D = s − s⁻¹ = q^{1/2} − q^{−1/2}.
Q_D(q) = 2·Σ_{n≥1} sin(nπ/3)/(n·[n]_s), so Q_D/ħ_D = −2·Im Σ_{k≥0} log(1 − ζ₆·s^{−(2k+1)})
exactly (one balanced quantum dilogarithm per tetrahedron). Relation: m_μ/m_e = Q_D(q)/ħ_D².
Evaluated at the production q₀ (muon-only) and with the same carrier in the proton pin (two-pin).

## Predictions (closed forms)

- **D1.** With q = eᵗ, Q_D = Vol + (t²/12)(Cl₂(π/3) − √3/2) + O(t⁴) ≈ Vol + 0.012410·t².
- **D2.** The chart dominates: (ħ_q/ħ_D)² at q₀ is about 0.9009, so m_μ moves by about −9.9 %
  (muon-only) and about 0.128 × that ≈ −1.3 % (two-pin).

## Bar

- **B1:** (Q_D − Vol)/t² → 0.012410 at q = 1 + 10⁻ᵏ, k = 2, 3.
- **B2:** |m_μ relative residual| ≤ 2.112 × 10⁻⁷. Predicted: fails by about 10⁵ (muon-only)
  and 6 × 10⁴ (two-pin).
