The idea is that dressing a particle with one more electron only enlarges the [confinement semidefinite program](#prop:confinement-sdp): one more strand is cabled in, so the Hecke algebra grows from $H_{A+Z-1}(q)$ to $H_{A+Z}(q)$, and the old problem sits inside the new one. If the old optimal dual point extends to a feasible point of the new dual problem with the same objective, the new maximum cannot be smaller, and this is the source of the monotonicity in claim 1. The extension is not automatic, because the newly opened Wedderburn blocks add dual constraints; that is why claims 1 and 3 carry the shadow-price inequality as a hypothesis, and why block domination is the natural condition under which it holds. Claims 2 and 3 then describe what happens at a closure index, where several blocks are tight at once. Throughout, $q > 1$ is real and generic, and no physical scale enters.

**1. Monotone non-decrease (under the shadow-price inequality).** The Frobenius stability index is the optimal value of the dual problem

$$
  \text{maximise } n_{\mathrm{target}}\, u_0
  \quad\text{subject to}\quad
  u_0 I + \sum_\lambda u_\lambda \pi_\lambda - T \preceq 0,
  \qquad u_\lambda \ge 0,
$$

with one central projection $\pi_\lambda$ for each Wedderburn block $\lambda$ of the Hecke algebra. Passing from $Z-1$ to $Z$ cables in one strand, and the cost splits as $T^{(Z)} = \iota_* T^{(Z-1)} \oplus T_{\mathrm{new}}$, where $\iota: H_{A+Z-1}(q) \hookrightarrow H_{A+Z}(q)$ is the cabling embedding and $T_{\mathrm{new}}$ lives on the blocks $\lambda \vdash A+Z$ that are new at this step.

Take the optimal dual point $(u_0^{*(Z-1)}, u_\lambda^{*(Z-1)})$ of the smaller problem and extend it to the larger one, keeping the old multipliers and choosing a multiplier for each new block. On the old blocks the constraint is the one already satisfied. On a new block it reads $u_0^{*(Z-1)} I + u_\lambda \pi_\lambda - T_{\mathrm{new}} \preceq 0$. Since $u_\lambda \pi_\lambda$ is positive semidefinite, a positive $u_\lambda$ only makes this harder to satisfy, so the best choice is $u_\lambda = 0$, and the extended point is feasible exactly when

$$
  u_0^{*(Z-1)} I \preceq T_{\mathrm{new}}
$$

on every new block. This is the block-domination condition. Under it the extended point is feasible at step $Z$ with the same objective $n_{\mathrm{target}}\, u_0^{*(Z-1)}$, and the optimum at step $Z$ is at least the objective at any feasible point, so $u_0^{*(Z-1)} \le u_0^{*(Z)}$: block domination gives the shadow-price inequality. Claim 1 assumes this inequality directly, and the rest of the argument uses nothing else. Multiplying it by $n_{\mathrm{target}}$ gives

$$
  \sigma_F(P^{(Z-1)}, q) = n_{\mathrm{target}}\, u_0^{*(Z-1)}
  \;\le\; n_{\mathrm{target}}\, u_0^{*(Z)} = \sigma_F(P^{(Z)}, q).
$$

Because $n_{\mathrm{target}} \ge 0$, the inequality between the shadow prices passes to the indices. Applying this at each step, the increments $\Delta\sigma_F(Z)$ are non-negative and telescope, so $\sigma_F$ is non-decreasing along the whole chain wherever the shadow-price inequality holds at each step.

**2. Marginal gain at a closure.** At a closure index the electrons fill every state of the closing shell, and the optimum becomes tight on $\mu(S_Z, q) \ge 2$ Wedderburn blocks at once; $\mu$ counts the blocks in the active dual support. One expects this multi-block tightness to make the increment at the closure step larger than the increments on either side. The argument of step 1 does not decide this: it shows each increment is non-negative, and says nothing about their relative sizes. Claim 2 therefore takes the comparison as its hypothesis, namely that the closure increment exceeds its neighbours, $\Delta\sigma_F(Z-1) < \Delta\sigma_F(Z)$ and $\Delta\sigma_F(Z+1) < \Delta\sigma_F(Z)$. What follows from step 1 is that such a peak is consistent with monotonicity: with all three increments non-negative, the sequence $\sigma_F(P^{(Z-2)}) \le \sigma_F(P^{(Z-1)}) < \sigma_F(P^{(Z)}) \le \sigma_F(P^{(Z+1)})$ still rises, while its second difference at the closure step is negative. The multiplicity bound $\mu(S_Z, q) \ge 2$ at closure indices is likewise a hypothesis, supplied for each shell by its integer packing witness.

**3. Tight blocks at closures.** Let $\mathrm{dress}_{S'}: P^{(Z)} \to P'$ be an outgoing one-step dressing from a closure index. Three facts hold for it. First, it adds exactly one strand, so the cabled strand count rises from $A+Z$ to $A+Z+1$ and the program at $P'$ is the enlargement studied in step 1. Second, the shadow-price inequality is assumed for this arrow, so step 1 gives $\sigma_F(P') \ge \sigma_F(P^{(Z)})$, so the arrow cannot lower the stability index. Third, at the source the optimum is pinned by $\mu(S_Z, q) \ge 2$ blocks with zero slack, so the arrow starts from a point where at least two dual constraints hold with equality at once. The new strand belongs to the next shell and contributes a block outside that active support. The third fact is claim 3: any arrow out of $P^{(Z)}$ leaves a dual optimum with at least $\mu(S_Z, q) \ge 2$ tight blocks. The first two place this arrow inside the monotone chain of claim 1. $\square$

The proof is conditional in three places, each named above: the shadow-price inequality (claims 1 and 3; block domination on the newly opened blocks implies it), the multiplicity bound $\mu(S_Z, q) \ge 2$ at closure indices (claims 2 and 3), and the strict comparison of increments at a closure (claim 2).
