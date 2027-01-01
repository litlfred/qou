*Let $R$ be an integral domain, $q \in R$ a unit, and $n \ge 2$. Let $H_n(q)$ be the Iwahori--Hecke algebra over $R$ with generators $\sigma_1, \dots, \sigma_{n-1}$ satisfying the braid relations and $\sigma_i^2 = (q - q^{-1})\,\sigma_i + 1$, with standard basis given by [the Hecke standard basis](#prop:hecke-standard-basis). At $q = 1$, sending $\sigma_i \mapsto s_i$ identifies $H_n(1) \cong R[S_n]$, where $s_i$ swaps $i$ and $i+1$. Then:*

1. *$\sigma_i^2 = 1$ if and only if $q = q^{-1}$, that is, $q = 1$ or $q = -1$.*
2. *There are at most two $R$-algebra homomorphisms $H_n(q) \to R$: the **symmetric channel** $\sigma_i \mapsto q$ for all $i$, and the **exclusion channel** $\sigma_i \mapsto -q^{-1}$ for all $i$. Both exist.*
3. *At $q = 1$, the symmetric channel specialises to the trivial character $w \mapsto 1$ of $S_n$, and the exclusion channel specialises to the sign character $w \mapsto \operatorname{sgn}(w)$.*
4. *Placing a braid on $m$ strands beside a braid on $n$ strands induces an $R$-algebra homomorphism $H_m(q) \otimes_R H_n(q) \to H_{m+n}(q)$ whose left and right images commute; at $q = 1$, it agrees with the map $R[S_m] \otimes_R R[S_n] \to R[S_{m+n}]$ induced by $S_m \times S_n \subset S_{m+n}$.*

For $n \ge 3$, $S_n$ also possesses higher-dimensional irreducible representations; this proposition classifies the one-dimensional characters only.
