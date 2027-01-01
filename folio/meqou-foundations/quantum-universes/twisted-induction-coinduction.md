Let $R$ be a commutative ring, $A$ an $R$-algebra, $\lambda \colon A \to R$ an $R$-linear form and $\nu$ an $R$-algebra automorphism of $A$ with
$$
  \lambda(ab) = \lambda\bigl(b\,\nu(a)\bigr) \qquad \text{for all } a, b \in A ,
$$
and let $e_1, \dots, e_n, f_1, \dots, f_n \in A$ be dual Frobenius generating families for $\lambda$:
$$
  \sum_{i=1}^{n} \lambda(a\,e_i)\,f_i = a
  \qquad\text{and}\qquad
  \sum_{i=1}^{n} \lambda(f_i\,a)\,e_i = a
  \qquad \text{for all } a \in A .
$$
Let $M$ be a left $A$-module and $N$ an $R$-module. Call an $R$-linear map $\Phi \colon M \to A \otimes_R N$ *twisted equivariant* if
$$
  \Phi(a m) = \bigl(\nu^{-1}(a) \otimes 1\bigr)\,\Phi(m)
  \qquad \text{for all } a \in A,\ m \in M ,
$$
where $A$ acts on $A \otimes_R N$ by left multiplication on the first factor.

1. The maps
$$
  \Phi \longmapsto (\lambda \otimes \mathrm{id}_N) \circ \Phi ,
  \qquad
  g \longmapsto \Bigl(m \mapsto \sum_i f_i \otimes g(e_i m)\Bigr)
$$
are mutually inverse $R$-linear bijections between the twisted equivariant maps $M \to A \otimes_R N$ and all $R$-linear maps $M \to N$. They are natural in $M$, for $A$-linear maps, and in $N$, for $R$-linear maps.
2. If $\lambda$ is symmetric, $\lambda(ab) = \lambda(ba)$, then $\nu$ may be taken to be the identity, and part 1 identifies the $A$-linear maps $M \to A \otimes_R N$ with the $R$-linear maps $M \to N$.
3. The map $y \otimes n \mapsto \nu(y) \otimes n$ is an $R$-linear bijection of $A \otimes_R N$ that takes left multiplication by $\nu^{-1}(a)$ on the first factor to left multiplication by $a$.

The functor $N \mapsto A \otimes_R N$ with this twisted action is induction from $R$ to $A$ twisted by $\nu^{-1}$, and part 1 is the hom-set bijection that makes it right adjoint to restriction, alongside the usual adjunction in which induction is left adjoint. By part 3 the twisted $A \otimes_R N$ is isomorphic to the ordinary one as a left $A$-module, so induction and coinduction from $R$ to $A$ agree for every such form, symmetric or not; the twist becomes visible only once the right action is kept, as in [twisted invariants](#prop:twisted-centre-symmetric-traces). The mirror statement, for right $A$-modules $N'$ and maps $N' \to M' \otimes_R A$ that turn the right action into right multiplication by $\nu(a)$ on the second factor, holds with the same proof read in a mirror, and is formalised separately.
