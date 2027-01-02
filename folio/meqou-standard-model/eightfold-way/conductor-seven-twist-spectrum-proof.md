Write $\rho(\sigma_1) = YX$ in the normal form of [the odd-conductor proof](#prop:odd-braid-rep-conductor-seven), with
$Y(x, y, z) = (cz, x, y)$, $X = r \cdot R_{s,u}$ and $R_{s,u}(x, y, z) = (-x + sy + uz, y, z)$. That proof excludes every
case except $su = 2c$, $s^3c + u^3 = -5c^2$.

*Eigenvectors.* $YX(x, y, z) = r\,(cz,\ -x + sy + uz,\ y)$. If $l^3 - sl^2 - ul + c = 0$, the vector with coordinates
$(c, l^2, l)$ is nonzero (as $c \ne 0$), and $YX$ maps it to $r\,(cl,\ -c + sl^2 + ul,\ l^2) = rl\,(c, l^2, l)$.

*The parameters.* Put $\alpha = \zeta + \zeta^2 + \zeta^4$ and $\beta = \zeta^3 + \zeta^5 + \zeta^6$, the two Gauss periods
of $7$: $\alpha + \beta = -1$ and $\alpha\beta = 2$, hence $\alpha^3 + \beta^3 = 5$. Multiplying the second relation by $s^3$
and using $(su)^3 = 8c^3$ gives $c\,(s^6 + 5cs^3 + 8c^2) = 0$, and $s^6 + 5cs^3 + 8c^2 = (s^3 + \alpha^3c)(s^3 + \beta^3c)$.
So $s^3 = -\alpha^3c$ or $s^3 = -\beta^3c$. In the first case put $\varepsilon = \zeta$ and $\kappa = s/\alpha$ (here
$\alpha \ne 0$ since $\alpha\beta = 2$): then $s = \kappa\alpha$, $c = -\kappa^3$, and $su = 2c$ with $s \ne 0$ (since $su = 2c$, $c \ne 0$ and $2 \ne 0$) gives
$u = -\kappa^2\beta$. The second case is the same with $\varepsilon = \zeta^6$, which is again a root and exchanges the two
periods.

*The spectrum.* For a root $\varepsilon$ of $1 + x + \cdots + x^6$,
$l^3 - \kappa(\varepsilon + \varepsilon^2 + \varepsilon^4)l^2 + \kappa^2(\varepsilon^3 + \varepsilon^5 + \varepsilon^6)l -
\kappa^3 = (l - \kappa\varepsilon)(l - \kappa\varepsilon^2)(l - \kappa\varepsilon^4)$, a polynomial identity modulo the
cyclotomic relation. So $l = \kappa\varepsilon^j$, $j = 1, 2, 4$, are roots, and $\rho(\sigma_1)$ has the eigenvalues
$r\kappa\varepsilon^j$. Put $\mu = r\kappa \ne 0$.
