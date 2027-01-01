Let $Y_1, \dots, Y_n$ be [Hecke strands](#def:hecke-strand) over a :refterm[commutative ring]{#meqou-annexes:commutative-ring} $R$, with parameters $r_i$ and $q_i$. The crossing of $Y_i$ with itself has the factor $c_i = -r_i q_i^{-1}$ on antisymmetric states. Its other factor is $-t_i c_i$, where
$$
  t_i \;=\; q_i^{\,2} \;\in\; R^\times
$$
is the **:defterm[crossing ratio]{#crossing-ratio}** of $Y_i$. The strands are **:defterm[coherent]{#coherent-strands}** if $t_1 = \dots = t_n$.

**In geometric terms.** The $n$ ratios are one ring map $\mathbb{Z}[t_1^{\pm 1}, \dots, t_n^{\pm 1}] \to R$, that is, a map
$$
  (t_1, \dots, t_n) \colon \operatorname{Spec} R \longrightarrow \mathbb{G}_m^{\,n} .
$$
The strands are coherent exactly when this map lands in the diagonal $\mathbb{G}_m \subset \mathbb{G}_m^{\,n}$. Then their ratios are pulled back from the single $t$ of $\mathbb{Z}[t^{\pm 1}]$.

**What it says about braids.** The rescaled crossing $S_i = -c_i^{-1} \beta_{Y_i, Y_i}$ satisfies $(S_i - t_i)(S_i + 1) = 0$. So the braids on $Y_i^{\otimes m}$ act through the :refterm[Iwahori–Hecke algebra]{#meqou-annexes:hecke-algebra} $H_m(t_i)$, up to the power of $-c_i$ that counts crossings. For coherent strands it is the same algebra $H_m(t)$ for every $i$. The scales $c_i$ may differ.

Nothing in the definition of a [quantum universe](#def:quantum-universe) or of a [quantum observable universe](#def:quantum-observable-universe) asks its strands to be coherent. In general each strand has a ratio of its own, and the point of $\mathbb{G}_m^{\,n}$ is arbitrary. Coherence is a further condition on chosen strands.
