# Per-atom Morse width combined geometrically: held-out findings (scope a, mixed)

Prereg 59b1baf85 (pushed before the held-out w_e x_e were read). Probe computations/probes/diatomic_morse_atom_width_probe.py; output 2026-12-14-morse-atom-width-output.json. Bean qou-zf3f. Nothing wired; no ACCURACY row.

Rule: g_X = q^{-(p_X-1)/2}, a = sqrt(g_A g_B)/a0, a0 = lambda_C/alpha; w_e x_e = hbar^2 a^2/(2 mu h c). Inputs: reduced mass and periods; r_e not used.

Data: w_e x_e read on 2026-12-14 from the committed NIST Huber-Herzberg PDFs, X-state row (pdftotext), added to each constants.json: HBr 45.2175, HI 39.6435, ICl 1.501, Li2 2.610, Na2 0.72547 cm-1. Recheck against the PDFs.

## Held-out
| molecule | scope | predicted | NIST | error | prereg | outcome |
|---|---|---|---|---|---|---|
| HBr | in | 51.73 | 45.2175 | +14.4% | pass | PASS (0.6 points inside the cut) |
| HI | in | 48.87 | 39.6435 | +23.3% | pass | FAIL at 15%, pass at 30% |
| ICl | in | 1.606 | 1.501 | +7.0% | pass | PASS |
| Li2 | check | 15.46 | 2.610 | +492% | fail > 40%, too high | FAIL as predicted |
| Na2 | check | 4.251 | 0.72547 | +486% | fail > 40%, too high | FAIL as predicted |

## In-sample (reference only, the rule was built on these)
In scope, all pass within 5%: H2 -1.5, HD -2.2, D2 -3.3, HCl +4.8, Cl2 +4.5, Br2 +3.5, I2 +1.7%. Out of scope (first-row p-block), all fail too low: N2 -46, O2 -43, F2 -49, CO -40, NO -48%.

## Predictions
- P1 (HBr, HI, ICl pass at 15%) FAILED on HI (+23.3%); HBr passes narrowly.
- P2 (Li2, Na2 fail by more than 40%, too high) held. The alkali widths are a a0 = 0.39 and 0.37: their range is about 2.6 a0, far longer than any atom here.
- P3 (in-sample in-scope pass, first row fails) held.

## Reading
- Two of three in-scope held-out molecules pass, and the errors on all three are positive (too wide) and grow along HCl +4.8, HBr +14.4, HI +23.3%. The geometric mean overweights hydrogen: in the hydrogen halides the measured width is close to the heavy atom's width alone (g_obs HCl 0.927, HBr 0.865, HI 0.812 against g_Cl 0.901, g_Br 0.855, g_I 0.812). This was seen after scoring; a "heavier atom sets the width" rule would need its own preregistration and new molecules (HF is out of scope; candidates are BrCl, IBr, and the H-hydrides of period 3 to 5 such as SiH, PH, SH, SeH if sheets exist).
- The halogen pairs (Cl2, Br2, I2, ICl) are the strongest support: one q-power per period, q^{-1/2}, gives all four within 7%, and ICl was held out. But q^{-1/2} was picked by eye from the in-sample ratio, so this is a lead with one held-out pass, not a derivation.
- Not derived: why one period step costs q^{-1/2} in width; why first-row p-block atoms are 23 to 33% wider than a0 (bond order alone does not explain it, F2 is single-bonded); why alkalis are about 2.6 times narrower in a. The width of the H family, a = 1/a0, is the R22 Herring-Flicker range.
- Measured values enter only as scored targets; nothing here enters a proof.
