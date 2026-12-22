Let $\tau$ be the Archimedean realisation functor (step 9 of the canonical chain), a $\mathbb{C}$-linear map, and consider the surface-ordered multiplicative integral of the mass-identity connection--curvature pair over the :refterm[exceptional divisor]{#exceptional-divisor} $\mathcal{S}_c$, prolonged to a jet tower truncated at a finite order $N$. Fix a cycle $\gamma$ that avoids the poles of every $\lambda_{\mathrm{SW}}^{(n)}$, $n < N$, and bounds a region containing a pole set $E$ chosen independently of $n$. Assume:

1. *(jet splitting)* the multiplicative integral is the sum of its $n$-jet components, $n < N$;
2. *(per-piece identification)* for each $n < N$, $\tau$ of the $n$-jet component equals the prolonged Seiberg--Witten period $a_D^{(n)} = \oint_{\gamma}\lambda_{\mathrm{SW}}^{(n)}$, as a complex number and not only modulo $2\pi i$.

Then

$$
\tau\!\left(\mathrm{MI}\!\!\int_{\mathcal{S}_c}\bigl(\nabla_A q,\,L\wedge F^+\bigr)\right)
\;=\;
\sum_{n< N} a_D^{(n)}
\;=\;
\sum_{n< N}\oint_{\gamma}\lambda_{\mathrm{SW}}^{(n)}
\;=\;
2\pi i\sum_{p\in E}\,\sum_{n<N}\mathrm{Res}_p\,\lambda_{\mathrm{SW}}^{(n)}.
$$

Under its abelianisation hypothesis, the conjecture [Abelianisation of the MI integral on exceptional divisors](#conj:mi-sw-abelianisation) predicts the multiplicative integral at jet level $n$ as the group element $\exp(a_D^{(n)}H)$, which fixes $a_D^{(n)}$ only modulo $2\pi i$; hypothesis 2 is stronger, since it fixes the period itself, and [The Seiberg–Witten period is an algebraic residue sum](#prop:sw-period-residue-sum) identifies each $a_D^{(n)}$ as an algebraic residue sum. The same identity over the full tower $n \geq 0$ holds if, in addition, the jet series converges in the target of $\tau$ and $\tau$ is continuous for that topology.
