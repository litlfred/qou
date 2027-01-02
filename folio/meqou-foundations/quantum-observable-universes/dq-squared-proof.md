The deformed differential mixes the full differential with its Reeb (vertical) part. Each of the two pieces squares to zero on its own, so $d_q^2$ can only come from the cross terms, and the cross terms combine, through the Leibniz rule, into a single contribution proportional to the curvature $d\varTheta$ of the contact distribution. The converse then only needs that contribution to be detectable, which is what the injectivity hypothesis says. The computation works for arbitrary scalar coefficients $a, b$ in $d_q = a\,d + b\,eL$, and the archimedean values $a = q^{-1}$, $b = 1 - q^{-1}$ are substituted at the end.

*The square of $d_q$.* Expanding,

```tex
\begin{align*}
  (a\,d + b\,eL)^2
  &= a^2 d^2 + ab\,(d\,eL + eL\,d) + b^2\,eL\,eL .
\end{align*}
```

The first term vanishes because $d^2 = 0$. In the last, $L$ commutes past $e$ (this is $\mathcal{L}_\xi\varTheta = 0$ in operator form), so $eL\,eL = e\,e\,L\,L = 0$ because $\varTheta \wedge \varTheta = 0$. In the middle term, $L$ commutes with $d$ (Cartan's formula gives $[d, \mathcal{L}_\xi] = 0$), so $eL\,d = e\,d\,L$, and the bracket becomes $(de + ed)L$. By the Leibniz rule, $de + ed$ is wedging with $d\varTheta$: $d(\varTheta \wedge \beta) + \varTheta \wedge d\beta = d\varTheta \wedge \beta$. So $d_q^2 = ab\; d\varTheta \wedge \mathcal{L}_\xi$. With $a = q^{-1}$ and $b = 1 - q^{-1}$ this is the stated formula: the obstruction to $d_q^2 = 0$ is the non-integrability of the horizontal distribution, measured by $d\varTheta$, acting on the Reeb derivative.

*Vanishing.* At $q = 1$ the coefficient $b = 1 - 1 = 0$, so $d_q^2 = 0$. If $\mathcal{L}_\xi\alpha = 0$, then $d_q^2\alpha = ab\; d\varTheta \wedge \mathcal{L}_\xi\alpha = 0$ for every $q$.

*Converse.* Suppose $q \neq 1$ and $d_q^2\alpha = 0$, so $ab\,(d\varTheta \wedge \mathcal{L}_\xi\alpha) = 0$. The coefficient is nonzero: $a = q^{-1}$ is a unit, and $b = 1 - q^{-1} = 0$ would give $q^{-1} = 1$, hence $q = 1$. In a domain a product of nonzero elements is nonzero, and since the forms have no $R$-torsion, a nonzero scalar can annihilate only the zero form. Therefore $d\varTheta \wedge \mathcal{L}_\xi\alpha = 0$, and the injectivity hypothesis gives $\mathcal{L}_\xi\alpha = 0$.

*Injectivity in low degree.* This is the Lefschetz property of a symplectic form \cite{huybrechts2005-complex-geometry}, and it follows from one commutator. Write $\omega = \sum_i e_i \wedge f_i$ for $d\varTheta$ in the given frame, and let $\Lambda$ be the operator that contracts a horizontal form with each dual pair $e_i^*, f_i^*$ and adds the results. It lowers the degree by two. Contraction is an antiderivation, so moving $\Lambda$ past $\omega$ leaves one copy of the form for each $i$, less the operator $\sum_i (e_i \wedge \iota_{e_i^*} + f_i \wedge \iota_{f_i^*})$, which only counts the degree. Hence, for $\beta$ of degree $k$,

$$
  \Lambda(\omega \wedge \beta) = \omega \wedge \Lambda\beta + (n - k)\,\beta ,
  \qquad
  \Lambda(\omega^{j} \wedge \beta) = \omega^{j} \wedge \Lambda\beta + j\,(n - k - j + 1)\;\omega^{j-1} \wedge \beta ,
$$

the second formula by applying the first $j$ times.

The claim is that $\omega^j \wedge \beta = 0$ forces $\beta = 0$ whenever $k + j \le n$. The case $j = 0$ is trivial, and the proof is by induction on $k$, and for each $k$ on $j$. Suppose $\omega^j \wedge \beta = 0$ with $j \ge 1$. The left side of the second formula is zero, and wedging the right side with $\omega$ removes its last term, so $\omega^{j+1} \wedge \Lambda\beta = 0$. The form $\Lambda\beta$ has degree $k - 2$, and $(k-2) + (j+1) \le n$, so $\Lambda\beta = 0$ by induction on the degree; for $k < 2$ it is zero already. What remains is $j\,(n-k-j+1)\;\omega^{j-1} \wedge \beta = 0$. The coefficient is a positive integer, so it can be cancelled over $\mathbb{Q}$, and induction on $j$ gives $\beta = 0$. The case $j = 1$ is the injectivity stated: a form of degree $k < n$ has too few factors to absorb $\omega$.

The bound on the degree cannot be dropped: on $\mathbb{R}^3$ with $\varTheta = dz - y\,dx$ and $\alpha = z\,dx$, one has $n = 1$ and $\mathcal{L}_\xi\alpha = dx \neq 0$, but $d\varTheta \wedge dx = dx \wedge dy \wedge dx = 0$. $\square$
