*At the two-row Markov parameter $z = q^3/(q^2+1)$, $\bar z = 1/(q(q^2+1))$, $h = q - q^{-1}$:*

1. *(Markov moves.) Let the star fix the generators. The move $x \mapsto x\sigma_n^{\pm 1}$, $x \in H_n$, leaves the slot ratios of $x$ unchanged and appends the ratio*
$$
  R_+ = \frac{1 + hz}{z^2} = [4]_q\,q^{-3}, \qquad R_- = \frac{1 - h\bar z}{\bar z^2} = [4]_q\,q^{3},
$$
*independent of $x$. $R_+$ equals the framing-corrected form $[4]_q/q^3$ of the electron (its mass, measured relative to the vacuum loop, is $[4]_q/(q^3[2]^2)$), $R_+R_- = [4]_q^2$, and $R_\pm/[4]_q$ are mutually inverse, so every $g$ with $g(t) = g(1/t)$ gives the two moves the same appended term.*
2. *(Two-slot cumulant.) On $H_3$ with the Markov weights, $\tau\bigl((a + b\,t_0)(c + d\,t_1)\bigr) = \tau(a + b\,t_0)\,\tau(c + d\,t_1)$: the grouped two-slot cumulant vanishes identically.*
3. *(Ursell regrouping.) For a list $V_1, \dots, V_N$ and any $g$, $\sum_{i<j} g(V_iV_j) = (N-1)\sum_i g(V_i) + \sum_{i<j} u_{ij}$ with $u_{ij} = g(V_iV_j) - g(V_i) - g(V_j)$. The connected tower functional is unchanged by a slot of value $1$, and the binding (difference of two towers of equal length) does not depend on a constant shift of $g$. In the Möbius (Ursell) expansion of any set function on a pair, the pair term enters with coefficient $1$.*

**What fails.** The following were tested against these moves and conjugation and fail; each failure is a counterexample, recorded as refuted. The slot sum $\sum_k[D(R_k/[4]_q) - D(q^3)]$, $D(t) = f(t) + f(1/t)$, is invariant under both moves by (1) but not under conjugation: across the 11 cut points of the closed proton braid it spreads by $0.104$. Spectral class functions $\tau(F(x))$ are conjugation-invariant but fail the Markov moves, because $\tau((x\sigma)^2)/\tau(x^2)$ is not universal; in the cases tested, only the linear trace satisfies both. The per-generator grouping $\hat V_i$ used in [the mass endomorphism tower](#ident:mass-endomorphism-tower) is not conjugation-invariant. By (2), the weight $z^2$ there is the disconnected moment of the grouped pair, not a connected term.
