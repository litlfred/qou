# Sources (light ingest, no full text)
- NIST Atomic Spectra Database v5.12, H I lines, 90-1000 nm. Kramida, A., Ralchenko, Yu., Reader, J. and NIST ASD Team (2024). https://physics.nist.gov/asd, doi:10.18434/T4W30F. Output PDF retrieved 2026-12-12 by the project owner; the PDF stays in the project files, not in this repository. Only the numbers quoted in hydrogen_lines_v3.py (five unresolved level centres, seven Ritz uncertainties) are used. Terms: NIST asks that results be cited as above; the ASD page states no further restriction.
- Wavelength convention in that output: vacuum below 200 nm, air between 200 and 2000 nm, vacuum above 2000 nm. Balmer comparisons here use the vacuum wavelength 1e7/(E_upper - E_lower) from the level centres.
- CODATA 2022 (Mohr et al., Rev. Mod. Phys. 97, 025002), input-data table: 1S-2S = 2 466 061 413 187.035(10) kHz.
- NIST Chemistry WebBook H2 page (uploaded 2026-12-12) is molecular, not used here; it belongs to the diatomic-constants work.
