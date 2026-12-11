# Binding error budget by term, class and fix location (2026-12-05)

Scope (a). A measurement of where the production binding error sits. Nothing is wired and no fix is selected.
Probe: `computations/probes/binding_error_budget/` (`PREREGISTRATION.md`, `binding_error_budget_probe.py` builds the per-nucleus
rows, `budget_analysis.py` builds the tables, witness `binding-error-budget.witness.json`, console `analysis.out.txt`).
Coulomb column used throughout: the corpus `coulomb_energy_mev(Z, A)` (not the lattice `coul_cas`, which is about 10x too weak).
All AME2020 values and every fitted shape are comparison side only. They never enter a derivation. mpmath, 30 digits.

## Literature frame
Liquid-drop basis (Weizsäcker 1935; Bethe–Bacher 1936): volume, surface, Coulomb, asymmetry, pairing; shell as distance to a magic
number. Same frame as `2026-12-05-binding-error-structure.md`. Edge-share and alpha-cluster context: PRs 12136, 12151, 12159, 12185, 12229.

## What was measured
2542 AME2020 nuclides with A >= 2 and a measured binding. The per-nucleus model is re-implemented as
`B = s*E_uncapped + (face + tet + hinge) - E_C(corpus) + shell`, with s = 1/2. It reproduces the committed mass-table witness
`B_pred_MeV` (shell is read back as the difference and is below 5e-7 MeV for A < 16, where no shell term exists) and gives the
documented **mean |error| 6.107 %**. Error = B_pred - B_AME. Overall rms 52.7 MeV, mean signed error -47.9 MeV (under-binding).

**83 % of the total squared error is that mean bias** (47.9^2 / 52.7^2). Heavy nuclei, A >= 60, carry 90.9 % of the squared error
(2122 of 2542 nuclei, rms 55.0 MeV, but only 4.87 % mean |error|). The percent error and the MeV error rank the classes differently:
light nuclei have the worst percent (15.8 %) and almost no squared error (0.24 %).

## Class table (mean |error| %, rms MeV, signed MeV, share of total squared error)

| class | n | mean abs % | rms | signed | SSE share |
|---|---|---|---|---|---|
| all | 2542 | 6.11 | 52.7 | -47.9 | 100 % |
| light A <= 20 | 95 | 15.8 | 13.5 | -5.8 | 0.24 % |
| alpha multiples (N = Z, A = 8..40) | 9 | 12.6 | 23.0 | -21.9 | 0.07 % |
| medium 20 < A < 60 | 325 | 11.4 | 43.8 | -38.2 | 8.8 % |
| heavy A >= 60 | 2122 | 4.87 | 55.0 | -51.3 | 90.9 % |
| near magic (Z or N within 2) | 974 | 7.75 | 51.8 | -46.9 | 36.9 % |
| N = Z | 41 | 11.3 | 40.6 | -35.8 | 0.96 % |
| N > Z | 2391 | 5.53 | 53.1 | -48.5 | 95.4 % |
| even-even | 662 | 6.17 | 53.1 | -48.2 | 26.5 % |
| odd-A | 1273 | 6.13 | 52.8 | -48.0 | 50.1 % |
| odd-odd | 607 | 5.99 | 52.2 | -47.5 | 23.4 % |

Parity classes are indistinguishable (6.0 to 6.2 %), so the error is not a pairing error. Light, medium and alpha classes are all under-bound by 12 to 16 %.

## Term-by-term attribution (one term at a time, all labelled comparison)

**(a) Switch a model term off** (change in total squared error, then in mean |error|):

| term switched off | all | light | medium | heavy | reading |
|---|---|---|---|---|---|
| Coulomb | +4587 % (21.7 %) | -50.6 % (11.6 %) | -85.4 % (3.7 %) | +5053 % (24.9 %) | strong part is far too small at light/medium, so removing Coulomb "helps" there; Coulomb itself is not the cause |
| shell | -6.7 % (5.95 %) | +21.7 % (16.8 %) | -6.4 % (10.9 %) | -6.8 % (4.70 %) | the shell term lowers total error only at A = 16..20; elsewhere it adds under-binding; near magic +1.0 % (no gain) |
| cells (face, tet, hinge) | +2.7e4 % | | | | cells are most of the strong part |
| edges | +2.0e4 % | | | | |

**(b) Edge share s (N44).** Everything else fixed, only the share of the edge energy changed.

