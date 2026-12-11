*Fix a bare nuclear :refterm[confined particle]{#confined-particle} $P_{\mathrm{bare}}$ at level $\ell = 2$ with atomic number $Z_{\max}$. Consider the dressing chain in the :refterm[confinement category]{#confinement-category}:*

$$
  P_{\mathrm{bare}}
  \;\xrightarrow{\mathrm{dress}_{S_1}}\;
  P^{(1)}
  \;\xrightarrow{\mathrm{dress}_{S_2}}\;
  \cdots
  \;\xrightarrow{\mathrm{dress}_{S_{Z_{\max}}}}\;
  P^{(Z_{\max})},
$$

*where $P^{(Z)}$ is the :refterm[dressed particle]{#dressed-particle} with $Z$ attached electrons. Let $\sigma_F(P^{(Z)}, q)$ denote the **Frobenius stability index**, defined as the optimal dual objective value of the confinement semidefinite program at $P^{(Z)}$:*

$$
  \sigma_F(P, q)
  \;:=\;
  n_{\mathrm{target}} \cdot u_0^*(P, q),
$$

*where $u_0^*(P, q)$ is the optimal shadow price of the trace-normalisation constraint. Then:*

1. ***Monotone non-decrease.** Let $q > 1$ be real and generic, and assume at each step $Z-1 \to Z$ of the chain:*
   - ***(cost splitting)** the dual feasibility condition at $P^{(Z)}$ is a conjunction of one constraint per Wedderburn block $\lambda$, involving only $u_0$ and that block's multiplier $u_\lambda$, and each block constraint of $P^{(Z-1)}$ reappears unchanged at $P^{(Z)}$ (as when the cost splits as $T^{(Z)} = \iota_* T^{(Z-1)} \oplus T_{\mathrm{new}}$ along the cabling embedding $\iota$);*
   - ***(block domination)** on every newly opened block, the old shadow price with zero multiplier is feasible: $u_0^*(P^{(Z-1)}, q)\, I \preceq T_{\mathrm{new}}$ there.*

   *Then $\sigma_F(P^{(Z-1)}, q) \le \sigma_F(P^{(Z)}, q)$, so $\sigma_F$ is non-decreasing in $Z$ along every stretch of the chain where both assumptions hold.*
2. ***Marginal gain at closures.** Let $\Delta\sigma_F(Z) := \sigma_F(P^{(Z)}, q) - \sigma_F(P^{(Z-1)}, q)$ be the marginal stability gain, and call $Z \in \{2, 10, 18, 36, 54, 86\}$ a closure index when the binding multiplicity satisfies $\mu(S_Z, q) \ge 2$. Under the hypothesis of claim 1 every increment is non-negative. If, in addition, the increment at a closure index exceeds both neighbours, $\Delta\sigma_F(Z \pm 1) < \Delta\sigma_F(Z)$, then $\sigma_F$ still rises through $Z$ while its second difference there is negative, so a strict peak of $\Delta\sigma_F$ at a closure is compatible with monotone $\sigma_F$.*

The primal reading of $\sigma_F$ and what the dual optimum looks like at a closure index are in [Primal reading and tight blocks at closures](#rem:shell-closure-tight-blocks).
