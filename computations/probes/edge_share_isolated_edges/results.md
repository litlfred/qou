# Results (scope (a); nothing wired; production unchanged)

Preregistration (`PREREGISTRATION.md`, commits before each run). Producers `edge_share_probe.py` (S0–S3), `edge_share_probe_s4.py`, `edge_share_probe_s5.py`; witnesses `edge-share-isolated-edges`, `edge-share-s4`, `edge-share-s5`. 2548 AME nuclei A ≥ 2 (the 2542 plus ³He, ⁴He and the other light rows the scorecard counts separately; S0 reads 6.41 % over 2548 against 6.11 % over the 2542). Production recipe of PR 12115 (strong − corpus Coulomb + folded-Yukawa shell), only the edge share changes.

## Corpus statement of the share rule
`observations/bond-share-is-contact-count.md` / `ContactDependentBudgetConjecture.lean`: one share s fixed by the bulk port budget, "that a surface bond keeps the bulk share is not derived". No corpus statement of s = 1/(cells sharing the edge). The ½ is 6/12 (W6 budget over 12 FCC neighbours), applied to isolated edges as a reading. `BondShareIsContactCount share s` already takes s as a parameter, so S1/S4 need no new class (not compiled here: no Lean toolchain).

## Table (mean / median / weighted |ΔB|/B, shell included)
| variant | share on an edge | mean | median | weighted | ²H | ³H | ³He | ⁴He |
|---|---|---|---|---|---|---|---|---|
| S0 (PR 12115) | ½ | 6.41 % | 5.44 % | 4.56 % | −48.8 | −29.8 | −32.8 | −28.7 |
| S1 | 1 if in no triangle, else ½ | 6.39 % | 5.44 % | 4.56 % | **+2.4** | −29.8 | −32.8 | −28.7 |
| S2 | 1/t (t triangles), 1 if none | 26.80 % | 27.23 % | 27.20 % | +2.4 | +7.7 | +8.4 | −28.7 |
| S3 | 1 (unbudgeted) | 50.94 % | 51.21 % | 54.22 % | +2.4 | +7.7 | +8.4 | −6.3 |
| S4 | z_D = 0.6127 flat | 8.25 % | 7.67 % | 8.95 % | −37.3 | −21.3 | −23.5 | −23.7 |
| S5 (exploratory) | min(z_D, 6 / max degree) | **3.23 %** | **1.82 %** | **2.08 %** | −37.3 | −21.3 | −23.5 | −23.7 |

- Q2: exactly one nucleus (²H) has an edge in no triangle, so S1 changes only ²H. ³H's edges all lie in its one triangle.
- S2 (the coordinator's 1/n rule with triangle count) is bad: mean share over the A = 208 complex is 0.304 (mean 3.50 triangles per edge), against the bulk budget 6/12 = ½.
- S4: flat z_D over-binds the heavy table, because 12 z_D = 7.35 exceeds the W6 budget 6.
- S5 was proposed after S4 ran (post hoc, stated in Amendment 2). It uses only z_D and the W6 budget 6, no fitted parameter, but its good number is not evidence: it was designed against the S4 failure. It keeps the low-degree share at z_D and the saturated share at ½, so the share per nucleon never exceeds the budget.
- Remaining after S5: the light rows are still −21 to −37 %. ²H under S4/S5 is −37 % (z_D × 2.278), not +2.4 %, so S1's isolated-edge value 1 and z_D disagree on ²H, and neither is derived.

## Answers
- Does the share need to be 1 for edges closing no cell? Only ²H is affected (+2.4 % under s = 1). That is one row; it does not move the mean (6.41 → 6.39).
- Does z_D follow from the Markov weight for bulk edges? The Stokes thread (issue 12112) shows the trace ratio with versus without an edge letter is exactly z_D for a lone edge and every edge of an open path, and 0.7–2.4 % less for a cycle-closing edge. That is a trace ratio, not a binding share, so it does not decide the class. This probe says: used as a flat share it fails the bulk budget; used capped by the budget (S5) it is the best table so far, post hoc.

## Not done
Share as a derived function of triangle count (no derivation exists; targets 0.98/0.90/0.61 would be fitted). Lean class for S5 (a degree-dependent share needs a new class; not written or compiled). Owner ruling needed before anything is wired.

## S5 vs S6 (amendment 3), 2548 nuclei, shell + corpus Coulomb column

| rule | mean | median | weighted |
|---|---|---|---|
| S5 min(z_D, 6/max degree), post hoc | 3.23 | 1.82 | 2.08 |
| S6 z_D^min(1, n_t/n_e) (PR 12151 N1) | 8.30 | 7.65 | 8.95 |

Band median signed error (A bands 2-16 / 17-56 / 57-150 / 151-400):
S5 -0.00 / -4.34 / -1.62 / +1.27. S6 +3.66 / -0.38 / +5.68 / +10.37.
Light rows (2H, 3H, 3He, 4He): S5 -37.3, -21.3, -23.5, -23.7. S6 +2.4, -3.6, -4.0, -18.8.

Split verdict. Bulk (A >= 57, the preregistered criterion): S5 wins, S6 drifts +5.7% then +10.4%, so its share does not saturate with size. Light (A <= 4): S6 wins by a wide margin; S5 equals flat z_D there because degree is below 6. Neither is derived. S5 was chosen after seeing the bulk and its 6 is the W6 budget, so it is a fit-shaped rule; S6 has a stated origin (Markov power of cells) but its bulk drift shows the exponent does not capture saturation. 4He stays -18.8% under S6.

## S7, S8 (amendments 4-5) and the Lean class

S7 = min(S6, S5) is identical to S5 (proved: z_D^x >= z_D on x in [0,1], so the triangle share raises, never caps). Criterion (b) fails; the "same rule" hypothesis in the min form is a negative (scope a: this combination only).
S8 = min(S6, 6/max degree), post hoc: weighted 2.0858% (S5 2.0849%, a tie that misses criterion (a) by 0.0009 pt), mean 3.27, median 1.82. Light: 2H +2.4, 3H -3.6, 3He -4.0, 4He -18.8. Band median signed: +3.66 / -4.25 / -1.62 / +1.27. Criteria (b),(c) pass. So the regimes combine as "triangle share below the port cap" with a tie in accuracy and light rows fixed, but 4He stays -18.8 and both the 6 and the combination were chosen after seeing data: consistency, not derivation.
Lean: EdgeShareCappedByDegree.lean (class, no instance, lean-direct -DautoImplicit=false exit 0, no sorry). Toolchain obtained via scripts/setup-lean-toolchain.sh (restored 3697 mathlib + 3465 QOU oleans); it printed "Terminated" at its timeout wrapper but the oleans were present and lean-direct ran.
