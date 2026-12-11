*The SDP multiplicity $\rho$ for a :refterm[confined particle]{#confined-particle} $\mathfrak{H}$ equals the nearest integer to the quantum dimension of the dominant Wedderburn block:*

$$
  \rho(\mathfrak{H}) \;\approx\; \dim_q\!\bigl(\lambda^*(T_w)\bigr).
$$

*The dominant partition $\lambda^*$ maximises the Markov trace contribution. The quantum dimension evaluates the $q$-hook-length formula at $q_0$.*

Evaluating the atomic strand count $n_0 = 3A$ resolves the apparent indistinguishability of isobars. The binding operator links constituent nucleons. The conjecture replaces the case-by-case SDP multiplicity read-out with a first-principles categorical assignment.

**Lean statement.** `qIntFive q` is the balanced $q$-integer $[5]_q = q^4+q^2+1+q^{-2}+q^{-4}$. `five_le_qIntFive` says $[5]_q \ge 5$ for every real $q \ne 0$, and `rho_prefactor_refuted_deuteron` says that for every real $q \ne 0$ the deuteron data $\rho = 1$, $d_{\lambda^\ast} = 5$ fail the rule $|\rho - [d_{\lambda^\ast}]_q| \le \tfrac12$. The existing instances satisfy the class only because its `q_int` field is set to the placeholder `fun _ => rho`; with the real $q$-integer the rule is false (conjecture audit M2, 2026-11-28).
