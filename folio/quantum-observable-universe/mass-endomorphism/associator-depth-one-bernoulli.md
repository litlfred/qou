Let $\mathbb{Q}\langle A, B\rangle$ be the algebra of non-commutative polynomials in $A$ and $B$ with rational coefficients. For $\Phi \in \mathbb{Q}\langle A, B\rangle$ and elements $a$, $b$ of a $\mathbb{Q}$-algebra, write $\Phi(a, b)$ for the result of substituting $a$ for $A$ and $b$ for $B$. Write $c_j(\Phi)$ for the coefficient of the word $A^j B$ in $\Phi$. Say that the words of length $N$ in a subset $S$ of a ring vanish if every product of $N$ elements of $S$ is $0$, and put $E_N(x) = \sum_{i < N} x^i / (2^i\, i!)$. Call $\Phi$ an *associator modulo degree $N$* if, in every $\mathbb{Q}$-algebra $R$,

- (inversion) $\Phi(a, b)\,\Phi(b, a) = 1$ for all $a, b \in R$ whose words of length $N$ vanish;
- (pentagon) for all $t_{12}, t_{13}, t_{14}, t_{23}, t_{24}, t_{34} \in R$ whose words of length $N$ vanish and that satisfy the Drinfeld–Kohno relations ($t_{ij}$ commutes with $t_{kl}$ when $i, j, k, l$ are distinct, and with $t_{ik} + t_{jk}$ when $i, j, k$ are distinct, where $t_{ji} = t_{ij}$),
$$
  \Phi(t_{12}, t_{23} + t_{24})\, \Phi(t_{13} + t_{23}, t_{34}) = \Phi(t_{23}, t_{34})\, \Phi(t_{12} + t_{13}, t_{24} + t_{34})\, \Phi(t_{12}, t_{23}) ;
$$
- (hexagon) for all $t_{12}, t_{13}, t_{23} \in R$ whose words of length $N$ vanish and such that $t_{12}$ commutes with $t_{13} + t_{23}$, $t_{13}$ with $t_{12} + t_{23}$, and $t_{23}$ with $t_{12} + t_{13}$,
$$
  E_N(t_{13} + t_{23}) = \Phi(t_{13}, t_{12})\, E_N(t_{13})\, \Phi(t_{23}, t_{13})\, E_N(t_{23})\, \Phi(t_{12}, t_{23}) .
$$

Let $\Phi$ be an associator modulo degree $N$. Then for every $k \ge 1$ with $2k + 1 < N$,
$$
  2\, (2k)!\; c_{2k-1}(\Phi) = B_{2k},
$$
where $B_{2k}$ is the Bernoulli number, defined by $\dfrac{x}{e^x - 1} = \sum_{m \ge 0} B_m \dfrac{x^m}{m!}$. The coefficient $c_{2k-1}(\Phi)$ belongs to the depth-one word $A^{2k-1}B$ of even length $2k$; these are the even depth-one coefficients.

Group-likeness of $\Phi$ is not assumed, and of the pentagon only the instances with commuting arguments are used. That the hexagon alone forces these coefficients, for every associator, is due to Enriquez \cite{enriquez2006}. For the Knizhnik–Zamolodchikov associator, Drinfeld's generating function (2.15) \cite{drinfeld1991} expresses the depth-one coefficients, up to normalisation, through the values $\zeta(j)$, $j \ge 2$, of the Riemann zeta function. There the identity becomes Euler's evaluation of $\zeta(2k)$ as a rational multiple of $\pi^{2k}$. This last remark is classical and is not part of the statement. The statement says nothing about the coefficients $c_{2k}(\Phi)$.