| share | all | light | alpha | medium | heavy | near magic |
|---|---|---|---|---|---|---|
| 1/2 (production) | 6.11 % | 15.8 | 12.6 | 11.4 | 4.87 | 7.75 |
| z_D(q0) = 0.6127 | 7.88 % (rms 122) | 13.9 | **4.3** | **4.2** | **8.2** | 7.06 |
| best single global s* = 0.5296 (diagnostic fit) | **3.73 %** (rms 31.9) | 14.7 | 10.2 | 8.9 | 2.44 | 5.13 |

z_D fixes alpha multiples and medium nuclei (12.6 to 4.3 %, 11.4 to 4.2 %) and ruins heavy ones (4.9 to 8.2 %). A 6 % rise in s alone removes
63 % of the squared error. That is the single largest lever in the model, and s* is a fit, so it is a size, not a proposal.
This agrees with N44's own statement that no edge-local rule reproduces both ends.

**(c) Replace a piece by its AME-fitted counterpart** (diagnostic):
- Coulomb replaced by `a_C Z(Z-1)/A^(1/3)` with the best a_C = 0.447 MeV: mean |error| 6.11 to 4.23 %, squared error -55 %. The corpus Coulomb projects to 0.49 MeV and AME to 0.695, so the fitted value is **smaller** than the corpus one: it works by absorbing the under-binding, not by correcting the Coulomb. Not evidence for a Coulomb fix.
- Whole strong part replaced by fitted volume + surface + asymmetry (12.64 A, -8.37 A^(2/3), -16.48 (N-Z)^2/A): mean |error| 1.95 %, rms 9.1 MeV (but worse than production at light and N = Z, 25 % and 16 %). Floor for what a smooth strong part could reach, with the model's Coulomb and shell.

**(d) Regression of the residual (AME - model) on six shapes** (leave-one-in = that shape alone; leave-one-out = unique share).
Shapes are collinear (A, A^(2/3), (N-Z)^2/A and Z^2/A^(1/3) all grow with A), so the unique shares are lower bounds and tier 1 cannot split volume from surface.

Tier 1 (all 2542): one shape alone removes volume 66 %, surface 75 %, Coulomb 55 %, shell distance 54 %, asymmetry 35 %, pairing 0.08 % of squared error.

Tier 2, after the best volume + surface correction (which removes 89.4 % of squared error, rms 52.7 to 17.2 MeV):

| remaining term | alone removes (of tier-2 SSE) | unique share | component rms (MeV) |
|---|---|---|---|
| asymmetry | 5.4 % | 23.2 % | 17.3 (heavy 18.8) |
| Coulomb shape | 0.04 % | 22.8 % | 21.5 (heavy 23.5) but fitted coefficient only 0.027 MeV; collinear with asymmetry, do not read as a measured Coulomb error |
| shell distance | 1.1 % | 3.3 % | 6.8 (heavy 7.3) |
| pairing | 0.06 % | 0.06 % | 0.41 |
| all four | rms 17.2 to 14.3 MeV | | |

Liquid-drop projection of the model and of AME on the A >= 16 nuclides (volume, surface, asymmetry, Coulomb, pairing):
model 13.42, -15.35, -12.06, -0.49, 2.02; AME 15.41, -16.86, -22.50, -0.695, 12.03. Ratios 0.87, 0.91, 0.54, 0.71, 0.17.
The bulk has moved to within 13 % of AME since the 2026-12-05 error-structure audit (volume was 0.63 there), and the asymmetry and pairing gaps are now the visible structure.

Alpha multiples (production): 4He -8.13, 8Be -11.78, 12C -18.78, 16O -9.92, 20Ne -19.09, 24Mg -27.43, 28Si -25.39, 32S -29.58, 36Ar -29.20, 40Ca -26.15 MeV.
The 8Be - 2 4He difference is +4.39 against AME -0.09 (PR 12229), which is an edge-count mismatch between alphas and not a shell effect.

## Pre-registered predictions: results
- P1 dominant term is the strong deficit, not Coulomb: **held** (strong deficit removes 89 % of squared error; Coulomb off helps only where the strong part is too small).
- P2 pairing dominates even-even / odd-odd medium-A error: **failed**. Pairing is 0.06 % of squared error and parity classes have the same mean error. Pairing matters for odd-even staggering (PR 12147: P = 1.2785 MeV gives 42/56/75 % of AME staggering), which this budget does not see because the bias is 100 times larger.
- P3 shell helps only near magic: **failed**. It helps at A = 16..20 only and is neutral (+1.0 %) near magic.
- P4 alpha multiples are dominated by inter-alpha edges: **held**, consistent with s = z_D moving them from 12.6 to 4.3 % (PR 12229).

