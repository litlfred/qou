**Proof.** The levels of the filtration are spanned by Wedderburn blocks, and the idempotents of all the blocks add up to $1$. So every element splits into pieces, one in each block, and all the blocks have entered by the top level $m$. Once $T_w$ is known to lie in some level, a least such level exists, is at most $m$, and is unique, because these are properties of the natural numbers.

*The top level is the whole algebra.* By the [definition of the confinement level](#def:confinement-level), $J^\ell(q)$ is the span of the blocks $H_n(q)e_\lambda$ with $E(\lambda, q) \leq E_\ell(q)$, and every block energy is at most the largest listed value $E_m(q)$, so every $e_\lambda$ lies in $J^m(q)$. For $q$ in the generic locus the $e_\lambda$ sum to $1$, hence
$$
  T_w = T_w \cdot 1 = \sum_{\lambda \vdash n} T_w\, e_\lambda ,
$$
a finite sum whose term $T_w e_\lambda$ is a multiple of $e_\lambda$ and so lies in $J^m(q)$. Therefore $T_w \in J^m(q)$; the same argument applies to any element, so $J^m(q) = H_n(q)$. This is `mem_blockFiltration_top`. When the energy values increase, so do the levels (`blockFiltration_mono`).

*A least level, at most $m$.* The set $\{\ell : T_w \in J^\ell(q)\}$ contains $m$, so it is a nonempty set of natural numbers and has a least element $\ell(K, q)$. Since $m$ belongs to the set, $\ell(K, q) \leq m$ (`ConfinementLevel.exists_level_le`).

*Uniqueness.* Two least elements of the same set are each at most the other, so they are equal (`ConfinementLevel.unique`). The three steps together are `confinement_level_exists`. $\square$
