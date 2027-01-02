Let $R$ be a commutative ring, $A$ an $R$-algebra, $\lambda \colon A \to R$ an $R$-linear form and $\nu$ an $R$-algebra automorphism of $A$ with
$$
  \lambda(ab) = \lambda\bigl(b\,\nu(a)\bigr) \qquad \text{for all } a, b \in A ,
$$
so that $\nu$ is a Nakayama twist of $\lambda$.

1. $\lambda(\nu(a)) = \lambda(a)$ for every $a \in A$.
2. Suppose the right radical of the pairing $(x, y) \mapsto \lambda(xy)$ is zero: if $\lambda(xy) = 0$ for every $x$, then $y = 0$. Let $\sigma$ be a ring endomorphism of $R$ and $a \mapsto a^{\ddagger}$ a surjective map $A \to A$ with
$$
  (ab)^{\ddagger} = b^{\ddagger} a^{\ddagger}
  \qquad\text{and}\qquad
  \lambda(a^{\ddagger}) = \sigma\bigl(\lambda(a)\bigr)
  \qquad \text{for all } a, b \in A .
$$
Then $\nu(a^{\ddagger}) = \bigl(\nu^{-1}(a)\bigr)^{\ddagger}$ for every $a \in A$.

Part 2 is the case met with a bar map: $\ddagger$ reverses products and acts on the values of the form by a ring automorphism such as $q \mapsto q^{-1}$. The relation between $\ddagger$ and $\nu$ is then forced by the pairing and need not be imposed. For $\nu$ the identity, that is for a symmetric form, the conclusion is empty; it has content only for a twisted form, such as the one on [Sweedler's algebra](#prop:sweedler-frobenius-nakayama).
