**Conjecture.** Let $\beta_{\mathrm{atom}}$ be the canonical $A$-nucleon :refterm[atomic braid]{#atomic-braid} in $\mathbf{H}_{3A}(q)$, with inter-nucleon interfaces at the peel levels $n_k = 3(A - k + 1)$, and write $\mathrm{cv}(A) := \chi^\lambda_A := \chi^\lambda(\beta_{\mathrm{atom}})$ for the level-$A$ character. There are weights $w(A)$, depending only on the Littlewood–Richardson data of the peel at level $A$ and on the Wenzl $A$-operator, such that
$$
  \mathrm{cv}(A + 1) = w(A)\cdot\mathrm{cv}(A), \qquad A \ge 2.
$$

Without the clause on what $w(A)$ depends on, the identity is empty: whenever $\mathrm{cv}(A) \ne 0$ the quotient $w(A) := \mathrm{cv}(A+1)/\mathrm{cv}(A)$ satisfies it. The content of the conjecture is that the quotient is computed from the LR data alone, which is not proved; the Lean class that states it has no instance.

If it holds, the atomic Markov trace need not be recomputed at full strand count $3A$ for each isotope. It peels one nucleon at a time, bottoms out at the deuteron, computed directly in $\mathbf{H}_6$, and the per-isotope binding tower is the telescoping product $\mathrm{cv}(A) = \mathrm{cv}(2)\prod_{k=2}^{A-1} w(k)$.
