# N15: which average sets the electroweak trace scale (2026-12-12)

Scope: (a), Conditional. N15 stays counted. No measured value enters a statement.

## Literature first
Jones (1987) and Reshetikhin–Turaev define the ribbon trace on a representation V by the quantum trace, whose value on the identity is the quantum dimension d_q(V). None of them fixes a normalising average; the scale 1/dim V is added by hand when a normalised trace is wanted. The Haar functional on O_q(SU(2)) is invariant, but it is a functional on functions on the quantum group, not a rule for averaging the weights of a representation.

## Preregistered question
Among power means M_p of the doublet weights {q, q⁻¹}, does a property the framework already uses single out one p? Properties tested: (i) multiplicativity on V⊗V, (ii) additivity on direct sums, meaning the mean of A⊕B is the dimension-weighted combination of the means.

## Result (illustrative, q₀ = 1.1099785827513808)
(i) M_p(V⊗V) = M_p(V)² holds for every p tested (1, 2, 3). It holds for all p in general, so it does not select.
(ii) Additivity holds for p = 1 (both sides 1.0091005125) and fails for p = 2 (1.0182044 against 1.0181912) and p = 3. So only the arithmetic mean (q+q⁻¹)/2 = [2]_q/2 is linear on the Grothendieck ring K₀.

## Reading
The "which average" choice is the choice that the electroweak trace is a character of the fusion ring (linear on K₀). That is the same premise as the K₀-additivity behind N18, so N15 is a candidate restatement, not a derivation. Nothing is retired; the count is unchanged.

## Not shown
That the electroweak trace must be linear on K₀ rather than only multiplicative. The register's "root-mean-square" wording for [2]_q/2 should be checked against this: (q+q⁻¹)/2 is the arithmetic mean of the weights.
