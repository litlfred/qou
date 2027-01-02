The Gröbner--Shirshov basis theory gives a stronger result than uniqueness: both the Markov trace of a nuclear braid word and the $\ell^1$ word-length norm of its normal form are computed with no reduction-path dependence. The invariance holds for a fixed word; it does not say that the word selected for a :refterm[nucleus]{#stable-nucleus} is independent of the order in which it was assembled.

Define the word-length functional on finite linear combinations of words in the generators by

$$
  E(\xi) = \sum_{w} |c_w(q)| \cdot \ell(w)
$$

where $\xi = \sum_{w} c_w(q)\,w$, the sums run over all words, and $\ell(w)$ is the word length. Its value on an element of $H_A(q)$ is its value on the normal form of that element. Then:

1. **Only Hecke reductions change $E$ on isolated terms.** The Yang--Baxter relation, far commutativity, and the other Bokut--Shiao rules preserve coefficients and word lengths. Applied to a term whose old and new words occur in no other term of $\xi$, they leave $E$ unchanged, and the Hecke relation is the only generator that can change $E$ on such a term. When the rewritten word merges with an existing term, $E$ can change under any rule: $\sigma_1\sigma_2\sigma_1 - \sigma_2\sigma_1\sigma_2$ has $E = 6$ and reduces to $0$.
2. **Telescoping path independence.** Along any reduction path $\xi_0 \to \xi_1 \to \cdots \to \xi_m$ the step changes sum to $E(\xi_m) - E(\xi_0)$. For real $q > 0$ with $q \ne 1$ and any number $n \geq 1$ of generators, every $\xi_0$ has a reduction path that ends at a normal form, and all such paths end at the same one, because the Hecke, far-commutativity and Bokut--Shiao rules together are a [Gröbner--Shirshov basis](#meqou-geometry-and-mass:prop:nuclear-groebner-reduction). So the total change along a complete path depends only on $\xi_0$.
3. **Single-step word-length change.** Let $h = q - q^{-1}$. Applied to an isolated monomial $c\,w$ with $w = u\,\sigma_i\sigma_i\,v$ of length $\ell$, the replacement of $\sigma_i^2$ by $h\,\sigma_i + 1$ changes $E$ by

$$
  \bigl(|c|\,|h|\,(\ell - 1) + |c|\,(\ell - 2)\bigr) - |c|\,\ell \;=\; |c|\,\bigl(|h|\,(\ell - 1) - 2\bigr).
$$

The sign is not fixed: for $|h|\,(\ell - 1) < 2$ the step lowers $E$.
4. **Hecke skein invariance of linear traces.** Over any commutative ring $R$, any $R$-linear functional $\tau \colon H_n(R, q) \to R$ respecting $u\,\sigma_i^2\,v = h\,u\,\sigma_i\,v + u\,v$ satisfies $\tau(u\,\sigma_i^2\,v) = h\,\tau(u\,\sigma_i\,v) + \tau(u\,v)$. Under the normalised Markov rules $\tau(1) = 1$, $\tau(\sigma_i) = z$, $\tau(\sigma_1\sigma_2) = z^2$ and $\tau(xy) = \tau(yx)$, a single square evaluates to $\tau(\sigma_i^2) = h\,z + 1$, and both $\sigma_1^2\sigma_2$ and the cyclically conjugate reduced word $\sigma_1\sigma_2\sigma_1$ evaluate to $\tau(\sigma_1\sigma_2\sigma_1) = z\,(1 + h\,z)$, whereas the normal-form coefficient sums are $1 + h$ and $1$.

5. **β decay in the short typed-crossing model.** In $H_3(q)$ take the short-model nucleon normal forms $p = \sigma_1\sigma_2 - (h/2)\,\sigma_1$ and $n = \sigma_1\sigma_2 - h\,\sigma_1 - (h/2)\,\sigma_2 + h^2/2$. Then

$$
  E(p) - E(n) = -|h|,
$$

so for $q > 1$ the daughter :refterm[proton]{#categorical-proton} has the lower word-length norm.

The archimedean side of $E$ and the other typed-crossing models are discussed in [Scope of the word-length functional](#rem:groebner-shirshov-energy-scope).
