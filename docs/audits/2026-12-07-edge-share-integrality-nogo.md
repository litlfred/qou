# The bulk edge share 1/2 is not an integral trace value (scope-(b) no-go for the jump; nothing wired)

Date 2026-12-07. Preregistered first, in its own commit: `computations/probes/edge_share_integrality_nogo/PREREGISTRATION.md`. Probe and witness in the same directory (sympy, exact; no AME input, no measured value). Lean: `folio/quantum-observable-universe/lean/QOU/Core/HalfNotIntegralTraceValue.lean`. Follows PRs 12425 (class `OneCellEdgeShareRule`), 12515, 12539 (level average), 12352 (q^2 is one kink) and the negative routes of PRs 12286 to 12494, none of which is retested.

## Literature first
- Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. Math. 126 (1987): the Ocneanu trace on the Hecke tower is fixed by one weight z, and its values on integral elements are Laurent polynomials in q divided by powers of that weight's denominator. With z = z_D = q^3/(q^2+1) the only denominators are powers of q and of q^2 + 1.
- Morrison, *A formula for the Jones-Wenzl projections* (2017), and *On the coefficients in the Jones-Wenzl idempotent* (arXiv 2406.06333): the coefficients of the Jones-Wenzl projector are ratios of products of quantum integers [n]_q.
- Brannan and Collins, *Dual bases in Temperley-Lieb algebras, quantum groups, and a question of Jones* (Quantum Topol., arXiv 1608.03885): Gram-matrix inverses in TL, again with quantum-integer (Chebyshev) denominators.
- Atiyah and Macdonald, ch. 3 (localisation) and Gauss's lemma: the only tools the proof uses.
No source states a cell-count share rule; none was found that produces a q-independent non-integer constant from trace data. The corpus audits re-read are the twelve listed in `2026-12-06-edge-share-final-derivation-attempt.md`.

## The no-go
Let S be the integer polynomials with leading coefficient +1 or -1 and R = Z[q, q^-1][S^-1], a subring of Q(q). Every [n]_q, q^2 + 1, q - q^-1 and every product of these is, up to a power of q, in S. So every trace value named above, every Jones-Wenzl coefficient, z_D, tau(e) = 1/[2], ptr(sigma) = q^2 and every product, sum or difference of them lies in R.

**Theorem.** R ∩ Q = Z. In particular 1/2 is not in R, and the jump z_D - 1/2 = (q-1)(2q^2+q+1)/(2(q^2+1)) is not in R.
*Proof.* If a/m in lowest terms with m >= 2 is in R, then after clearing denominators q^k s · a = m f for some s in S and f in Z[q]. A prime p dividing m divides every coefficient of the right side, so it divides the leading coefficient of the left side, which is ±a, coprime to m. Contradiction. Lean proves the case a = 1 (the values 1/m, which include the bulk share 1/2) after clearing denominators: a polynomial with unit leading coefficient is never C m · f for a non-unit integer m (`ne_C_mul_of_isUnit_leadingCoeff`), with the case m = 2 and the z_D denominator spelled out (`half_ne_zD_denom_value`). The cross-multiplication from R to that statement is not formalised.

**Consequence (scope b).** No rule whose value on bulk edges is, identically in q, a trace value of integral TL / Hecke elements with Markov weight z_D or quantum-integer normalisation can give the bulk share 1/2. A derivation of the jump from 1/2 to z_D must contain a division by a classical count: a number of cells, levels, chiralities or paths. That is why every trace-only route (Markov steps, kinks, Y-Delta, impedance, cycle rank, state sums) returned z_D-type values and never the bulk 1/2, and why the routes that came near (the 12539 level average (z_D + z_D^2)/2, the Stokes walk min(1, 2/t), the clamped sharing 1/t) all divide by a count.

## Probe (P1, P2)
The membership test (Gauss lemma: reduced N/D is in R iff content(D) = 1 and |LC(D)| = 1) agrees with every prediction. In R: z_D, 1/[2], z_D^2, the two H_2 idempotent weights q^2/(1+q^2) and 1/(1+q^2), [2] z_D/[3], ptr(sigma), z_D/tau(e) = q^2, z_D(q) z_D(1/q), 1/(q - q^-1). Not in R: (z_D + z_D^2)/2, the TL_3 Hilbert-weighted level average (1 + 2 z_D + 2 z_D^2)/5, 2/3, 1/2 and the jump. The stop rule (a trace-only candidate equal to 1/2) did not trigger. Strengthening recorded after the preregistration: the preregistration claimed 1/2 only; the theorem covers every non-integer rational (R ∩ Q = Z), and the probe's /5 and 2/3 rows confirm it.

## What this does not exclude
- Rules with an explicit classical count. The sharpest form the no-go leaves: 1/2 = (a + b)/2 with a, b in R forces a + b = 1, a partition of unity in R. The H_2 idempotent weights q^2/(1+q^2) + 1/(1+q^2) = 1 are one, so "an edge in two cells takes the mean of the two idempotent weights" gives 1/2 exactly; but the one-cell value is then not z_D = q · q^2/(1+q^2) without a further factor q. Not tested, not preregistered; recorded as the next lead.
- Unitary normalisations with square roots (outside R).
- Pointwise coincidences at the fixed value q0: the theorem is an identity in q; it says nothing about a single algebraic q0, and q0 is not assumed transcendental.
- The facet-capacitor scale eps (bean qou-fcep): untouched here.

## Verdict
Scope (b) no-go, exact: the bulk share 1/2 cannot be derived from trace values and quantum integers alone, so the jump needs a classical counting step. The Conditional row `binding_one_cell_edge_share` and its class `OneCellEdgeShareRule` are unchanged; nothing is wired, no number moves, no measured value is used.

## Addendum: the idempotent-pair lead, tested (scope a, negative)
Preregistered in its own commit: `computations/probes/edge_share_idempotent_pair/PREREGISTRATION.md`; probe and witness in the same directory (mpmath 30 dps; reads the edge buckets of PR 12539, so merge 12539 first). Reading I1: an edge in two or more tetrahedra carries the mean of the H_2 idempotent weights, (p + (1-p))/2 = 1/2 with p = q^2/(1+q^2); an edge in at most one carries p. Exact: z_D = q p, so I1 is the wired L1 rule with one factor q (half the kink q^2 of PR 12352) removed from unshared edges.

| arm (one-cell share; bulk 1/2) | one-cell value at q0 | mean / weighted error, 2542 nuclides | heavy A>=60 mean / weighted |
|---|---|---|---|
| L1 control, z_D | 0.6127 | 2.906 / 2.139 % (reproduced) | 1.921 / 1.953 % |
| I1, p | 0.5520 | 4.100 / 2.763 % | 2.925 / 2.479 % |
| I1m decoy, 1 - p | 0.4480 | 8.437 / 6.829 % | 7.153 / 6.483 % |

I1 misses the preregistered bar (weighted within 0.10 points of L1) by 0.62 points; prediction held. So the idempotent pair supplies the bulk 1/2 as an exact classical mean of a partition of unity in R, but not the one-cell value: the gap is now exactly one factor q on unshared edges. No corpus object found here supplies a half-kink q; that is the sharpest remaining question. Nothing wired.
