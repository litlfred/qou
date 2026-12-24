# NIST Atomic Spectra Database extracts (2026-12)

Source: NIST Atomic Spectra Database (ver. 5.12), Kramida, Ralchenko, Reader and
NIST ASD Team, DOI [10.18434/T4W30F](https://doi.org/10.18434/T4W30F). A U.S.
government work; see `../licence.json`.

- `levels/`: energy-level tables (CSV, cm^-1) for Li I, Be II, B III, C IV, N V,
  O VI, F VII, Ne VIII, Na I, K I and Ca II, and the sodium sequence Mg II, Al III,
  Si IV, P V, S VI, Cl VII, Ar VIII, K IX and Ca X, all fetched 2026-12-19. URLs and SHA-256
  in `source.json`; parsed copy in `../values.json`.
- `lines/`: text extracts of the line lists the owner exported on 2026-12-12.
  The printed PDFs truncate the upper-level configuration, term and J columns.
  Three file names do not match their contents: the "Ca" file holds oxygen, the
  "CO" file holds cobalt, and the "N2" file holds N III. The extracts are named
  by what they contain; `source.json` maps each back to the owner's file.

Comparison data only: no value here enters a derivation or a proof.
