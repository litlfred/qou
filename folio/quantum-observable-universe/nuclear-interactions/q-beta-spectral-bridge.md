**Refuted as stated (2026-12-11).** With the second-row skein readout of [the transfer-matrix proposition](#prop:skein-polynomial-transfer-matrix), Form B is $4\ln q \cdot E_0/z$ and the ratio $\mathfrak{Q}_\beta^{\mathrm{A}}/\mathfrak{Q}_\beta^{\mathrm{B}}$ tends to $\tfrac14$ as $q \to 1$, not to $1$. The statement below is kept as it was conjectured; the refutation follows it. This is a scope-limited negative: it concerns this pair of normalisations, not the ingredients.

*Let $\mathcal{B}_n$ be the canonical free-neutron braid word with single wrap $A = 1$. Let $q = q_0$ be the :refterm[aether deformation parameter]{#aether-parameter} and $h := q - q^{-1}$. Define the Markov–Jones parameter as:*
$$
  z \;:=\; \frac{q^{3}}{q^{2}+1} \;=\; \frac{q^{2}}{[2]_q}.
$$
*Write $E_0 := m_e/(q(q-1))$ for the single-tick energy scale. Let:*
$$
  \mathfrak{Q}_\beta^{\mathrm{A}} \;:=\;
  \lvert \Delta(\mathrm{net}) \rvert \cdot E_0
  \qquad
  \mathfrak{Q}_\beta^{\mathrm{B}} \;:=\;
  \ln\!\frac{V_{\mathrm{pp}}}{V_{\mathrm{nn}}} \cdot \frac{E_0}{z}
$$
*denote the closed-form $Q$-value in the normal form counit basis and the transfer-matrix eigenfunction basis, respectively. Both forms are finite-depth truncations of the same spectral decomposition. They agree as:*
$$
  \frac{\mathfrak{Q}_\beta^{\mathrm{A}}}{\mathfrak{Q}_\beta^{\mathrm{B}}}
  \;=\;
  1 \;+\; \frac{(z-1)\,h}{2} \;+\; O(h^2),
$$
*with bridge identity:*
$$
  \mathfrak{Q}_\beta^{\mathrm{A}}
  \;=\;
  \ln\!\frac{V_{\mathrm{pp}}}{V_{\mathrm{nn}}} \cdot \frac{E_0}{z}
  \cdot \Bigl(1 + \tfrac{(z-1)\,h}{2} + O(h^2)\Bigr).
$$
*The remainder at depth $N$ in the brane-tower truncation decays exponentially.*

## Refutation

The traced volume of a single crossing factor $\sigma + d$ is its Markov trace, read off the second row of $T = \begin{pmatrix} h + d & 1 \\ 1 & d \end{pmatrix}$: $\hat V = z \cdot 1 + d$. Hence
$$
  \hat V_{\mathrm{pp}} = z = \frac{q^4}{q(q^2+1)},
  \qquad
  \hat V_{\mathrm{nn}} = z - h = \frac{1}{q(q^2+1)},
  \qquad
  \hat V_{\mathrm{mix}} = z - \tfrac{h}{2} = \frac{q^4+1}{2q(q^2+1)},
$$
so $V_{\mathrm{pp}}/V_{\mathrm{nn}} = \mathrm{tr}(\sigma)/\mathrm{tr}(\sigma^{-1}) = q^4$ exactly, and $\ln(V_{\mathrm{pp}}/V_{\mathrm{nn}}) = 4 \ln q$. Then
$$
  \frac{\mathfrak{Q}_\beta^{\mathrm{A}}}{\mathfrak{Q}_\beta^{\mathrm{B}}}
  \;=\;
  \frac{z\,h\,(2-h)}{8 \ln q}
  \;=\;
  \tfrac14 + \tfrac14\,t - \tfrac1{12}\,t^2 + O(t^3),
  \qquad t = \ln q,
$$
whose value at $q = 1$ is $\tfrac14$, while the conjectured bridge has value $1$ there. At $q = q_0$ the ratio is $0.2748$, against the conjectured $1 + (z-1)h/2 = 0.9595$; the gap $0.685$ exceeds the stated $O(h^2)$ tolerance $h^2 = 0.0437$. The old value $1 + zh$ for $V_{\mathrm{pp}}/V_{\mathrm{nn}}$ came from reading the first column, which counts one crossing too many. The bridge phase $(z-1)h/2$ has no counterpart in the corrected ratio. No renormalisation of Form B is adopted here; changing $E_0/z$ to restore agreement would be a new definition.

