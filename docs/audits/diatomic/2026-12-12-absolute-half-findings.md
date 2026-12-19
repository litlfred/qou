# Absolute half of the R-C split: findings (2026-12-12, issue 13844)

Scored after the preregistration commit. All three predictions held. Scope (a), in-sample, Conditional.

| test | result |
|---|---|
| T1 α input | derived α differs from CODATA by 4.7e-7; profile C scores 13/13 under both. Absolute r_e rows are insensitive to which α is used. |
| T2 cross-sector | U = |Q|·ħ/(m_e c) = 4.208 fm. R/U = 0.40 (⁴He), 0.59 (¹²C), 0.64 (¹⁶O), 0.83 (⁴⁰Ca), 1.31 (²⁰⁸Pb). No radius is within 15% of U·C(p) for p = 1..8. |
| T3 unit link | U/λ̄_π = |Q|·m_π/m_e = 2.976 = q^10.45; 4.8% from the nearest integer power. No link. |

Reading. R-C fixes the molecular length unit and nothing else here: a0 = λ̄_e/α is an identity, so R-C does not derive α, and the nuclear sector keeps its own length (λ̄_π, c = q², CAL-3). No cross-sector prediction of R-C survives or fails beyond this: it makes none. The unit-step reading remains one open choice (`QFrameComptonReading`).

Probe: `computations/probes/diatomic_absolute_half_probe.py`; output JSON beside this file.
