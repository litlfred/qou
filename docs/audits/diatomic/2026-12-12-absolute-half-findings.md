# Absolute half of the R-C split: findings (2026-12-12, issue 13844)

Scored after the preregistration commit. **Corrected 2026-12-12:** T2 and T3 were first scored with the Compton length (4.208 fm), which is wrong by α⁻²; the unit is the Hartree length U = |Q|·ƛ_C/α² = 79,020 fm. Rescored table below; P1 is unaffected (T1 already used α correctly) and P2, P3 still hold. Scope (a), in-sample, Conditional.

| test | result |
|---|---|
| T1 α input | derived α differs from CODATA by 4.7e-7; profile C scores 13/13 under both. Absolute r_e rows are insensitive to which α is used. |
| T2 cross-sector | U = |Q|·ħc/E_h = 79,020 fm. R/U = 2.1e-5 (⁴He), 3.1e-5 (¹²C), 3.4e-5 (¹⁶O), 4.4e-5 (⁴⁰Ca), 7.0e-5 (²⁰⁸Pb); every radius is four to five orders below U. No radius is within 15% of U·C(p) for p = 1..8. |
| T3 unit link | U/λ̄_π = |Q|·m_π/(m_e α²) = 55,891 = q^104.76; 2.4% from the nearest integer power. No link. |

Reading. R-C fixes the molecular length unit (the Hartree length) and nothing else here: the unit is a0/α = λ̄_e/α², an atomic-unit identity in α, so R-C does not derive α, and the nuclear sector keeps its own length (λ̄_π, c = q², CAL-3). No cross-sector prediction of R-C survives or fails beyond this: it makes none. The unit-step reading remains one open choice (`QFrameComptonReading`).

Probe: `computations/probes/diatomic_absolute_half_probe.py`; output JSON beside this file.
