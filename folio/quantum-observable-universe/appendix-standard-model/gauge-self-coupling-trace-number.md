*Let $R$ be a commutative ring, $A$ an $R$-algebra, $h \in R$, and $s, t \in A$ with*
$$
s^2 = h s + 1, \qquad t^2 = h t + 1, \qquad s t s = t s t .
$$
*Let $\tau : A \to R$ be additive, $R$-homogeneous and cyclic ($\tau(xy) = \tau(yx)$). Put*
$$
\Theta \;=\; \tau(st) - h\,\tau(s) - \tau(1),
$$
*let $f_0 = 0$, $f_1 = 1$, $f_{n+2} = h f_{n+1} + f_n$, and let $V = s(t - h)$ and $[x, y] = xy - yx$.*

1. *(Generator triple.) $\tau(V[s, t]) = \Theta$, and $\tau([s, t]^2) = 2\Theta$.*
2. *(Fourth powers.) $\tau(V[s^4, t^4]) = f_4^2\,\Theta$.*
3. *(Quartics.) For all $m, n \ge 0$, $\tau\bigl([s^{m+1}, t^{n+1}]^2\bigr) = 2\,(f_{m+1} f_{n+1})^2\,\Theta$.*
4. *(Chirality sandwiches.) Let $h = q - q^{-1}$ with $q q^{-1} = 1$, $\Pi_L = s + q^{-1}$, $\Pi_R = q - s$, $E = \Pi_L t^4 \Pi_R$ and $F = \Pi_R t^4 \Pi_L$. Then $\tau(s^6 [E, F]) = -f_6 f_4^2 (q + q^{-1})^3\,\Theta$.*
5. *(Values of $\Theta$.) With $h = q - q^{-1}$ and $q q^{-1} = 1$ as in part 4, for any map $\tau : A \to R$ with $\tau(1) = 2$, $\tau(s) = q - q^{-1}$, $\tau(st) = -1$, $\Theta = -(q^2 + 1 + q^{-2})$. For $\tau(1) = 1$, $\tau(s) = z$, $\tau(st) = z^2$, $\Theta = (z - q)(z + q^{-1})$; over a domain this vanishes exactly when $z = q$ or $z = -q^{-1}$.*

So every three-strand self-coupling word in this list is a fixed polynomial in $q$ times the single number $\Theta$, and the trace decides only $\Theta$. The first case of part 5 is the character of the two-dimensional block (the hook), the second a Markov trace with parameter $z$: over a domain, a Markov trace kills all of these words at once exactly when $z$ is an eigenvalue of a crossing. Reading $s^4$ and $t^4$ as the W carriers and $V$ as the photon vertex (so that part 2 is $WW\gamma$, part 3 at $m = n = 3$ is $WWWW$, and part 4 is $WWZ$) is the corpus naming of [the Hecke realisation](#conj:gauge-hecke-realization); it is not formalised here.
