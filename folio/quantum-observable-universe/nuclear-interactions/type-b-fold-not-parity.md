*Let $H_n(q)$ be the Hecke algebra on the letters $\sigma_0, \ldots, \sigma_{n-2}$, with $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$, over a field in which $q \ne 0$, $q + q^{-1} \ne 0$ and $2 \ne 0$. For a letter $\sigma$ write*
$$P_+(\sigma) = \frac{\sigma + q^{-1}}{q + q^{-1}}, \qquad P_-(\sigma) = \frac{q - \sigma}{q + q^{-1}}$$
*for its projectors onto the eigenvalues $q$ and $-q^{-1}$, and let $e^- = \sigma_0\sigma_1\sigma_0$ be the electron word. Parity $P$, the map $\sigma_i \mapsto -\sigma_i$, exchanges $P_+(\sigma_i)$ and $P_-(\sigma_i)$ and sends $e^-$ to $-e^-$. Let $\theta(\sigma_i) = \sigma_{n-2-i}$ be the diagram fold, which is [conjugation by the half twist](#prop:type-b-folding-half-twist). Then:*

1. *every algebra map $\varphi$ of $H_n(q)$ that is linear over the scalars sends $P_+(\sigma)$ to $P_+(\varphi(\sigma))$, and $P_+(\varphi(\sigma)) \ne P_-(\varphi(\sigma))$; in particular $\theta$ exchanges no projector $P_+$ with a projector $P_-$;*
2. *at $n = 3$, $\theta(e^-) = e^-$, whereas $P(e^-) = -e^-$, and $e^- \ne -e^-$;*
3. *with $C$ the letter map $\sigma \mapsto \sigma^{-1}$ and $T$ the reversal of words, the composite $C\theta T$ sends $e^-$ to the time-reversed electron $e^+ = \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, while $CPT$ sends $e^-$ to $-e^+$, and $e^+ \ne -e^+$.*

*So $\theta$ cannot take the place of $P$ in a decomposition $CPT = C \cdot P \cdot T$.*

The fold is still a genuine symmetry of the Hecke algebra: its fixed subgroup in $S_n$ is the Coxeter group of type $\mathrm{B}_{\lfloor n/2 \rfloor}$ ([the fold's fixed subgroup](#prop:diagram-fold-fixed-subgroup)), and its fixed elements are the centraliser of the half twist. What fails is only its reading as parity. The reason is that $\theta$ is an algebra map that keeps $q$, so it carries each letter's $q$-line to a $q$-line; parity exchanges the two lines, and no algebra map that keeps $q$ can do that.
