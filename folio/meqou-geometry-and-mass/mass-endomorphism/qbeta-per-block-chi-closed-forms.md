**Per-block character closed forms and antipode pairing**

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

**Only $\chi_{(2,1)}$ distinguishes the canonical word from the grouped word, and it is the only two-dimensional block.** In $V_{(3)}$ and $V_{(1,1,1)}$ the generators act by scalars, so they commute and the two words have the same character there: literally the same rational function. In $V_{(2,1)}$ the generators do not commute, and the character moves. The forms above are those of the canonical borromean word $(\sigma_0\sigma_1^{-1})^3$; the grouped-word expression $\chi_{(2,1)}^{\mathrm{grp}}(q) := (q^2-1)(-q^4-1)/(4q^3)$ (all $\sigma_0$ crossings followed by all $\sigma_1$ crossings), and the two are related by

$$
  q^{6}\,\chi_{(2,1)}^{\mathrm{bor}}(q)
  \;=\; -P(q)\,\chi_{(2,1)}^{\mathrm{grp}}(q).
$$

Since $P(1) = -1$, the two frames **agree at the classical point**, so everything resting on the vanishing below is the same for both words. $P$ is palindromic, $q^{12}P(1/q) = P(q)$, a consistency check that appeals to no numerical anchor.

Each block vanishes at the classical point $q = 1$. The antipode pairing relates the sign and trivial representations for all $q > 0$:

$$
  \chi_{(1,1,1)}(\Delta_{T_\beta})(q)
  \;=\; q^{-4} \chi_{(3)}(\Delta_{T_\beta})(q).
$$

*Proof.* Fix the canonical eleven-letter Borromean proton and neutron words in $H_3(q)$ with common core $C = (\sigma_0\sigma_1^{-1})^3$ and averaged crossing elements $\mathrm{avg}_i = \tfrac{1}{2}(\sigma_i + \sigma_i^{-1})$:
$$
  \mathcal{B}_{\mathfrak{p}} \;=\; C\,\sigma_0\,\mathrm{avg}_0\,\mathrm{avg}_1\,\sigma_0^2,
  \qquad
  \mathcal{B}_{\mathfrak{n}} \;=\; C\,\mathrm{avg}_0^2\,\sigma_1^{-1}\,\sigma_0^2,
  \qquad
  \Delta_{T_\beta} \;=\; \mathcal{B}_{\mathfrak{n}} - \mathcal{B}_{\mathfrak{p}}.
$$
Over any commutative ring containing $q$ and $q^{-1}$ ($q q^{-1} = 1$), the three irreducible representations of $H_3(q)$ \cite{hoefsmit1974} are realised as follows:
1. On the trivial module $V_{(3)}$, $\sigma_i \mapsto q$ and $2\,\mathrm{avg}_i \mapsto q + q^{-1}$. The core acts as $(q q^{-1})^3 = 1$, giving
   $$4\chi_{(3)}(\Delta_{T_\beta}) = (q + q^{-1})^2 (q^{-1} - q) q^2 = -\frac{(q^2 - 1)(q^2 + 1)^2}{q}.$$
2. On the sign module $V_{(1,1,1)}$, $\sigma_i \mapsto -q^{-1}$ and $2\,\mathrm{avg}_i \mapsto -(q + q^{-1})$. Again the core acts as $((-q^{-1})(-q))^3 = 1$, giving
   $$4\chi_{(1,1,1)}(\Delta_{T_\beta}) = (q + q^{-1})^2 (q^{-1} - q) q^{-2} = -\frac{(q^2 - 1)(q^2 + 1)^2}{q^5} = q^{-4}\cdot 4\chi_{(3)}(\Delta_{T_\beta}).$$
3. The module $V_{(2,1)}$ is free of rank two, on generators $e_1, e_2$, and in its integral Burau form the generators of $H_3(q)$ act by the endomorphisms
   $$T_0 e_1 = q\,e_1 + e_2, \quad T_0 e_2 = -q^{-1} e_2, \qquad T_1 e_1 = -q^{-1} e_1, \quad T_1 e_2 = e_1 + q\,e_2.$$
   They satisfy the quadratic relations $T_i^2 = (q - q^{-1})T_i + \mathrm{id}$ and the braid relation $T_0 T_1 T_0 = T_1 T_0 T_1$, with $T_i^{-1} = T_i - (q - q^{-1})\,\mathrm{id}$. Multiplying each of the eleven factors by $q$ clears all negative powers, so every factor is an endomorphism defined over $\mathbb{Z}[q]$; taking traces of $q^{11}\cdot 4\mathcal{B}_{\mathfrak{n}}$ and $q^{11}\cdot 4\mathcal{B}_{\mathfrak{p}}$ and cancelling $q^2$ yields
   $$4 q^9\,\chi_{(2,1)}(\Delta_{T_\beta}) = (q^2 - 1)(q^4 + 1)\,P(q),$$
   with $P(q) = 2q^{12} - 5q^{10} + 5q^8 - 5q^6 + 5q^4 - 5q^2 + 2$.

Direct expansion confirms $q^{12}P(q^{-1}) = P(q)$ and $P(1) = -1$. Every closed form carries the factor $q^2 - 1$, so all three characters vanish at $q = 1$, with first-order coefficients $-2$, $-1$, and $-2$ in $w = q - 1$. Substituting $\chi^{\mathrm{grp}}_{(2,1)} = (q^2-1)(-q^4-1)/(4q^3)$ yields $q^6\chi^{\mathrm{bor}}_{(2,1)} = -P(q)\chi^{\mathrm{grp}}_{(2,1)}$. $\square$
