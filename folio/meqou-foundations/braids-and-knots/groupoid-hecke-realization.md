*For every topological state $X$ of the [gauge action groupoid](#def:gauge-action-groupoid) $\mathbf{G}$, there exists an injective monoid homomorphism*

$$
  \Phi_X \colon \mathrm{End}_{\mathbf{G}}(X) \longrightarrow H_n(q)
$$

*from the automorphism monoid of $X$ into the multiplicative monoid of the Iwahori–Hecke algebra $H_n(q)$.*

The quotient map from the :refterm[braid group]{#braid-group} $B_n$ onto $H_n(q)$ obtained by imposing $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ is standard ([Hecke algebra from braiding](#rem:hecke-algebra-from-braiding)) and is not part of the conjecture. The conjectural content is *faithfulness on state automorphisms*: imposing the quadratic Hecke relation collapses no non-trivial automorphism of $X$ in $\mathbf{G}$, so equivalence in the Hecke image coincides with equivalence in $\mathbf{G}$.

When $\mathrm{End}_{\mathbf{G}}(X)$ is identified with $B_n$ along the canonical quotient, the conjecture becomes faithfulness of the Iwahori–Hecke representation $B_n \to H_n(q)^\times$:

- For $n = 2$, $B_2 \cong \mathbb{Z}$ maps injectively if and only if $q$ is not a root of unity ([braid-word image scope](#rem:hecke-image-of-braid-words-scope)).
- For $n = 3$, faithfulness over $\mathbb{Z}[q, q^{-1}]$ is unconditional ([three-strand Hecke faithfulness](#prop:hecke-braid-three-faithful)).
- Because the reduced Burau representation is a direct summand of $H_n(q)$, generic Burau faithfulness implies generic Hecke faithfulness for $n \le 4$, whereas Burau is unfaithful for $n \ge 5$ and faithfulness of the full Hecke representation $B_n \to H_n(q)^\times$ for $n \ge 5$ remains open (the Lawrence–Krammer representation, faithful for all $n$ \cite{bigelow2001}, factors through the Birman–Murakami–Wenzl algebra rather than $H_n(q)$). Two further steps remain open even at small $n$: passing from generic $q$ to a specialised real parameter $q_0$, and identifying $\mathrm{End}_{\mathbf{G}}(X)$ itself with $B_n$.
