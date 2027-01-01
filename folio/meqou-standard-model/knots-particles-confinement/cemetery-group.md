*Let $H_n(R, q)$ be the Iwahori–Hecke algebra over a field $R$ and let $\mathcal{K}_n$ denote the category of finite-dimensional graded modules over the Khovanov–Lauda–Rouquier algebra whose cyclotomic quotient is $H_n(R, q)$. Each such module splits as $M = \bigoplus_{\boldsymbol{i}} e(\boldsymbol{i}) M$ over the residue sequences $\boldsymbol{i} = (i_1, \ldots, i_n)$. The fibre functor $\tau$ acts as decategorification by graded Euler characteristic. For a graded vector space $V = \bigoplus_{d \in \mathbb{Z}} V_d$,*

$$
  \tau(V) \;:=\; \sum_{d \in \mathbb{Z}} (-1)^d \dim_R V_d \;\in\; R.
$$

*The :defterm[cemetery group]{#cemetery-group} of $H_n(R, q)$ is the full subcategory of modules that $\tau$ annihilates on every residue sequence,*

$$
  \mathcal{Z}_n \;:=\; \{\, M \in \mathcal{K}_n : \tau\bigl(e(\boldsymbol{i}) M\bigr) = 0 \text{ for every residue sequence } \boldsymbol{i} \,\}.
$$

*Every $M \in \mathcal{Z}_n$ has $\tau(M) = \sum_{\boldsymbol{i}} \tau(e(\boldsymbol{i}) M) = 0$. The subcategory is closed under direct sums, extensions and grading shifts, but not under direct summands, so it is not a Serre subcategory: for a one-dimensional module $L$, the sum $L \oplus L\langle 1 \rangle$ lies in $\mathcal{Z}_n$ while $\tau(L) = 1$.*
