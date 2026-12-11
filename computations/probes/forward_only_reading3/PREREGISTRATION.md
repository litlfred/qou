# Preregistration: is forward-only forced by the knot-operator ILP's feasibility (reading 3)? (qou-jn4w; owner hypothesis 20:49Z). Pushed before running.

The ILP in the corpus (computations/qbeta/qbeta_knot_operator_ilp_ohara_cost_probe.py): x_K in {0,1}, exactly one
knot operator fires, constraint = reading-3 feasibility of the dressed element (Frobenius positivity chi_lambda >= 0
on blocks with y_lambda > 0 under convention D), objective O'Hara energy. I read the owner's "ILP at the tetrahedron"
as this program. Port/contact budget is not an ILP in the corpus search (the contact budget is a counting rule).
Test: in the 2-dim H_3 block (the reading-3 block used by PR 12129, same matrices s1, s2 at the proton q0, 50 digits),
the tetrahedron/photon vertex V = s1 s2^-1 and its powers V^m, m = 1..6 (forward, positive-crossing orientation) versus the
time-reversed operator R^m, R = all crossings inverted = s1^-1 s2 (the antiparticle map, owner ruling 2026-12-03).
Feasible iff trace >= 0 (reading 3 on that block). Hypothesis "backward is forced out" is SUPPORTED iff at some m the forward
operator is feasible and the reversed is not; it is REFUTED iff the pass pattern is identical (backward equally feasible).
6 comparisons, one pattern outcome. Nothing wired; scope (a)/(b) only. Caveat fixed now: the 2-dim block alone is only part
of reading 3 (the 3-dim and 1-dim blocks are not tested here).
