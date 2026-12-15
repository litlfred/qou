**Partial formal proof of confinement-NF-structure-forcing**

**Proposition (conditional on Sub-lemma 2.1 for $T_2$).**
*Let $n \ge 1$ and let $\Lambda$ be the set of partitions $\lambda \vdash n$. Consider a finite linear program in the variables $t = (t_\lambda)_{\lambda \in \Lambda}$: maximise $c^{\top} t$ subject to $t \ge 0$, the normalisation $\sum_\lambda t_\lambda \le 1$, and one constraint $a_\lambda^{\top} t \le b_\lambda$ with $b_\lambda \ge 0$ for each $\lambda \in \Lambda$. Write $y_\lambda \ge 0$ for the dual variable of the constraint indexed by $\lambda$, $\mathrm{duality\_gap}$ for the difference of the primal and dual optimal values, and $A = \{\lambda : y^*_\lambda > 0\}$ for the active set of an optimal dual solution $y^*$. Then:*

1. *($T_3$, strong duality.) The program and its dual have optimal solutions, and $\mathrm{duality\_gap} = 0$.*
2. *($T_1$, maximizer in the active set.) There is an optimal dual solution $y^*$ whose active set $A$ contains every $\lambda$ whose constraint is tight at every primal optimum. In particular, if the constraint indexed by the Wedderburn maximizer $\lambda^\star := \arg\max_{\lambda \vdash n} \mathrm{ord}_{q=0}^{(-)} \chi^\lambda(T_\beta)$ is tight at every primal optimum, then $\lambda^\star \in A$.*
3. *($T_2$, shift decomposition.) Let $\beta = \beta_1 \star_I \beta_2$ be a compound braid across an interface $I$. If $\mathrm{shift}_{\mathrm{NF}}(\beta) = \alpha_{\mathrm{shift}}(I) + \Delta_{\mathrm{struct}}(\beta_1, \beta_2; A) + \Delta_{\mathrm{resid}}$ with $|\Delta_{\mathrm{resid}}| \le \mathrm{duality\_gap}$ (Sub-lemma 2.1, the Hecke-branching block decomposition of $\rho_{\lambda}(I)$), where*
   $$\Delta_{\mathrm{struct}} = \max_{(\mu, \nu) \in \mathrm{branching}(\lambda^\star)} \bigl[\mathrm{ord}_{q=0}(\chi^\mu(\beta_1)) + \mathrm{ord}_{q=0}(\chi^\nu(\beta_2))\bigr]$$
   *weighted by the Littlewood–Richardson coefficients $c^{\lambda^\star}_{\mu, \nu}$, then $\mathrm{shift}_{\mathrm{NF}}(\beta) = \alpha_{\mathrm{shift}}(I) + \Delta_{\mathrm{struct}}(\beta_1, \beta_2; A)$.*

Parts 1 and 2 are the classical duality and strict complementary slackness (Goldman–Tucker) theorems of linear programming \cite{schrijver1986theory,goldman-tucker1956} applied to this program; part 3 is the step specific to the braid. These are the three claims $T_1, T_2, T_3$ into which [Confinement → NF-structure forcing](#conj:confinement-nf-structure-forcing) decomposes, stated for a linear program whose constraints are indexed by partitions. The [operator-selection program](#prop:operator-selection-lp) has its constraints indexed instead by the $n!$ elements of the normal-form basis and fixes $\sum_i x_i = n_{\mathrm{target}}$; carrying $T_1$ and $T_3$ over to it requires identifying the partition-indexed constraints with a family of its constraints, which is not done here. The interface term $\alpha_{\mathrm{shift}}(I)$ is the torus-knot pole order of [the $\alpha$-shift proposition](#prop:alpha-shift-torus-knot).

**Remarks (not part of the proof): the canonical pppnnn atomic braid**

For $\beta = \mathcal{B}_p^Z \star_{(p,n)\text{ averaged}} \mathcal{B}_n^N$
in canonical pppnnn ordering with $A = Z + N \ge 2$, the partial
proof predicts:

- $\alpha_{\mathrm{shift}}(I) = \alpha_{\mathrm{shift}}(T_{2,1}) = 1 \cdot (2-1) = 1$ (single-crossing unknot at lowest torus index).
- $\Delta_{\mathrm{struct}} = Z \cdot \mathrm{shift}_{\mathrm{NF}}(\mathcal{B}_p \text{ in } H_{3A}) + N \cdot \mathrm{shift}_{\mathrm{NF}}(\mathcal{B}_n \text{ in } H_{3A})$.
- $\Delta_{\mathrm{resid}} = 0$.

Together with the empirical n-context shifts
$\mathrm{shift}_{\mathrm{NF}}(\mathcal{B}_p \text{ in } H_{3A}) = 18$ and
$\mathrm{shift}_{\mathrm{NF}}(\mathcal{B}_n \text{ in } H_{3A}) = 21$
(stable across $A = 2, \ldots, 6$),
the formula yields

$$\mathrm{shift}_{\mathrm{NF}}(\beta_{\mathrm{atomic}}(Z, N)) = 18Z + 21N + 1,$$

matching the empirical closed form $D(u) = 2^{2A+1} \cdot u^{18Z + 21N + 1} \cdot (1+u^2)^{3A-1}$ exactly.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall: it invokes real- or complex-analytic constructs — real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the aether parameter $q_0$. Any generic categorical / $q$-deformation identities it draws on remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.
