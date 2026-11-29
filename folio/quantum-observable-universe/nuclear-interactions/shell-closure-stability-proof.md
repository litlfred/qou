**Scope of the dual-lift step.** Step 1 rests on an explicit block-domination hypothesis. In the dual matrix inequality $u_0 I + \sum_\lambda u_\lambda \pi_\lambda - T \preceq 0$ with $u_\lambda \ge 0$, raising a multiplier $u_\lambda$ adds a positive semidefinite term and tightens the inequality rather than relaxing it. On a newly opened Wedderburn block, the least restrictive multiplier choice is $u_\lambda = 0$, for which the zero-extended dual point remains feasible if and only if $u_0 I \preceq T_{\mathrm{new}}$ on that block. Claim 1 (and the cumulative monotonicity clause in claim 2) holds whenever that block-domination inequality is satisfied; step 3 compares the resulting shell gap against the Archimedean electromagnetic scale $\alpha\, m_e\, c_q^2$ across the evaluation boundary.

The three claims are established in order.

**1. Dual-lift monotonicity.**
At step $Z - 1 \to Z$, the dressing morphism $\mathrm{dress}_{S_Z}$ induces the cabling embedding $\iota: H_{A + Z - 1}(q) \hookrightarrow H_{A + Z}(q)$ inside [the confinement semidefinite program](#prop:confinement-sdp). On the primal side, $\Phi \mapsto \iota_* \Phi \oplus 0$ embeds every feasible operator on $H_{A+Z-1}(R, q)$ into $H_{A+Z}(R, q)$ with unchanged objective $\langle T, \Phi \rangle$. On the dual side, the cost decomposes as $T^{(Z)} = \iota_* T^{(Z-1)} \oplus T_{\mathrm{new}}$ across the newly available Wedderburn blocks $\lambda \vdash A + Z$. Setting $u_\lambda = 0$ on each new block preserves feasibility whenever $u_0^{*(Z-1)} I \preceq T_{\mathrm{new}}$, lifting $(u_0^{*(Z-1)}, u_\lambda^{*(Z-1)})$ into the dual-feasible domain at step $Z$ with identical objective value. Maximising over the enlarged dual domain then yields

$$
  \sigma_F(P^{(Z)}, q)
  \;=\;
  n_{\mathrm{target}} \cdot u_0^{*(Z)}
  \;\ge\;
  n_{\mathrm{target}} \cdot u_0^{*(Z-1)}
  \;=\;
  \sigma_F(P^{(Z-1)}, q).
$$

**2. Marginal gain maxima.**
At a closure index $Z$, the orbital labels fill all magnetic and spin states of the closing shell, so multiple Wedderburn blocks of the semidefinite program become simultaneously tight: $\mu(S_Z, q) \ge 2$, and the active-support Gram matrix acquires a dual kernel of rank $\mu$. By [topological confinement](#prop:confinement-topological), the induced Frobenius form is non-degenerate on the complementary subspace inside the Temperley--Lieb quotient $H_n / \mathrm{rad}$, where trace-degenerate radical summands have been quotiented out, and its minimum eigenvalue strictly exceeds the single-block value. That spectral-gap jump produces a strict local peak in the marginal increment $\Delta\sigma_F(Z)$ while preserving cumulative monotonicity of $\sigma_F$.

**3. Terminality.**
Any outgoing dressing $\mathrm{dress}_{S'}: P^{(Z)} \to P'$ from a closed shell opens a block of the next shell while all dual constraints of the closed shell have zero slack. Admitting the new strand therefore requires simultaneously breaking all $\mu(S_Z, q) \ge 2$ tight blocks, at an energetic cost of at least $\mu \cdot \Delta E_{\mathrm{shell}}(q) \ge 2\,\Delta E_{\mathrm{shell}}(q)$. For $q$ in the generic locus where $2\,\Delta E_{\mathrm{shell}}(q) > \alpha\, m_e\, c_q^2$, electromagnetic dressing cannot clear the barrier, so $P^{(Z)}$ is locally terminal in the dressing sub-diagram. $\square$
