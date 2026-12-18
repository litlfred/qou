# Preregistration: Stokes holonomy-area test for the bound-state crossing number (3A network)

Written before the run. Scope (a) if negative; nothing wired; Conditional.

Lead (owner, 2026-12-12): is the missing length-fixing input in non-abelian Stokes / the integral over A?

Definition used. By the simplicial non-abelian 2-Stokes block (`shaped-tetrahedra-qsc-and-nonabelian-stokes`)
the holonomy around a loop is the ordered product of facet holonomies, so a loop enclosing area
(number of facets) A_f carries the Hecke trace of sigma^{A_f} with unsigned holonomy step q per crossing
(owner ruling 2026-12-03). So the area-law factor is W(A_f) = a q^{A_f} + b (-q^{-1})^{A_f}, with the
single-generator weights a = (q^4+q^2+1)/(q^2+1)^2, b = q^2/(q^2+1)^2 (convention D, a+b=1, both > 0),
which do not depend on the strand count n. Area A_f is the volume proxy (the crossing-number map).

Bound condition: A_f (W(A_f+1) - W(A_f)) + N W(A_f) = 0 with N = 3A strands (HeckeGibbsVolumeFactor.lean).
Scored: N = 6, 9, 12; A_f real in [0, 60], sign changes of F counted on the integer grid and on a real grid.
P1: a root exists only if b(-1/q)^{A_f} can beat a q^{A_f}; since q > 1/q, |b q^{-A_f}| < a q^{A_f}
for all A_f >= 0, so F has no root. (Lean: second channel is present, but dominated.)
P2: if no root, no length follows from this map. A length would additionally need an area unit, which is
the same unfixed datum.

## Result (scope a negative)
N = 6, 9, 12: F(A_f) > 0 on the integer grid 0..60 (minimum 4.19, 6.03, 7.87 at the proton pin); no root.
P1 holds. With a = 0.7527, b = 0.2473 the antisymmetric channel is present but always dominated by
a q^{A_f} since q > 1/q. So the Stokes area-law holonomy with unsigned step q supplies no bound state, and
the area unit would be a further free datum. Not excluded: a Stokes area with signed or framed holonomy,
or non-abelian ordering corrections from the U_3 Steinberg wall (not tested).
