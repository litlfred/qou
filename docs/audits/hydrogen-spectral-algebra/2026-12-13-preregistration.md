# Preregistration: exact algebraic relations seen on the spectral side of hydrogen and its isotopologues

Date 2026-12-13. Written and committed BEFORE the probe runs. Scope (a), comparison only; no empirical value enters any Lean statement or content block.

## Question (owner, 2026-12-13)
For hydrogen and its isotopes the algebra before the spectrum is known exactly. Can the same algebra be read exactly off the measured lines, as a relation that cancels (like R + G + B summing to white)?

## Literature and corpus first
- Textbook, not new: Rydberg/Bohr rational line ratios; Ritz combination principle (1908); Born-Oppenheimer isotope scaling of diatomic constants (Dunham 1932; Herzberg, *Spectra of Diatomic Molecules*, ch. III); BO breakdown corrections (Watson 1980, J. Mol. Spectrosc. 80, 411). Cited from memory, not checked against text in `library/`.
- Corpus: `predicted-spectra/rydberg-content-ladder` proves the full twist acts by q^{2c} with 4c - k^2 + 4k + 1 = n^2, an integer square with no q-deformation (Rydberg ladder conditional on the Pauli relation). `rydberg-qdim-ladder-not-rydberg` proves the [n]_q ladder is not Rydberg. `docs/audits/diatomic/2026-12-12-isotope-multimolecule-*` (Test I) checked BO scaling from H2 using atomic masses. No colour/"chromography" result on hydrogen isotopes was found (grep `chromat|chromo|RGB` over docs, folio, computations); the RGB audit `2026-12-06-rgb-colour-sector-twelve` is about the 12 in m_p, not spectra.
- Data: NIST ASD H I lines (`qou-private` PR 13, `uploads/nist-asd-lines-926e86d5.pdf`, Kramida 2010); NIST WebBook X-state constants for H2, HD, D2 (`computations/data/nist-webbook-*`). No D I or T I atomic line list and no T2/HT/DT data are held, so atomic isotope ratios and the six-isotopologue system are NOT tested here.

## Relation A (atomic, the integer square)
Pre-spectral algebra: level label n with integer n^2 (full-twist content). Spectral prediction with NO fitted constant: for every Lyman upper level, E(n)/E(2) = (1 - 1/n^2)/(3/4), a rational number. Reference E(2) := the 2p_{1/2} level as listed. Every listed level with Ei = 0 is used; n is the nearest integer label.
- A1: every level satisfies |dev| <= 2e-5 (relative), where dev = measured ratio / rational - 1.
- A2: the relation is NOT exact: max |dev| > 1e-7 (fine structure and Lamb shift, which the corpus does not derive).
- A3 (contrast, from the corpus's own negative): replacing n by [n]_q at the proton q0 misses by more than 1 percent at n = 3.

## Relation B (molecular, an additive "charge" that cancels)
Pre-spectral algebra: in the BO frame each constant scales as a power of the reduced mass, and 1/mu is additive over atoms: 1/mu_XY = 1/m_X + 1/m_Y. Hence, with NO masses at all,

  Z(H2) + Z(D2) - 2 Z(HD) = 0,   for Z in { B_e, omega_e^2, omega_e x_e, alpha_e^{2/3}, D_e^{1/2} },

a zero-sum over three isotopologues (the analogue of colours cancelling). Report r = (Z(H2)+Z(D2))/(2 Z(HD)) - 1.
- B1: |r| <= 5e-4 for B_e; <= 2e-3 for omega_e^2; <= 3e-2 for omega_e x_e, alpha_e^{2/3}, D_e^{1/2} (higher Dunham terms carry larger BO-breakdown and transcription error).
- B2 (discrimination): the same zero-sum written in the wrong charge fails by > 2 percent: Z = omega_e (charge mu^{-1/2}) and Z = B_e^{-1} (charge mu).
- B3: r is not exactly zero for B_e (|r| > 1e-6): BO breakdown is visible.

## Hit / fail rule
Each item is reported held or failed as written. No tolerance is changed after the run; any erratum is appended below the line, not edited above it.
