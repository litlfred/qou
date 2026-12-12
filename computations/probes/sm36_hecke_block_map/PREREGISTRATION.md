# Preregistration: Hecke-block maps for the colour part of the SM d<=6 operators (T1 of SM-36 completeness)

Committed before the probe exists. Scope (a). Conditional only, nothing wired, no measured value is an input.
Context: `docs/audits/2026-12-12-sm36-completeness-argument.md` section 10 (PR 13829) found no corpus map from an operator to a Hecke block.

## Corpus facts the map is built from (no free choice in these)
- F1. Colour module (C^3)^{(x)n}: commutant of H_n(q) is U_q(gl_3) (Jimbo; corpus `QuantumGLCommutant.range_jimbo_eq_commutant`). U_q(sl_3) singlets in n = 3A strands = Specht block (A,A,A) (`qcd_colour_full_tower/RESULT.md`, T1/T4).
- F2. Convention D weight is zero on every shape with >= 3 rows (`ocneanuWeight_conventionD_eq_zero_of_three_rows`).
- F3. Weak doublet singlets: two-row blocks only (Schur-Weyl for SU(2)); T1 is vacuous there (section 10).

## The two maps (fixed now; the only free datum is how the colour antifundamental is written)
- M1 "strands": colour 3-bar is Lambda^2 W, i.e. two strands. An operator with n3 colour triplets and n3b antitriplets has n = n3 + 2*n3b strands and, if colour-neutral, sits in block (n/3)^3.
- M2 "dual line": 3-bar is the dual line of W (cup/cap). Only triplets count as strands; a contraction needs the three-row block iff it needs the epsilon tensor, i.e. iff |n3 - n3b| = 3.
Inference rule under test (T1): an operator is "excluded" if every colour singlet it carries lies in a block of D-weight zero. NB the corpus asserts F2 about Markov trace weights, not that a zero-weight block removes an operator; this inference is the test's own premise and is labelled so.

## Predictions fixed before the run
- P1. Under M1 every operator with at least one coloured field is excluded, including the quark Yukawa terms at 2d=8, which are rows of the catalogue's own d<=4 slice. So M1 contradicts the catalogue it is meant to select (a consistency failure, not a score).
- P2. Under M2 the excluded set is exactly the baryon-violating operators (3B != 0), 8 at d=6, reproducing T2: 76 of 84 remain.
- P3. Neither map selects the catalogue (one d=6 class). No tuning; no third map is added after seeing results.
Method: adapt `sm36_completeness/molien_nod.py` with extra gradings n3+n3b and n3-n3b; exact integer counts.
Pass criterion: P1, P2 hold exactly. Report negatives.

## Result (appended after the run; predictions above unedited)
Output `hecke_block_map.out.txt`. P1 holds: M1 excludes 4 of the 7 no-derivative d<=4 terms, the four quark Yukawa terms, which are rows of the catalogue's own flat slice. P2 holds: M2 excludes 8 of the 45 d=6 no-derivative operators, exactly the baryon-violating (3,0) and (0,3) ones, so 76 of 84 remain with the derivative classes. M1 excludes 39 of 45 at 2d=12 (every operator with a coloured field), leaving H^6 (1), lepton psi^2H^3 (2) and lepton psi^4 (3). P3 holds: neither map selects the catalogue's single d=6 class.
