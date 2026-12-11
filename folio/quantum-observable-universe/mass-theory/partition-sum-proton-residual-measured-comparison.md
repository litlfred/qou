**Measured comparison (empirical; not part of any proved statement).** For the [proton residual conjecture](#conj:partition-sum-proton-residual), at $q_0$, $m_e(2+1/[2]_{q_0})=1.2761$ MeV, and the classical value $(5/2)\,m_e=1.2775$ MeV.

The tower that production uses is fixed by the proton identity

$$
  \frac{m_{\mathfrak p}}{m_e} \;=\; 2\,\frac{\mathrm{Vol}(4_1)}{\hbar_q^2}\,F_{\mathrm{Bor}}(q) \;-\; 12,
  \qquad
  F_{\mathrm{Bor}}(q) = \frac{|\mathrm{tr}_M(\beta_{\mathrm{Bor}})|\,[3]_q!}{q^3},
$$

whose Borromean weight $y_{(2,1)} = 1/[2]_q^2$ uses the canonical Markov parameter $z = q^3/(q^2+1)$. Its tower term is $\mathfrak{m}^{\mathrm{tower}} = 2\,m_e\,(\mathrm{Vol}(4_1)/\hbar_q^2)\,F_{\mathrm{Bor}}$, and the residual against it is:

| pin | $q_0$ from | $\mathfrak{m}^{\mathrm{tower}}$ (MeV) | $\Delta m_{\mathfrak p}/m_e$ | $m_{\mathfrak p}$ (MeV) |
|---|---|---|---|---|
| proton | the identity above, solved with CODATA \cite{codata2022} $m_{\mathfrak p}/m_e$ | $944.404$ | $-12$ (by construction) | $938.272089$ (round trip) |
| muon | $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$, CODATA 2022 | $944.404$ | $-11.99955$ | $938.271861$ ($-244$ ppb) |

At the proton-mass anchor the residual is $-12\,m_e$ identically, because $q_0$ is defined by solving the identity there; it is not an empirical test. The muon-mass anchor is the only one at which $m_{\mathfrak p}$ is tested independently. The residual is negative, and its magnitude is set by the constant $12$ in the identity rather than by a partition sum. The integer $12$ is fitted: it was selected because $2\,m_\mu F_{\mathrm{Bor}}(q_0)$ exceeds the measured $m_{\mathfrak p}$ by about $12\,m_e$, and no derivation of a $-12\,m_e$ term is established. It is one discrete parameter chosen against the target, and the factorisations $12 = \dim V_{(2,1)}\cdot|S_3| = 2\cdot 6$ and $12 = 2F_{\mathrm{Bor}}(1)$ are arithmetic readings of the integer rather than derivations. Because integer multiples of $m_e$ are spaced about $545$ ppm of $m_{\mathfrak p}$ apart, the nearest integer always lies within about $272$ ppm; a miss of $244$ ppb at the muon-mass anchor therefore has probability $\approx 10^{-3}$ by chance alone, before counting the choice of the formula's other factors.

The factor $\mathrm{Vol}(4_1)$ in the identity is not the volume of the muon's own closure. Under the three-strand lepton assignment the muon word $\sigma_0^4\sigma_1^{-1}$ closes to the torus link $T(2,4)$, not to the figure-eight knot $4_1$.

Two earlier residuals were evaluated against retired tower normalisations. These are the archived corrected tower $936.994$ MeV (Table 4), giving $+1.278$ MeV, and the literal $938.7228$ MeV, giving $-0.451$ MeV. Neither tower is the $z = q^3/(q^2+1)$ Borromean tower above. The near-match of $+1.278$ MeV with $m_e(2+1/[2]_{q_0})$ exists only against the archived value, and there the classical $(5/2)\,m_e$ is closer ($0.03\%$) than the $q$-form ($0.14\%$). Against the live tower, neither sum is close to the residual.

**Neutron counterpart.** The same reading fails for the neutron by a wide margin. With the CODATA \cite{codata2022} neutron mass $939.56542$ MeV and the archived pure-tower neutron mass $411.227$ MeV at $q_0$, the residual is about $528.3$ MeV, roughly $1034\,m_e$, against $(5/2)\,m_e \approx 1.278$ MeV. The light-isotope binding failures for D, T, $^3$He and $^4$He inherit this gap. Until 2026-12-11 the Lean sibling proved this miss, and a $0.4\%$ tolerance for the archived proton residual $1.2779$ MeV, by `norm_num` on these decimals; it now states only the symbolic identity.

