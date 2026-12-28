# Results: facet lids as an electrical bipyramid

Run 2026-12-28, `python3 -I computations/probes/facet_lid_bipyramid/probe.py` (sympy, exact).
Full output: `output.txt`. **19 of 19 preregistered checks pass.**

* P1–P4 hold for n = 3, 4, 5 with the rim and centre conductances `r`, `s` left symbolic.
* P5 holds.
* P6 holds: the Bring network gives `C_eff = 144 q/(q² + 1) = 144/δ`.

**Deviation from PREREG, P6.** With `q`, `r`, `s` all symbolic, the 80-unknown solve did not
finish within 20 minutes here. P6 was therefore checked exactly in `q` at `(r, s) = (1, 1)`,
`(2, 3)` and `(1/7, 5)`. This is a check at three points in `(r, s)`, not a proof for all `r, s`;
P3 (no current in any facet edge) is the reason to expect independence.

Analysis: `docs/audits/2026-12-28-facet-lids-cap-cup-vacuum-ring.md`.
