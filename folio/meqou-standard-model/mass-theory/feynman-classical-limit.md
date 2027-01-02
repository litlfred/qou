*Let $K$ be a commutative ring and $z \in K$. At $q = 1$:*

1. *(Hecke algebra.) The generators of $H_n(1)$ satisfy $\sigma_i^2 = 1$, and $\sigma_i \mapsto (i, i+1)$ defines an algebra homomorphism $H_n(1) \to K[S_n]$.*
2. *(Markov trace.) Every Markov trace with parameter $z$ on the tower $H_n(1)$ takes on a word $w$ in the generators the value*

$$
  \mathrm{tr}_M(w) \;=\; z^{\,n - c(w)},
$$

   *where $n$ is the number of strands and $c(w)$ the number of cycles of the permutation of $w$, fixed points included.*
3. *(Parameter of the Jones trace.) At $q = 1$ the parameter $z = q^3/(q^2+1)$ satisfies $2z = 1$, so $2^{\,n-c(w)}\,\mathrm{tr}_M(w) = 1$.*

*Proof.* The quadratic relation $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ becomes $\sigma_i^2 = 1$. On $K[S_n]$ the functional $\pi \mapsto z^{n - c(\pi)}$ is $1$ at the identity, constant on conjugacy classes, unchanged when a fixed point is added, and multiplied by $z$ when $\pi$ is multiplied by the transposition of the new point, because this joins the new point to a cycle. So it is a Markov trace with parameter $z$, and the Markov trace with a given parameter is unique. $\square$

So at $q = 1$ the trace of a braid depends only on the number of strands and the number of components of its closure. With the normalisation $z^{-(n-1)}\,\mathrm{tr}_M$ a knot has the value $1$ and a $c$-component link the value $2^{c-1}$. The trace is the normalised character of $S_n$ on $(K^2)^{\otimes n}$. It is not the augmentation, which is the trace at $z = 1$, and not $w \mapsto \delta_{w,1}$, which is the trace at $z = 0$.

What the limit says about the categorical action and the eigenbasis is [a reading](#rem:feynman-classical-limit-reading).
