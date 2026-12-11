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

*where $u_0^*(P, q)$ is the optimal shadow price of the trace-normalisation constraint. By strong duality, $\sigma_F(P, q)$ equals the optimal primal objective $\langle T, \Phi^*(P, q) \rangle$ and the minimum-action Markov-trace weight of the confined operator. Then:*

1. ***Monotone non-decrease.** Assume the **shadow-price inequality** $u_0^*(P^{(Z-1)}, q) \le u_0^*(P^{(Z)}, q)$ at each step of the chain. Then $\sigma_F(P^{(Z)}, q)$ is non-decreasing in $Z$ along the dressing chain, for every real $q > 1$ in the generic locus. The inequality holds at a step when the dual block-domination condition holds on the newly opened Wedderburn summands.*
2. ***Marginal gain at closures.** Let $\Delta\sigma_F(Z) := \sigma_F(P^{(Z)}, q) - \sigma_F(P^{(Z-1)}, q)$ be the marginal stability gain, and call $Z \in \{2, 10, 18, 36, 54, 86\}$ a closure index when the binding multiplicity satisfies $\mu(S_Z, q) \ge 2$. Under the hypothesis of claim 1 every increment is non-negative. If, in addition, the increment at a closure index exceeds both neighbours, $\Delta\sigma_F(Z \pm 1) < \Delta\sigma_F(Z)$, then $\sigma_F$ still rises through $Z$ while its second difference there is negative, so a strict peak of $\Delta\sigma_F$ at a closure is compatible with monotone $\sigma_F$.*
3. ***Tight blocks at closures.** Let $Z$ be a closure index and $\mathrm{dress}_{S'}: P^{(Z)} \to P'$ a one-step outgoing arrow for which the shadow-price inequality $u_0^*(P^{(Z)}, q) \le u_0^*(P', q)$ holds. Then $\sigma_F(P', q) \ge \sigma_F(P^{(Z)}, q)$, the arrow adds exactly one cabled strand, and it leaves a dual optimum with at least $\mu(S_Z, q) \ge 2$ tight blocks of the confinement semidefinite program.*
