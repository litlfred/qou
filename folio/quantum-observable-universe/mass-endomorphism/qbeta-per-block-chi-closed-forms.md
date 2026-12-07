# Per-block character closed forms and antipode pairing

For all $q > 0$, the per-block characters over $H_3(q)$ take the exact rational forms:

$$
  \chi_{(3)}(\Delta_{T_\beta})(q)
  \;=\; -\frac{(q^2 - 1)(q^2 + 1)^2}{4q},
$$
$$
  \chi_{(2,1)}(\Delta_{T_\beta})(q)
  \;=\; \frac{(q^2 - 1)(q^4 + 1)\,P(q)}{4q^{9}},
  \qquad
  P(q) = 2q^{12} - 5q^{10} + 5q^{8} - 5q^{6} + 5q^{4} - 5q^{2} + 2,
$$
$$
  \chi_{(1,1,1)}(\Delta_{T_\beta})(q)
  \;=\; -\frac{(q^2 - 1)(q^2 + 1)^2}{4q^5}.
$$

**Only $\chi_{(2,1)}$ depends on the order in which the two nucleon strands are braided, and it is the only two-dimensional block.** In $V_{(3)}$ and $V_{(1,1,1)}$ the generators act by scalars, so they commute and the intra-nucleon ordering cannot reach those characters: the two orderings give literally the same rational function there. In $V_{(2,1)}$ the generators do not commute, and the character moves. The forms above are those of the canonical borromean word $(\sigma_0\sigma_1^{-1})^3$; the grouped word — all $\sigma_0$ crossings, then all $\sigma_1$ — gives $(q^2-1)(-q^4-1)/(4q^3)$ instead, and the two are related by

$$
  q^{6}\,\chi_{(2,1)}^{\mathrm{bor}}(q)
  \;=\; -P(q)\,\chi_{(2,1)}^{\mathrm{grp}}(q).
$$

Since $P(1) = -1$, the two frames **agree at the classical point**, so everything resting on the vanishing below is independent of the ordering. $P$ is palindromic, $q^{12}P(1/q) = P(q)$ — a consistency check that appeals to no numerical anchor.

Each block vanishes at the classical point $q = 1$. The antipode pairing relates the sign and trivial representations for all $q > 0$:

$$
  \chi_{(1,1,1)}(\Delta_{T_\beta})(q)
  \;=\; q^{-4} \chi_{(3)}(\Delta_{T_\beta})(q).
$$

*Evidence.* The stated forms are mutually consistent. Each is a rational function whose denominator is a power of $q$, so each is defined for $q > 0$, and each carries the factor $q^2 - 1$, so each vanishes at $q = 1$. The antipode pairing is the identity $q^{-4} \cdot q^{-1} = q^{-5}$ between the first and third forms. Substituting $\chi^{\mathrm{grp}}_{(2,1)} = (q^2-1)(-q^4-1)/(4q^3)$ gives $-P(q)\,\chi^{\mathrm{grp}}_{(2,1)}(q) = (q^2-1)(q^4+1)P(q)/(4q^3) = q^6\,\chi^{\mathrm{bor}}_{(2,1)}(q)$. Finally $P(1) = 2-5+5-5+5-5+2 = -1$, and the coefficient list of $P$ is symmetric. At first order in $w = q - 1$ the three characters are $-2w$, $-w$ and $-2w$. What is open is that these rational functions are the characters of $\Delta_{T_\beta} = \mathcal{B}_{\mathfrak{n}} - \mathcal{B}_{\mathfrak{p}}$: that requires fixing the words $\mathcal{B}_{\mathfrak{n}}$ and $\mathcal{B}_{\mathfrak{p}}$ and taking traces in the seminormal representations $V_{(3)}$, $V_{(2,1)}$, $V_{(1,1,1)}$ \cite{hoefsmit1974}.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs, physical observables, and numerical evaluation at the aether parameter $q_0$. Generic categorical or $q$-deformation identities remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.
