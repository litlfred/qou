# q-spiral length rule: conditional predictions, blind set and catalogue plan (issue 13793)

Scope (a), Conditional only, nothing wired, no ACCURACY row, never Derived. Committed before any data for the molecules below is opened (no network route to NIST exists in this session; the owner supplies the pages).

## 1. The rule as a compiled class
`QOU/FluidDynamics/QSpiralBondLength.lean`, class `QSpiralLengthRule`: lengths in Hartree-length units `ħc/E_h = λ_C/α²` (erratum 2026-12-12: this said CAL-1 Compton units; the statement and every predicted Å value are unchanged, since r_e = a0·|Q|/α = (λ_C/α²)·|Q|), `2·len s = (q+qi−2)(2 + ri(s−2))`, `s` = sum of the two periods, `ri² (q+1+qi) = 1`. Sorry-free, lean-direct exit 0, axioms propext/Classical.choice/Quot.sound only (checked 2026-12-12). Open class, no instance; no measured value inside. Derived from it: unit shell length = pressure, constant step `P·ri` per period, affine in depth, unit-free ratio to the unit shell, vanishing at q = 1.

**Correction to the dispatch note.** The profile `(q^(p+1)−1)/(q²−1)` is the cumulative shell sum (`StepRatioRule`, PR 13846) and scored 1 of 10. The rule that scored 10 of 10 is the arithmetic one above (c = 1/r). So `StepRatioRule` and `ForwardHitResponse` do not cover it, and the new class is separate and mutually exclusive with it as a profile. Not extended into `BondLengthFromPressure.lean` (owned by the diatomic thread).

## 2. What the rule predicts with no new inputs
- r_e depends on `pbar` alone. Bond order, charge and electronegativity do not enter. So every molecule with equal mean period gets one length: 0.7902 / 1.0179 / 1.2456 / 1.4733 / 1.7010 / 1.9287 / 2.1564 / 2.3841 / 2.6118 Å at pbar = 1, 1.5, … 5.
- Exact consequences: length steps are equal per period (0.2277 Å per period; ratio of step to unit shell = 1/r = 0.5763), so r_e(pbar+1) − r_e(pbar) is the same for every row of the periodic table, and r_e(XY) vs H2 is `1 + (pbar−1)/r`.
- Heteronuclear versus homonuclear: r_e(XY) is the mean of r_e(X2) and r_e(Y2) exactly (affine rule), a second testable prediction.
- B_e: `B_e = ħ/(4π c μ r_e²)` is a definition, so the rule predicts B_e only through r_e and a reduced mass μ. Atomic masses are measured inputs (absolute mass is excised), so B_e is a derived column, not an independent test; ratios B_e(XY)/B_e(H2) need μ ratios only.
- The rule gives nothing for ω_e, κ or ω_e x_e (the Coulomb-curvature route on any mapped ρ failed earlier, 66 to 89 %).

## 3. Preregistered held-out set (blind set, fixed now)
Predicted r_e in Å (generator `computations/probes/diatomic_qspiral_catalogue_predict.py`, output `2026-12-12-qspiral-catalogue-predictions.json`). Pass = within 15 %. Periods: H 1; Li B C N O F 2; Na Si P S Cl 3; K Se Br 4; Te I 5.

| stratum A: both atoms in {H, C, N, O, F, P, S, Cl, Se, Br, Te, I} | pbar | predicted |
|---|---|---|
| HF, OH, NH, CH | 1.5 | 1.018 |
| CN, C2 | 2 | 1.246 |
| CS, SO, PN, ClF | 2.5 | 1.473 |
| P2, S2 | 3 | 1.701 |
| BrCl | 3.5 | 1.929 |
| Se2 | 4 | 2.156 |
| IBr | 4.5 | 2.384 |
| Te2 | 5 | 2.612 |

| stratum B: any atom of group 1, 2, 13 or Si | pbar | predicted |
|---|---|---|
| BH, LiH | 1.5 | 1.018 |
| NaH, B2, BF, LiF | 2 | 1.246 |
| SiO | 2.5 | 1.473 |
| NaCl, Si2 | 3 | 1.701 |
| KCl | 3.5 | 1.929 |
| KBr | 4 | 2.156 |

