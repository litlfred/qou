Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_q(2))$ and $V$ the fundamental representation. Assume $q$ is not a root of unity.

**Semisimplicity.** The Iwahori--Hecke algebra $H_n(R, q)$ is semisimple. It acts on $V^{\otimes n}$ through its Temperley--Lieb quotient, $H_n(R, q) \twoheadrightarrow \mathrm{TL}_n(q) \cong \mathrm{End}_{\mathrm{SU}_q(2)}(V^{\otimes n})$, and $V^{\otimes n}$ decomposes completely into irreducible $H_n(R, q)$-modules:

$$
  V^{\otimes n}
   \cong 
  \bigoplus_{\lambda \vdash n}
  V_\lambda \otimes S_\lambda.
$$

Here, $\lambda$ ranges over partitions of $n$ with at most two parts. $V_\lambda$ is the irreducible $\mathrm{SU}_q(2)$-module of spin $j = (\lambda_1 - \lambda_2)/2$, and $S_\lambda$ is the irreducible $H_n(R, q)$-module labelled by $\lambda$.

That every summand is detected by a braid closure is [the detection conjecture](#conj:knot-eigenbasis-detection), and that the summands span the direct limit of the tower is [the spanning conjecture](#conj:knot-eigenbasis-spanning).

A reading of this decomposition as a knot-type eigenbasis is given in [the knot-type tensor-tower basis remark](#rem:knot-eigenbasis-complete-reading).
