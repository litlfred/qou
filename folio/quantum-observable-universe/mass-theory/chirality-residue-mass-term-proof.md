By the unified mass formula, $\mathfrak{m}_{q,\mathcal{K}}(\mathcal{T}) = \sum_{k} \alpha_k \sum_{\lambda} w_\lambda \log\bigl|\int_{A_\lambda}\rho(\beta_\mathcal{K})\cdot\mathcal{T}\bigr|$, the inner sum running over $\lambda \vdash n$ of depth $k$. Each inner sum is a finite sum, so it splits as the sum over the blocks with $c_\lambda = 0$ plus the sum over the blocks with $c_\lambda \neq 0$. Summing over $k$ with the weights $\alpha_k$, the first parts give $\mathfrak{m}^{\mathrm{chir}}_{q,\mathcal{K}}(\mathcal{T})$ as displayed, and the second parts give $\mathfrak{m}^{\neg\mathrm{chir}}_{q,\mathcal{K}}(\mathcal{T})$, defined as the corresponding sum over $c_\lambda \neq 0$. This is the stated decomposition. $\square$

**Remarks.** The following observations are not used in the argument.

*The chirality marker.* If the $q$-deformed second-order Dirac operator $D_q$ acts on the centre $Z(H_n(R, q)) = \bigoplus_\lambda R \cdot e_\lambda$ with eigenvalues

$$
  D_q^2(\lambda) \;=\; (q^{c_\lambda} - q^{-c_\lambda})^2 / (q - q^{-1})^2,
$$

then, for $q$ not a root of unity, its kernel is exactly the locus $c_\lambda = 0$. This eigenvalue formula is not derived here. By [confinement-categorical](#prop:confinement-categorical), the kernel would be the gauge-invariant background that survives the GB-filtration spectral-sequence collapse.

*Relation to the mass-tower coefficient stratification.* By [mass-tower-coefficient-stratification](#conj:mass-tower-coefficient-stratification), the prefactor $\alpha_3$ is the self-conjugate restricted weight on $\Lambda_3$, and the chirality sub-stratum at depth $3$ is the self-conjugate locus $c_\lambda = 0$; this identifies $\mathfrak{m}^{\mathrm{chir},(3)}$ with the Wigner $np$-pairing term ([Wigner $np$ pairing](#prop:wigner-np-pairing)).

*Boundedness.* [plancherel-weight-boundedness](#prop:plancherel-weight-boundedness) bounds the classical weights, $\sum_{\lambda \in \Lambda_k} w_\lambda(1) \leq 1$. The weights above are $q$-deformed, and $\sum_\lambda w_\lambda(q)$ exceeds $1$ for $n \geq 7$, so a $q$-deformed boundedness result would be needed to bound the chirality sub-sum.
