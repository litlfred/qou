Let $G$ be a 1-geometric formal group. Let $H_i\hookrightarrow G$ be a generating family of one-parameter subgroups with geometric coordinates $x_i$ corresponding to $H_i$. We wish to discuss the effect of the choice $<$ and $<'$ of two orderings for $x = \{x_1,\dots,x_n\}$. As any ordering differs from a given ordering by the action of the symmetric group $\Sigma_n$, it is enough to give an isomorphism relation between $\pi_<$ and $\pi_{<_\tau}$ where $<_\tau$ is the ordering obtained from $<$ via the adjacent transposition $\tau = (i, i+1)$.

We recall that the inverse (or antipode) $\mathrm{inv}\colon\mathrm{Dist}(G)\to\mathrm{Dist}(G)$ is an anti-algebra automorphism, $\mathrm{inv}(fg) = \mathrm{inv}(g)\,\mathrm{inv}(f)$ for $f, g\in\mathrm{Dist}(G)$. Define, as usual, $X = \{\delta_{x_i^{p^r}} \mid 1\le i\le n,\ r\ge 0\}\subseteq\mathrm{Dist}(G)$. Then for $\eta = \delta_{x_{i+1}^{p^r}} > \zeta = \delta_{x_i^{p^s}}\in X$ we have $\tilde\pi_<(\eta,\zeta) = \pi_<(\eta,\zeta) = \eta\zeta - \zeta\eta$ and $\tilde\pi_<(\zeta,\eta) = \pi_<(\zeta,\eta) = 0$. Now $\eta <_\tau \zeta$, and we recall that our coordinates $x_j$ were chosen to correspond to subgroups $H_j$ so that $\mathrm{inv}(\delta_{x_j^{p^t}})$ is entirely expressible as sums of products of $\delta_{x_j^{p^u}}$'s. It follows by [Lemma 6.2.6](#lem:commutator-lemma) that we have

```tex
\[
\begin{aligned}
\mathrm{inv}\circ\tilde\pi_<(\eta,\zeta) &\equiv \mathrm{inv}(\eta\zeta - \zeta\eta) \equiv \mathrm{inv}(\zeta)\mathrm{inv}(\eta) - \mathrm{inv}(\eta)\mathrm{inv}(\zeta) \equiv \tilde\pi_{<_\tau}(\mathrm{inv}(\zeta), \mathrm{inv}(\eta)) \pmod I,\\
\mathrm{inv}\circ\tilde\pi_<(\zeta,\eta) &\equiv \mathrm{inv}(0) \equiv 0 \equiv \tilde\pi_{<_\tau}(\mathrm{inv}(\eta), \mathrm{inv}(\zeta)) \pmod I.
\end{aligned}
\]
```

It follows that the morphism $\mathrm{Dist}(\prod_i H_i)\to\mathrm{Dist}(\prod_i H_i)$ given by $\delta_{x_j^{p^r}}\mapsto\mathrm{inv}(\delta_{x_j^{p^r}})$ for $j\in\{i, i+1\}$ and $\delta_{x_j^{p^r}}\mapsto\delta_{x_j^{p^r}}$ otherwise is skew-Poisson. It only fails to be an isomorphism of SPL1 in that the orderings are not preserved.

> **Erratum E6.29 (settled).** The two congruences do not show that the map is skew-Poisson in the sense of [Definition 6.1.5](#def:spl1), which asks $\tilde\star'_1\circ(\tilde F\otimes\tilde F) = \tilde F\circ\tilde\star_1$. With $F = \mathrm{inv}$ on $H_i, H_{i+1}$, the first congruence gives $F\circ\tilde\pi_<(\eta,\zeta) = \tilde\pi_{<_\tau}(F\zeta, F\eta)$, with the arguments *swapped*, while the condition asks for $\tilde\pi_{<_\tau}(F\eta, F\zeta)$, which by the second congruence's reasoning is $0$ (for $<_\tau$, $\eta$ is now the smaller letter). So, unless $\pi_<(\eta,\zeta) = 0$, $F$ satisfies $F\circ\tilde\pi_< = \tilde\pi_{<_\tau}\circ\tau\circ(F\otimes F)$: it is an *anti*-skew-Poisson map, as one expects from an anti-automorphism. The conclusion (change of ordering is controlled by $\mathrm{inv}$) seems right, but "is skew-Poisson" should be "anti-skew-Poisson", and the relation to SPL1 morphisms needs restating. Also unaddressed: the pairs $(\eta, \zeta)$ with one letter from $X_i\cup X_{i+1}$ and the other from some $X_j$, $j\notin\{i,i+1\}$, on which $F$ is the identity on one side and $\mathrm{inv}$ on the other. This affects the "second main result" stated in the Introduction ([coordinates and orderings](#intro-coordinates)). **Settled 2026-11-29 (delegated by the author):** "Is skew-Poisson" is corrected to "is anti-skew-Poisson". The mixed pairs, with one letter in $X_i\cup X_{i+1}$ and the other in some $X_j$ with $j\notin\{i,i+1\}$, are recorded as not treated by the thesis.


**Corrected conclusion (this edition, erratum E6.29).** Since $\mathrm{inv}$ is an anti-automorphism, $\mathrm{inv}(\eta\zeta - \zeta\eta) = \mathrm{inv}(\zeta)\mathrm{inv}(\eta) - \mathrm{inv}(\eta)\mathrm{inv}(\zeta)$: it carries the commutator to the commutator with its arguments exchanged. So for letters $\eta,\zeta\in X_i\cup X_{i+1}$ the morphism $F$ above satisfies

$$
F\circ\tilde\pi_< \equiv \tilde\pi_{<_\tau}\circ\tau\circ(F\otimes F) \pmod I,
$$

that is, $F$ is *anti-skew-Poisson*. The pairs with one letter in $X_i\cup X_{i+1}$ and the other in $X_j$, $j\notin\{i,i+1\}$, are not treated by the thesis. (Lean: `Leitner2005.Thesis.antiHom_commutator`, the commutator identity for any additive anti-homomorphism.)