## Where each error term would be fixed

| term | size (diagnostic) | scope | fix location | owner | next test |
|---|---|---|---|---|---|
| strong deficit: edge share and cell cap | bias 47.9 MeV, 83 % of SSE; s* = 0.5296 alone removes 63 % | all, heavy dominates MeV, light/medium/alpha dominate percent | N44 edge-share rule; N13 supplies z_D; open gap: edge share at few cells vs bulk, inter-quartet saturation | edge-share thread (PRs 12136, 12151, 12159, 12185); "Close nuclear binding accuracy gaps" thread; beans qou-h1e0, qou-brng | one rule s(contact structure) fixed in advance and scored on A < 60 and A >= 60 separately with no refit: z_D passes the first and fails the second, so the test is a rule that interpolates (triangle-count share) |
| asymmetry | 17 MeV rms; model coefficient 0.54 of AME | N > Z, medium and heavy; zero at N = Z | face mixed-triangle rule, asymmetry derivation | "Derive nuclear asymmetry term" thread; `2026-12-05-asymmetry-term-on-the-contact-budget-base.md` | add the derived asymmetry on the contact base and rescore the table above; must not move N = Z |
| Coulomb | corpus column 0.71 of liquid drop; share not separable from asymmetry here | heavy | bond length d (qou-mbfv, PR 12152), site-sum (PR 11819), c(A) | coulomb threads, bean qou-mbfv | replace the corpus column by the FCC site sum in this probe and compare the Coulomb coefficient, scored against the 0.695 liquid-drop value only as a diagnostic |
| shell | 6.8 MeV rms shape; production term net worsens SSE by 6.7 % outside A = 16..20 | heavy, near magic | N43 spin-orbit premise, shell gaps N = 50, 82 (bean qou-jn4w), surface term | shell and spin-orbit thread, PR 12145 | score dB_shell against the AME shell correction on the magic +-2 set only; today +1.0 %, so the sign test is whether any rule beats zero there |
| pairing | 0.41 MeV rms, 0.06 % SSE | even-even, odd-odd | pairing scale (Conditional P in PR 12147) | "Derive nuclear pairing term" thread | add P to the contact base and score staggering, not the 6 % mean, since it cannot move the mean |
| alpha clusters | -8 to -30 MeV; 8Be - 2 4He +4.39 | N = Z, A = 8..40 | inter-alpha edges, N44 | PR 12229, edge-share thread | the s = z_D / inter-alpha result on 12C, 16O, 20Ne, same rule as the heavy test above |

## Summary
The 6.1 % is one structural fact plus small ones. The strong part is about 48 MeV too weak on average, which is 83 % of the squared error,
and it is almost entirely the edge share: s = 1/2 versus a global best of 0.53. The two principled shares disagree in opposite
directions, 1/2 under-binds everything and z_D (N13) over-binds heavy nuclei by a factor 1.7 in mean error while fixing alpha multiples and A < 60. Next come asymmetry
(about half its AME size) and the Coulomb coefficient (0.71), which cannot be separated from each other by an A-smooth regression.
The shell term is net harmful outside A = 16..20, and pairing is real but invisible in this budget.
The honest limits: collinearity of the shapes, the fitted counterparts absorb bias, and the production Coulomb column is a Conditional choice.

Reproduce: `python3 computations/probes/binding_error_budget/binding_error_budget_probe.py` writes `rows_cache.json` (not committed, about 1 MB),
then `python3 computations/probes/binding_error_budget/budget_analysis.py`. Needs mpmath, numpy, scipy, python-flint.

## Addendum: edge-share derivation status (PR 12242, issue 12237)
PR 12238 scored s = z_D^(n_t/n_e) on the full table (6.11 to 3.92 %). PR 12242 (edge-share thread) then tried the Markov step per cell: it reduces the exponent to a cell count but does not derive it, and only triangles, or triangles plus tetrahedra, pass the bulk checks. A word-level check (does a triangle add exactly one Tait crossing, A <= 8) is running in that thread. So in the fix-location table the edge-share row is: size 6.11 to 3.92 % with N3 (uncapped), exponent still underived, owner the edge-share thread.
