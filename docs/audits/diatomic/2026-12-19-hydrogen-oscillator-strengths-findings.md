<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# Hydrogen oscillator strengths: findings (bean qou-zf1b)

Preregistration: `2026-12-19-hydrogen-oscillator-strengths-preregistration.md` (predictions committed before the NIST fetch). Data: `computations/data/nist-asd-h1/h1-lines.tsv` (NIST ASD H I, fetched 2026-12-19 after the predictions were pushed). Scorer: `computations/probes/hydrogen_oscillator_strengths_score.py`; output `..._scored.json`. Scope (a); nothing wired.

## Result
P1 pass: all 18 shell oscillator strengths (Lyman 1->2..8, Balmer 2->3..8, Paschen 3->4..8), every one graded AAA by NIST, agree within 0.056 percent. P2 pass (nothing else was listed). P3 is not a separate test here: NIST's summed shell rows include the fine structure, and agreement at 0.05 percent shows the nonrelativistic table is enough at that level.

| shell | predicted | NIST | error % |
|---|---|---|---|
| 1->2 | 0.416197 | 0.41641 | -0.051 |
| 2->3 | 0.640747 | 0.64108 | -0.052 |
| 3->4 | 0.842096 | 0.84254 | -0.053 |
(all 18 in the json)

## Observation, not a derivation
The error is nearly the same for every line, -0.049 to -0.055 percent. That is close to m_e/m_p = 0.0545 percent, which a finite-nuclear-mass correction would give, but I did not derive it, and the agreement of the sign and size is not tested beyond this. Do not read it as a result.

## Limits
- The predictions use no measured input; the comparison is the only physical content. Two NIST row types disagreed in my first parse (resolved components and NIST's summed row both listed, so my first score was a factor 2 high). The scorer was fixed before any prediction changed, and the fix is the rule "use NIST's summed row when present".
- Fine-structure component intensities (j-resolved) and Einstein A in s^-1 are not tested; A needs a measured time unit.
