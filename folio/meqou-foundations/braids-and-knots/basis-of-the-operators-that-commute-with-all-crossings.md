The crossings of $n$ strands act on words with $n$ letters. Here we count the operators that commute with all of them, and we give a basis. An $N \times N$ table of natural numbers with the sum $n$ gives one operator, and each coefficient of this operator is a polynomial in $q$ and $q^{-1}$. This holds over every commutative ring and for every unit $q$, also at a root of unity. There the space of words need not split into simple parts, but the number of commuting operators does not change.

*The crossings.* Let $R$ be a commutative ring, $q \in R^\times$, $N, n \ge 1$, and $V = R^N$. The space $V^{\otimes n}$ has the basis $e_b = e_{b_1} \otimes \dots \otimes e_{b_n}$, where $b = (b_1, \dots, b_n)$ is a word in the letters $1, \dots, N$. Let $s_k b$ be the word $b$ with the letters at the places $k$ and $k + 1$ exchanged. [The crossing](#prop:quantum-schur-weyl-duality) $\sigma_k$, $1 \le k < n$, is
$$
  \sigma_k\,e_b =
  \begin{cases}
    q\,e_b & b_k = b_{k+1} , \\
    e_{s_k b} + (q - q^{-1})\,e_b & b_k < b_{k+1} , \\
    e_{s_k b} & b_k > b_{k+1} .
  \end{cases}
$$
Let $S_q(N, n)$ be the algebra of all $R$-linear maps $X : V^{\otimes n} \to V^{\otimes n}$ with $X \sigma_k = \sigma_k X$ for every $k$. It is called *the $q$-Schur algebra*.

*The pairs.* Let $\mathcal{P}$ be the set of pairs $(u, c)$ of words such that $u_1 \le u_2 \le \dots \le u_n$, and $c_k \ge c_{k+1}$ for every $k$ with $u_k = u_{k+1}$. So $c$ decreases weakly on every block of equal letters of $u$. A pair is the same as an $N \times N$ matrix $(a_{i j})$ of natural numbers with the sum $n$: $a_{i j}$ is the number of places $k$ with $u_k = i$ and $c_k = j$.

**Statement.** *For every pair $(u, c) \in \mathcal{P}$ there is exactly one $X_{u, c} \in S_q(N, n)$ such that, for all $(u', c') \in \mathcal{P}$, the coefficient of $e_{c'}$ in $X_{u, c}\,e_{u'}$ is $1$ if $(u', c') = (u, c)$, and $0$ otherwise. The $X_{u, c}$ are a basis of the $R$-module $S_q(N, n)$. So this module is free, and its rank is*
$$
  \binom{N^2 + n - 1}{n} .
$$
*A homomorphism $\varphi : R \to R'$ of commutative rings maps the coefficients of $X_{u, c}$ for $(R, q)$ to the coefficients of $X_{u, c}$ for $(R', \varphi(q))$. So each coefficient of $X_{u, c}$ is the value at $q$ of a Laurent polynomial with integer coefficients that does not depend on $R$.*

*Explicit form.* Let $[u, c]$ be the set of the words $c'$ that we get from $c$ when we permute the letters inside the blocks of $u$. Let $\mathrm{asc}(c')$ be the number of pairs $k < l$ with $u_k = u_l$ and $c'_k < c'_l$. Then
$$
  X_{u, c}\,e_u = \sum_{c' \in [u, c]} q^{\,\mathrm{asc}(c')}\,e_{c'} ,
$$
$X_{u, c}\,e_{u'} = 0$ for all other weakly increasing words $u'$, and $X_{u, c}\,e_{s_k b} = \sigma_k^{-1} X_{u, c}\,e_b$ if $b_k < b_{k+1}$.

*Example.* For $N = n = 2$ the rank is $\binom{5}{2} = 10$. For $u = (1, 2)$ and $c = (2, 1)$ the operator $X_{u, c}$ maps $e_1 \otimes e_2$ to $e_2 \otimes e_1$, and $e_2 \otimes e_1$ to $e_1 \otimes e_2 - (q - q^{-1})\,e_2 \otimes e_1$, and the other two basis vectors to $0$. If $q + q^{-1}$ is a unit, then $V \otimes V$ is the direct sum of the kernels of $\sigma_1 - q$, of rank $3$, and $\sigma_1 + q^{-1}$, of rank $1$. The commuting operators are those that preserve both kernels, so $10 = 3^2 + 1^2$. If $q^2 = -1$ and $R \ne 0$, then $(\sigma_1 - q)^2 = 0$ but $\sigma_1 \ne q$. So there is no such decomposition, but the rank is still $10$.

**Earlier work.** This is the basis theorem of Dipper and James for homomorphisms between the permutation modules of the Hecke algebra \cite[Theorem 3.4]{dipper-james1986}; see also \cite[Theorem 1.4]{dipper-james1991}. They introduced the $q$-Schur algebra in \cite{dipper-james1989}, and they described it with the tensor space in \cite{dipper-james1991}. Their basis comes from the double cosets of the Young subgroups, and a double coset is the same as a matrix $(a_{i j})$. Here we use only words. The converse question, which operators are combinations of products of crossings, is answered in [the quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality).
