**Observation.** At the cost-coincidence loci of the operator-selection LP/SDP (points $q^* > 0$ where two cost coefficients $t_i(q)$ and $t_j(q)$ coincide), strict complementarity fails and the SDP is degenerate. For $n = 2$ this coincidence occurs at the silver ratio $\delta_{\rm silver} = 1 + \sqrt{2}$; higher-$n$ coincidences are conjectured to lie on the metallic-ratio ladder $\{\delta_n : n \in \mathbb{N}^+\}$.

**The mechanism.** For the $n=2$ LP with basis $\{\gamma, \sigma_0\}$ of $H_2(q)$, the cost coefficients are

$$
  t_1(q) \;=\; 2(q + q^{-1}),
  \qquad
  t_2(q) \;=\; q^2 - q^{-2}.
$$

A direct algebraic calculation gives

$$
  t_1(q) \;=\; t_2(q)
  \quad\Longleftrightarrow\quad
  q - q^{-1} \;=\; 2
  \quad\Longleftrightarrow\quad
  q \;=\; \delta_{\rm silver} \;=\; 1 + \sqrt{2}.
$$

At this $q$, the LP optimum is a face of the feasible polytope rather than a vertex: any feasible $x$ satisfying $x_1 + x_2 = n_{\rm target}$ achieves the same primal cost $t_1 x_1 + t_2 x_2 = t_1 \cdot n_{\rm target}$. The dual shadow prices $(y_0^*, y^*)$ become non-unique, strict complementarity fails, and the active set $\mathcal{A} = \{i : y_i^* > 0\}$ is empty.

**Empirical verification.** The $n=2$ LP active-set sweep observed this signature. Below silver the active set was $\{0\}$ (row 1 tight), at silver it was $\emptyset$ (degenerate), above silver it was $\{1\}$ (row 2 tight).

**Structural significance.** The metallic-ratio ladder sits on the algebraic side: $q = \delta_n$ is where the Hecke scalar $q - q^{-1}$ takes the integer value $n$, making $\sigma$ satisfy the integer-coefficient quadratic $\sigma^2 = n \sigma + 1$. Smooth rational observables such as Wenzl weights and Jones polynomial evaluations do not detect this discrete arithmetic structure because they have no discontinuities in $q$. By contrast, the LP-vertex combinatorics registers cost-coefficient coincidences as discrete jumps in the dimension of the optimal face.

**Physical interpretation (conjectural).** Under the conjectured identification of the silver coincidence with the CFL phase transition of dense quark matter, the transition density $\rho_c$ would correspond to the silver-coincidence point and the SDP degeneracy would model the order-parameter discontinuity of a first-order transition. Higher metallic ratios on the ladder offer candidate loci for additional transitions, with the bar-mirror $\varphi^2 \approx 2.618$ of the deconfinement boundary $q_{\rm gold} = 1/\varphi^2$ as a candidate for the CFL $\to$ gCFL boundary in dense-QCD phenomenology.

**Generalisation (conditional).** For the strand-$n$ LP with basis size $d_n = n!$, the cost coefficients $t_i(q)$ are rational functions of $q$. The pairwise coincidence equations $t_i(q) = t_j(q)$ have rational-function solutions. Those solutions on the metallic ladder constitute the set $S(n) \subseteq \{\delta_k : k \le n\}$ of LP-degeneracy points for $n$ strands. For $n=2$, $S(2) = \{\delta_{\rm silver}\}$. For $n=3$, the categorical evaluation returns $\{\delta_{\rm silver}\}$. The higher-strand characterisation remains conditional.

**Falsifiability handle.** Solving the canonical operator-selection SDP at $q$-values near each $\delta_n$ tests whether the KKT system loses conditioning and the dual multipliers $y_i^*$ collapse to solver tolerance simultaneously.
