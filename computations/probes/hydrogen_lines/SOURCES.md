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
- data/nist_asd_v5.12/NIST_ASD_C_I_lines.txt: text extracted from the file uploaded as "C,0" (9 MB PDF kept in the project files). Despite the name it holds C I only (neutral carbon, 1009 lines, Z = 6, 90-1000 nm); the query field read "C , 0" with a zero, so no oxygen and no C or O ions are in it. Neutral carbon is a six-electron system outside the hydrogenic model, so no test was run on it. A C VI / O VIII test needs a new query for those ions (see PR 13795 thread).

## C VI (hydrogen-like carbon), retrieved 2026-12-12
`data/nist_asd_v5.12/NIST_ASD_C_VI_lines.pdf`: NIST ASD v5.12, C VI, 44 lines, 90-1000 nm (Kramida, Ralchenko, Reader, NIST ASD Team 2024, doi:10.18434/T4W30F). Only n=4-5 (112.41-112.53 nm vac) and n=5-6 (206.88-207.09 nm air) lines. The values are Ritz wavelengths from THEORETICAL levels (Yerokhin and Shabaev 2015, Erickson 1977), not measurements. A comparison with them tests the model against QED theory, not experiment. No 2s-2p line (about 20 um) is in range, so no Lamb test.

## C VI and C V, 2-20000 nm, retrieved 2026-12-12
`NIST_ASD_C_VI_lines_2-20000nm.pdf` (C VI, 137 lines, includes 1s-2p at 3.37 nm) and `NIST_ASD_C_V_lines_2-20000nm.pdf` (C V, He-like, 148 lines; two-electron, outside the hydrogenic model, kept as data only). Same citation (doi:10.18434/T4W30F). C VI levels are THEORY (Yerokhin and Shabaev 2015), so the comparison is model vs QED theory.

## Oxygen (file uploaded as "Ca", header says "O (all spectra)"), retrieved 2026-12-12
`NIST_ASD_O_lines_2-20000nm.txt`: text extract of NIST ASD v5.12, O all spectra, 5870 lines, 2-20000 nm (Kramida, Ralchenko, Reader, NIST ASD Team 2024, doi:10.18434/T4W30F). It is oxygen, not calcium. The 41 MB PDF stays in project files. O VIII (hydrogen-like) is present but only lines from 6.4 nm; Lyman-alpha (about 1.9 nm) is below the 2 nm range limit. Calcium is not in the file.

## Carbon, all spectra, 0-20000 nm, retrieved 2026-12-12
`NIST_ASD_C_all_spectra_0-20000nm.txt`: NIST ASD v5.12, C I-C VI, 5109 lines (Kramida, Ralchenko, Reader, NIST ASD Team 2024, doi:10.18434/T4W30F). Includes the full C VI Lyman series (1s-np, n=2-6, 2.60-3.37 nm). Levels are theory (Yerokhin and Shabaev 2015).

## Oxygen, all spectra, 0-20000 nm, retrieved 2026-12-12
`NIST_ASD_O_all_spectra_0-20000nm.txt`: text extract of NIST ASD v5.12, O all spectra, 5884 lines (Kramida, Ralchenko, Reader, NIST ASD Team 2024, doi:10.18434/T4W30F). Includes the O VIII Lyman series 1s-np (n=2-6, 1.46-1.90 nm). 35 MB PDF stays in project files. Levels are theory. Supersedes the 2-20000 nm oxygen extract for O VIII use (that file lacks the Lyman lines).

## Attribution of the Dirac residuals (from the Lamb shift thread, PR 13809)
The C VI Dirac residual (196 cm^-1, constant in n) and the H 1S-2S residual (7.1e9 Hz) are reproduced by the Bethe leading-order alpha(Z alpha)^4 ln-term to 0.935 and 0.998 (probe `computations/probes/lamb_shift/`, PR 13809). They are the standard 1s radiative (Lamb) shift, not a QOU discrepancy. The Lamb term is outside the QOU model and is not derived here.
