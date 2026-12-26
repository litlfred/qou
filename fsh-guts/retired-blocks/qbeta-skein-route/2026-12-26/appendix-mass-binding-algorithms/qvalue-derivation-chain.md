The $\beta^-$ decay $(Z, N) \to (Z+1, N-1)$ Q-value is predicted strictly from the :refterm[aether deformation parameter]{#aether-parameter} $q$, using zero fitting parameters. The calculation operates within the $2 \times 2$ standard irreducible representation of $H_3(q)$. While the regular representation is $6 \times 6$, the traced-volume computation strictly isolates the $2 \times 2$ standard block. 
Against six NNDC \cite{nndc2024} benchmarks the bare term misses by $62$–$145\%$ and the combined value by $40$–$145\%$, with ${}^{137}\mathrm{Cs}$ at $-100\%$; nothing is fitted (Step 3).

The derivation chain is:

$$
  q \xrightarrow{\text{Hecke}}
  \hat{V}_i(q) \xrightarrow{\text{ratio}}
  \log_q \frac{\hat{V}_i^{\mathrm{dau}}}{\hat{V}_i^{\mathrm{par}}}
  \xrightarrow{\hbar_q m_e/3}
  \mathcal{Q}(q)
$$

The model output of the chain is the ring element $\hat{V}_i^{\mathrm{dau}}/\hat{V}_i^{\mathrm{par}} \in \mathbb{Q}(q)$ for each generator. The logarithm $\log_q$, the absolute value and the scale $\hbar_q m_e/3$ in Steps 2 and 3 are the comparison with measured Q-values, applied after evaluation ([mass identity](#def:mass-identity), comparison paragraph).

**Step 1.** The traced volume $\hat{V}_i(q)$ for each generator $\sigma_i$ is exact in $\mathbb{Q}(q)$:

$$
  \hat{V}_i = z \cdot M_i[1,0] + M_i[1,1],
  \qquad
  M_i = \prod_{j > i} T(\mathfrak{w}^+(i,j), \mathfrak{w}^0(i,j))
$$

where $z = q^{3}/(q^{2}+1)$ is the Markov parameter and $T(c,d) = \begin{psmallmatrix} c(q-q^{-1})+d & c \\ c & d \end{psmallmatrix}$ is the :refterm[transfer matrix]{#transfer-matrix-operator}; the readout is the second row of $M_i$ (zero-based indices), as in [the skein transfer matrix](#prop:skein-polynomial-transfer-matrix).

**Step 2.** The product $P = \prod_i \hat{V}_i$ over the generators gives the bare $Q$-value:

$$
  \mathcal{Q}_{\mathrm{bare}}
  = \Bigl| \log_q \frac{P_{\mathrm{dau}}}{P_{\mathrm{par}}} \Bigr|\,\hbar_q\,\frac{m_e}{3}
  = \Bigl| \ln \frac{P_{\mathrm{dau}}}{P_{\mathrm{par}}} \Bigr|\,\frac{\hbar_q}{\ln q}\,\frac{m_e}{3},
$$

with $\hbar_q/\ln q \approx {{ qou.computations.spectral-decomposition-qvalue-d.data.hbar_q_over_ln_q | precision: 6 }}$ at $q_0$. This is the transfer-matrix $Q$-value that the accuracy scorecard scores. The scale $m_e/3$ is chosen, not derived.

**Step 3.** Apply the shell rule:

$$
  \mathcal{Q} = \mathcal{Q}_{\mathrm{bare}} \times F,
$$

- $F = 1$ when the converting neutron sits in shell $\leq 4$;
- $F = F_{\mathrm{deg2}} \approx {{ qou.computations.spectral-decomposition-qvalue-d.data.rosso_jones.F_deg2_D | precision: 6 }}$ in a degree-$2$ shell: the Rosso–Jones weighted average over the torus knots $\tau(2,9)$ and $\tau(3,4)$, using the canonical inner product on $R(H_r(q))$ ([canonical inner product](#prop:rj-canonical-inner-product)), with the quantum dimensions $d_\lambda(q)$ as weights;
- $F = 0$ when $N$ is magic and the converting neutron sits in shell $\geq 5$: the Pauli factor is the $(1^3)$-isotypic trace, and its Markov weight $y_{(1^3)}$ vanishes at $z = q^3/(q^2+1)$.

The ${}^{90}\mathrm{Sr}$ case gives $\mathcal{Q}_{\mathrm{bare}} \approx {{ qou.computations.spectral-decomposition-qvalue-d.data.qvalues.3.Q_bare_D_MeV | precision: 4 }}\,\mathrm{MeV}$ ($\delta = {{ qou.computations.spectral-decomposition-qvalue-d.data.qvalues.3.Q_bare_D_err_pct | precision: 3 }}\%$) and $\mathcal{Q} \approx {{ qou.computations.spectral-decomposition-qvalue-d.data.qvalues.3.Q_combined_D_MeV | precision: 4 }}\,\mathrm{MeV}$ ($\delta = {{ qou.computations.spectral-decomposition-qvalue-d.data.qvalues.3.Q_combined_D_err_pct | precision: 3 }}\%$) against $\mathcal{Q}_{\mathrm{exp}} = {{ qou.computations.spectral-decomposition-qvalue-d.data.qvalues.3.Q_exp_MeV | precision: 6 }}\,\mathrm{MeV}$. The full table is in [the observations chapter](#tbl:qvalue-observation-table-data).
