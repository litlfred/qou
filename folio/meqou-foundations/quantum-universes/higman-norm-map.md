Let $R$ be a commutative ring, $A$ an $R$-algebra, and $e_1, \dots, e_n, f_1, \dots, f_n \in A$. The *Higman norm map* is
$$
  N(x) = \sum_{i=1}^{n} e_i\,x\,f_i .
$$

1. If $\sum_i a\,e_i \otimes f_i = \sum_i e_i \otimes f_i\,a$ in $A \otimes_R A$ for every $a \in A$, then $N(x)$ is central for every $x$: $a\,N(x) = N(x)\,a$.
2. If $\sum_i e_i \otimes a\,f_i = \sum_i e_i\,a \otimes f_i$ for every $a \in A$, then $N(xy) = N(yx)$ for all $x, y$, so $N$ vanishes on commutators and factors through $A/[A, A]$.
3. Let $\lambda \colon A \to R$ be an $R$-linear form for which these elements form a Casimir copairing family, that is, $\sum_i \lambda(a\,e_i)\,f_i = a$ and $\sum_i \lambda(f_i\,a)\,e_i = a$ for every $a \in A$. Let $\nu \colon A \to A$ be a map with $\lambda(ab) = \lambda(b\,\nu(a))$ for all $a, b$. Then the condition of part 1 holds, and for all $a, x \in A$
$$
  \sum_i e_i \otimes a\,f_i = \sum_i e_i\,\nu(a) \otimes f_i ,
  \qquad
  N(x a) = N(\nu(a)\,x) .
$$
If $\lambda$ is symmetric, $\lambda(ab) = \lambda(ba)$, then the conditions of parts 1 and 2 both hold.

The first condition says that $\sum_i e_i \otimes f_i$ is a Casimir element. Part 3 says that the copairing elements of every Frobenius form give one. The second condition can fail for a form that is not symmetric, and the [Nakayama twist](#lem:nakayama-twist-properties) measures how: $N$ is a trace up to $\nu$. The symmetric case goes back to Higman \cite{higman1955}.
