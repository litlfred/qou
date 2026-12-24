<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# He II and Li III oscillator strengths: findings (bean qou-zf1b)

Preregistration: `2026-12-19-hydrogen-like-ions-preregistration.md` (predictions committed before the NIST fetch). Data `computations/data/nist-asd-h1/{he2,li3}-lines.tsv`; scorer `computations/probes/hydrogen_like_ions_score.py`; output `hydrogen_like_ions_scored.json`. Scope (a); nothing wired. Shell values are sums of NIST's resolved components by statistical weight; every shell listed was complete (all lower levels present), all graded AA.

## Result
- P1 pass: He II, 12 shells, all within 0.025 percent (mean absolute 0.0184 percent); Li III, 14 shells, all within 0.027 percent (mean absolute 0.0128 percent). The Z-scaling plus the finite-mass factor 1 + m_e/M (1.000137 for He, 1.0000782 for Li) holds at the preregistered level.
- P2 FAIL: the Li/He ratio of mean absolute errors is 0.70, preregistered range 1.5 to 3. The residual is therefore not shown to scale like (Z alpha)^2 with the data I have. It is also not uniform: the 1->n lines are good to 0.002 to 0.014 percent while the 2->n and 3->n lines sit near -0.02 to -0.027 percent for both ions, with the Li 1->n errors changing sign (He -0.009 to -0.013, Li +0.002 to +0.006). I did not find the cause and do not offer one.

## Limits
Nuclear masses are measured inputs (CODATA alpha-particle ratio; AME2020 7Li atomic mass minus three electron masses, electron binding ignored). Relativistic and QED corrections were not computed, so the comparison is nonrelativistic table plus mass factor only.
