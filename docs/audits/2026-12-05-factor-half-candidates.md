# Candidates for the factor 1/2 in the two-field Dirac l.s (qou-jn4w)

Preregistration: computations/probes/factor_half_candidates/PREREGISTRATION.md (pushed before running; 3 candidates, rule: a hit is only a candidate, never a selection). Probe: factor_half_probe.py, sympy exact. Context: the two-field Dirac coupling gives kappa = q - 1, twice the corpus premise (q0 - 1)/2.

| candidate | exact result | hit? |
|---|---|---|
| C1 one-orientation Reeb, P = (1 + beta)/2 | The whole D'^2 residual is not half the unprojected cross term (probe test false for both "half" and "full"). The projected Reeb term -i b m alpha.r P equals half of the beta part plus half of a bare alpha.r part; the beta part carries sigma.L at half strength, but the bare part is anti-Hermitian: the projected term is NOT Hermitian (checked exactly; the unprojected term is). So the sigma.L coefficient is 1/2 only at the price of a non-Hermitian operator | no (halves the coefficient but breaks Hermiticity) |
| C2 spin-1/2 against orbital averaging | degeneracy-weighted mean of l.s over j = l +- 1/2 is 0 (centroid conservation); unweighted mean is -1/4, ratio to the doublet gap -1/(4l + 2), l-dependent | no |
| C3 average of chiral signs b to +-b | cross term is linear in b, its average is 0 | no |

Result: no candidate supplies a Hermitian factor 1/2. Scope (a) for these three mechanisms. The only half-factor found (C1) needs an operator that is not self-adjoint, so it is excluded as a source; I did not try a Hermitian symmetrization of it (that would be a fourth, unpreregistered candidate). The factor 2 between kappa = q - 1 and the premise stays underived.

## C4 Hermitian symmetrization (4th candidate, preregistered in PREREGISTRATION-C4.md before running)
V_H = (V + V^dagger)/2 is Hermitian and equals exactly (1/2)(-i b m alpha.r beta) (sympy, both checks true). So C4 hits, and the hit is by construction: it is the substitution b -> b/2. It restates the factor rather than deriving it. It counts toward the premise only if the corpus supplies an operator that selects one orientation and is then symmetrized; none is found. With four candidates listed, one by-construction hit is not a selection.

## Conclusion of the arc (scope a)
The corpus premise C = -(q0 - 1) (kappa = (q0 - 1)/2 = 0.0550) is exactly half the coupling of the corpus's own two-field Dirac operator in kinetic normalization (kappa = q - 1 = 0.110, about 1.4 times the top of the Nilsson window). The factor 2 is underived: four preregistered candidates, none a derivation. A different knot per edge row or per closure (fold-chain, cell-geometry rules R1 to R4) does not mark the closures.
