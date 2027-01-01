*Let $R$ be a commutative ring in which $q$ and $[2]_q = q + q^{-1}$ are invertible, and let $\sigma_1, \sigma_3, \sigma_5$ be three pairwise-commuting elements of a commutative $R$-algebra, each satisfying the Hecke relation $\sigma^2 = (q - q^{-1})\sigma + 1$. Write $e^{s}(\sigma) = (\sigma + q^{-1})/[2]_q$ (the symmetric idempotent, eigenvalue $q$) and $e^{a}(\sigma) = (q - \sigma)/[2]_q$ (the antisymmetric idempotent, eigenvalue $-q^{-1}$), and for $\epsilon_1, \epsilon_2, \epsilon_3 \in \{s, a\}$ set*

$$
  E(\epsilon_1, \epsilon_2, \epsilon_3) \;:=\; e^{\epsilon_1}(\sigma_1)\, e^{\epsilon_2}(\sigma_3)\, e^{\epsilon_3}(\sigma_5).
$$

*Then:*

1. *(Disjoint strand pairs.) The strand pairs $\{1,2\}, \{3,4\}, \{5,6\}$ on which $\sigma_1, \sigma_3, \sigma_5$ act are pairwise disjoint and their union is $\{1, \dots, 6\}$.*
2. *(Pure-pattern idempotents.) The eight elements $E(\epsilon_1, \epsilon_2, \epsilon_3)$ are idempotent and pairwise orthogonal, and their sum is $1$.*
3. *(Six-pattern decomposition.) The six patterns other than $(s,s,s)$ and $(a,a,a)$ satisfy*
   $$
     \sum_{(\epsilon_1, \epsilon_2, \epsilon_3) \neq (s,s,s),\,(a,a,a)} E(\epsilon_1, \epsilon_2, \epsilon_3) \;=\; 1 - E(s,s,s) - E(a,a,a).
   $$
4. *(Closure invariants of the carrier powers.) For $k = 2, 3, 4$, the word $\sigma^{2k}$ in the :refterm[braid group]{#braid-group} $B_2$ of a single strand pair induces the identity permutation of the strand endpoints, so its closure has two components, and its writhe is $2k$.*
5. *(Tableau multiplicities.) For a standard tableau $T$ with six cells and $k \in \{1, 3, 5\}$, let $d_k = c(T, k{+}1) - c(T, k)$ be the axial distance of [the seminormal form](#prop:hoefsmit-seminormal-form). The entries $k$ and $k+1$ of $T$ cannot be exchanged exactly when $d_k = 1$ (same row) or $d_k = -1$ (same column). This holds for all three $k$ for exactly $20$ tableaux $T$. Writing $s$ for $d_k = 1$ and $a$ for $d_k = -1$, the patterns of $(d_1, d_3, d_5)$ occur with multiplicities*

   | $(s,s,s)$ | $(a,s,s)$ | $(s,a,s)$ | $(s,s,a)$ | $(a,a,s)$ | $(a,s,a)$ | $(s,a,a)$ | $(a,a,a)$ |
   |---|---|---|---|---|---|---|---|
   | $4$ | $2$ | $1$ | $3$ | $3$ | $1$ | $2$ | $4$ |

In the seminormal form $\sigma_k$ acts on the basis vector $v_T$ of such a tableau by the scalar $q$ when $d_k = 1$ and by $-q^{-1}$ when $d_k = -1$. So item 5 counts the basis vectors on which all three elements act diagonally, by the pure pattern $E(\epsilon_1, \epsilon_2, \epsilon_3)$ that fixes them.

The naming of the six patterns and of the carrier powers $\sigma_1^4, \sigma_3^6, \sigma_5^8$ as the electroweak carriers $W, Z, H$, together with the minimality of $n = 6$, the interface-knot refinement, the dimension-collapse resolution, the Plancherel-weight special case and the $N_v$ implication, is collected in
[the Hoefsmit cell-content context](#meqou-standard-model:rem:hoefsmit-ew-cell-content-context).
