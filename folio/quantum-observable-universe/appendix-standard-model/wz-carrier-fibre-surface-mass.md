Let $q$ be the deformation parameter, $h = q - q^{-1}$ and $D = [2]_q/2 = \cosh\ln q$. Write $P_m(h) = \sum_{j=0}^{m} \tfrac12\binom{m+j}{2j} h^{2j}$ for the two-strand Plancherel trace :refterm[polynomials]{#polynomial}, so that $(q + q^{-1})\cdot 2P_m(h) = q^{2m+1} + q^{-(2m+1)}$. The carriers of [the electroweak torus-link triplet](#ident:electroweak-higgs-torus-link-triplet) are the closures $T(2,2k)$ of the two-strand braid $\sigma^{2k}$: $W$ at $k = 2$, $Z$ at $k = 3$, $H$ at $k = 4$. Let $F_k$ be the fibre (Seifert) surface of $T(2,2k)$.

*Conjecture.* The masses of the $W$ and $Z$ carriers satisfy the three premises

1. *Carrier mass on the fibre surface*: the mass of the carrier $T(2,2k)$ is read on its fibre surface $F_k$ with the raw Euler weight $D^{-\chi(F_k)}$;
2. *Step from the Hecke trace*: the trace factor of that carrier is $2P_k(h)$;
3. *Mass linear in the weight*: $m_k = c\cdot 2P_k(h)\cdot D^{-\chi(F_k)}$, with one scale $c$ for every carrier.

*Consequence.* Under the three premises
$$
\frac{M_Z}{M_W} \;=\; \frac{P_3(h)}{P_2(h)}\left(\frac{[2]_q}{2}\right)^{2}.
$$

*Why the exponent is $2$.* Seifert's algorithm on the closed two-strand braid $\sigma^{2k}$ gives two discs joined by $2k$ twisted bands, so $\chi(F_k) = 2 - 2k$: a surface of genus $k - 1$ with two boundary circles, one for each component of the link \cite{kassel2008}. The raw Euler weight of $F_k$ is therefore $D^{2k-2}$, and passing from $W$ ($k = 2$) to $Z$ ($k = 3$) adds one handle, two bands and a factor $D^2$. The Euler weight itself is not chosen. In a two-dimensional topological quantum field theory in the sense of Atiyah \cite{atiyah1988}, the amplitude of a surface is multiplicative under sewing along circles, and $\chi$ is additive there. In the rank-one doublet sector the amplitude of $\Sigma_{g,n}$ is $\lambda^{\chi}\mu^{n}$. The cylinder ($\chi = 0$, $n = 2$) is the identity and the pair of pants ($\chi = -1$, $n = 3$) carries $D$ exactly when $\mu^2 = 1$ and $\lambda^{-1}\mu^3 = D$, that is $\lambda = \mu D^{-1}$. The amplitude is then $D^{-\chi}\mu^{\chi + n}$, and $\chi + n = 2 - 2g$ is even, so for either sign of $\mu$ the weight is $D^{-\chi}$. What the premises add is that the carrier's mass is read on $F_k$ at all, that its trace factor is $2P_k$, and that the mass, not its square, is linear in the weight. If the mass squared were linear in the weight, the exponent would be $1$.

*Proof of the consequence from the premises.* By premise 3 the masses are $m_k = c\cdot 2P_k(h)\cdot D^{2k-2}$ with the same $c$, so the ratio of two masses is the ratio of their trace factors times the ratio of their weights; the scale cancels. Premise 1 gives $D^{4}/D^{2} = D^{2}$ for the weights of $Z$ and $W$, and premise 2 gives $2P_3/2P_2$ for the trace factors. With denominators cleared this is $m_Z\cdot 2P_2 = m_W\cdot 2P_3\cdot D^2$, or $4\, m_Z\cdot 2P_2 = m_W\cdot 2P_3\cdot(q+q^{-1})^2$, which is a :refterm[ring]{#ring} identity and needs no division.

*What the same rule says about the Higgs.* Applied to $H = T(2,8)$ the three premises give $M_H/M_W = (P_4/P_2)\,D^{4}$ and $M_H/M_Z = (P_4/P_3)\,D^{2}$. These are not the dressings $D^{+1}$ and $D^{-1}$ of the anchor formulas in [the Higgs-as-$T(2,8)$ conjecture](#conj:higgs-t28), so the two cannot both hold; the negative is recorded there. The Higgs row of the accuracy scorecard rests on $m_H = [3]_{q_0} v/6$ and does not use either.

*What it feeds.* With the proton-pinned $q_0$ the ratio fixes the on-shell (OS) angle $s^2_{\mathrm{OS}} = 1 - M_W^2/M_Z^2$. The modified minimal-subtraction (MS) angle $\hat s^2(M_Z)$ follows from it by the Standard Model relation $\hat s^2 = 1 - c^2_{\mathrm{OS}}(1 - \Delta\hat\rho)$ at full one loop with the higher orders of Degrassi, Gambino and Giardino \cite{degrassi-gambino-giardino2015}, so $\hat s^2(M_Z)$ is a corollary of this conjecture and carries no information beyond $s^2_{\mathrm{OS}}$.
