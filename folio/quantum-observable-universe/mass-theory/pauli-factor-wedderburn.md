*Working over $A = H_n(R, q)$ with Frobenius integral $\int_A$, let $e_{(n)}$ and $e_{(1^n)}$ be the central idempotents of the two one-dimensional Wedderburn blocks, the symmetric block $V_{(n)}$ ($\sigma_i \mapsto q$) and the alternating block $V_{(1^n)}$ ($\sigma_i \mapsto -q^{-1}$), with characters $\chi_{(n)}, \chi_{(1^n)}$ and block weights $w_\lambda = \int_A e_\lambda$. The Pauli statistical weight in nuclear $Q$-value formulas is defined as the ratio of block integrals*

$$
  F_{\mathrm{Pauli}}(\beta_\mathcal{K})
  \;:=\;
  \frac{\int_A e_{(1^n)}\,\rho(\beta_\mathcal{K})}
       {\int_A e_{(n)}\,\rho(\beta_\mathcal{K})}.
$$

*For a braid $\beta_\mathcal{K}$ of writhe (exponent sum) $w$, the block integrals satisfy*

$$
  \int_A e_{(1^n)}\,\rho(\beta_\mathcal{K}) \cdot w_{(n)}
  \;=\;
  (-1)^{w}\, q^{-2w} \cdot \int_A e_{(n)}\,\rho(\beta_\mathcal{K}) \cdot w_{(1^n)},
  \qquad
  \frac{\chi_{(1^n)}(\beta_\mathcal{K})}{\chi_{(n)}(\beta_\mathcal{K})}
  \;=\; (-1)^{w}\, q^{-2w},
$$

*so $F_{\mathrm{Pauli}}(\beta_\mathcal{K}) = (-1)^{w} q^{-2w}\, w_{(1^n)} / w_{(n)}$ whenever $w_{(n)}$ is invertible.*

*The factor $(-1)^w q^{-2w}$ is a unit of $R$ for every braid and depends only on the writhe. It never vanishes, so $F_{\mathrm{Pauli}}$ does not detect bosonic or fermionic content of $\beta_\mathcal{K}$.*

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs. Any generic categorical identities it draws on remain valid over an abstract coefficient ring. Only their archimedean realisation is specialised here.
