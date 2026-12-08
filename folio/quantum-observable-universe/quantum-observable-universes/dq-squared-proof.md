**Proof.** The deformed differential mixes the full differential with its Reeb (vertical) part. Each of the two pieces squares to zero on its own, so $d_q^2$ can only come from the cross terms, and the cross terms combine, through the Leibniz rule, into a single contribution proportional to the curvature $d\varTheta$ of the contact distribution. The converse then only needs that contribution to be detectable, which is what the injectivity hypothesis says. The computation works for arbitrary scalar coefficients $a, b$ in $d_q = a\,d + b\,eL$, and the archimedean values $a = q^{-1}$, $b = 1 - q^{-1}$ are substituted at the end.

*The square of $d_q$.* Expanding,

```tex
\begin{align*}
  (a\,d + b\,eL)^2
  &= a^2 d^2 + ab\,(d\,eL + eL\,d) + b^2\,eL\,eL .
\end{align*}
```

The first term vanishes because $d^2 = 0$. In the last, $L$ commutes past $e$ (this is $\mathcal{L}_\xi\varTheta = 0$ in operator form), so $eL\,eL = e\,e\,L\,L = 0$ because $\varTheta \wedge \varTheta = 0$. In the middle term, $L$ commutes with $d$ (Cartan's formula gives $[d, \mathcal{L}_\xi] = 0$), so $eL\,d = e\,d\,L$, and the bracket becomes $(de + ed)L$. By the Leibniz rule, $de + ed$ is wedging with $d\varTheta$: $d(\varTheta \wedge \beta) + \varTheta \wedge d\beta = d\varTheta \wedge \beta$. So $d_q^2 = ab\; d\varTheta \wedge \mathcal{L}_\xi$. With $a = q^{-1}$ and $b = 1 - q^{-1}$ this is the stated formula: the obstruction to $d_q^2 = 0$ is the non-integrability of the horizontal distribution, measured by $d\varTheta$, acting on the Reeb derivative.

*Vanishing.* At $q = 1$ the coefficient $b = 1 - 1 = 0$, so $d_q^2 = 0$. If $\mathcal{L}_\xi\alpha = 0$, then $d_q^2\alpha = ab\; d\varTheta \wedge \mathcal{L}_\xi\alpha = 0$ for every $q$.

*Converse.* Suppose $q \neq 1$ and $d_q^2\alpha = 0$, so $ab\,(d\varTheta \wedge \mathcal{L}_\xi\alpha) = 0$. The coefficient is nonzero: $a = q^{-1}$ is a unit, and $b = 1 - q^{-1} = 0$ would give $q^{-1} = 1$, hence $q = 1$. In a domain a product of nonzero elements is nonzero, and since the forms have no $R$-torsion, a nonzero scalar can annihilate only the zero form. Therefore $d\varTheta \wedge \mathcal{L}_\xi\alpha = 0$, and the injectivity hypothesis gives $\mathcal{L}_\xi\alpha = 0$. The formal check is `dq_squared_operator` for the formula and `dq_squared_operator_converse` for the converse.

*When the injectivity holds.* By the Lefschetz property of the symplectic form $d\varTheta$ on the horizontal distribution $H$ \cite{huybrechts2005-complex-geometry}, wedging with $d\varTheta$ is injective on horizontal forms of degree less than $\tfrac12 \operatorname{rank} H$, so the converse applies whenever $\mathcal{L}_\xi\alpha$ is such a form. In higher degrees it can fail: on $\mathbb{R}^3$ with $\varTheta = dz - y\,dx$ and $\alpha = z\,dx$, one has $\mathcal{L}_\xi\alpha = dx \neq 0$ but $d\varTheta \wedge dx = dx \wedge dy \wedge dx = 0$. $\square$
