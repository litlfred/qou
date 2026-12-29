*On finite linear combinations $\xi = \sum_w c_w(q)\, w$ of words in the generators $\sigma_i$, define the word-length functional*

$$
  E(\xi) = \sum_{w} |c_w(q)| \cdot \ell(w),
$$

*where $\ell(w)$ is the length of $w$, with real $q > 0$, $q \ne 1$. Its value on an element of $H_n(q)$ is its value on the normal form of that element. Write $h = q - q^{-1}$. Then:*

1. ***Only Hecke steps change $E$ on isolated terms.** The Yang--Baxter relation, far commutativity and the other Bokut--Shiao rules preserve coefficients and word lengths. Applied to a term whose old and new words occur in no other term of $\xi$, they leave $E$ unchanged, and the Hecke relation is the only rule that can change $E$ on such a term. When the rewritten word merges with an existing term, $E$ can change under any rule: $\sigma_1\sigma_2\sigma_1 - \sigma_2\sigma_1\sigma_2$ has $E = 6$ and reduces to $0$.*
2. ***Path independence.** Along any reduction path $\xi_0 \to \cdots \to \xi_m$ the step changes sum to $E(\xi_m) - E(\xi_0)$. For every number $n \ge 1$ of generators, every $\xi_0$ has a reduction path that ends at a normal form, and all such paths end at the same one. So the total change along a complete path depends only on $\xi_0$.*
3. ***One Hecke step.** Applied to an isolated monomial $c\,w$ with $w = u\,\sigma_i^2\,v$ of length $\ell$, the replacement of $\sigma_i^2$ by $h\,\sigma_i + 1$ changes $E$ by*

$$
  \bigl(|c|\,|h|\,(\ell - 1) + |c|\,(\ell - 2)\bigr) - |c|\,\ell \;=\; |c|\,\bigl(|h|\,(\ell - 1) - 2\bigr).
$$

   *The sign is not fixed: for $|h|\,(\ell - 1) < 2$ the step lowers $E$.*
4. ***Linear traces satisfy the skein rule.** Over any commutative ring $R$, any $R$-linear functional $\tau$ respecting $u\,\sigma_i^2\,v = h\,u\,\sigma_i\,v + u\,v$ satisfies $\tau(u\,\sigma_i^2\,v) = h\,\tau(u\,\sigma_i\,v) + \tau(u\,v)$. Under the normalised Markov rules $\tau(1) = 1$, $\tau(\sigma_i) = z$, $\tau(\sigma_1\sigma_2) = z^2$ and $\tau(xy) = \tau(yx)$, a single square gives $\tau(\sigma_i^2) = h\,z + 1$, and both $\sigma_1^2\sigma_2$ and the reduced word $\sigma_1\sigma_2\sigma_1$ give $z\,(1 + h\,z)$, whereas the normal-form coefficient sums are $1 + h$ and $1$.*
