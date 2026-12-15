Let $\beta_{\mathrm{atom}}$ be the canonical $A$-nucleon :refterm[atomic braid]{#atomic-braid} in $\mathbf{H}_{3A}(q)$, with inter-nucleon interfaces at the peel levels $n_k = 3(A - k + 1)$, and write $\mathrm{cv}(A) := \chi^\lambda_A := \chi^\lambda(\beta_{\mathrm{atom}})$ for the level-$A$ character. There are weights $w(A)$, depending only on the Littlewood–Richardson data of the peel at level $A$ and on the Wenzl $A$-operator, such that
$$
  \mathrm{cv}(A + 1) = w(A)\cdot\mathrm{cv}(A), \qquad A \ge 2.
$$

Without the clause on what $w(A)$ depends on, the identity is empty: whenever $\mathrm{cv}(A) \ne 0$ the quotient $w(A) := \mathrm{cv}(A+1)/\mathrm{cv}(A)$ satisfies it. The content of the conjecture is that the quotient is computed from the LR data alone, which is not proved and enters only as a hypothesis.

If it holds, the atomic Markov trace need not be recomputed at full strand count $3A$ for each isotope. It peels one nucleon at a time, bottoms out at the deuteron, computed directly in $\mathbf{H}_6$, and the per-isotope binding tower is the telescoping product $\mathrm{cv}(A) = \mathrm{cv}(2)\prod_{k=2}^{A-1} w(k)$.

**Candidate weight.** In the convention $(T_i - q)(T_i + q^{-1}) = 0$, with the one-row partition $(n)$ on the $q$-eigenspace, and with Littlewood–Richardson multiplicities $c^{\lambda_{A+1}}_{\lambda_A, \mu}$ for the peel $H_{3A+3}(q) \supseteq H_{3A}(q) \otimes H_3(q)$, the nucleon word $\beta_N \in H_3(q)$ and the content sum $\kappa(\lambda) = \sum_{(i,j) \in \lambda} (j - i)$,

$$
  w(A) \;=\; \sum_{\mu \vdash 3} c^{\lambda_{A+1}}_{\lambda_A, \mu}\; \chi^\mu(\beta_N)\; q^{2(\kappa(\lambda_{A+1}) - \kappa(\lambda_A) - \kappa(\mu))},
$$

the last factor being the eigenvalue of the double braiding of the peeled nucleon on the component $V_{\lambda_A} \otimes V_\mu \subset V_{\lambda_{A+1}}$. Keeping only the $\lambda_A$-component of the restriction is part of the hypothesis. The candidate is preregistered with an exact test, as rational functions of $q$, for $A = 2$ and $A = 3$.
