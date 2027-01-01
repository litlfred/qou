Let $R$ be a commutative ring, $A$ an $R$-algebra, $\lambda \colon A \to R$ an $R$-linear form and $\nu$ an $R$-algebra automorphism of $A$ with
$$
  \lambda(ab) = \lambda\bigl(b\,\nu(a)\bigr) \qquad \text{for all } a, b \in A ,
$$
and let $(e_1, \dots, e_n)$ and $(f_1, \dots, f_n)$ in $A$ form a Casimir copairing family for $\lambda$:
$$
  \sum_{i=1}^{n} \lambda(a\,e_i)\,f_i = a
  \qquad\text{and}\qquad
  \sum_{i=1}^{n} \lambda(f_i\,a)\,e_i = a
  \qquad \text{for all } a \in A .
$$
For $a \in A$ let $\lambda_a \in A^{\vee} = \mathrm{Hom}_R(A, R)$ be the functional $x \mapsto \lambda(x a)$.

1. The map $a \mapsto \lambda_a$ is an $R$-linear isomorphism $A \to A^{\vee}$, with inverse $\phi \mapsto \sum_i \phi(f_i)\,e_i$.
2. For all $a, b, x \in A$,
$$
  \lambda_{ba}(x) = \lambda_a(x b)
  \qquad\text{and}\qquad
  \lambda_{a\,\nu(b)}(x) = \lambda_a(b x).
$$

Give $A^{\vee}$ its usual bimodule structure, $(b \cdot \phi)(x) = \phi(xb)$ and $(\phi \cdot b)(x) = \phi(bx)$, and write ${}_1A_\nu$ for $A$ with left action by multiplication and right action $a \cdot b = a\,\nu(b)$. Part 2 says that $a \mapsto \lambda_a$ is a map of bimodules ${}_1A_\nu \to A^{\vee}$, and part 1 that it is invertible. The left action passes through untouched; all of the asymmetry of $\lambda$ sits in the right action, and it disappears when $\lambda$ is symmetric and $\nu$ is the identity.
