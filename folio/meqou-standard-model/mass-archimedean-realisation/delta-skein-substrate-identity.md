Under the common-scale :refterm[Borromean baryon]{#borromean-baryon} mass formula, the :refterm[proton]{#categorical-proton}–:refterm[neutron]{#categorical-neutron} Skein difference is derived from three calibration inputs:

$$
  \Delta S(n - p)
  \;:=\;
  S(\mathfrak{n}) - S(\mathfrak{p})
  \;=\;
  \frac{\mathfrak{Q}_\beta + m_e}{m_e}
  \;-\;
  \frac{1}{m_e}
  \bigl[\mathfrak{m}_{\mathcal{B}_3}^{(\mathfrak{n})} - \mathfrak{m}_{\mathcal{B}_3}^{(\mathfrak{p})}\bigr],
$$

where $\mathfrak{m}_{\mathcal{B}_3}^{(B)}$ is the a-priori baryon-dependent common Borromean term of the [Borromean baryon mass formula](#ident:borromean-baryon-mass-formula). If the common-scale conjecture holds, the second bracket vanishes. The identity reduces to:

$$
  \boxed{\;
    \Delta S(n - p)
    \;=\;
    \frac{\mathfrak{Q}_\beta + m_e}{m_e}
    \;=\;
    \frac{m_n - m_p}{m_e}
  \;}
$$

This is a closed-form prediction in $\{m_e, q_0\}$ via the :refterm[aether]{#meqou-annexes:aether} $\mathfrak{Q}_\beta$ Form A, with no input from the proton or neutron mass beyond the ratio $m_{\mathfrak{p}}/m_e$ that pins $q_0$.

**Normalisation**

The Skein contribution can be divided by the [vacuum volume scale](#def:vacuum-volume-scale) of the Borromean rings. The divisor is a fixed number and [not the mass of the baryon](#prop:vacuum-volume-scale-not-mass); the relative agreement below does not depend on it:

$$
  \widetilde{\Delta S}(n - p)
  \;:=\;
  \frac{\Delta S(n - p)}{\mathrm{Vol}(\mathcal{B}_3)/\hbar_q^2}
  \;=\;
  \frac{m_n - m_p}{m_e \cdot \mathrm{Vol}(\mathcal{B}_3)/\hbar_q^2}.
$$

At the aether deformation parameter $q_0 = 1.109978582751381\ldots$ (proton pin) and $\mathrm{Cal}_e$ $m_e = {{ folio-assistant-sci.library.codata-2022.electron-mass-energy-equivalent-in-mev | precision: 6 }}\ldots\;\mathrm{MeV}$, the values are:

| Quantity | 50-dps value | Source |
|----------|-------------|--------|
| $\mathrm{Vol}(\mathcal{B}_3)/\hbar_q^2$ at $q_0$ | $746.4180\ldots$ | aether compute |
| $(\mathfrak{Q}_\beta + m_e)/m_e$ at $q_0$ | $2.53388\ldots$ | $\mathrm{Cal}_q$ proxy $\mathfrak{Q}_\beta$ + $\mathrm{Cal}_e$ |
| $\widetilde{\Delta S}_{\mathrm{derived}}$ | $0.0033943\ldots$ | ratio |
| $\widetilde{\Delta S}_{\mathrm{empirical}}$ | $0.0033908\ldots$ | per-baryon common-term difference implied by CODATA \cite{codata2022} $m_p$, $m_n$ |
| relative agreement | $1\,015$ ppm | — |

**Identity of the residual**

The aether $\mathfrak{Q}_\beta$ ansatz predicts $\mathfrak{Q}_\beta(q_0) = 0.78174\ldots\;\mathrm{MeV}$ against the empirical $\mathfrak{Q}_\beta = P_{\mathrm{skew}}^{\beta} = 0.78233356\ldots\;\mathrm{MeV}$, a $760$ ppm residual. The $\widetilde{\Delta S}$ relative error of $1\,015$ ppm is the same residual, dominated by:

1. the symmetric $(\mathfrak{Q}_\beta+m_e)/m_e$ numerator;
2. the common-scale conjecture $\mathfrak{m}_{\mathcal{B}_3}^{(\mathfrak{p})} - \mathfrak{m}_{\mathcal{B}_3}^{(\mathfrak{n})} = 0$.

The 1 015 ppm agreement is consistent with the $\mathfrak{Q}_\beta$ closure precision under the common-scale hypothesis. Falsification of the common-scale conjecture requires either a direct closed-form derivation of $\mathfrak{m}_{\mathcal{B}_3}^{(\mathfrak{p})} \neq \mathfrak{m}_{\mathcal{B}_3}^{(\mathfrak{n})}$ from the aether, or an aether-only refinement of $\mathfrak{Q}_\beta$ exposing a non-zero residual after subtraction.

**Aether-only character**

The derivation consumes three aether quantities:

| Input | Provenance | Calibration |
|-------|-----------|-------------|
| $m_e$ | input | **$\mathrm{Cal}_e$** |
| $q_0$ | input (via $m_{\mathfrak{p}}/m_e$) | **$\mathrm{Cal}_q$** |
| $\mathrm{Vol}(\mathcal{B}_3)$ | Thurston topological invariant | — |

The identity predicts $\Delta S(n - p)$ from $\mathrm{Cal}_e$, $\mathrm{Cal}_q$, and a topological invariant. $\mathrm{Cal}_q$ is overdetermined: its modulus is pinned here through the mass proxy $m_{\mathfrak{p}}/m_e$, so the empirical $Q$-value proxy $\mathfrak{Q}_\beta$ is not a further input but a consistency cross-check on the same calibration. $\mathrm{Cal}_\pi$ ($P_{\mathrm{avg}}^{\pi}$, proxy $m_\pi$) does not enter at all.

**Scope**

The common-scale formula agrees with CODATA to $\sim 1\,000$ ppm using only $\mathrm{Cal}_e$ and $\mathrm{Cal}_q$. The common Borromean term $\mathfrak{m}_{\mathcal{B}_3}$ requires further derivation to determine $m_p$ and $m_n$ individually.
