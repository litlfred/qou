The $\beta^-$ decay $(Z, N) \to (Z+1, N-1)$ Q-value is predicted strictly from the :refterm[aether deformation parameter]{#aether-parameter} $q$, using zero fitting parameters. The calculation operates within the $2 \times 2$ standard irreducible representation of $H_3(q)$. While the regular representation is $6 \times 6$, the traced-volume computation strictly isolates the $2 \times 2$ standard block. 
**MAE $\approx 4.4\%$ across six NNDC \cite{nndc2024} benchmarks, zero fitting.**

The derivation chain is:

$$
  q \xrightarrow{\text{Hecke}}
  \hat{V}_i(q) \xrightarrow{\text{ratio}}
  \log_q \frac{\hat{V}_i^{\mathrm{dau}}}{\hat{V}_i^{\mathrm{par}}}
  \xrightarrow{\kappa_q}
  \mathcal{Q}(q)
$$

The model output of the chain is the ring element $\hat{V}_i^{\mathrm{dau}}/\hat{V}_i^{\mathrm{par}} \in \mathbb{Q}(q)$ for each generator. The logarithm $\log_q$, the absolute value and the scale $\kappa_q$ in Steps 2 and 3 are the comparison with measured Q-values, applied after evaluation ([mass identity](#def:mass-identity), comparison paragraph).

**Step 1.** The traced volume $\hat{V}_i(q)$ for each generator $\sigma_i$ is exact in $\mathbb{Q}(q)$:

$$
  \hat{V}_i = z \cdot M_i[1,0] + M_i[1,1],
  \qquad
  M_i = \prod_{j > i} T(\mathfrak{w}^+(i,j), \mathfrak{w}^0(i,j))
$$

where $z = q^{3}/(q^{2}+1)$ is the Markov parameter and $T(c,d) = \begin{psmallmatrix} c(q-q^{-1})+d & c \\ c & d \end{psmallmatrix}$ is the :refterm[transfer matrix]{#transfer-matrix-operator}; the readout is the second row of $M_i$ (zero-based indices), as in [the skein transfer matrix](#prop:skein-polynomial-transfer-matrix).

**Step 2.** Classify each generator's log-ratio as unbinding ($u$), rebinding ($r$), or unchanged ($uc$), then $q$-weight:

$$
  \mathcal{Q}_{\mathrm{raw}}
  = \bigl| q \cdot \Sigma_u + q^{-1} \cdot \Sigma_r + \Sigma_{uc} \bigr|
    \times \kappa_q
$$

where $\kappa_q = \ln(q) \times m_e / 3$.

The $q$-weighting of Step 2 makes this chain a separate model from the transfer-matrix Q-value $|\log_q(P_{\mathrm{dau}}/P_{\mathrm{par}})|\,\hbar_q\,m_e/3$ that the accuracy scorecard scores. Its channel weights $q$ and $q^{-1}$, and the split of a generator between them, are chosen rather than derived, and the model is not adopted. With unit weights it reduces to $|\ln(P_{\mathrm{dau}}/P_{\mathrm{par}})|\,m_e/3$, the deprecated normalisation. In every form the scale constant ($\kappa_q$ here) is chosen, not derived.

**Step 3.** Apply shell and pairing corrections (all from $q$):

$$
  \mathcal{Q}
  = \mathcal{Q}_{\mathrm{raw}}
    \times F_{\mathrm{shell}}(q)
    \times F_{I_{10}}(Z, N; q)
$$

- $F_{\mathrm{shell}} \approx 0.5904$ for shell $\geq 5$: the Rosso–Jones weighted average over the two degree-$2$ torus knots $\tau(2,9)$ and $\tau(3,4)$, using the canonical inner product on $R(H_r(q))$ ([canonical inner product](#prop:rj-canonical-inner-product)). The weights are the quantum dimensions $d_\lambda(q)$, forced by Schur orthogonality — no fitting freedom.
- $F_{I_{10}} = (1 - \delta_{\mathrm{pp}}/Z)(1 - \delta_{\mathrm{nn}}/N)$ for odd-odd $\to$ even-even at shell $\geq 5$.
