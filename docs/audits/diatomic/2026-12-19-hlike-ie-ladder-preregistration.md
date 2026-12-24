# zf2a preregistration: hydrogen-like ionization energies, Z = 1..20

Preregistered 2026-12-19 before any H-like row of the NIST table is read in this probe.
Scope (a): a comparison of closed formulas with measurement. Nothing is wired; nothing is Derived.

## Predictions (no fitted input)

For the one-electron ion of nuclear charge Z and mass number A:

- NR: IE = (Z^2/2) (mu/m_e) E_h, with mu/m_e = 1/(1 + m_e/M), M = A u minus nothing else (A taken as the integer mass number times u; the recoil factor is below 5e-4 and enters only at the 1e-4 level).
- Dirac: IE = (1/alpha^2)(1 - sqrt(1 - (Z alpha)^2)) (mu/m_e) E_h.
- Constants from the corpus CODATA 2022 table: alpha^-1 = 137.035999177, E_h = 27.211386245981 eV, m_e/u = 5.485799090441e-4.
- Mass numbers Z = 1..20: 1,4,7,9,11,12,14,16,19,20,23,24,27,28,31,32,35,40,39,40.

## Criteria (fixed now)

- P1: the Dirac formula with reduced mass agrees with NIST IE for the H-like ion of every Z = 1..20 within 0.05 %.
- P2: the NR error exceeds 0.1 % for every Z >= 10, and the ratio of NR errors at Z = 20 and Z = 10 lies in [3.6, 4.4] (error scales as Z^2).

## Declared limits

Mass numbers are integers, so the reduced-mass factor carries a mass-defect error of order 1e-3 of the recoil term, below 1e-6 overall. Lamb shift is not modelled and is expected to appear as a residual growing with Z.
If P1 fails I record the residual pattern and do not retune.
