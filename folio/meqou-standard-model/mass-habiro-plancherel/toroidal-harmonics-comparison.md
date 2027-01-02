This remark compares the [toroidal change of variables](#meqou-foundations:prop:toroidal-legendre-markov-variable-change) with measured values. It is a comparison, not part of either proposition, and nothing in it determines $\Delta_\lambda$.

**The square $z^2$ has no toroidal reading.** Write $q = e^{\eta}$, so $\eta = \ln q$ and $[2]_q = q + q^{-1} = 2\cosh\eta$. The canonical Markov parameter is

$$
z(q) = \frac{q^3}{q^2 + 1} = \frac{q^2}{[2]_q} = \frac{e^{2\eta}}{2\cosh\eta},
$$

and the negative loop value is $z_-(q) = z(q) - (q - q^{-1}) = \frac{1}{q(q^2+1)}$. The bar involution $q \mapsto q^{-1}$ exchanges them, $z(q^{-1}) = z_-(q)$, so $z$ itself is not a function of $\cosh\eta$ and $w = z^2$ does **not** satisfy $\frac{1}{2w} - 1 = \cosh\eta$. At the aether modulus $q_0 \approx 1.10998$ one has $z^2 \approx 0.375387$, against $\frac{1}{2(\cosh\eta_0 + 1)} \approx 0.249321$; the corresponding $x = \frac{1}{2z^2} - 1 \approx 0.331960$ is less than $1$, so it is not $\cosh$ of any real angle. The identification $w = z^2$ therefore has no toroidal reading.

**The product $z\,z_-$ at the aether.** Under the [loop-value product](#meqou-foundations:prop:markov-loop-bar-product), at $q_0$ one has $\eta_0 = \ln q_0 \approx 0.104341$, $w = z z_- \approx 0.247298$, and $x = \cosh 2\eta_0 \approx 1.021853$.

**A golden-ratio comparison.** The anchor below is the Fibonacci-anyon value $q = 1/\phi \approx 0.618$, not the aether modulus $q_0 \approx 1.110$. The comparison target is the ${}^4\text{He}$ shell-filling fraction $c_\lambda^{\text{exp}} = B_{\text{AME}}/E_{\text{gate}} \approx 0.943503$, which contains the experimental binding and is therefore not an independent quantity. Under the identification $x = \cosh 2\eta$ induced by $z = q^3/(q^2+1)$, the Fibonacci anchor $q = 1/\phi$ gives $x = \cosh(2\ln\phi) = \frac{3}{2}$ and

$$
\frac{P_{-1/2}\left(\frac{3}{2}\right)}{P_{1/2}\left(\frac{3}{2}\right)} \approx 0.804485,
$$

which is $14.7\,\%$ below $c_\lambda^{\text{exp}}$. At the aether itself, $x = \cosh 2\eta_0$ gives $P_{-1/2}/P_{1/2} \approx 0.989206$, $4.8\,\%$ above it. Neither is a match.

**What stays open.** Whether this $w$ is the variable of the generating function of the Markov-parameter recursion is **not established**: the recursion $4(n+1)a_{n+1} + 6n\,a_n + (2n-1)a_{n-1} = 0$ is written in the variable $q - 1$, which is a different quantity. The [toroidal proposition](#meqou-foundations:prop:toroidal-legendre-markov-variable-change) is a change of variables only; the identification with the $z$-recursion, and any statement that $B_{\text{sym}}$ is a discrete shadow of a toroidal JSJ decomposition, remain open. Evaluating $P_{n-1/2}^m$ over the SU(4) Plancherel measure is a *proposed* route to the $\Delta_\lambda$ normalization for heavy nuclei; that closure remains **open** (the $\Delta_\lambda$ gate — see the three-calibration discipline).
