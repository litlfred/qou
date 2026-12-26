Let $R$ be a commutative ring, $q \in R$ a unit, $h = q - q^{-1}$ and $\delta = q + q^{-1}$. Realise the two-dimensional block $V_{(2,1)}$ of $H_3(q)$ by the Temperley--Lieb matrices \cite{jones1987, kassel2008}
$$
  E_0 = \begin{pmatrix} \delta & 1 \\ 0 & 0 \end{pmatrix}, \qquad
  E_1 = \begin{pmatrix} 0 & 0 \\ 1 & \delta \end{pmatrix}, \qquad
  \sigma_i \mapsto q - E_i, \quad \sigma_i^{-1} \mapsto q^{-1} - E_i ,
$$
(these matrices and the Specht matrices of Proposition \ref{prop:photon-vertex-sl2} realise the same irreducible $V_{(2,1)}$, and traces and character values are basis-independent), and let $V$ be the image of the vertex $\sigma_0\sigma_1^{-1}$ of the [photon](#def:photon):
$$
  V = \begin{pmatrix} 1 - q^{-2} & q \\ -q & -q^2 \end{pmatrix}, \qquad \det V = 1, \qquad \operatorname{tr} V = -(1 + h^2).
$$

1. *(Cubic relation.)* $V^3 = 1 + h^2\,(V - V^2)$.
2. *(Power traces.)* $\operatorname{tr} V^0 = 2$, $\operatorname{tr} V = -(1 + h^2)$ and $\operatorname{tr} V^{k+2} = -(1 + h^2)\operatorname{tr} V^{k+1} - \operatorname{tr} V^k$ for $k \geq 0$. With $x = h^2$,
$$
\begin{aligned}
  \operatorname{tr} V^2 &= x^2 + 2x - 1, &
  \operatorname{tr} V^3 &= 2 - 3x^2 - x^3, \\
  \operatorname{tr} V^4 &= x^4 + 4x^3 + 2x^2 - 4x - 1, &
  \operatorname{tr} V^5 &= -x^5 - 5x^4 - 5x^3 + 5x^2 + 5x - 1, \\
  \operatorname{tr} V^6 &= x^6 + 6x^5 + 9x^4 - 4x^3 - 12x^2 + 2 .
\end{aligned}
$$
3. *(Sign window.)* Suppose moreover that $R$ is a linearly ordered commutative ring and $6h^2 < 1$. Then for $1 \leq k \leq 6$,
$$
  \operatorname{tr} V^k \geq 0 \iff k = 3 \text{ or } k = 6 .
$$
4. *(Dressed electron.)* The [electron](#def:electron-knot) word $\sigma_0\sigma_1\sigma_0$ acts on $V_{(2,1)}$ by $\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$, and $\operatorname{tr}\bigl(\rho(\sigma_0\sigma_1\sigma_0)\, V^k\bigr) = 0$ for every $k \geq 0$.

Parts 1, 2 and 4 hold over any commutative ring and use no order and no division. Since $\det V = 1$ and $\operatorname{tr} V = -(1 + h^2)$ agree with Proposition \ref{prop:photon-vertex-sl2}, and part 2 shows that the power traces depend only on these two numbers, the traces in parts 2 and 3 are the same for the Specht matrices used there. Part 1 computes the image on $V_{(2,1)}$ of $V^3$, which in $B_3$ is a commutator of pure braids (Proposition \ref{prop:photon-vertex-cube-commutator}). In the ordered case the bound $6h^2 < 1$ is a sufficient condition and is not claimed to be sharp.
