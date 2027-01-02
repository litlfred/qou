**The duality.** The module $W$ is free of finite rank. Let $w_1, \dots, w_N$ be a basis and $w_1^*, \dots, w_N^*$ the dual basis. The cup $\eta(1) = \sum_i w_i \otimes w_i^*$ and the cap $\epsilon$ satisfy the snake identities. The matrix $K$ is invertible, because its entries are powers of the unit $q$. The cup $\eta'(1) = \sum_i w_i^* \otimes (K^{\otimes n})^{-1} w_i$ and the cap $\epsilon'$ satisfy them as well, since the factor $K^{\otimes n}$ in the cap meets its inverse in the cup.

**Item 1.** By [the closed-trace theorem](#thm:mass-is-closed-trace) the mass of the cycle that names $f$ is the closed trace $\epsilon'((f \otimes 1)\eta(1))$. With the cup and cap above it is
$$
  \sum_i \epsilon'(f(w_i) \otimes w_i^*) = \sum_i w_i^*\bigl(K^{\otimes n} f(w_i)\bigr) = \operatorname{Tr}(K^{\otimes n} f),
$$
the sum of the diagonal coefficients of $K^{\otimes n} f$. For $f = \rho(x)$ this is $\operatorname{qtr}_n(x)$.

**Items 2 and 3.** These are the corresponding statements for the quantum trace, items 1 and 3 of [the theorem on closed braids](#meqou-foundations:thm:braid-closure-quantum-trace). The matrix of $\rho(\beta)$ is a sum over labellings of the braid. Taking the trace closes it, and $K^{\otimes n}$ gives the weights of the closing arcs. The element $[d]$ divides the unit $q^d$, so it is a unit. The quotient $\operatorname{qtr}_n / [d]^n$ has the defining properties of a Markov trace with parameter $z$, and there is only one such trace.

**Item 4.** On $V$ the operator $E_i$ takes $e_i$ to $e_{i+1}$ and every other basis vector to $0$, and $F_i$ takes $e_{i+1}$ to $e_i$ and every other basis vector to $0$. Let $k$ commute with all of them, and let $k_a$ be the coefficient of $e_a$ in $k e_a$. Then $k e_{i+1} = k E_i e_i = E_i k e_i$. The operator $E_i$ keeps only the coefficient of $e_i$ and writes it at $e_{i+1}$, so $k e_{i+1} = k_i\, e_{i+1}$. This gives $k_{i+1} = k_i$, so all these coefficients are equal to one scalar $c$, and $k e_a = c\, e_a$ for every $a \geq 2$. In the same way $F_1$ gives $k e_1 = k F_1 e_2 = F_1 k e_2 = c\, e_1$ if $d \geq 2$. For $d = 1$ every operator on $V$ is a scalar. $\square$
