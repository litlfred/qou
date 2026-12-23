*Let $f \in \mathbb{Q}(u)$ and $\zeta \in \mathbb{C}$. If $f$ has a pole of order $k \ge 1$ at $\zeta$, with Laurent expansion $f(u) = \sum_{j \ge -k} c_j\,(u - \zeta)^j$ there, the **principal part** of $f$ at $\zeta$ is*

$$
  \mathrm{PP}_\zeta f(u) \;:=\; \sum_{j=1}^{k} \frac{c_{-j}}{(u - \zeta)^{j}},
  \qquad
  c_{-j} \;=\; \mathrm{Res}_{u = \zeta}\bigl[(u - \zeta)^{j-1} f(u)\bigr];
$$

*if $f$ is regular at $\zeta$, put $\mathrm{PP}_\zeta f := 0$. The **:defterm[cyclotomic principal parts]{#cyclotomic-principal-part}** of $f$ are its principal parts $\mathrm{PP}_\zeta f$ at the roots of unity $\zeta$, and its **cyclotomic-regular part** is*

$$
  f^{\mathrm{reg}} \;:=\; f \;-\; \sum_{\zeta \text{ a root of unity}} \mathrm{PP}_\zeta f .
$$

The sum is finite, because $f$ has finitely many poles. Each $\mathrm{PP}_\zeta f$ is regular away from $\zeta$ and $f - \mathrm{PP}_\zeta f$ is regular at $\zeta$, so $f^{\mathrm{reg}}$ has no pole at any root of unity; its poles are the poles of $f$ that are not roots of unity, with the same principal parts there. The principal parts at the roots of one cyclotomic polynomial are permuted by the Galois group of $\mathbb{Q}(\zeta)/\mathbb{Q}$ together with their coefficients, so their sum, and with it $f^{\mathrm{reg}}$, again lies in $\mathbb{Q}(u)$.

This is the Mittag-Leffler decomposition specialised to a rational function \cite{ahlfors1979}, equivalently its partial-fraction decomposition over $\mathbb{Q}(\zeta)$ \cite{lang2002algebra}. Nothing in it is formal or asymptotic: each principal part is a rational function, and for any $u_0$ that is not a pole of $f$ the identity $f(u_0) = f^{\mathrm{reg}}(u_0) + \sum_\zeta \mathrm{PP}_\zeta f(u_0)$ holds between complex numbers. For a simple pole the principal part is the residue times the Cauchy kernel, $\mathrm{PP}_\zeta f(u) = \mathrm{Res}_{u=\zeta} f \,/\, (u - \zeta)$.
