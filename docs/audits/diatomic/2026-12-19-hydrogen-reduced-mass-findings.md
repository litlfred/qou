<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# Reduced-mass correction: findings (bean qou-zf1b)

Preregistration: `2026-12-19-hydrogen-reduced-mass-preregistration.md` (committed before the factor was applied). Output: `computations/probes/hydrogen_reduced_mass_scored.json`. Scope (a); nothing wired.

Factor 1 + m_e/m_p = 1.000544617 (corpus pin m_p/m_e = 1836.152673426).
- P1 pass: the largest absolute error over the 18 shells fell from 0.0551 percent to 0.0067 percent.
- P2 pass: the spread of errors (max - min) is 0.0074 percent before and after, as a constant factor must leave it.
- The residual runs from -0.0007 to +0.0067 percent, mean +0.0030 percent. NIST's tabulated f carry five significant figures (rounding of order 0.001 percent for the larger values and more for the small ones), so the remaining few thousandths of a percent are not resolved by this data; I make no claim beyond that.

So the near-constant offset is the finite nuclear mass. Note the preregistration corrects the coordinator's shorthand f proportional to mu/m_e: the radius scaling inverts it, giving f proportional to m_e/mu, which also has the sign the data show. m_p/m_e is a measured-value input at the comparison boundary, as for every pinned ratio, not a derived one.
