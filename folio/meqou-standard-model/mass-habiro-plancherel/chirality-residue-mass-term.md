> *General Volume 0 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-foundations:prop:partition-content-zero-stratified-split](#meqou-foundations:prop:partition-content-zero-stratified-split); here we record its Standard Model reading.

For a partition $\lambda$ let $c_\lambda = \sum_{(i,j) \in \lambda} (j - i)$ be its content sum. Take the [curvature-rank mass](#prop:unified-curvature-rank-mass-formula) with any depth function, weights $w_\lambda$ and coefficients $\alpha_k$, and let its *chirality part* be the sum over the partitions with $c_\lambda = 0$:

$$
  \mathfrak{m}^{\mathrm{chir}}_{q,\mathcal{K}}(\mathcal{T})
  \;=\;
  \sum_{k = 0}^{n-1} \alpha_k \cdot
    \!\!\sum_{\substack{\lambda \,\vdash\, n \\ \mathrm{depth}(\lambda) = k \\ c_\lambda \,=\, 0}}\!\!
    w_\lambda \cdot
    \log\Bigl|\!\int_{A_\lambda}\!\rho(\beta_\mathcal{K}) \cdot \mathcal{T}\Bigr| .
$$

1. *(Split.) The mass is the sum of its chirality part and of the same sum over the partitions with $c_\lambda \neq 0$:*
$$
  \mathfrak{m}_{q,\mathcal{K}}(\mathcal{T})
  \;=\;
  \mathfrak{m}^{\mathrm{chir}}_{q,\mathcal{K}}(\mathcal{T})
  \;+\;
  \mathfrak{m}^{\neg\mathrm{chir}}_{q,\mathcal{K}}(\mathcal{T}).
$$
2. *(Transposition.) $c_{\lambda'} = -c_\lambda$ for the transposed partition $\lambda'$. So the partitions with $c_\lambda = 0$ are closed under transposition, and they contain every partition with $\lambda' = \lambda$.*
3. *(More than the self-conjugate partitions.) The partition $(6,3,2,2,2)$ of $15$ has $c_\lambda = 0$ and is not equal to its transpose $(5,5,2,1,1,1)$.*

For $q > 1$ one has $q^{c_\lambda} - q^{-c_\lambda} = 0$ exactly when $c_\lambda = 0$. So the chirality part is the part on which $(q^{c_\lambda} - q^{-c_\lambda})^2/(q - q^{-1})^2$ vanishes.
