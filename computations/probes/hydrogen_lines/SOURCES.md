# Sources (light ingest, no full text)
- NIST Atomic Spectra Database v5.12, H I lines, 90-1000 nm. Kramida, A., Ralchenko, Yu., Reader, J. and NIST ASD Team (2024). https://physics.nist.gov/asd, doi:10.18434/T4W30F. Output PDF retrieved 2026-12-12 by the project owner; the PDF stays in the project files, not in this repository. Only the numbers quoted in hydrogen_lines_v3.py (five unresolved level centres, seven Ritz uncertainties) are used. Terms: NIST asks that results be cited as above; the ASD page states no further restriction.
- Wavelength convention in that output: vacuum below 200 nm, air between 200 and 2000 nm, vacuum above 2000 nm. Balmer comparisons here use the vacuum wavelength 1e7/(E_upper - E_lower) from the level centres.
- CODATA 2022 (Mohr et al., Rev. Mod. Phys. 97, 025002), input-data table: 1S-2S = 2 466 061 413 187.035(10) kHz.
- NIST Chemistry WebBook H2 page (uploaded 2026-12-12) is molecular, not used here; it belongs to the diatomic-constants work.

## NIST ASD data committed to the repository (owner permission 2026-12-12, "can add NIST data to litlfred/qou")
All retrieved 2026-12-12 from NIST ASD v5.12; Kramida, A., Ralchenko, Yu., Reader, J. and NIST ASD Team (2024), https://physics.nist.gov/asd, doi:10.18434/T4W30F. Cite as above when reusing. The retrieved pages state no restriction beyond that citation request (NIST data are U.S. Government work; no licence text was read beyond the page). Wavelength convention in every file: vacuum below 200 nm, air 200 to 2000 nm, vacuum above 2000 nm.
- data/nist_asd_v5.12/NIST_ASD_H_I_lines.pdf: H I, 90-1000 nm, 269 lines (used by v3 and the centre test).
- data/nist_asd_v5.12/NIST_ASD_D_I_lines.pdf: D (all spectra), 90-1000 nm, 186 lines (used by hydrogen_deuterium_shift.py). In this file the unresolved n centres are degeneracy-weighted means; in the H I file they are corona-derived.
- data/nist_asd_v5.12/NIST_ASD_N_lines.txt: "N (all spectra)", atomic nitrogen N I to N VII, 2389 lines. Not molecular.
- data/nist_asd_v5.12/NIST_ASD_N_III_lines.txt: text extracted from the file uploaded as "N2"; it is N III (doubly ionised atomic nitrogen), 890 lines, NOT the N2 molecule. The 10 MB PDF is kept in the project files, only its text is committed.
- data/nist_asd_v5.12/NIST_ASD_H_Cl_lines.pdf: "H (all spectra), Cl (all spectra)", 925 lines: H I (269) and Cl I to Cl XVII. The only hydrogen-like line is Cl XVII 335.2139 nm; upper level is truncated in the PDF text. Not molecular (no HCl).
- Not committed: the file uploaded as "CO" is Co (cobalt, all spectra, 5182 lines, 208 pages, 32 MB; the header reads "Co (all spectra)"), neither carbon monoxide nor C plus O: the query was probably matched as the element Co; it stays in the project files (/mnt/project-files).
