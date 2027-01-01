*Let $K$ be an atom word ([atom](#def:atom-word)) and let $T_K \in H_{n(K)}(q)$ be its element in the Hecke algebra. The atom $K$ is **:defterm[stable at $q$]{#stable-atom}** if and only if its Markov--Frobenius pairing with every reduced-word generator $T_v$ ($v \in S_{n(K)}$) is non-negative:*

$$
  \mathrm{tr}_M(T_v \, T_K) \;\geq\; 0
  \qquad \text{for every } v \in S_{n(K)},
$$

*equivalently, writing $T_K = \sum_{w \in S_{n(K)}} x_w \, T_w$ and $\mathrm{G}_{vw}(q) = \mathrm{tr}_M(T_v T_w)$, every entry of $\sum_{w} \mathrm{G}_{vw}(q)\,x_w$ is non-negative; that is, $T_K$ is :refterm[LP-stable]{#lp-stable} ([LP-stable](#def:lp-stable)), with the definition read on $H_{n(K)}(q)$ in place of $H_3(q)$. This is the test that the [categorical proton](#prop:categorical-proton-exists) satisfies for $1 < q \le q^*$.*
