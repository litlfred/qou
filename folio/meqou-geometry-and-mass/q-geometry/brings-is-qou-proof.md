Each item is one short computation. The items are data that the [definition](#meqou-foundations:def:quantum-observable-universe) and the [structural properties](#meqou-foundations:thm:qu-to-qou) of a quantum observable universe refer to, and the hypothesis $30 \in R^\times$ is what makes the arithmetic work over a general ring.

*Item 1.* $30 = 2\cdot3\cdot5$, so a unit $30$ makes each of $2$, $3$, $5$ a unit (each divides a unit), hence also $6 = 2\cdot 3$ and $120 = 2^3\cdot3\cdot5$, the order of the automorphism group $S_5$ of $\Sigma_4$.

*Item 2.* A map $\varphi\colon V_0 \to V_1$ that intertwines the quantum Casimir satisfies $c_1\,\varphi(r) = \varphi(c_0\, r)$, where $c_j = [j]_q[j+1]_q$ is the Casimir scalar on $V_j$. Here $c_0 = [0]_q[1]_q = 0$ and $c_1 = [1]_q[2]_q = q + q^{-1}$, so $(c_1 - c_0)\,\varphi(1) = 0$ with $c_1 - c_0 = [2]_q$ a unit by hypothesis. Hence $\varphi(1) = 0$, and $\varphi(r) = r\,\varphi(1) = 0$ for all $r$. At $q = 1$ the gap is $2$, a unit by item 1.

*Item 3.* $\Sigma_4$ is the complete intersection of a linear, a quadric and a cubic hypersurface in $\mathbb{P}^4$. By adjunction its canonical bundle is $\mathcal{O}(1+2+3-5) = \mathcal{O}(1)$ restricted to the curve, of degree $1\cdot2\cdot3 = 6$, so $2g - 2 = 6$, $g = 4$ and $\chi = 2 - 2g = -6$, as in the [Euler-characteristic computation](#lem:brings-euler-characteristic).

*Item 4.* Riemann--Hurwitz for a degree-$4$ cover of $\mathbb{P}^1$ reads $2g - 2 = 4(2\cdot 0 - 2) + R_{\mathrm{tot}}$, so $R_{\mathrm{tot}} = 6 + 8 = 14$ ([Riemann--Hurwitz for $\Sigma_4\to\mathbb{P}(V)$](#lem:brings-riemann-hurwitz)).

*Item 5.* Under the stated reading, the obstruction at level $n > 0$ vanishes exactly when $n \mid \chi = -6$, that is, when $n \mid 6$, and the positive divisors of $6$ are $1, 2, 3, 6$. $\square$
