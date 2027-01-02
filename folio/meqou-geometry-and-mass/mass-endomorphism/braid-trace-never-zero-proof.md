The idea is to find one value of $q$ at which the trace becomes a product over the crossings. A product of units cannot be zero.

**A trace that is a product.** The Hecke relation $\sigma^{2} = (q - q^{-1})\sigma + 1$ has the roots $q$ and $-q^{-1}$. So there is a one-dimensional representation $\chi$ of the Hecke algebra with $\chi(\sigma_i) = -q^{-1}$ for every $i$; the braid relations hold because numbers commute. The map $\chi$ has all the properties of a Markov trace. It is $1$ on the identity, and $\chi(xy) = \chi(yx)$. A new strand without crossings does not change it. A new strand with one crossing multiplies it by $z_\chi = -q^{-1}$.

**Where it is the trace of the mass.** The Markov trace $\mathrm{tr}_M$ has the same properties, with $z = q^{3}/(1 + q^{2})$ in place of $z_\chi$. Suppose that $q^{2} - q + 1 = 0$. Then $1 + q^{2} = q$, and $q^{3} + 1 = (q+1)(q^{2} - q + 1) = 0$. Hence $z = q^{2}$, and $-q^{-1} = q^{2}$ as well. The two parameters agree. A Markov trace is determined by its parameter, because every element of the Hecke algebra reduces to fewer strands by the rules above. So $\mathrm{tr}_M = \chi$ on every number of strands.

**Part 1.** For a braid $\beta$ with writhe $w$ this gives $\mathrm{tr}_M(\beta) = (-q^{-1})^{w}$. The mass multiplies the trace by $q^{-2w}$ and by a power of $[2]_q = (1 + q^{2})q^{-1}$. Here $[2]_q = 1$, so

$$
  \mathfrak{m}([\beta]) = q^{-2w}\,(-q^{-1})^{w} = (-q^{-3})^{w} = 1 .
$$

The framing correction cancels each crossing exactly, whether it is positive or negative.

**Part 2.** The mass is built from $q$, $q^{-1}$ and $(1+q^{2})^{-1}$ by sums and products. Therefore $\varphi$ sends the mass over $R$ to the mass over the target ring, which is $1$ by part 1. If the mass over $R$ were $0$, its image would be $0$, and $0 = 1$ in a nontrivial ring is impossible. The mass is a multiple of $\mathrm{tr}_M(\beta)$, so the trace is not zero either. $\square$
