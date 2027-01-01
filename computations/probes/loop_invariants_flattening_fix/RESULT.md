# Result: the flattening fix fails its gate F2, and the diagnosis was wrong (2026-12-27)

Preregistration: commit b2a4c6f2dfa, before the run. Output: `run.log`, `result.json`. One try, as preregistered.

| Gate | Outcome |
|---|---|
| F1, m004 | passes: \|c\| = 11/216 for every labelling |
| F2, m203 | fails: S₂ = −1/24, −1/8 or 0, each plus (19/216)√−3 |
| F2, m129 (Whitehead) | fails: S₂ = −1/32 or 1/96, each plus (7/48)i |
| F3, L12n2208 | not run, as the preregistration requires |

**What the run shows.** With the full flattening, which also meets the longitude conditions, the real part of S₂ still changes with the labelling, by multiples of 1/24. It does the same even on the one-cusp m004 (−1/24 and −1/8). The coefficient of √−3 (or of i) is the same for every labelling, with the flattening and with f = 0, on m004, m203, m129, and also on the three-cusp Borromean complement L6a4 (25/96, checked by `diag_l6a4.py` after the run, as a diagnostic only). The term fᵀB⁻¹Af is rational, so the flattening can move only the real part.

**So the diagnosis was wrong.** On L12n2208 the earlier probe found two different coefficients of √−3 (23/48 and 8681/46656). That can't come from the flattening. It must come from something special to that manifold, such as its four cusps or its triangulation (twelve regular tetrahedra), or from a fault in that probe's code path. Finding it needs a new preregistration. The real part of S₂ is defined here only modulo 1/24, as the first preregistration already allowed.
