# N64 preregistration 6: every rank-4 point group (T16)

Written 2026-12-13, before the test ran. Issue #14178, PR #14183. Asked by the owner ("explore all").

The candidate 4D point groups that act irreducibly on vectors include the Weyl groups of the
rank-4 irreducible root systems: A₄ (`S₅`, order 120), B₄ = C₄ (hypercubic, 384), D₄ (even sign
changes and permutations, 192) and F₄ (the 24-cell group, 1152). Literature: Chevalley's theorem
gives the invariant ring as a polynomial ring with generator degrees A₄ {2,3,4,5}, B₄ {2,4,6,8},
D₄ {2,4,4,6}, F₄ {2,6,8,12} (Humphreys, *Reflection Groups and Coxeter Groups*, §3.7). The
body-centred hypercubic (F₄-symmetric) lattice was proposed for better rotation symmetry by
Celmaster (Phys. Rev. D 26, 1982).

**T16.** Exact Reynolds averaging (sympy, rationals) of degree-2 and degree-4 monomials.
Predictions from the generator degrees: degree-2 dimension 1 for all four (isotropy). Degree-4
dimension A₄ 2, B₄ 2, D₄ 3, F₄ **1**. So D₄ has more `k⁴` anisotropy than the hypercubic group,
and F₄ is rotation-invariant through `k⁴`, first broken at `k⁶`.

No measured value enters.
