*Let $n$ be the Hecke strand count at :refterm[confinement level]{#confinement-level} $\ell$. Let $(\pi_\lambda)_{\lambda \vdash k, k \le n}$ be the central idempotents projecting onto the Wedderburn blocks of $H_n(q)$. Let $T$ be the cost operator. The confined operator at $q$ is the solution $\Phi^* \succeq 0$ of the primal matrix program:*

$$
  \min_{\Phi \succeq 0} \quad \langle T, \Phi \rangle
$$

*subject to:*

1. *(Per-block Frobenius positivity)* $\langle \pi_\lambda, \Phi \rangle \ge 0$ for all $\lambda \vdash k, k \le n$.
2. *(Adjacent-pair PSD)* For each adjacent generator pair $(\sigma_i, \sigma_{i+1})$, with $P_i$ the $N \times 2$ coordinate selection onto that pair, the $2 \times 2$ block $P_i^{\top}\Phi P_i$ is positive semi-definite.
3. *(Normalisation)* $\mathrm{tr}(\Phi) = n_{\mathrm{target}}$.

*The dual program determines the matrix shadow prices:*

$$
  \max_{y_0,\; (y_\lambda \ge 0),\; (Z_i \succeq 0)} \quad n_{\mathrm{target}} \cdot y_0
$$

*subject to the matrix inequality:*

$$
  y_0 \cdot I \;+\; \sum_\lambda y_\lambda \cdot \pi_\lambda \;+\; \sum_i P_i Z_i P_i^{\top} \;-\; T
  \;\preceq\; 0,
$$

*with one $2 \times 2$ multiplier $Z_i$ per adjacent pair. The primal optimum is attained whenever the program is feasible. If moreover the program is strictly feasible (there is $\Phi_0 \succ 0$ with $\mathrm{tr}(\Phi_0) = n_{\mathrm{target}}$ satisfying items 1 and 2 strictly), then strong duality holds, the dual is attained, and complementary slackness applies as the matrix equation $\Phi^*\bigl(T - y_0^* I - \sum_\lambda y_\lambda^* \pi_\lambda - \sum_i P_i Z_i^* P_i^{\top}\bigr) = 0$.*

*Since every principal submatrix of a positive semi-definite matrix is positive semi-definite, item 2 is implied by $\Phi \succeq 0$; dropping it leaves the primal optimum unchanged, and the dual may then be taken with all $Z_i = 0$.*

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real-analytic constructs. Any generic categorical identities remain valid over an abstract coefficient ring.