Stratum B is defined from the Li2/Na2 failure already on record (an electropositive atom's valence shell is not its period count), before any B-row is opened.

**Contamination, stated.** I recall textbook r_e for most of these. From memory the expected outcome is: stratum A passes about 16 of 16 molecules (HF about +11 %, CH about −9 % are inside 15 %; no A failure expected), stratum B fails for LiH, NaH, NaCl, KCl, KBr, LiF, B2, BH, Si2 (errors 17 to 36 %) and passes SiO, BF. These recalled numbers are not used to fix any prediction; the predictions come from the generator alone. Because recall exists, a pass is weak evidence, a miss in stratum A is strong evidence against.

**Success criteria (fixed now).** P1: stratum A at least 13 of 16 within 15 % (a rule with c = 1/r chosen from 5 candidates against 10 molecules would give about the in-sample rate by chance only if the window is as narrow as 0.027). P2: stratum B at most half pass. P3: the arithmetic-mean law r_e(XY) ≈ ½(r_e(X2)+r_e(Y2)) within 10 % wherever both homonuclear rows exist. Failing P1 retires the rule as a pattern for p-block; passing it still leaves the step 1/r and the mean-period depth underived.

**Already used, do not reuse as blind.** In sample: H2, HCl, N2, CO, O2, NO, F2, Cl2, Br2, I2. Held-out already scored: HBr, HI, ICl (pass), Li2, Na2 (fail, as predicted); K2 untested. The 27 above are reserved as the blind set.

## 4. How easy is a catalogue beyond 10 molecules
- **Source.** NIST WebBook "Constants of diatomic molecules" (Huber-Herzberg), the `Mask=1000` page for each species, URL `https://webbook.nist.gov/cgi/cbook.cgi?ID=C<CAS>&Mask=1000&Units=SI`; the saved-to-PDF form is what is already in `library/nist-webbook-*`. This host is not reachable from here; the owner supplies PDFs. One page per molecule; I need the ground-state X row only (r_e, B_e, ω_e; ω_e x_e where printed).
- **Needs.** Length-rule test needs only r_e (and B_e as a consistency check). ω_e x_e is needed only for Morse tests; 5 of 15 sheets already lack it (HBr, HI, ICl, Li2, Na2), so do not make it a requirement. Pages for K2 and other metal dimers often have no constants section.
- **Expected coverage.** The table covers several hundred diatomics but most rows are ions, excited states or transition-metal species. Estimate (not measured here): about 60 to 100 neutral main-group ground-state molecules with r_e, of which the 27 above are the highest-value picks (cover pbar 1.5 to 5 in both strata, with heavy-pair and mixed-period cases). Noble-gas and van der Waals dimers, d-block and open-shell ionic rows are out of scope for the rule and are listed as excluded up front, not dropped after scoring.
- **Effort.** Cheap once pages exist: a parser reading the X-row from `pdftotext` removes hand transcription (the first 15 were hand-read, flagged for recheck), a table of periods and strata, and the existing generator. Each batch of 10 to 30 pages is a few minutes of scoring plus a findings doc. The bottleneck is the owner saving pages, not compute.
- **Selection hazard.** c = 1/r was chosen from 5 candidates against 10 molecules; only this blind set tests it. Do not tune c, the period map or the strata after scoring; any change is a new rule needing a new blind set. The parallel bond-order form from the spectral-transform thread must not use the 27 reserved molecules.

## 5. Page request (priority order, save "Constants of diatomic molecules", SI units)
First 12: HF, OH, NH, CH, CS, SO, PN, CN, C2, P2, S2, BrCl. Then: ClF, Se2, IBr, Te2, then stratum B: BH, LiH, NaH, NaCl, SiO, B2, BF, LiF, Si2, KCl, KBr. Any missing row is reported as untested, never replaced by a convenient neighbour.
