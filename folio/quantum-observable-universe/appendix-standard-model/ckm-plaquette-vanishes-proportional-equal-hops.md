*Let $R$ be a commutative ring and $r, \lambda, y_{12}, y_{23}, \phi \in R$. Take the up steps $w_{jk} = i\, r \lambda y_{jk} \phi$ and the down steps $z_{jk} = y_{jk}\phi$ of the two-sector texture of the [Hodge-dual coupling](#conj:ckm-hodge-dual-coupling), so that the up Clebsches are $c^u_{jk} = \lambda\, y_{jk}$. Then the Jarlskog plaquette $\operatorname{Im}(V_{11}V_{22}\bar V_{12}\bar V_{21})$ of the unnormalised matrix $V$ equals*

$$
-16\,\lambda\, r\, \phi^6\, y_{12}^2 y_{23}^2\,(y_{12}^2 - y_{23}^2)\, \big(1 + \phi^2(y_{12}^2 + y_{23}^2)\big)\big(1 + \lambda^2 r^2 \phi^2 (y_{12}^2 + y_{23}^2)\big)\, P
$$

*with $P = 2(\lambda r)^4\phi^4(y_{12}^4 - 6y_{12}^2y_{23}^2 + y_{23}^4) + 2(\lambda r)^4\phi^2(y_{12}^2 + y_{23}^2) - (\lambda r)^4 + 2(\lambda r)^2\phi^2(y_{12}^2 + y_{23}^2) - 4(\lambda r)^2 - 1$. In particular, if $y_{12} = y_{23}$ the plaquette is $0$ for every $r$, $\lambda$ and $\phi$.*

Under the reading of a hop as a matrix entry of one $A_5$-equivariant map $W \to \operatorname{End} W$ in a $C_5$ eigenbasis (a choice; the character count and the Fourier product law are checked in Lean, the Schur step and the equal-hop conclusion are not formalised), that map is unique up to scale and every allowed hop has a single coefficient, so the up and down Clebsches are proportional and the two positive down hops are equal. On that reading the premise of the [orientation-field proposition](#prop:ckm-cp-sign-orientation-field) gives $J_{\mathrm{CKM}} = 0$; a nonzero CP phase needs Clebsch data outside it.
