Let $R$ be a commutative ring and let $\nu, p, \kappa, \alpha, E \in R$. As in Proposition \ref{prop:coulomb-ladder-from-radial-equation}, write $\theta P = XP' + (\nu - pX)P$ for the action of $r\tfrac{d}{dr}$ on $r^{\nu}e^{-pr}P(r)$. Say that $P_0, P_1 \in R[X]$ solve the *radial Dirac–Coulomb pair* if
$$
  \theta P_0 = -\kappa P_0 + \alpha P_1 + (E + 1)\,X P_1, \qquad
  \theta P_1 = -\alpha P_0 + \kappa P_1 - (E - 1)\,X P_0 ,
$$
the pair $r y_0' = -\kappa y_0 + \alpha y_1 + (E + 1) r y_1$, $r y_1' = -\alpha y_0 + \kappa y_1 - (E - 1) r y_0$ for $y_i = r^{\nu}e^{-pr}P_i(r)$.

1. *(Levels.)* Let $P_0, P_1$ solve the pair, both of degree at most $n$. Suppose $2$, $p$, the coefficient of $X^n$ in $P_0$ and the constant term of $P_0$ are not zero divisors. Then, with $N = n + \nu$,
$$
  \nu^2 = \kappa^2 - \alpha^2 \qquad\text{and}\qquad E^2\,(N^2 + \alpha^2) = N^2 .
$$
On the way, $E^2 + p^2 = 1$ and $E\alpha = pN$.
2. *(Existence.)* Let $n \ge 0$ and suppose $\nu^2 = \kappa^2 - \alpha^2$, $E^2 + p^2 = 1$ and $E\alpha = p\,(n + \nu)$. With $L = L_{\nu,p,n}$ the polynomial of Proposition \ref{prop:coulomb-ladder-from-radial-equation} and $S = \nu L' + pn\,L$, the polynomials
$$
  P_0 = (\kappa - \nu)(\nu - E\kappa)\,L + \alpha\, S, \qquad P_1 = \alpha(\nu - E\kappa)\,L + (\kappa - \nu)\, S
$$
solve the pair. If moreover $R$ is a domain of characteristic $0$, $n \ge 1$, and $\nu, p, \alpha \ne 0$, then $P_0 \ne 0$ or $P_1 \ne 0$. This holds for either sign of $\kappa$.
3. *(The lowest state.)* If $P_0, P_1$ solve the pair, both are constants, and $P_0(0)$ is not a zero divisor, then $\alpha p = -(\kappa + \nu)(E + 1)$. Hence, over a strictly ordered commutative ring whose order is linear, with $P_0 \ne 0$, $\alpha, p, E > 0$ and $\nu \ge 0$, one has $\kappa < 0$.
4. *(Agreement at order $\alpha^4$.)* Let $M, \kappa, \alpha, \varepsilon, E \in R$ with $\alpha^6 = 0$ and $\varepsilon\,(2\kappa - \alpha^2\varepsilon) = 1$. Put $\nu = \kappa - \alpha^2\varepsilon$, $N = M - \alpha^2\varepsilon$ and
$$
  \Lambda = 8M^4\kappa - 4\alpha^2M^2\kappa + \alpha^4\,(3\kappa - 4M) .
$$
Then $\nu^2 = \kappa^2 - \alpha^2$ and $\Lambda^2(N^2 + \alpha^2) = (8M^4\kappa)^2N^2$. If $E^2(N^2 + \alpha^2) = N^2$ and $(8M^4\kappa E + \Lambda)(N^2 + \alpha^2)$ is not a zero divisor, then $8M^4\kappa\,E = \Lambda$.

The relations of part 1 involve $\kappa$ only through $\kappa^2$, so in part 4 one may take $\kappa > 0$ and $M = n + \kappa$, which makes $N = n + \nu$ the number of part 1. Part 4 then says that $E = 1 - \alpha^2/(2M^2) + \alpha^4(3\kappa - 4M)/(8\kappa M^4)$ up to order $\alpha^4$, on the branch singled out by the regularity hypothesis. Part 3 says that at radial degree $0$ only the negative sign of $\kappa$ occurs, whereas part 2 gives a state for both signs at every $n \ge 1$. Polynomial states are the only states considered, as in Proposition \ref{prop:coulomb-ladder-from-radial-equation}.

**Remark (classical formula recovered).** In units $mc^2 = 1$, with $\alpha$ the Coulomb coupling and $\kappa = \pm(j + \tfrac12)$ the Dirac quantum number, part 1 is the Sommerfeld fine-structure formula
$$
  E = \Bigl(1 + \frac{\alpha^2}{\bigl(n + \sqrt{\kappa^2 - \alpha^2}\bigr)^2}\Bigr)^{-1/2},
$$
which Dirac's equation reproduces \cite{dirac1928, bethesalpeter1957}. Here it is derived from the radial pair by comparing coefficients, without solving a differential equation. Part 4 is its expansion: the rest energy, the Bohr level $-\alpha^2/(2M^2)$ and the fine-structure shift $\alpha^4(3|\kappa| - 4M)/(8|\kappa| M^4)$, with $|\kappa| = j + \tfrac12$, which depends only on $M$ and $j$. The three first-order terms of Proposition \ref{prop:dirac-coulomb-first-order} (quartic kinetic, spin–orbit, contact), in units $m = c = 1$ and averaged on the normalised states of Proposition \ref{prop:coulomb-ladder-from-radial-equation}, give a shift $\delta E$ with $|\kappa| \cdot 8\,\delta E = (3|\kappa| - 4M)\,p^4$, where $M = n_r + \ell + 1$ is the principal number; with $pM = \alpha$ this becomes $M^4|\kappa| \cdot 8\,\delta E = \alpha^4(3|\kappa| - 4M)$, the $\alpha^4$ term of $\Lambda$. This agreement with first-order perturbation theory is formalised in Lean, for $j = \ell \pm \tfrac12$ and for $\ell = 0$; it is not part of the statement.
