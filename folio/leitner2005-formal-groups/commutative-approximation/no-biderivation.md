**6.2.1.1.** A cautionary note is required. We recall that in the characteristic zero situation we have two bi-derivations on $S\mathfrak{g}$, the KKS Poisson structure and its skewed version $\pi_<$. In the positive characteristic situation, we cannot, in general, hope to have a bi-derivation $\pi$ on $\mathrm{Dist}(H)$ for a smooth commutative formal group $H$ which behaves well with taking $p$-powers as the bi-derivation law would imply that

$$
0 \overset{\mathrm{REQ}}{=} \pi(\eta^p - R_\eta, \zeta) = p!\,\eta^{p-1}\pi(\eta,\zeta) - \pi(R_\eta,\zeta) = -\pi(R_\eta, g). \tag{6.2.1.1.1}
$$

Of course, if $H = \mathbb{G}_a^n$ then $R_\eta = 0$ and so (6.2.1.1.1) holds. Nevertheless, we will obtain a formula for the first order deformation analogous to the skew Poisson structure of $S\mathfrak{g}$ which is "almost" a bi-derivation.

**6.2.1.2.** Let $(H_i\hookrightarrow G)$ be a generating family for a 1-geometric $G$. We recall ([Remark 5.2.1](#rem:dist-quotient-setup)) that with the choice of an ordered coordinate system $x_< = \{x_1 < \dots < x_n\}$ for $G$, we obtain a map $\iota_<\colon\mathrm{Dist}(G)\hookrightarrow TX$ where $X := \{\delta_{x_i^{p^r}} \mid 1\le i\le n,\ r\ge 0\}\subseteq\mathrm{Dist}(G)$. We note that the $\mathrm{Dist}(H_i)$ form $k$-sub-DVPS-bialgebras as $x$ is a geometric coordinate system, so that

$$
(\delta_{x_i^{p^r}})^p = \sum_j\rho^{i,r}_j\,\delta_{x_i^j} =: R(\delta_{x_i^{p^r}})\in\mathrm{Dist}(H_i)\subseteq\mathrm{Dist}(G).
$$

As a result, we obtain that the $<$-expansion $R_<(\delta_{x_i^{p^r}})$ of $R(\delta_{x_i^{p^r}})$ is independent of the choice of ordering used on the coordinate system $x$ and only involves terms of words in $X_i := \{\delta_{x_i^{p^s}} \mid s\ge 0\}$. Let us denote for $\eta\in X_i$: $F(\eta) := \eta^p - R_<(\eta)\in TX_i\subseteq TX$.

> **Erratum E6.8.** In (6.2.1.1.1) the bi-derivation law gives $p\,\eta^{p-1}\pi(\eta,\zeta)$, not $p!\,\eta^{p-1}\pi(\eta,\zeta)$, and the last term $\pi(R_\eta, g)$ should be $\pi(R_\eta,\zeta)$. Both coefficients vanish in characteristic $p$, so the conclusion, $\pi(R_\eta,\zeta) = 0$, is unchanged.
