# Preregistration: volume-order part of the strong deficit (ACCURACY.md §5.1 row 1)

Written and committed BEFORE the probe runs. Scope (a). Nothing wired. Zero fit used in any prediction below.

## Literature (held, no new retrieval)
`2026-12-04-extensive-term-per-contact-shape.md` (deficit is per-contact; Goldstone 1957, Coester et al. 1970, Hafstad-Teller 1938),
`2026-12-05-octahedral-cavities-strong-deficit.md`, `2026-12-07-octahedral-cells-extensive-term.md` (octahedral cell terms negative on production base),
beta threads PR 13738 (bond-class split) and PR 13739 (isospin share): they test the Z-step (isospin) part and A-independent daughter shortfall.
NOT tested there: the absolute volume-order deficit and its A-dependence.

## Data
`computations/probes/binding_error_budget/rows_cache.json` (2542 AME2020 rows; Cc = corpus Coulomb column, shell, edge_unc, face, tet, hinge, Bwit production binding, Bame AME).
Strong deficit per row: delta = Bame - Bwit (the Coulomb column cancels, it is common to both). Strong ratio R = (Bame+Cc)/(Bwit+Cc).
Rows with A >= 16 only (shell and cell terms defined there). Bands: A 16-40, 41-90, 91-150, 151-250.

## Questions and predictions (stated before running)
Q1 Order class. Is delta/A (per nucleon) A-independent across bands (volume order), or does delta scale as A^(2/3) (surface order)?
  P1: spread (max/min of band-median delta/A) < 1.5 for A >= 41, i.e. volume order. Alternative: delta/A^(2/3) flatter than delta/A.
Q2 Multiplicative vs additive. Is R flat across bands (per-contact multiplicative, as row 1 text says, ~1.29) or is delta/A flat (additive per nucleon)?
  P2: R spread (max/min of band medians) < 1.10 over A >= 41 beats the delta/A spread.
Q3 Asymmetry separation. At fixed A band, regress delta/A on I^2 with I=(N-Z)/A (descriptive OLS slope, not used to predict). Beta threads say the Z-step shortfall is A-independent.
  P3: slope of delta/A on I^2 has the same sign in every band, and the part of the band-median deficit surviving after removing the I^2 term (intercept) keeps spread < 1.5.
Q4 What a single multiplicative factor would do. Apply factor f=median(R, A>=41) (diagnostic, not a model) and report mean |error|% and its band spread vs production.
  P4: mean error drops from 6.1 to below 4 %.

## Decision rule
Positive for a per-contact multiplicative (volume-order) deficit if P1, P2 and P3 hold; then the deficit is one scalar and the open object is its derivation (not its A-law).
Negative/mixed otherwise: report which order class wins. Any factor is a size, never wired, never a fit result for the model.
Honest limit: the Coulomb column enters R but not delta; both reported.
