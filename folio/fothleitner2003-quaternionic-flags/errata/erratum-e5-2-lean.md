Let $n\ge3$ and $p<q\le n$, and let $f\colon\mathrm{Sp}(2)\to\mathrm{Sp}(n)$ be the embedding in the rows and columns $p,q$. The paper takes $q=p+1$. Translate $\kappa$ from the right to the identity, so that $\kappa(g)$ becomes $\mathrm{Ad}_g\Lambda-\Lambda$, and write $\omega_{rs}$ for the term of $\Lambda$ that belongs to $r<s$. Since $f_*\omega_{12}=\omega_{pq}$ and $f_*\mathrm{Ad}_A=\mathrm{Ad}_{f(A)}f_*$,
$$
\kappa(f(A))-f_*\kappa(A)=\mathrm{Ad}_{f(A)}(\Lambda-\omega_{pq})-(\Lambda-\omega_{pq})
$$
for every $A$ (`kappaR_extG`).

**Reduction to $n=3$.** Choose a third index $t$. Restriction of a matrix to the three rows and columns $p,q,t$ sends $\Lambda$ of $\mathrm{Sp}(n)$ to $\Lambda$ of $\mathrm{Sp}(3)$, because it kills every $\omega_{rs}$ with an index outside, and it commutes with $\mathrm{Ad}_g$ for $g$ in the block subgroup (`map_comp_Lam`, `comp_Ad`). So if $f$ respects $\kappa$ at $A$, then so does the embedding of $\mathrm{Sp}(2)$ in $\mathrm{Sp}(3)$ in the corresponding two rows (`respects_of_comp`).

**The case $n=3$.** Let $A$ be the real matrix with rows $(c,-s)$ and $(s,c)$, $c^2+s^2=1$. For the rows $1,2$ the difference is $\mathrm{Ad}_{f(A)}(\omega_{13}+\omega_{23})-(\omega_{13}+\omega_{23})$. Its coefficient at $E^{2,3}\wedge S_i^{1,3}\wedge S_j^{1,3}\wedge S_k^{1,3}$ is $c^3s-cs^3=cs(c^2-s^2)$: the term $c^3s$ comes from $\omega_{13}$ and $-cs^3$ from $\omega_{23}$. For the rows $2,3$ the same number is the coefficient at $E^{1,3}\wedge S_i^{1,2}\wedge S_j^{1,2}\wedge S_k^{1,2}$. For the rows $1,3$ the coefficient at $E^{2,3}\wedge S_i^{1,2}\wedge S_j^{1,2}\wedge S_k^{1,2}$ is $-cs(c^2+s^2)$ (`not_respects_01`, `not_respects_12`, `not_respects_02`; Lean counts rows from $0$). At $c=3/5$, $s=4/5$ none of these is zero.

**The pair in Lean.** As printed, `lemma_5_5_as_printed` states $\kappa(f(A))=f_*\kappa(A)$ for every $A\in\mathrm{Sp}(2)$, and is kept with `sorry` and its citation. Corrected, `lemma_5_5_false` proves that this fails for every $n\ge3$ and every pair of rows.
