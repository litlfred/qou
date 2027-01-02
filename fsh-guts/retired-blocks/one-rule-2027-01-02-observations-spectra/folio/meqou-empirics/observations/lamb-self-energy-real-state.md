In the hydrogen Lamb shift, the next order after Bethe's term is $\alpha(Z\alpha)^5$. There the electron's self-energy contributes $A_{50}^{\mathrm{SE}} = \bigl(\tfrac{139}{32} - 2\ln 2\bigr)\pi$ in units of $\alpha(Z\alpha)^5 m_e c^2/(\pi n^3)$ for an $S$ state \cite{eides-grotch-shelyuto2001-light-hydrogenlike, codata2022}. In the standard calculation this coefficient is an integral over the momentum $k$ exchanged with the nucleus, in units $m_e = 1$:

$$
\frac{A_{50}^{\mathrm{SE}}}{\pi} = -\frac{16}{\pi^2}\int_0^\infty \frac{L(k) - \bigl(\tfrac23 \ln k^2 - \tfrac59\bigr)}{k^2}\,dk .
$$

Here $L$ is the electron factor and $\tfrac23\ln k^2 - \tfrac59$ is its low-momentum part.

The conjecture concerns $L$ as a function of the virtuality $x = k^2$. Apart from one subtraction fixed by the charge,
$$
L(x) = -\int_0^\infty \frac{g(t)}{t\,(t + x)}\,dt ,
$$
where $g$ is the jump of $L$ across its cut. On that cut every intermediate particle is real:

- an electron and a photon on their mass shells for every $t > 0$;
- an electron–positron pair on its mass shell for $t \ge 4$.

Each enters with its two-body phase space. Write $g_{\mathrm{base}}(t) = \tfrac23\,t/(1+t)$. Two elementary integrals do the rest:
$$
\int_0^\infty \frac{dk}{t + k^2} = \frac{\pi}{2\sqrt t},
\qquad
\int_0^\infty \frac{\ln k^2}{k^2 - 1}\,dk = \frac{\pi^2}{2}.
$$
They reduce the coefficient to a single moment of the real-state weight:
$$
\frac{A_{50}^{\mathrm{SE}}}{\pi} = \frac{16}{3} - \frac{8K}{\pi},
\qquad
K = \int_0^\infty \frac{g(t) - g_{\mathrm{base}}(t)}{t^{5/2}}\,dt .
$$

For the cut $g_{\mathrm{lit}}$ of the electron factor in its literature form, this moment is known exactly: $768\,K_{\mathrm{lit}} = \pi\,(95 + 192\ln 2)$ ([the moment of the literature cut](#prop:lamb-literature-cut-moment)). What is open is whether the real states give that same cut.

**Conjecture.** *The cut built from the real states equals the literature cut: $g(t) = g_{\mathrm{lit}}(t)$ for every $t > 0$.*

Given the reduction and the proposition, the conjecture implies $768\,K = \pi\,(95 + 192\ln 2)$ and so $A_{50}^{\mathrm{SE}} = \bigl(\tfrac{139}{32} - 2\ln 2\bigr)\pi$. With the vacuum-polarisation term $\tfrac{5\pi}{48}$ it gives the whole $\alpha(Z\alpha)^5$ coefficient $\bigl(\tfrac{427}{96} - 2\ln 2\bigr)\pi$. These algebraic steps are proved over any commutative ring, with $\pi$ and $\ln 2$ as ring elements.

The weight $g$ was built from the two real-state channels alone, with no input from the literature value. It matches $g_{\mathrm{lit}}$ at 4814 values of $t$ to between $10^{-19}$ and $10^{-28}$. Its moment reproduces $139/32 - 2\ln 2$ to a relative $2.5\times10^{-22}$, and at five sample momenta it reproduces the electron factor $L(k)$ to $10^{-21}$. This is numerical agreement, not a proof. Each real-state contribution is an angular integral of a rational function over a two-body phase space, and arctangents and square roots are the expected outcome, which is the form of $g_{\mathrm{lit}}$.

The reduction rests on premises that are named, not derived:

1. on-shell intermediate states with their phase space;
2. the cut rule;
3. analyticity of $L$ in $x$ off the cut;
4. the skeleton integral above;
5. the reduction to $S$ states at $n = 2$.

The two $\alpha(Z\alpha)^5$ terms carry the hydrogen $2S_{1/2}$–$2P_{1/2}$ interval from $1050.559\;\mathrm{MHz}$ at leading order to $1057.688\;\mathrm{MHz}$. The measured value is $1057.845(9)\;\mathrm{MHz}$. The remaining $-0.157\;\mathrm{MHz}$ is the next orders: recoil, $(Z\alpha)^6$ self-energy, two-loop terms and proton size.
