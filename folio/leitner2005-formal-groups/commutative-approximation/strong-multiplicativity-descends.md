Let us adopt the assumption and notations in [Lemma 6.2.6](#lem:commutator-lemma). In [Proposition 5.2.2](#prop:dist-presentation), we expressed $\mathrm{Dist}(G)$ as the quotient $TX/I$. The map

$$
X\hookrightarrow\mathrm{Dist}(G)\xrightarrow{\ \Delta\ }\mathrm{Dist}(G)\otimes\mathrm{Dist}(G)\xrightarrow{\ \iota_<\otimes\iota_<\ } TX\otimes TX
$$

induces a map $\tilde\Delta\colon TX\to TX\otimes TX$. Since we know that $\mathrm{Dist}(G)$ is in fact a bi-algebra, it follows that $\tilde\Delta$ must descend to the quotient $TX/I$, so that $\tilde\Delta$ must vanish on the ideal $I$, and in particular vanishes on $G_{\eta,\zeta} = \eta\zeta - \zeta\eta - \pi_<(\eta,\zeta)$ for $\eta > \zeta\in X$. As $\mathrm{Dist}(H_i)$ is a sub-DVPS-bialgebra we know that $\Delta(\delta_{x_i^{p^r}})$, and thus $\tilde\Delta(\delta_{x_i^{p^r}})$, is expressed as a sum of terms of the form $\alpha_{\omega,\omega'}\,\omega\otimes\omega'$, $\alpha_{\omega,\omega'}\in k$, where $\omega$ and $\omega'$ are words in $X_i$. Letting $\eta = \delta_{x_i^{p^r}}$ and $\zeta = \delta_{x_j^{p^s}}$ for $i > j$, we may thus compute, by virtue of [Lemma 6.2.6](#lem:commutator-lemma), that on $X\times X$ we have

$$
(\tilde\pi_<\otimes\cdot + \cdot\otimes\tilde\pi_< + \tilde\pi_<\otimes\tilde\pi_<)\circ(1\otimes\tau\otimes 1)\circ\tilde\Delta\otimes\tilde\Delta = \tilde\Delta\circ\tilde\pi_<. \tag{6.2.7.1}
$$

We will refer to this condition as the *strong multiplicativity* of $\pi_<$.

> **Erratum E6.16.** (6.2.7.1) holds modulo $I\otimes TX + TX\otimes I$, not in $TX\otimes TX$, since Lemma 6.2.6 is a congruence modulo $I$; and "$\cdot$" in it is the product of $TX/I$ (equivalently of $C_x$ on words in a single $X_i$). The editor's reading of the computation the thesis leaves out: with $\tilde\Delta\eta = \sum\omega\otimes\omega'$ and $\tilde\Delta\zeta = \sum\theta\otimes\theta'$, every letter of $\omega,\omega'$ exceeds every letter of $\theta,\theta'$, so Lemma 6.2.6 gives $\omega\theta\otimes\omega'\theta' - \theta\omega\otimes\theta'\omega' \equiv \tilde\pi_<(\omega,\theta)\otimes\theta'\omega' + \theta\omega\otimes\tilde\pi_<(\omega',\theta') + \tilde\pi_<(\omega,\theta)\otimes\tilde\pi_<(\omega',\theta')$, and $\tilde\Delta(G_{\eta,\zeta})\equiv 0$ is then (6.2.7.1) at $(\eta,\zeta)$. Typographical: "must descends", "we now that". Compare [Definition 3.2.4](#def:first-order-conditions), 3.2.4.4, which states the identity on all of $A\otimes A$.
