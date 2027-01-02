In the hydrogen Lamb shift, the next order after Bethe's term is $\alpha(Z\alpha)^5$. There the electron's self-energy contributes $A_{50}^{\mathrm{SE}} = \bigl(\tfrac{139}{32} - 2\ln 2\bigr)\pi$ in units of $\alpha(Z\alpha)^5 m_e c^2/(\pi n^3)$ for an $S$ state \cite{eides-grotch-shelyuto2001-light-hydrogenlike, codata2022}. In the standard calculation this coefficient is an integral over the momentum $k$ exchanged with the nucleus, in units $m_e = 1$:

$$
\frac{A_{50}^{\mathrm{SE}}}{\pi} = -\frac{16}{\pi^2}\int_0^\infty \frac{L(k) - \bigl(\tfrac23 \ln k^2 - \tfrac59\bigr)}{k^2}\,dk .
$$

Here $L$ is the electron factor and $\tfrac23\ln k^2 - \tfrac59$ is its low-momentum part.

The argument reads $L$ as a function of the virtuality $x = k^2$. Apart from one subtraction fixed by the charge,
$$
L(x) = -\int_0^\infty \frac{g(t)}{t\,(t + x)}\,dt ,
$$
where $g$ is the jump of $x\,L(x)$ across its cut. On that cut every intermediate particle is real:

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

**Conjecture.** *The electron factor $L$ is the subtracted integral of its real-state cut $g$, and the self-energy coefficient is the skeleton integral of $L$.*

The conjecture collects physical premises, none of them derived here:

1. the intermediate states are on their mass shells, with two-body phase space;
2. the jump of $x\,L(x)$ is given by the cut rule;
3. $L$ is analytic in $x$ off the cut;
4. the coefficient is the skeleton integral above;
5. only $S$ states contribute, at $n = 2$.

The value needs no further assumption. [The real-state cut equals the cut of the published electron factor](#thm:lamb-real-state-cut) for every $t > 0$, and [its moment](#prop:lamb-literature-cut-moment) is $768\,K = \pi\,(95 + 192\ln 2)$. So the premises give $A_{50}^{\mathrm{SE}} = \bigl(\tfrac{139}{32} - 2\ln 2\bigr)\pi$. With the vacuum-polarisation term $\tfrac{5\pi}{48}$ the whole $\alpha(Z\alpha)^5$ coefficient is $\bigl(\tfrac{427}{96} - 2\ln 2\bigr)\pi$. These last steps hold over any commutative ring, with $\pi$ and $\ln 2$ as ring elements.

The two $\alpha(Z\alpha)^5$ terms carry the hydrogen $2S_{1/2}$–$2P_{1/2}$ interval from $1050.559\;\mathrm{MHz}$ at leading order to $1057.688\;\mathrm{MHz}$. The measured value is $1057.845(9)\;\mathrm{MHz}$. The remaining $-0.157\;\mathrm{MHz}$ is the next orders: recoil, $(Z\alpha)^6$ self-energy, two-loop terms and proton size.
