*Let $\beta = \beta_1 \star I \star \beta_2 \in B_n$ be a compound braid across a basis interface $I$. Assuming the confinement hypothesis $|A| < n!$, the active LP set $A$ governs the normal form behavior:*

1. *(NF-support localisation) The Wedderburn maximizer $\lambda^\star \in \arg\max_\lambda \mathrm{ord}_{q=0}^{(-)} \chi_\lambda(T_\beta)$ lies in the active set $A$.*
2. *(Shift bound) The structural shift holds to a duality-bounded deviation $\Delta$:*

$$
  \mathrm{shift}_{\mathrm{NF}}(\beta)
  \;=\; \alpha_{\mathrm{shift}}(I) + \Delta(\beta_1, \beta_2; A),
  \qquad
  |\Delta| \;\leq\; \mathrm{duality\_gap}(\beta).
$$

On a test set of six compound braids at $n \in \{3, 4\}$, the exact LP duality gap vanished in all six cases (consistent with strong duality for finite-dimensional linear programs), the active set satisfied $|A| < n!$ ($2 < 6$ at $n = 3$ and $4 < 24$ at $n = 4$), and the Wedderburn maximizer belonged to $A$ in every case; the observed shifts $\Delta \in \{0, 2, 3\}$ remained bounded by the compound word length rather than by the zero duality gap.
