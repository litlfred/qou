# q-spiral blind set: the nine pages that were untested (addendum, 2026-12-19)

Scope (a), Conditional only, never Derived. Scored strictly per the preregistration
(`2026-12-12-qspiral-catalogue-preregistration.md`): prediction depends on mean period only,
pass = within 15 % on r_e, criteria P1-P3 fixed beforehand. Source: raw NIST WebBook
"Constants of diatomic molecules" pages fetched by the W/period thread (PR 15769), stored unedited in
`computations/data/nist-blind27-rest/`. r_e read by `computations/probes/diatomic_qspiral_blind27_rest_score.py`,
cross-checked against B_e and atomic masses (ratio 1.000 to 0.3 %, except where B2 prints no B_e).
Disclosure: the W/period thread had read the X-state r_e before scoring; it did not use them to score, and the
prediction was fixed on 2026-12-12.

| molecule | stratum | p-bar | predicted (A) | r_e NIST (A) | error | result |
|---|---|---|---|---|---|---|
| P2 | A | 3 | 1.7010 | 1.8934 | -10.2 % | pass |
| Se2 | A | 4 | 2.1564 | 2.166 | -0.4 % | pass |
| Te2 | A | 5 | 2.6118 | 2.5574 | +2.1 % | pass |
| ClF (35Cl19F page) | A | 2.5 | 1.4733 | 1.628313 | -9.5 % | pass |
| BF | B | 2 | 1.2456 | 1.2625 | -1.3 % | pass |
| B2 | B | 2 | 1.2456 | 1.590 | -21.7 % | fail |
| KBr | B | 4 | 2.1564 | 2.82078 | -23.6 % | fail |
| Si2 | B | 3 | 1.7010 | 2.246 | -24.3 % | fail |
| IBr | A | 4.5 | 2.3841 | none (page has no constants table) | | untested |

Totals over the whole 27-molecule set: stratum A 15 of 15 tested pass (IBr untested), stratum B 2 of 11 pass
(SiO, BF), so the group-1/2/13/Si failures stand.

Decisions: **P1 met** (needs at least 13 of 16 in A; 15 pass, so the untested IBr cannot change it).
**P2 met** (B passes at most half: 2 of 11). **P3** unchanged (5 of 8 homonuclear-mean checks within 10 %; the nine
add no new mean-law test).

Caveats: P2 -10.2 % and ClF -9.5 % are the largest A errors after HF and S2, both on the low side; stratum B misses are all
negative, i.e. the rule under-predicts bond length for light group-13/Si and alkali atoms. ClF uses the 35Cl isotopologue page
(r_e is isotope independent at this precision). The step 1/r, the mean-period depth and the stratum B failure remain underived.
