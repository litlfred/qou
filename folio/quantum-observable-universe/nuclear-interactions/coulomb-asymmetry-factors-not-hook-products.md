*Let $[n]_q$ be the balanced quantum integers in $\mathbb{Z}[q, q^{-1}]$ and put $C(q) = (q - q^{-1})[6]_q$ and $S(q) = 3[2]_q[7]_q$, the factors assigned to $a_C$ and $a_A$ in [the stability-line proposition](#prop:beta-stability).*

1. *$C(q) = q^6 - q^{-6}$ and $[2]_q[7]_q = [8]_q + [6]_q$.*
2. *Neither $C(q)$ nor $S(q)$ is a product $\prod_{x \in \lambda} [h(x)]_q$ over the hook lengths $h(x)$ of a Young diagram $\lambda$.*

Products of hook quantum integers are the denominators of the $q$-analogues of the dimensions of Hecke blocks (generic and fake degrees), so they would be the first place to look for a representation-theoretic source of the two coefficients. Item 2 closes that route for a single block. The coefficients stay assigned, not derived, as the scope note of the stability-line proposition says.

> **Scope.** A sum over several blocks, or a quotient of such products, is not excluded. The asymmetry coefficient also depends on a normalisation. If the energy is written $a_A(N - Z)^2/A$, the ratio $c$ in the stability line satisfies $2a_A c = a_C$. If the same coefficient $a_A$ is used with $(N - Z)^2/(4A)$, the ratio satisfies $a_A c' = 2a_C$, so $a_A(c' - 4c) = 0$. A derivation has to fix the normalisation together with the coefficient. The Lean class `CoulombAsymmetryQIntegerPremise` asks for two functions equal to $C$ and $S$ and a choice between two normalisations. It does not ask where they come from, and no instance is given.
