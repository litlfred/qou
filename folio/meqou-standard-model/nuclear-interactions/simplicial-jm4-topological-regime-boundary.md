Let $R$ be a commutative ring. For a multi-nucleon system of proton count $Z \in \mathbb{N}$, neutron count $N \in \mathbb{N}$, and mass number $A := Z + N$, let $2 E(K_A) := A(A - 1)$ and $24 T(K_A) := A(A - 1)(A - 2)(A - 3)$ denote twice the pair-bond count and twenty-four times the $3$-simplex ($K_4$ tetrahedron) count of the complete $A$-vertex simplicial skeleton $K_A$:

1. (Simplicial $K_4$ tetrahedral cavity threshold on $K_A$.) *For every integer $A \ge 2$,*
   $$
     2 E(K_A) < 2 E(K_4) = 12 \iff A \in \{2, 3\}
     \qquad\text{and}\qquad
     24 T(K_A) = 0 \iff A \in \{2, 3\},
   $$
   *so $K_2$ and $K_3 = \partial\Delta^2$ are the unique multi-nucleon complexes lacking a closed $K_4$ $\alpha$-tetrahedral cavity [@ikeda-takigawa-horiuchi1968].*

2. (Four-row $[k, k, k, k]$ Jucys--Murphy $2k(k - 4)$ factorization and unique $k = 4$ zero-crossing.) *For any $k \in R$, the four-row rectangular Jucys--Murphy symmetric-core quadratic [@wigner1937; @murphy1992; @cherednik1992]*
   $$
     \mathcal{C}_{[k^4]}(k) := 2k(k - 1) - k(0 + 1 + 2 + 3)
   $$
   *factors identically in $R$ as $\mathcal{C}_{[k^4]}(k) = 2k(k - 4)$. Over $\mathbb{Z}$, for every $k \in \mathbb{N}$ this polynomial equals the classical four-row Young-diagram cell-content sum [@gelfand-tsetlin1950; @okounkov-vershik1996]*
   $$
     \sum_{r=0}^{3} \sum_{c=0}^{k-1} (c - r) = \mathcal{C}_{[k^4]}(k) = 2k(k - 4),
   $$
   *and for every positive $\alpha$-multiplicity $k \in \mathbb{Z}_{> 0}$ ($A = 4k$) one has*
   $$
     \mathcal{C}_{[k^4]}(k) < 0 \iff k < 4, \qquad
     \mathcal{C}_{[k^4]}(k) = 0 \iff k = 4, \qquad
     0 < \mathcal{C}_{[k^4]}(k) \iff 4 < k,
   $$
   *with unique positive root $k = 4$ ($A = 16$, four $\alpha$-tetrahedra linked across $\binom{4}{2} = 6 = E(K_4)$ inter-cluster hinges [@ikeda-takigawa-horiuchi1968; @saito1969]).*

3. (Balanced four-row $\mathrm{SU}(4)$ supermultiplet content sign reversal at $A = 16 / 17$.) *For every $A \in \mathbb{N}$, the canonical balanced four-row spin--isospin partition [@wigner1937]*
   $$
     (n_0, n_1, n_2, n_3) := \Bigl(\bigl\lfloor\tfrac{A + 3}{4}\bigr\rfloor,\, \bigl\lfloor\tfrac{A + 2}{4}\bigr\rfloor,\, \bigl\lfloor\tfrac{A + 1}{4}\bigr\rfloor,\, \bigl\lfloor\tfrac{A}{4}\bigr\rfloor\Bigr)
   $$
   *satisfies $n_0 + n_1 + n_2 + n_3 = A$, and twice its total Jucys--Murphy cell-content sum*
   $$
     C_4^{(2)}(A) := n_0(n_0 - 1) + n_1(n_1 - 3) + n_2(n_2 - 5) + n_3(n_3 - 7) = 2 \sum_{r=0}^{3} \sum_{c=0}^{n_r - 1} (c - r)
   $$
   *satisfies $C_4^{(2)}(4k) = 2\,\mathcal{C}_{[k^4]}(k) = 4k(k - 4)$ for all $k \in \mathbb{N}$, together with the global sign dichotomy*
   $$
     C_4^{(2)}(A) \le 0 \iff A \le 16
     \qquad\text{and}\qquad
     0 < C_4^{(2)}(A) \iff 17 \le A,
   $$
   *attaining $C_4^{(2)}(16) = 0$ on the closed $[4, 4, 4, 4]$ quartet diagram and $C_4^{(2)}(17) = 8 > 0$ at the first fifth-column valence entry $[5, 4, 4, 4]$.*

4. (Cutoff-free three-regime topological classification.) *Define the topological phase classifier $\Phi : \mathbb{N} \times \mathbb{N} \to \{\mathsf{OpenFewBody},\, \mathsf{IkedaPolyhedra},\, \mathsf{BulkHoneycomb}\}$ solely through the two algebraic invariants $2 E(K_A)$ and $C_4^{(2)}(A)$ ($A := Z + N$) by assigning $\mathsf{OpenFewBody}$ when $2 E(K_A) < 2 E(K_4)$, $\mathsf{IkedaPolyhedra}$ when $2 E(K_4) \le 2 E(K_A)$ and $C_4^{(2)}(A) \le 0$, and $\mathsf{BulkHoneycomb}$ when $0 < C_4^{(2)}(A)$. Then $\Phi(Z, N) = \Phi(N, Z)$ and $\Phi(Z + 1, N) = \Phi(Z, N + 1)$ for all $Z, N \in \mathbb{N}$, and for every multi-nucleon pair with $Z + N \ge 2$:*
   $$
   \begin{aligned}
     \Phi(Z, N) = \mathsf{OpenFewBody} &\iff Z + N \in \{2, 3\}, \\
     \Phi(Z, N) = \mathsf{IkedaPolyhedra} &\iff 4 \le Z + N \le 16, \\
     \Phi(Z, N) = \mathsf{BulkHoneycomb} &\iff 17 \le Z + N.
   \end{aligned}
   $$
