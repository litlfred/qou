*Let $K$ be an atom word ([atom](#def:atom-word)) and let $T_K \in H_{n(K)}(q)$ be its element. Write it in the normal-form basis,*

$$
  T_K \;=\; \sum_{w \in S_{n(K)}} x_w \, T_w ,
$$

*and let $\mathrm{G}(q)$ be the Gram matrix $\mathrm{G}_{vw} = \mathrm{tr}_M(T_v T_w)$ of the Markov trace. The coefficient vector $x(K, q) = (x_w)_w$ is determined by $T_K$. The atom $K$ is **:defterm[stable at $q$]{#stable-atom}** if and only if*

$$
  \mathrm{G}(q) \, x(K, q) \;\geq\; 0
  \quad\text{coordinatewise,}
$$

*that is, if and only if $T_K$ is :refterm[LP-stable]{#meqou-geometry-and-mass:lp-stable} ([LP-stable](#meqou-geometry-and-mass:def:lp-stable)), with the definition read on $H_{n(K)}(q)$ in place of $H_3(q)$. This is the test that the [categorical proton](#prop:categorical-proton-exists) satisfies for $1 < q \le q^*$.*
