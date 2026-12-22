Let $\beta_{\mathrm{atom}}$ be the canonical $A$-nucleon :refterm[atomic braid]{#atomic-braid} on $3A$ strands, read in $\mathbf{H}_{3A}(q)$, and write
$$
  \mathrm{cv}(A) := \mathrm{tr}_M(\beta_{\mathrm{atom}})
$$
for its :refterm[Markov trace]{#markov-trace}, with $z = q^3/(q^2+1)$. There are weights $w(A)$, computed from the peel of one nucleon at level $A$ (the Littlewood–Richardson data of $\mathbf{H}_{3A+3}(q) \supseteq \mathbf{H}_{3A}(q) \otimes \mathbf{H}_3(q)$ and the join of the new nucleon to the rest), such that
$$
  \mathrm{cv}(A + 1) = w(A)\cdot\mathrm{cv}(A), \qquad A \ge 2.
$$

Without the clause on what $w(A)$ is computed from, the identity is empty: whenever $\mathrm{cv}(A) \ne 0$ the quotient $w(A) := \mathrm{cv}(A+1)/\mathrm{cv}(A)$ satisfies it. The content of the conjecture is that the quotient is computed from the peel alone, without the trace at full strand count $3A + 3$.

If it holds, the atomic Markov trace need not be recomputed at $3A$ strands for each isotope. It peels one nucleon at a time, bottoms out at the deuteron, computed directly in $\mathbf{H}_6$, and the per-isotope binding tower is the telescoping product $\mathrm{cv}(A) = \mathrm{cv}(2)\prod_{k=2}^{A-1} w(k)$.

**The join is a single crossing.** In the canonical atomic word, with strands counted from $0$, nucleon $k$ is joined to nucleon $k + 1$ by one weighted crossing on $\sigma_{3k-1}$, between the last strand of nucleon $k$ and the first strand of nucleon $k+1$. It is not the double braiding of a whole nucleon around the rest. That double braiding is central in $\mathbf{H}_{3A}(q) \otimes \mathbf{H}_3(q)$ and acts on each component $V_{\xi} \otimes V_{\mu}$ of the restriction of $V_{\lambda}$ by a scalar, a power of $q$ in the contents of $\lambda$, $\xi$ and $\mu$, so a weight built from it is a function of the Littlewood–Richardson data. The single crossing $\sigma_{3A-1}$ lies outside $\mathbf{H}_{3A}(q) \otimes \mathbf{H}_3(q)$ and changes the shape at level $3A$ of a Gelfand–Tsetlin path, so it mixes components with different $\xi$, and its contribution to the trace is not a function of $(\xi, \mu, \lambda)$ alone. A weight $w(A)$ for the actual join must use more of the peel than its Littlewood–Richardson multiplicities, and no such candidate is stated here.
