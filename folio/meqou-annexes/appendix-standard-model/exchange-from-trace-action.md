Let $R$ be a commutative ring. A field $A$ has finitely many components in $R$. Let $K$ be a symmetric matrix over $R$ with inverse $G$, and let $b$ be a unit with inverse $c$. For a source $J$ put
$$
  S_J(A) = b\,\langle A, K A\rangle - 2\,\langle A, J\rangle .
$$
Here $b$ is the *norm* of the charge that the field couples to, which is one over the squared coupling, and $K$ is the *kinetic kernel*.

1. **The exchange.** For every $B$, $\;S_J(c\,G J + B) = -c\,\langle J, G J\rangle + b\,\langle B, K B\rangle$. If $J = t\,j + t'\,j'$ is made by two strands with charges $t$ and $t'$, the part of $c\,\langle J, GJ\rangle$ that contains both strands is $2\,c\,t\,t'\,\langle j, G j'\rangle$.

Take several fields with the same kernel $K$, coupled to charges that are orthogonal. Their action is a sum of actions as above, so their exchanges add. The factor $\langle j, G j'\rangle$ is common to all, and each charge is exchanged with the *strength* $c$, one over its norm.

Now let the norms come from one trace over the five strands, with weight $\mu$ on the two weak isospin strands and weight $\nu$ on the three colour strands. Let $T_3 = \mathrm{diag}(\tfrac12, -\tfrac12, 0, 0, 0)$, $Y = \mathrm{diag}(\tfrac12, \tfrac12, -\tfrac13, -\tfrac13, -\tfrac13)$ and $C = \mathrm{diag}(0, 0, \tfrac12, -\tfrac12, 0)$. The weight is constant on each kind of strand, so all generators of colour, normalised like $C$, have the norm of $C$, and those of isospin have the norm of $T_3$. The statements on norms are free of fractions when read for $2T_3$, $6Y$ and $2C$.

2. **Norms.** $T_3$, $Y$ and $C$ have the norms $\tfrac{\mu}{2}$, $\tfrac{2\nu + 3\mu}{6}$ and $\tfrac{\nu}{2}$, and each two of them are orthogonal.
3. **One factor means equal weights.** Let $R$ be linearly ordered and $\mu, \nu > 0$. Suppose that the three norms are units, and let $r$ and $s$ be the strengths of $Y$ and of $C$, divided by the strength of $T_3$. Then $r\,(2\nu + 3\mu) = 3\mu$ and $s\,\nu = \mu$. Take the entries of [the table of exponents](#prop:strand-order-coupling-ratio) at this $r$, and give the part of the colour entries that comes from the simple factor the weight $s$. The following are equivalent:
   - the antisymmetric entries $9(r - 3)$ and $4r - 24s$ of like pairs agree;
   - the symmetric entries $9(1 + r)$ and $12s + 4r$ of like pairs agree;
   - $5r = 3$;
   - $\mu = \nu$.
4. **Averaged quantum weights are not equal.** Let $d > 2$ in a linearly ordered ring. Then $2(d^2 - 1) \ne 3d$. With $d = [2]_q$ these are six times the averages $[3]_q/3$ and $[2]_q/2$ of the quantum trace over a colour strand and over an isospin strand.

That a trace over the fermions relates the couplings as in $SU(5)$ is due to Chamseddine and Connes \cite{chamseddine-connes-1997}.

*Volume 0 core:* Standard Model specialization of Volume 0 [quadratic exchange in a weighted trace action](#meqou-foundations:prop:weighted-trace-action-exchange) (reading $T_2, C_2, Y_6$ as weak isospin, colour, and hypercharge).
