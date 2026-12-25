# Beta decay: the bond-class and symmetry lever, consolidated table (2026-12-12)

## Summary of parts 1 to 15 (read this first)
What was tried. Fifteen preregistered, zero-fit comparison probes on one lever: the committed strong contact budget gains 7.73 MeV per Z step against the 13.79 MeV the corpus Coulomb needs (shortfall 6.07 MeV), which leaves the composite beta median at 122 %. Nothing in the model, the committed witnesses or ACCURACY.md changed.
What each part recovered.
- Parts 1 to 3 (bond-class shares): no counting-, group-theory or placement-derived unlike/like share recovers the shortfall without breaking parent binding; the best share, 56 %, is not derived. Casimir pair energy withdrawn (erratum).
- Parts 4 to 6 (derived D^2 symmetry half S2, a_kin 11.6732 MeV, production value; part 11 corrected my earlier 13.1426): adding it recovers 106 % of the shortfall, beta median 0.456, parent binding error 9.9 % un-anchored.
- Parts 7 and 8 (level): a fitted per-nucleon level constant brings the parent error to 2.03 % (S2) or 3.33 % (committed); a level-neutral anchor gives 5.2 to 6.4 %, population dependent. Part 7 is a labelled one-parameter fit and never a scored column.
- Parts 9 and 10 (placement): a charge-independent mixed placement does not make the cells track D/A (Spearman 0.10 to 0.18) and lowers the Z step.
- Part 11: constant correction, no conclusion changed. Part 12 (with PR 13722's screened replacement R7, which swaps instead of adds): beta median 0.433, parent error 7.67 % alone, 3.09 % with a level constant.
- Parts 13 to 15 (level anatomy): the level is not a constant (R7 residual per nucleon runs from -0.99 at A below 40 to -0.20 above 220), it is a surface-like term, -4.09 A^(-1/3) per nucleon after R7 plus 0.32 MeV volume offset (diagnostic fit). The committed strong budget carries a boundary deficit -14.73 A^(2/3) MeV against a bulk 12.84 A MeV (edges -7.91, faces -4.30, tetrahedra -1.66, hinges -0.86 per nucleon times A^(1/3)); the R7 mismatch is 28 % of that surface term. A single constant worsens A above 220 (0.84 % to 4.95 % for the committed model).
What stays open. (1) A derivation of the unlike share s_u = 1. (2) A derived surface coefficient for the strong cells: the model's strong surface term looks too large by about a quarter, with the cell-type split and the Z dependence of the mixed-class counts unresolved. (3) A derived volume level. (4) Whether PR 13745's declining strong-part ratio is the same mismatch (its fit R = 0.940 + 0.520 x, R^2 0.37; the match of its slope with my edge ratio 0.518 is a coincidence of different quantities, not corroboration). (5) The owner decision on the model-structure card: option (c) is the default, (d) replacement and (b) with a level anchor are the stated upgrade paths. Quote a_kin = 11.6732 whenever R7 is quoted.
Falsified predictions on this lever (kept in the per-part results): P27, P29, P31, P45, SH2, P54 (sign), P56, P58.

Scope: one lever, the per-Z-step shortfall of the committed strong contact budget in the composite beta-minus Q (1009 transitions). Every row is a probe in `computations/probes/beta_bond_class_split/` (PR 13738, draft). Preregistrations and results per part are in that directory's `PREREGISTRATION.md`. Model, committed witnesses and ACCURACY.md are untouched; nothing is wired. Scope of every negative below is (a): the construction tested, alone, as stated.

## Baseline
Committed strong gain 7.73 MeV per Z step; needed 13.79 MeV (d(B_AME) + d(E_C), corpus Coulomb); shortfall 6.07 MeV. 91 % of the committed gain comes from cells, 9 % from edges, nearly constant (Spearman 0.14 against the D^2 step). Composite beta median 1.221, mean 3.815; parent binding mean relative error 5.84 %. The committed model underbinds by 0.419 MeV per nucleon on average. The committed unlike-share is 1/2 (conditional on `QOU.Nuclear.BondShareIsContactCount`, no instance).

## Caveat on the witness field `share_of_shortfall`
In `beta-mixed-placement-*.witness.json` the field `share_of_shortfall` is mean strong step / 6.07 and is NOT a closure fraction (clustered reads 1.27 only because it is a gain, not a deficit). Use the gain against the 13.79 MeV needed. Parts 1 to 9 report the closure share as the fraction of 6.07 MeV recovered by the change in the Z step, which is the intended meaning.

## Table (shortfall recovered by the change, beta median, parent error)
| Part | Candidate | Recovered of 6.07 MeV | Beta median | Parent err | Status |
|---|---|---|---|---|---|
| 1 | M1 (s_u, s_l) = (1, 1/2) | 56 % | 1.014 | 31 % | not derived |
| 1 | M4 (1/2, 0) | 44 % | | | not derived |
| 1 | M2 (1, 1) | 12 % | | | not derived |
| 2-3 | a1 ordered counting (1, 1) | 12 % | | | counting, no derivation of s_u = 1 |
| 2-3 | a2/b (1, 1/2) | 56 % | | | = M1; p, n are one nucleon, b double counts w_like_ratio |
| 2-3 | c1 SU(4) 6 fractions (2/3, 1/6) | 48 % | 1.063 | 5.95 % | state count is not an energy share |
| 2-3 | c2 (2, 1/2) | 169 % | | | |
| 2-3 | c3 (1/2, 1/4) | 22 % | | 14.5 % | |
| 2-3 | c4 counted ratio 1/2 | 16 % | | 12.1 % | |
| 2-3 | c5 Casimir pair energy | withdrawn | | | built with mixed normalisations; erratum in prereg; run, not interpreted |
| 4 | S2 (derived D^2 half) | 119 % | 0.442 | 10.5 % | P27 falsified (adds 119 %, not 50-100 %) |
| 4 | S1 (full corpus term) | 254 % | 2.135 | 17.9 % | |
| 5 | split of committed gain | | | | edge part 9 % (P31 falsified); Spearman 0.14 (P29 falsified) |
| 6 | B_pred + lambda S2, lambda 1/4 / 1/2 / 3/4 / 1 | 30 / 60 / 89 / 119 % | 0.951 / 0.757 / 0.530 / 0.442 | 6.83 / 7.93 / 9.15 / 10.5 % | comparison column only |
| 6 | M1 + 1/4 S2 ; M1 + 1/2 S2 | 86 % ; 116 % | 0.846 ; 0.653 | 29.7 % ; 28.3 % | |
| 7 | level re-anchor of lambda S2 | same as part 6 | same | 3.33 % (lambda 0) to 1.94 % (lambda 1) | LABELLED ONE-PARAMETER FIT to AME (c = mean signed parent error); never a scored column |
| 8 | level-neutral lambda S2 | same as part 6 | same | 5.18 % (parents mean), 6.44 % (chart mean) | population dependent, no derived volume anchor |
| 9 | random-mixing form of the cells step | | | | Spearman 0.183 vs committed step; geometry supplies a D/A form only on an idealised mixture |
| 10 | mixed placement, equidistributed | gain 5.05 MeV (37 % of 13.79) | 4.844 | 22.2 % | P45 falsified (Spearman 0.10) |
| 10 | mixed placement, seeded random | gain 3.56 MeV (26 % of 13.79) | 2.050 | 25.0 % | Spearman 0.14 |

Cross-thread: the pairing thread's isospin identity gives no share that closes the shortfall (6 to 28 % from y_(2) shares); the Casimir thread's SU(4) correction says the pair content has a trivial q-deformation; the scale-g thread finds the strong deficit is multiplicative (about 1.04, 1.093 down to 1.026 with A), a separate object from the unlike-share lever, and that M1 overbinds heavy A by 2.6 to 3.0 MeV per nucleon.

## Reading
1. No counting-, group-theory- or placement-derived share or placement recovers the shortfall without breaking the parent binding (the best that keeps the parent error, c1, recovers 48 % from a state count that is not an energy share).
2. The derived D^2 symmetry half (S2) overshoots the shortfall at full strength (119 %) and costs a level shift of 0.43 MeV per nucleon; with a quarter to a half of it the Z step recovers 30 to 60 % and the parent error rises only to 6.8 to 7.9 %. The shape, not just the Z step, favours the term (part 7), but the level cannot be anchored without a fit (parts 7 and 8).
3. The geometry does not produce a D/A-tracking cell step on the actual lattice under either clustered or mixed placement (parts 9 and 10).
4. What is missing is a closed form for the volume level in the cell geometry, and a derivation of the unlike-share s_u = 1.

## Decision pending
Model-structure card: option (c), carry S2 as a Conditional comparison column with the model untouched, is the default and recommendation; (b) is the upgrade path once a derived level anchor exists; (a) is a negative (parts 9 and 10). Nothing here moves a number in ACCURACY.md.

## Provenance and process
Parts 2 to 9 were committed with their preregistrations in the same commits, so preregistration-before-run cannot be verified from history for them (independent review note, 2026-12-12). From part 10 on each preregistration is its own commit before the probe (part 10: ff721e3 then 6927a5f). Part 7 is a fit and is kept out of every scored column.
Literature: Weizsaecker 1935 and Bethe and Bacher 1936 for the volume/symmetry separation; Wigner SU(4) supermultiplet theory for the pair channel states.

## Addendum (2026-12-12, parts 11 and reconciliation with PR 13722)

### Correction of the a_kin constant
Parts 4 to 7 used a_kin = 13.1426 MeV, the Weyl-arm value. ACCURACY A16 and `QOU.Nuclear.PauliKineticSymmetryShape` name 11.6732 MeV (eps_F/3 at r0^FCC) as the production prefactor. Part 11 reran the three symmetry probes at 11.6732: the S2 Z-step gain is 6.42 MeV (106 % of the 6.07 MeV shortfall, was 119 %), beta median 0.456 (was 0.44), parent error 9.91 % un-anchored and 2.03 % with the fitted level constant (was 10.5 % and 1.94 %). Every number quoted earlier in this audit for S2 is the Weyl-arm value unless it says 11.6732.

### Two measures that look contradictory and are not
| | PR 13772 shape test | PR 13722 Amendments 4 and 6 |
|---|---|---|
| what is compared | Pearson of a shape g(D, A) against the negated beta error, plus a through-origin amplitude | the model with its own isospin part REPLACED by the corpus screened form, scored by beta median and signed Q per band |
| level | level-blind (Pearson); amplitude through the origin absorbs the level | level included |
| A16 / S2 result | correlation 0.59 / 0.54, amplitude 0.40 / 0.84 of corpus | replacement R7: beta median 43.3 %, signed Q within 0.7 MeV per band, binding 4.33 % to 5.08 % |
| additive use of the same k | 13772 additive amplitude 2.5x below corpus | 13722: additive form overshoots by +7.6 MeV, beta median 175 %, binding 11.8 % |
The explanation (measured by the Casimir thread, consistent with the shape test): the model already contains an isospin part. Adding the corpus term on top double counts it, so a fit to the additive column finds an amplitude below the corpus value (0.40 for A16). Replacing the model's own part by the corpus form removes the double count and lands on the zero crossing of the signed error. The surface factor lowers the correlation (SH2) but the net amplitude is what fixes the level, so the replacement can win on the median while losing on correlation. Neither measure alone is a derivation; both are comparison columns.

### 2x2 from PR 13722 Amendment 6 (a_kin 11.6732, replacement)
| form | beta median | signed Q at x >= 0.3 | binding median |
|---|---|---|---|
| baseline | 122 % | -13.3 MeV | 4.33 % |
| screened full (R7) | 43 % | +0.7 | 5.08 % |
| screened D^2 only | 144 % | -10.4 | 3.07 % |
| unscreened full | 130 % | +16.0 | 7.75 % |
| unscreened D^2 only | 101 % | -4.1 | 3.18 % |
At 13.1426 R7 gives beta median 49.5 %, signed Q +3.2 MeV, binding 6.0 %. Name the constant whenever R7 is quoted.
