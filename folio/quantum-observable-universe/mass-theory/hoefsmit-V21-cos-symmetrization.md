The 1-d Hecke irreps use the universal closed form in [Universal closed form for 1-d Hecke irrep characters](#prop:hecke-1d-irrep-closed-form-character). The 2-d irrep $V_{(2,1)}$ of $H_3(q)$ requires the **Hoefsmit seminormal action**:

$$
  \rho_{(2,1)}(\sigma_0) \;=\; \begin{pmatrix} q & 0 \\ 0 & -q^{-1} \end{pmatrix},
  \quad
  \rho_{(2,1)}(\sigma_1) \;=\; \begin{pmatrix} d_1 & b \\ c & d_2 \end{pmatrix},
$$

where the matrix entries derive from Hoefsmit's standard Young tableau formulas:

$$
  d_1 = \frac{q^3}{q^2 + 1}, \qquad d_2 = -\frac{q^{-1}}{q^2 + 1}, \qquad b = c = \sqrt{d_1 \cdot d_2 + 1}.
$$

Both matrices satisfy the matrix-level Hecke quadratic $M^2 = (q - q^{-1}) \cdot M + I$. The trace equals $q - q^{-1}$ and the determinant equals $-1$. Cayley-Hamilton on $\mathbb{R}^{2 \times 2}$ verifies the off-diagonal identity.

These are identities between explicit $2 \times 2$ matrices with entries in $\mathbb{Q}(q, b)$, $b^2 = d_1 d_2 + 1$; no physical input enters. The cosine-symmetrised character built on them is an ansatz, recorded in [the cosine ansatz on $V_{(2,1)}$](#rem:hoefsmit-V21-cos-ansatz).
