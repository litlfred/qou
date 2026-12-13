# q-spiral length rule: blind-set findings (issue 13793, PR 13854)

Preregistration: 2026-12-12-qspiral-catalogue-preregistration.md (commit before any page was opened; predictions unchanged). Scope (a), Conditional only, nothing wired. Unit: Hartree length λ_C/α² (erratum applied). Pass = 15 % on r_e. Scorer: `computations/probes/diatomic_qspiral_blind27_score.py`; r_e parsed by `diatomic_qspiral_blind27_parse.py` from pdftotext of the owner's NIST PDFs (text in `computations/data/nist-blind27-text/`), each r_e cross-checked against the printed B_e through r = sqrt(16.85763/(μ B_e)) with agreement 1e-7 to 2e-5 (a mis-read column would fail this). Output: 2026-12-12-qspiral-blind27-output.json.

## Result: 18 of 27 tested, 9 untested
| stratum | tested | pass | fail | untested |
|---|---|---|---|---|
| A (p-block and H pairs), 16 | 11 | **11** | 0 | P2, Se2, Te2, IBr, ClF |
| B (alkali, B, Si), 11 | 7 | 1 (SiO) | 6 (BH, LiH, NaH, NaCl, LiF, KCl) | B2, BF, KBr, Si2 |

| molecule | p̄ | predicted Å | NIST r_e Å | error |
|---|---|---|---|---|
| HF | 1.5 | 1.0179 | 0.916808 | +11.0 % |
| OH | 1.5 | 1.0179 | 0.96966 | +5.0 % |
| NH | 1.5 | 1.0179 | 1.03621 | −1.8 % |
| CH | 1.5 | 1.0179 | 1.1199 | −9.1 % |
| CN | 2 | 1.2456 | 1.17182 | +6.3 % |
| C2 | 2 | 1.2456 | 1.24253 | +0.2 % |
| CS | 2.5 | 1.4733 | 1.534941 | −4.0 % |
| SO | 2.5 | 1.4733 | 1.481087 | −0.5 % |
| PN | 2.5 | 1.4733 | 1.490866 | −1.2 % |
| S2 | 3 | 1.7010 | 1.8892 | −10.0 % |
| BrCl | 3.5 | 1.9287 | 2.136065 | −9.7 % |
| SiO (B) | 2.5 | 1.4733 | 1.509739 | −2.4 % |
| BH (B) | 1.5 | 1.0179 | 1.2324 | −17.4 % |
| LiH (B) | 1.5 | 1.0179 | 1.5957 | −36.2 % |
| NaH (B) | 2 | 1.2456 | 1.8874 | −34.0 % |
| LiF (B) | 2 | 1.2456 | 1.563864 | −20.4 % |
| NaCl (B) | 3 | 1.7010 | 2.360795 | −27.9 % |
| KCl (B) | 3.5 | 1.9287 | 2.66665 | −27.7 % |

## Against the preregistered criteria
- **P1 (stratum A at least 13 of 16 within 15 %): not decidable.** 11 of 11 tested pass; 5 are untested, so the criterion needs 2 of the 5 remaining. Not met by default, not failed.
- **P2 (stratum B at most half pass): met** (1 of 7 pass; the 6 failures are all alkali or B, errors 17 to 36 %, all too short). SiO passes, as my recalled-values note expected.
- **P3 (mean law within 10 %): 5 of 8 pass.** OH +0.5, CS +2.0, SO +4.5, CN −0.1, BrCl −0.1 pass; HF +17.4, NH −11.3, CH −11.4 fail. The three failures are the hydrides, where the rule itself is at +11, −2 and −9 % because H is period 1 and a single p̄ must serve both H–X lengths and X2 lengths. Only 8 pairs had both homonuclear rows.

## Reading
- In the tested p-block set the rule passes every molecule at 15 %, with errors from 0.2 to 11 %. Combined with the earlier 13 (10 in-sample, HBr, HI, ICl), 24 p-block/H molecules pass at 15 % and none fail; the failures are confined to the stratum defined beforehand by the Li2/Na2 result.
- Not blind: I had recalled textbook values for most of these before scoring (declared in the prereg), and the stratum split was drawn from the alkali failure. Passing 11 of 11 is therefore moderate evidence; the 6 B-stratum failures were predicted.
- The rule depends on p̄ only; the data show a spread within equal p̄ (p̄ = 1.5: 0.917 to 1.232 Å for HF, OH, NH, CH, BH), which the rule cannot represent. The window of 15 % hides this; max error 17 % at BH.
- Hydrogen halide and hydride errors are one sign (observed longer for CH, BH, shorter for HF): a residual that tracks electronegativity or valence electrons, which the rule does not carry. This belongs to the sibling bond-order thread; no change to the rule here.
- Still underived: the step 1/r, the mean-period depth, and why alkalis break it.

## Untested (reported, not replaced)
- No constants section (the owner saved the NIST search-landing page): ClF, IBr, B2, Si2, Se2, Te2. The pages show only the species list and notes; the constants page needs `...&Mask=1000` as in the fetch script.
- Not supplied: P2, BF, KBr.
Remaining 9 stay open; pages: ClF (C7790898), IBr (C7789335), P2 (C12185094), BF (C13768933), KBr (C7758023), and Se2, Te2, B2, Si2 by formula search then "Constants of diatomic molecules".
