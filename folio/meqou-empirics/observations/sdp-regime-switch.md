*The semidefinite-programming (SDP) extension of the LP-dual operator-selection framework ([shadow prices of the partition-indexed program](#meqou-standard-model:prop:partition-shadow-prices)) introduces matrix-valued cross-block couplings $c_{\lambda\lambda'}$. These couple conjugate-partition pairs in the Wedderburn decomposition of $H_n(q)$. At fixed :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0$, these couplings vary discretely with $(Z, N)$. Isolated zeros mark nuclear-structure regime switches (shell closures, pairing transitions, and jet-level crossings).*

*At each $(Z, N)$, the atom braid word $W_{\mathrm{atom}}$ has a YSN character $\chi_\lambda(W)$ in every irrep $\lambda$. These characters serve as primal observables driving the SDP:*

$$
  \Phi_{\lambda\lambda} \;=\; \frac{|\chi_\lambda(W)|^2}{\lVert W \rVert^2}
$$

*The SDP dual has a $2 \times 2$ PSD block per conjugate pair $(\lambda, \lambda')$:*

$$
  \begin{pmatrix}
    \mu_\lambda - y_0 - y_\lambda & c_{\lambda\lambda'} \\
    c_{\lambda\lambda'} & \mu_{\lambda'} - y_0 - y_{\lambda'}
  \end{pmatrix}
  \;\succeq\; 0
$$

*Here, $\mu_\lambda$ is the $q$-Laplacian eigenvalue and $c_{\lambda\lambda'}$ is the coupling determined by the atom observables.*

*A regime switch is a value of $(Z, N)$ where $c_{\lambda\lambda'} = 0$. There the block is diagonal, so the condition splits into two scalar ones, $\mu_\lambda - y_0 - y_\lambda \geq 0$ and $\mu_{\lambda'} - y_0 - y_{\lambda'} \geq 0$, and $\lambda$ and $\lambda'$ are no longer coupled. The rank of the block drops to $1$ at a different place, where $c_{\lambda\lambda'}^2$ equals the product of the two diagonal entries and they are not both zero.*
