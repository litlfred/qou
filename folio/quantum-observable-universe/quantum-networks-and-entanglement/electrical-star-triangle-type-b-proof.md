As for Proposition \ref{prop:electrical-braid-relation}, both sides are expanded in the five words $1, e, f, ef, fe$ and compared coefficient by coefficient; the only new points are the scalar factors $\chi$ and the fact that there are four factors.

*The scalars.* The values of $\chi$ are scalars and commute with everything, so the left side is $\chi(a)\chi(c) = \chi(a + c)$ times $(1 + ae)(1 + bf)(1 + ce)(1 + df)$, and the right side is $\chi(\pi_2\pi_1^{-1})\,\chi(abc\,\pi_1^{-1}) = \chi\bigl((\pi_2 + abc)\,\pi_1^{-1}\bigr)$ times the corresponding product. Expanding gives $\pi_2 + abc = (a + c)\,\pi_1$, so the two scalars agree.

*Four factors.* Using $e^2 = f^2 = 0$, $efe = t\,e$, $fef = t\,f$ and the consequences $e\,(ef) = 0$, $f\,(ef) = t\, f$, $(ef)\,f = 0$, $(ef)(ef) = t\, ef$, one finds
$$
(1 + ae)(1 + bf)(1 + ce)(1 + df) = 1 + (a + c + t\,abc)\, e + (b + d + t\,bcd)\, f + (ab + ad + cd + t\,abcd)\, ef + bc\, fe .
$$
The relations are symmetric in $e$ and $f$, so the same formula with $e$ and $f$ exchanged expands $(1 + pf)(1 + qe)(1 + rf)(1 + se)$ for $p = bc^2d\,\pi_2^{-1}$, $q = \pi_2\pi_1^{-1}$, $r = \pi_1^2\pi_2^{-1}$, $s = abc\,\pi_1^{-1}$. Four coefficients must match.

- $ef$: on the right it is $qr = \pi_1$, and $ab + ad + cd + t\,abcd = \pi_1$ by definition.
- $e$: $q + s + t\,qrs = (\pi_2 + abc)\,\pi_1^{-1} + t\,abc = a + c + t\,abc$, by $qr = \pi_1$ and the scalar identity above.
- $f$: $p + r + t\,pqr = (bc^2d + \pi_1^2 + t\,bc^2d\,\pi_1)\,\pi_2^{-1}$, and the polynomial identity $bc^2d + \pi_1^2 + t\,bc^2d\,\pi_1 = (b + d + t\,bcd)\,\pi_2$ gives $b + d + t\,bcd$.
- $fe$: $pq + ps + rs + t\,pqrs$ reduces in the same way, with the identity $cd + a(b + d + t\,bcd) = \pi_1$, to $bc$.

The identities are checked by expanding both sides as polynomials in $a, b, c, d, t$; the only inverses used are those of $\pi_1$ and $\pi_2$. This is where the two denominators come from: $\pi_1$ is the coefficient of $ef$, which the two sides must share, and $\pi_2$ is the factor that makes the three contributions to $f$ add up to $b + d + t\,bcd$.
