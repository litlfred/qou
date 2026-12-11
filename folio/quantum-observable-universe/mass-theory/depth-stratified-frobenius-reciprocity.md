*The unified :refterm[curvature-rank]{#curvature-rank} mass formula admits a Frobenius-reciprocity refinement at low curvature-rank $k \le 3$. The depth-$k$ Wedderburn weight restricts to the distinguished hyperbolic-knot ideal at depth $k$ via Frobenius reciprocity for the center inclusion $Z(H_3) \hookrightarrow Z(H_n)$.*

*For each low curvature-rank $k \in \{1, 2, 3\}$ there is a distinguished hyperbolic knot $K_k^*$, and the depth-$k$ contribution to the mass formula is*

$$
  \boxed{\;
    \Phi_k^{\mathrm{FR}}(\mathcal{K}, \mathcal{T})
     :=
    \sum_{\substack{\lambda \,\vdash\, n \\ \mathrm{depth}(\lambda) = k}}
      \widetilde{w}_\lambda^{(K_k^*)} \cdot
      \log\!\Bigl|\!\!\int_{A_\lambda}\!\! \rho(\beta_\mathcal{K}) \cdot \mathcal{T}\Bigr|
  \;}
$$

*where the FR-restricted weight $\widetilde{w}_\lambda^{(K_k^*)}$ is the Frobenius-reciprocity pullback through the knot-ideal central projector $e_{K_k^*} \in Z(H_n)$.*

At high curvature-rank $k \ge 4$, FR is trivial and the uniform Plancherel weight applies. The FR refinement breaks the Jones-only spectral degeneracy by weighting partitions through the distinguished projector $e_{K_k^*}$. The statement does not say which knot $K_k^*$ is; the numerical rankings that have been used to pick a candidate are in [the measured comparison](#rem:depth-stratified-frobenius-reciprocity-measured).
