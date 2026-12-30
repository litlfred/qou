Let $R$ be a commutative ring, $A$ an $R$-algebra, $\lambda \colon A \to R$ an $R$-linear form and $\nu$ an $R$-algebra automorphism of $A$ with
$$
  \lambda(ab) = \lambda\bigl(b\,\nu(a)\bigr) \qquad \text{for all } a, b \in A ,
$$
and let $e_1, \dots, e_n, f_1, \dots, f_n \in A$ be dual bases for $\lambda$:
$$
  \sum_{i=1}^{n} \lambda(a\,e_i)\,f_i = a
  \qquad\text{and}\qquad
  \sum_{i=1}^{n} \lambda(f_i\,a)\,e_i = a
  \qquad \text{for all } a \in A .
$$
The *$\nu$-twisted Frobenius comultiplication* is the $R$-linear map
$$
  \Delta_\lambda \colon A \to A \otimes_R A, \qquad \Delta_\lambda(a) = \sum_i a f_i \otimes e_i .
$$
It is built from the copairing $\sum_i f_i \otimes e_i$ of the transposed pairing $(x, y) \mapsto \lambda(yx)$. The comultiplication of the Frobenius pairing itself is $\Delta(a) = \sum_i a\,e_i \otimes f_i$ \cite{kock2004}. Part 5 shows that it has no twist, whatever $\nu$ is; the transposed copairing is the one in which the twist shows.

1. $(\mathrm{id} \otimes \lambda)\,\Delta_\lambda(a) = a$ and $(\lambda \otimes \mathrm{id})\,\Delta_\lambda(a) = \nu(a)$ for every $a$. In particular both contractions of $\Delta_\lambda(1) = \sum_i f_i \otimes e_i$ equal $1$, and when $\lambda$ is symmetric, so that $\nu = \mathrm{id}$, both counit laws hold untwisted.
2. $\sum_i a f_i \otimes e_i = \sum_i f_i \otimes e_i\,\nu(a)$ for every $a$.
3. $\Delta_\lambda(ab) = (a \otimes 1)\,\Delta_\lambda(b) = \Delta_\lambda(a)\,(1 \otimes \nu(b))$ for all $a, b$.
4. Let $A = R[\varepsilon]/(\varepsilon^2)$ with $R$ nontrivial, $\lambda(x + y\varepsilon) = y$ and $\nu = \mathrm{id}$, with dual bases $(e_1, e_2) = (\varepsilon, 1)$ and $(f_1, f_2) = (1, \varepsilon)$. Then $\Delta_\lambda(1) = 1 \otimes \varepsilon + \varepsilon \otimes 1$, which is not $1 \otimes 1$, and $\Delta_\lambda(1 \cdot 1) \neq \Delta_\lambda(1)\,\Delta_\lambda(1)$.
5. $(\mathrm{id} \otimes \lambda)\,\Delta(a) = a = (\lambda \otimes \mathrm{id})\,\Delta(a)$ and $\Delta(ab) = (a \otimes 1)\,\Delta(b) = \Delta(a)\,(1 \otimes b)$ for all $a, b$.

The first equality of part 3 is the [Frobenius relation](#prop:frobenius-relation) for the copairing $\sum_i f_i \otimes e_i$; the second shows that the transposed copairing moves elements across with a twist by $\nu$. Part 4 shows that a Frobenius comultiplication need not be unital or multiplicative, so in general it is not the coproduct of a bialgebra; [the two coproducts of a Frobenius–Hopf algebra](#rem:frobenius-hopf-two-coproducts) are different maps.
