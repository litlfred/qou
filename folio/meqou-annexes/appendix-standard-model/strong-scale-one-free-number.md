*Let $R$ be a strictly ordered commutative ring with a logarithm $\log$ of positive elements (additive on products and strictly increasing), and let $q > 1$ be a unit and $m_p > 0$. Let $\Phi$ be a strictly increasing map of the positive elements onto themselves, $b > 0$ and $c \in R$. For $\Lambda > 0$ and $s \in R$ say that a function $u$ of the scale runs with anchor $\Lambda$ and reading $s$ if*

$$
  \Phi(u(\mu)) \;=\; b\,(\log\mu - \log\Lambda + s) + c , \qquad u(\mu) > 0 ,
$$

*at every $\mu > 0$ where the right-hand side is positive. Then:*

1. *If $u$ and $u'$ run with $(\Lambda, s)$ and $(\Lambda', s')$, then at each scale where both are defined, $u(\mu) = u'(\mu)$ if and only if $\log\Lambda - s = \log\Lambda' - s'$.*
2. *Some $u$ runs with $(\Lambda, s)$, for every $\Lambda > 0$ and every $s$.*
3. *Let $\mu_0\,[3]_q = m_p$ and $\Lambda_0\,[3]_q^2 = (q^2 + 2)\,m_p$. For every $s$ there are couplings that run with $(\mu_0, s)$ and with $(\Lambda_0, s)$, and they differ at each scale where both are defined.*
4. *The equation for $\mu_0$ is unchanged when $q$ and $q^{-1}$ are exchanged. A solution $\Lambda_0$ of the second equation does not solve the exchanged one.*

Here $u = 1/\alpha_s$. At one loop $\Phi$ is the identity, and at two loops it is the potential $\Phi(u) = u - r\log(1 + u/r)$ of [the two-loop running](#prop:exact-two-loop-qcd-upward-compression), which satisfies the hypotheses over $\mathbb{R}$ (`real_two_models`). The reading $s$ is the logarithm of the factor by which the scale of a chosen renormalisation scheme exceeds that of $\overline{\mathrm{MS}}$. For $a' = a + k a^2 + O(a^3)$ with $a = \alpha_s/\pi$ it is $s = 6k/(33 - 2N_f)$ \cite{celmaster-gonsalves1979}.

The [published value](#prose:sm-params-strong-coupling) chooses the dressed cell $\Lambda_0$ over the bare cell $\mu_0$, and it reads that length as an $\overline{\mathrm{MS}}$ scale. By item 1 these are one choice, that of the number $\Lambda e^{-s}/m_p$. In particular the dressed cell in $\overline{\mathrm{MS}}$ and the bare cell in a scheme with $s = \log(\mu_0/\Lambda_0)$ give the same coupling at every scale. By items 2 and 3 the running law, $q$ and $m_p$ do not fix that number, and the result depends on it.

> **Scope.** The premises are the running law, $q$ and $m_p$. Quantum chromodynamics itself, defined without perturbation theory, would fix $\Lambda_{\overline{\mathrm{MS}}}/m_p$, so the number is free only until such a definition is part of the model. Item 4 is a difference between the two cells and not a rule that selects one.
