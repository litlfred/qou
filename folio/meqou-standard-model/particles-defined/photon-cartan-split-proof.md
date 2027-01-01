Write $u = q^{-1}$ and $b = [2]_q^{-1}$. Every entry identity is a polynomial identity in $q, u, b$ modulo $qu = 1$ and $(q+u)b = 1$.

(1) The quadratic relation and the braid relation are checked entrywise. The determinant is $-(1 + [3]_q)b^2 = -[2]_q^2 b^2 = -1$, because $[2]_q^2 = 1 + [3]_q$.

(2) $\sigma_1^{-1} = \sigma_1 - h$, and $V = \sigma_0(\sigma_1 - h)$ is computed entrywise.

(3) Write $s = \sigma_0$. If $sK = Ks$ and $sP + Ps = hP$, then $s(KP - PK) + (KP - PK)s = K(sP + Ps) - (sP + Ps)K = h(KP - PK)$, so $[\mathfrak k, \mathfrak p] \subseteq \mathfrak p$. If $P, P'$ lie in $\mathfrak p$, then $sPP' = (hP - Ps)P' = hPP' - P(hP' - P's) = PP's$, so $PP'$, and with it $[P, P']$, commutes with $s$.

For the splitting, $s^2 = hs + 1$ gives $s(s + u) = q(s + u)$, so $se = es = qe$, and $e^2 = b(s + u)e = b(q + u)e = e$. Since $s = qe - u(1 - e)$, also $s(1-e) = (1-e)s = -u(1-e)$. Hence $s$ commutes with $eXe$ and $(1-e)X(1-e)$, while $s\cdot eX(1-e) = q\,eX(1-e)$ and $eX(1-e)\cdot s = -u\,eX(1-e)$, so the anticommutator of $s$ with $eX(1-e)$ is $(q - u)\,eX(1-e) = h\,eX(1-e)$; the same holds for $(1-e)Xe$. The four Peirce pieces add up to $X$. If $X$ lies in both $\mathfrak k$ and $\mathfrak p$, then $2sX = hX$, so $X(2s - h) = 0$. But $(2s - h)^2 = 4(s^2 - hs) + h^2 = 4 + h^2 = (q + u)^2$, so $X = b^2X(2s - h)^2 = 0$. The element $J = b(2s - h)$ therefore squares to $1$. On the block $J = b\operatorname{diag}(2q - h, -2u - h) = \operatorname{diag}(1, -1)$, so $\mathfrak k$ and $\mathfrak p$ are the diagonal and off-diagonal matrices there. Products of two off-diagonal matrices are diagonal, which gives the triple bracket. The $\mathfrak p$ parts are read off the matrices.

(4) $V_{01}V_{10} = -q[3]_q\,q^{-1}\,b^2 = -[3]_q b^2$, and $[3]_q b^2 = ([2]_q^2 - 1)b^2 = 1 - b^2$. Next, $\mathrm{tr}_M(P_+) = b(z + u) = b(q + u) - b^2 = 1 - b^2$. Finally, $\kappa_4 = -b\,u\,(q^2 + 1 - qb) = -b(q + u - b) = -(1 - b^2)$, using $q^2 + 1 = q(q+u)$. The basis formula is a polynomial identity: $\operatorname{tr}(\sigma_0 M) + u\operatorname{tr}M = (q+u)M_{00}$ and $q\operatorname{tr}M - \operatorname{tr}(\sigma_0 M) = (q+u)M_{11}$. The Chebyshev identity follows by induction from $[n+2] = (q+u)[n+1] - [n]$.

(5) $\operatorname{tr}\sigma_0 = \operatorname{tr}\sigma_1 = h$. On a one-dimensional representation the generators act by commuting units $x, y$ with $xyx = yxy$. Then $xy(x - y) = 0$, hence $x = y$.
