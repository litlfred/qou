**Conditional on [Quarks as Borromean-linked unknots over the exceptional divisor](../mass-theory/borromean-quark.md).**
*Let $h = q - q^{-1}$ and let $p = L_+ - \tfrac h2\sigma_0$ and $n = L_+ - h\sigma_0 - \tfrac h2\sigma_1 + \tfrac{h^2}{2}\gamma$ be the single-wrap :refterm[proton]{#categorical-proton} $[u,u,d]$ and :refterm[neutron]{#categorical-neutron} $[u,d,d]$ in $H_3(q)$. Let $\chi_{(3)}, \chi_{(2,1)}, \chi_{(1,1,1)}$ be the characters of $H_3(q)$ and $y_\lambda$ the Markov weights at $z = q^3/(q^2+1)$. Then*

$$
\chi_{(2,1)}(n) = \chi_{(2,1)}(p), \qquad
\chi_{(3)}(n) - \chi_{(3)}(p) = -\frac{h}{q}\,\chi_{(3)}(p), \qquad
\chi_{(1,1,1)}(n) - \chi_{(1,1,1)}(p) = hq\,\chi_{(1,1,1)}(p),
$$

*and, since $y_{(1,1,1)} = 0$,*

$$
\mathrm{tr}_M(n) - \mathrm{tr}_M(p) \;=\; -\frac{h}{q}\,y_{(3)}\,\chi_{(3)}(p),
\qquad y_{(3)} = \frac{q^4+1}{(q^2+1)^2}.
$$

*The neutron–proton trace difference lies entirely in the trivial channel and is the proton's trivial channel times $-h/q$.*

Here $\chi_{(3)}(T_w) = q^{\ell(w)}$, $\chi_{(1,1,1)}(T_w) = (-q^{-1})^{\ell(w)}$, and $\chi_{(2,1)}$ takes the values $2, h, h, -1, -1, 0$ on $\gamma, \sigma_0, \sigma_1, L_+, L_-, \sigma_0\sigma_1\sigma_0$. The proton's trivial character is $\chi_{(3)}(p) = q\,(q - \tfrac h2)$.

With the decay scale fixed by the [symbolic $Q$-value](../nuclear-interactions/neutron-qvalue-symbolic.md), $\mathfrak{Q}_\beta = |\mathrm{tr}_M(n - p)|\,E_0$, the statement reads

$$
\mathfrak{Q}_\beta \;=\; \frac{h}{q}\;E_0\;y_{(3)}\,\chi_{(3)}(p),
$$

so the energy $E_0\,y_{(3)}\chi_{(3)}(p)$ of the proton's trivial channel and the $Q$-value differ by the single factor $h/q = 1 - q^{-2}$. Neither side has a definite bar parity: the [bar involution](#meqou-foundations:def:bar-involution) sends $h/q$ to $-hq$.

Scope. The identities are exact and do not depend on any numerical match. They give no value for the deuteron binding energy. The binding law $B = E_0 \log(\mathrm{tr}_{\mathrm{free}}/\mathrm{tr}_{\mathrm{atom}})$ needs a $\gamma\gamma$-selected bond word, on which the deuteron has not been computed.
