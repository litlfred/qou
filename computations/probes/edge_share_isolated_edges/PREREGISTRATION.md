# Pre-registration: the edge share s on edges that have no cell (PR 12115 follow-up)

Written and committed before any number here is computed. Source: coordinator note 20:12Z (deuteron/triton thread PR 12122: production ²H is exactly half its unbudgeted value, 1.139 of 2.278 MeV; unbudgeted strong part is +2.4 % over AME for ²H and +7.7 % for ³H).

## Corpus statement of the share rule (read before computing)
`observations/bond-share-is-contact-count.md` and `ContactDependentBudgetConjecture.lean`: every bond carries one share s fixed by the **bulk** port budget (s · z_bulk = budget; 3 per strand-pair reading, 6 under W6), "whatever the degrees of the two nucleons it joins". The corpus says explicitly that **a surface bond keeps the bulk share is not derived**. There is no corpus statement of s = 1/(number of cells sharing the edge). So 1/2 = 6/12 is the bulk value (W6 budget over 12 FCC neighbours), applied to isolated edges as a reading.

## Variants (all Conditional on BondShareIsContactCount or its stated modification; nothing wired)
Same production recipe as PR 12115: B = strong − corpus Coulomb + folded-Yukawa shell, same placement; only the edge share changes. Cells keep the three-strand cap.
- S0: s = 1/2 on every edge (PR 12115).
- S1: s = 1 on an edge that lies in no triangle of the complex, s = 1/2 otherwise.
- S2: s = 1/n on an edge in n ≥ 1 triangles, s = 1 if n = 0 (the coordinator's "1/(number of cells sharing the edge)", with triangle count as the cell count).
- S3: s = 1 on every edge (the unbudgeted reference).

## Questions and predictions fixed now
- Q1: ²H and ³H binding under S0–S3. Prediction: S1 and S2 give ²H = 2.278 MeV (+2.4 %); S1 leaves ³H's three edges (all in the one triangle) at 1/2.
- Q2: how many of the 2542 AME nuclei contain an edge in no triangle. Prediction: only light ones (A ≤ about 6).
- Q3: mean, median and weighted error over the 2542 nuclei under each variant. Prediction: S1 changes the mean by under 0.05 points (it only touches the few light nuclei); S2 changes the bulk share and so the whole table.
- Q4: the mean value of s over the edges of the A = 208 complex under S2. If it is not 1/2, S2 contradicts the bulk budget (z_bulk · s = 6) and is reported as inconsistent with the class.
Outcomes are all reported; no variant is chosen by its error, and nothing is wired (owner ruling pending). Scope (a).

## Amendment (2026-12-05, before the S4 run) — S0–S3 already ran
S0–S3 were run first (results in `results.md`). Per coordinator notes 20:19Z–20:23Z, min(1, 2/t) is retracted by the thread that proposed it (over-binds A ≥ 6 by about 11 %) and is not run. New variant, fixed now:
- S4: s = z_D = q³/(q²+1) = 0.6127 on every edge (the Stokes-thread lone-edge/open-path trace ratio, PR 12112, applied as a flat share). Same recipe, shell included.
Prediction before computing: ²H = z_D × 2.278 = 1.396 MeV, error −37 %; ³H −20 % or better; mean error over the 2542 below S0's 6.11 %. Bulk-budget consistency: with z_bulk = 12, 12 z_D = 7.35 exceeds the W6 budget 6 (reported, not used to select).
A share function of the triangle count t is NOT run: no derived function exists (targets 0.98/0.90/0.61 would be fitted to the data).
Lean: `BondShareIsContactCount share s` already takes s as a parameter, so S4 is the same class with s = z_D; no new class is needed. Not compiled here (no Lean toolchain in this container).

## Amendment 2 (after S4 ran; EXPLORATORY, post hoc, stated as such)
S4 result known when this is written: flat z_D over-binds the heavy table (weighted 8.95 % against S0 4.56 %), because 12 z_D = 7.35 exceeds the W6 bulk budget 6. S5 is a candidate built from two corpus constants only, z_D and the W6 budget 6, with no free parameter, but it was proposed AFTER seeing S4, so it is exploratory and not evidence:
- S5: edge (u,v) share = min(z_D, 6 / max(deg u, deg v)), degrees counted on the edge list of the complex. In the bulk (degree 12) this is 1/2; at low degree it is z_D.
Prediction fixed now: ²H −37 % (as S4, degree 1), mean over 2548 between S0 and S4, weighted error not above S0's 4.56 % + 1 point. Nothing is wired; scope (a).

## Amendment 3 (2026-12-05 20:40Z, before the S6 run)
Coordinator routing: compare S5 with the cell-level rule of PR 12151 on the same 2548 nuclei with the same Coulomb column (`coulomb_energy_mev`) and shell.
- S6 (rule N1 of PR 12151, not mine): one share per nucleus, s = z_D^min(1, n_t/n_e), n_t = number of triangles and n_e = number of edges of the complex. No parameter.
Both S5 and S6 were motivated by looking at earlier failures, so neither is evidence; S5 was proposed after S4, S6 after the share-vs-A trend. Comparison fixed now: mean, median and weighted error over 2548; band medians A 2–16, 17–56, 57–150, ≥151; light rows ²H ³H ³He ⁴He. Decision rule for "which is better": lower weighted error AND lower |median signed| in the A ≥ 57 bands; if they split, say so and name the split. Nothing is wired.

## Amendment 4 (written before any S7 number exists)

Hypothesis H7: S5 (6-port budget, bulk) and S6 (cell count, light) are one rule in two regimes: share = min(S6 share, S5 share), i.e. capped by both the cell count and the 6-port budget. Variant S7 is exactly that min, no new parameter, no refit. Same 2548 nuclei, shell, corpus coulomb_energy_mev.
Supported only if ALL hold: (a) weighted error <= S5's 2.08%; (b) |signed error| <= 5% for 2H, 3H, 3He; (c) median |signed| in each A>=57 band <= S5's (1.62, 1.27).
Failing any is a negative (scope a). Caveat attached to any outcome: S5's 6 was chosen after seeing bulk data, so S7 inherits "picked after seeing the data"; a pass is a consistency result, not a derivation. A pass would also not shrink 4He (-18.8 under S6).

## Result of S7 and Amendment 5

S7 reproduced S5 exactly (weighted 2.08%, light rows -37.3/-21.3/-23.5/-23.7): fails criterion (b). Reason, a proof not a finding: z_D^x >= z_D for x in [0,1] since z_D<1, so min(S6, z_D) = z_D and S7 = S5 identically. The S6 triangle rule RAISES the share above z_D; it is not a cap, so "min of the two" is the wrong combination, decided after seeing S7.
Amendment 5 (post hoc, written before running): S8 = min(S6 share, 6/max degree), the triangle share capped by the port budget. Same criteria (a)-(c) as amendment 4. Any pass carries the caveat twice over: S5's 6 and this combination both chosen after seeing data.
