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
