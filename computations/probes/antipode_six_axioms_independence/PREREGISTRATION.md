# Preregistration: independence of the six antipode laws on k[G] (bean qou-k4zx, point 1)

Written before the first run. Exact integer/combinatorial arithmetic, no measured value.

Question. `def:frobenius-hopf-substrate` axiom 2 asserts six laws on S: (A1) anti-algebra, (A2) anti-coalgebra,
(A3) S(1)=1, (A4) eps.S=eps, (A5) S^2=id, (A6) lambda.S=lambda. Is each independent of the other five?

Method. Model: k[G] with its Frobenius structure (mu(g,h)=gh, Delta(g)=sum_h gh (x) h^-1, eps=lambda=coefficient of e),
as in `computations/probes/frobenius_hopf_intermediate_axioms_probe.py`. Candidate S: every basis permutation sigma of G
(|G|! candidates). For G in Z2, Z3, Z4, Z2xZ2, Z5, Z6, S3, D4 (order <= 8), record the set of satisfied laws for each sigma.

Predictions (stated now):
1. A4 and A6 coincide on k[G] (eps = lambda), so they cannot be separated by this family: scope-(a), not independence.
2. A3 implies A4 and A6 on basis permutations (sigma(e)=e iff eps.S=eps), so A4/A6 are not independent of A3 here.
3. For A1, A2, A5 a counterexample (sigma satisfying the other five, violating the one) exists for some G; if none exists
   for one of them, that law is redundant on this family (scope-(a): says nothing about other models).
4. Nothing is concluded about independence in general, only on this family.

## Result (run 2026-12-19, `python3 -I probe.py`, output in probe.out.txt)
Groups Z2, Z3, Z4, Z2xZ2, Z5, Z6, S3, D4 (all basis permutations, up to 8! each).
- Prediction 1 held: A4 and A6 are the same condition on k[G]; prediction 2 held: A3 and A4 are the same condition on basis permutations (so A3/A4/A6 are one law on this family; nothing separates them).
- A5 (S^2 = id) is independent: for Z2xZ2, Z5, S3, D4 there are S (2 each) satisfying the other five laws and violating A5. (Re-confirms the 2026-09-14 finding.)
- A1 (anti-algebra) and A2 (anti-coalgebra): on this family no S satisfies the other five and violates either. Scope-(a) only: on k[G] with basis-permutation S each is implied by the other laws; this says nothing about other models and does not show redundancy in the axioms.
- Not settled: independence of A1, A2 and of the A3/A4/A6 group. Needs non-group-algebra models (e.g. Taft/Sweedler algebras) or a Lean derivation; neither attempted here.
