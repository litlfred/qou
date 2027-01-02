The :refterm[Markov trace]{#meqou-annexes:markov-trace} is a number attached to a braid word on a given number of strands, and not to the closed braid alone. The unknot is the closure of one strand, with trace $1$, and of $\sigma_0 \in B_2$, with trace $q^3/(q^2+1)$. So for a :refterm[confined particle]{#confined-particle} the trace is taken on the chosen word, on its $n_0$ strands.

- **Idle strands.** Adding strands that cross nothing leaves the trace unchanged ([the trace on all strand numbers](#meqou-foundations:rem:markov-trace-inductive-limit)).
- **Unfolding and folding.** Replacing a strand by its constituent braid is a different step, and in general it changes the trace. One nucleon strand has trace $1$. Its constituent braid $(\sigma_0\sigma_1^{-1})^3$ has trace

$$
  1 - \frac{(q^2-1)^4\,(q^4+q^2+1)}{q^4\,(q^2+1)^2},
$$

which is smaller than $1$ for every $q > 1$.

- **Dressing.** If the binding word $W$ shares at most one strand with the core word $K$, the trace of the product is $\mathrm{tr}_M(K)\,\mathrm{tr}_M(W)$. If they share more strands, there is in general no factor that depends on $W$ alone. On three strands with $W = \sigma_0\sigma_1$, the trace is multiplied by $q^6/(q^2+1)^2$ when $K = 1$, and by $(q^4+1)/(q^2+1)$ when $K = \sigma_0$.
