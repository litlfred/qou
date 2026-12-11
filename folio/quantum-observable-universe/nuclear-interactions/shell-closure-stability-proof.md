The idea is that dressing a particle with one more electron only enlarges the [confinement semidefinite program](#prop:confinement-sdp): one more strand is cabled in, so the Hecke algebra grows from $H_{A+Z-1}(q)$ to $H_{A+Z}(q)$, and the old problem sits inside the new one. If the old optimal dual point extends to a feasible point of the new dual problem with the same objective, the new maximum cannot be smaller, and this is the source of the monotonicity in claim 1. The extension is not automatic, because the newly opened Wedderburn blocks add dual constraints; that is why claim 1 carries the block-domination hypothesis, and the old constraints must survive the enlargement unchanged, which is the cost-splitting hypothesis. Claim 2 then describes what can happen at a closure index, where several blocks are tight at once. Throughout, $q > 1$ is real and generic, and no physical scale enters.

**1. Monotone non-decrease (under the shadow-price inequality).** The Frobenius stability index is the optimal value of the dual problem

$$
  \text{maximise } n_{\mathrm{target}}\, u_0
  \quad\text{subject to}\quad
  u_0 I + \sum_\lambda u_\lambda \pi_\lambda - T \preceq 0,
  \qquad u_\lambda \ge 0,
$$

with one central projection $\pi_\lambda$ for each Wedderburn block $\lambda$ of the Hecke algebra. Passing from $Z-1$ to $Z$ cables in one strand. By the cost-splitting assumption of claim 1, $T^{(Z)} = \iota_* T^{(Z-1)} \oplus T_{\mathrm{new}}$, where $\iota: H_{A+Z-1}(q) \hookrightarrow H_{A+Z}(q)$ is the cabling embedding and $T_{\mathrm{new}}$ lives on the blocks that are new at this step; so the dual constraint splits block by block, and each old block constraint is the same at both steps. This is an assumption, not a consequence of cabling: the proposition does not derive it from the structure of the confinement program.

Take the optimal dual point $(u_0^{*(Z-1)}, u_\lambda^{*(Z-1)})$ of the smaller problem and extend it to the larger one, keeping the old multipliers and choosing a multiplier for each new block. On the old blocks the constraint is unchanged (cost splitting), so the old multipliers still satisfy it. On a new block it reads $u_0^{*(Z-1)} I + u_\lambda \pi_\lambda - T_{\mathrm{new}} \preceq 0$. Since $u_\lambda \pi_\lambda$ is positive semidefinite, a positive $u_\lambda$ only makes this harder to satisfy, so the best choice is $u_\lambda = 0$, and the extended point is feasible exactly when

$$
  u_0^{*(Z-1)} I \preceq T_{\mathrm{new}}
$$

on every new block. This is the block-domination condition. Under it the extended point is feasible at step $Z$ with the same objective $n_{\mathrm{target}}\, u_0^{*(Z-1)}$, and the optimum at step $Z$ is at least the objective at any feasible point, so $u_0^{*(Z-1)} \le u_0^{*(Z)}$: block domination gives the shadow-price inequality. Claim 1 assumes this inequality directly, and the rest of the argument uses nothing else. Multiplying it by $n_{\mathrm{target}}$ gives

$$
  \sigma_F(P^{(Z-1)}, q) = n_{\mathrm{target}}\, u_0^{*(Z-1)}
  \;\le\; n_{\mathrm{target}}\, u_0^{*(Z)} = \sigma_F(P^{(Z)}, q).
$$

Because $n_{\mathrm{target}} \ge 0$, the inequality between the shadow prices passes to the indices. Applying this at each step, the increments $\Delta\sigma_F(Z)$ are non-negative and telescope, so $\sigma_F$ is non-decreasing along the whole chain wherever the shadow-price inequality holds at each step.

**2. Marginal gain at a closure.** At a closure index the electrons fill every state of the closing shell, and the optimum becomes tight on $\mu(S_Z, q) \ge 2$ Wedderburn blocks at once; $\mu$ counts the blocks in the active dual support. One expects this multi-block tightness to make the increment at the closure step larger than the increments on either side. The argument of step 1 does not decide this: it shows each increment is non-negative, and says nothing about their relative sizes. Claim 2 therefore takes the comparison as its hypothesis, namely that the closure increment exceeds its neighbours, $\Delta\sigma_F(Z-1) < \Delta\sigma_F(Z)$ and $\Delta\sigma_F(Z+1) < \Delta\sigma_F(Z)$. What follows from step 1 is that such a peak is consistent with monotonicity: with all three increments non-negative, the sequence $\sigma_F(P^{(Z-2)}) \le \sigma_F(P^{(Z-1)}) < \sigma_F(P^{(Z)}) \le \sigma_F(P^{(Z+1)})$ still rises, while its second difference at the closure step is negative. 

$\square$

The proof is conditional in three places, each named above: cost splitting and block domination at each step (claim 1), and the strict comparison of increments at a closure (claim 2).
