# q-spiral step rule: held-out findings (issue 13793, PR 13794)

Preregistration: 2026-12-12-qspiral-heldout-preregistration.md (commit e88150fd1, before the pages were opened). Probe: computations/probes/diatomic_qspiral_heldout_probe.py. NIST sheets in computations/data/nist-webbook-{hydrogen-bromide,hydrogen-iodide,iodine-monochloride,lithium-dimer,disodium}/. Scope (a), Conditional only, nothing wired.

Rule (unchanged): r_e = a0 (|Q|/alpha)(1 + (p̄-1)/r), r^2 = q+1+1/q.

| molecule | p̄ | predicted r_e (A) | NIST r_e (A) | error | prereg | outcome |
|---|---|---|---|---|---|---|
| HBr | 2.5 | 1.4733 | 1.414435 | +4.2% | pass (+4%) | PASS |
| HI | 3 | 1.7010 | 1.60916 | +5.7% | pass (+6%) | PASS |
| ICl | 4 | 2.1564 | 2.320878 | -7.1% | pass (-7%) | PASS |
| Li2 | 2 | 1.2456 | 2.6729 | -53.4% | fail >40% | FAIL as predicted |
| Na2 | 3 | 1.7010 | 3.07887 | -44.8% | fail >40% | FAIL as predicted |
| K2 | 4 | 2.1564 | not available | | fail | NOT TESTED |

Every preregistered outcome came out as predicted (3 of 5 pass, 2 fail), including the size of the errors.

## Missing file
The K2 neutral sheet ("Dipotassium.pdf", ID C25681805, Units=SI view) contains no Constants of diatomic molecules section, only notes and links. The K2 anion and K2+ files have none either. So K2 is untested.

## Reading
- The rule holds for the hydrogen halides and ICl (errors 4 to 7%), after holding for the 10 in-sample molecules. Together 13 molecules in the p-block/H family pass within 15%.
- It fails for alkali dimers by about a factor 2 (the mean-period count says too small): the valence shell of an alkali is not its period count. This is the same limit as the preregistered prediction P2, now measured.
- Contamination: I had recalled the textbook values for all six before the test (stated in the prereg); the predictions come from the rule alone, but the passes are not blind. Window of c is narrow (0.570 to 0.597, in-sample), so the held-out passes are the stronger evidence.
- Still underived: why a step is 1/r, why shell depth is the mean period, and the unit |Q|/alpha (alpha enters as unit conversion). Not a prediction of kappa.
- Transcription: r_e values were hand-read from pdftotext of the X-state row (HBr 1.414435, HI 1.60916, ICl 2.320878, Li2 2.6729, Na2 3.07887); recheck against the PDFs.
