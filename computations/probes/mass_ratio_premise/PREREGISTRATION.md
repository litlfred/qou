# Preregistration: provenance of m_N/m_pi in the bond hbar omega (bean qou-mbfv, follow-up 3)
Committed before code. Scope (a). Nothing wired.
## Literature (text only)
CODATA 2022 m_p/m_e = 1836.15267; PDG m_pi+- = 139.570 MeV: comparison values. Absolute mass was excised from the corpus (owner 2026-08-11); only ratios are claimed.
## Question
Is m_N/m_pi = (m_p/m_e)/(m_pi/m_e) a derived corpus quantity? Corpus facts: m_pi/m_e is the CAL-3 proxy (input). m_p/m_e at the proton pin is a round trip: the pin solves q0 from m_p = 2(m_mu F_Bor - 6 m_e) whose integer 12 is SELECTED against m_p (owner ruling 2026-11-18, canonical_mass.py), so m_p/m_e is an input too.
## Predictions
- M1: m_N/m_pi has no derived corpus value; both factors are calibration inputs or fitted. (Structural, from canonical_mass.py docstring.)
- M2: bond hbar omega scales as (m_N/m_pi)^(-1/2) and the zero-point spread sigma0 as (m_N/m_pi)^(-1/4)... hence a 10 % change in m_N/m_pi changes hbar omega by 4.7 % only; the mass premise is the least sensitive of the three premises.
- M3: using the corpus's own round-trip m_p (938.27 MeV) vs the nucleon average (938.92) changes hbar omega by under 0.1 %.
## Disposition
No derivation; the mass premise enters weakly, and removing it requires deriving m_p/m_e, which the corpus has excised as a prediction.
