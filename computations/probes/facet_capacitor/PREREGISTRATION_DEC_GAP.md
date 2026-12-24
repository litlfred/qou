# Preregistration: is g fixed by the discrete-exterior-calculus (DEC) dual edge? (issue 12162, written before the run)

Premise D (named): the plate positions are the circumcentres of the two cells sharing the facet (the circumcentric dual of DEC; Hodge star of a 2-form facet = |dual edge| over |facet| times a material constant, arXiv 1704.05145 section 2.1). Then g = distance between the two circumcentres, a geometric quantity.
Assertions (fixed before running):
- G1. For the regular tetrahedral-octahedral honeycomb of edge a: g_to = sqrt(6)/4 a (tet circumradius = tet-oct circumcentre separation), g_tt = sqrt(6)/6 a; facet area A = sqrt(3)/4 a^2; so A/g reproduces C_to = a/sqrt2 and C_tt = 3a/(2 sqrt2) in units of epsilon (exact, sympy).
- G2. epsilon is NOT fixed by D: one datum remains (the Hodge material constant). Trials for a corpus value of epsilon a E0: the 48 of the earlier run are reused; no new ones.
- G3. The hinge cut-off delta of the wedge is NOT fixed by D (the wedge is the two-face limit); stays free.
Pass = G1 exact; G2/G3 reported as free data.
