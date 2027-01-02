*This definition records a choice of the model, not a derived statement.*

Let $V = \sigma_1\sigma_2^{-1}$, and let $M_p$ and $M_n$ be $V^3$ acting on the proton weight space $W_p$ and on the neutron weight space $W_n$ of the three-strand representation, as in [the γγ base](#meqou-standard-model:def:nucleon-elements-gamma-gamma-base). The Cartan weight $K^{\otimes 3}$ acts as $q^{-1}$ on $W_p$ and as $q$ on $W_n$. The *weak amplitude* of free-neutron decay is the difference of the sector readings,
$$\varepsilon = \varphi\bigl(K^{\otimes 3} M_n\bigr) - \varphi\bigl(K^{\otimes 3} M_p\bigr),$$
where $\varphi$ is a state on the sector algebra $\operatorname{End}(W)$: linear, tracial and unital.

The choice fixes no normaliser, no energy unit and no vertex factor; each of these follows or is excluded. On $\operatorname{End}(W)$ with $\dim W = 3$, a tracial unital state is $\operatorname{tr}/3$, so the normalisation is forced. Since $\operatorname{tr} V^3 = -P(q)\,q^{-6}$ on both weight spaces, with $P(q) = q^{12} - 3q^{10} + 3q^8 - 5q^6 + 3q^4 - 3q^2 + 1$, it follows that
$$\varepsilon = -\frac{(q - q^{-1})\,P(q)}{3\,q^{6}}.$$
This vanishes at $q = 1$ and changes sign under $q \mapsto q^{-1}$. For $q > 1$, a handed factor $(1+o)^{-k}$ on $\varepsilon$, with $o\,(q + q^{-1}) = q - q^{-1}$, keeps that sign change only for $k = 0$, so no such factor enters. With the nucleon mass-split scale of [C3](#meqou-standard-model:def:decay-energy-scale), the β-decay $Q$-value is $Q_\beta = |\varepsilon|\,\Lambda - m_e$.

The choice is the identification of the weak amplitude with this functional. That $\varepsilon$ is a difference of sector readings is the content of the [decay functional](#meqou-standard-model:def:decay-functional-weight-trace); that the readings are states, with the selected elements $V^3$, is what is chosen. Neither is fixed by the axioms: over one model of the axioms, the same state with the Cartan weight in the density, conditioned on the charge sector, reads $\varphi(M_n) - \varphi(M_p) = 0$, and a selection with another state value reads another amplitude, as is proved in Lean.
