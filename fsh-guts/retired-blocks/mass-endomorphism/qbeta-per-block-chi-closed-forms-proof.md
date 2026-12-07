**Proof sketch.** Each closed form is a rational function of $q$ whose denominator is a power of $q$, hence nonzero for $q > 0$. Each carries the factor $q^2 - 1$, so each vanishes at $q = 1$. The antipode pairing is the identity
$$
  -\frac{(q^2-1)(q^2+1)^2}{4q^5} \;=\; q^{-4}\Bigl(-\frac{(q^2-1)(q^2+1)^2}{4q}\Bigr),
$$
which holds because $q^{-4}\cdot q^{-1} = q^{-5}$. The ordering relation follows by substitution: with $\chi^{\mathrm{grp}}_{(2,1)} = (q^2-1)(-q^4-1)/(4q^3)$,
$$
  -P(q)\,\chi^{\mathrm{grp}}_{(2,1)}(q) \;=\; \frac{(q^2-1)(q^4+1)P(q)}{4q^3} \;=\; q^6\,\chi^{\mathrm{bor}}_{(2,1)}(q).
$$
Finally $P(1) = 2-5+5-5+5-5+2 = -1$, and the coefficient list of $P$ is symmetric, so $q^{12}P(1/q) = P(q)$.

At first order in $w = q - 1$ the three characters are $-2w$, $-w$ and $-2w$ respectively, since $q^2 - 1 = 2w + O(w^2)$ and the remaining factors evaluate at $q = 1$ to $4/4$, $2\cdot(-1)/4$ and $4/4$.

What this does not establish is the three closed forms themselves: they have to be computed from the elements $\mathcal{B}_{\mathfrak{n}}$ and $\mathcal{B}_{\mathfrak{p}}$ of $H_3(q)$ in the seminormal representations \cite{hoefsmit1974}, taking the trace of $\Delta_{T_\beta}$ in $V_{(3)}$, $V_{(2,1)}$ and $V_{(1,1,1)}$, and that computation is not carried out here.
