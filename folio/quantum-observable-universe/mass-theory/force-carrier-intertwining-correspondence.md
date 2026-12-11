**Channel weights.** Fix the aether parameter $q_0 > 0$ and write $\mathrm{tr}$ for the Ocneanu–Markov trace on $H_n(q_0)$, with Wedderburn decomposition $\mathrm{tr} = \sum_{\lambda \vdash n} w_\lambda\, \chi_\lambda$. For $x \in H_n(q_0)$ the *channel weight* of $x$ on $\lambda$ is $W_\lambda(x) := \lvert w_\lambda\, \chi_\lambda(x) \rvert$. A partition $\mu \vdash n$ is the *dominant non-trivial channel* of $x$ if $\mu \ne (n)$ and $W_\mu(x) > W_\lambda(x)$ for every $\lambda \vdash n$ with $\lambda \notin \{(n), \mu\}$.

*Let $\beta \in B_n$ be an $n$-strand :refterm[molecular braid]{#benzene-molecular-braid}, let $T_{p,q} \in B_p$ be a torus-knot force carrier with $p \le n$, and let $x = T_{\iota(T_{p,q})\,\beta} \in H_n(q_0)$, where $\iota \colon B_p \hookrightarrow B_n$ is the inclusion on the first $p$ strands. Then the dominant non-trivial channel of $x$ is the intertwining partition*

$$
  \lambda^{(T_{p,q})}
  \;=\;
  (p,\, 1, 1, \ldots, 1) \;\vdash\; n.
$$

**Heuristic.** The inclusion $\iota$ makes $T_{p,q}$ intertwine exactly $p$ strands and leave $n - p$ strands free, which suggests one part of size $p$ and $n - p$ parts of size $1$. This is not a proof: an element of $\iota(H_p)$ generally has non-zero weight on many channels of $H_n$, and the conjecture is that $(p, 1^{n-p})$ carries the largest.

**Evidence.** For the H$_2$ molecular braid ($n = 4$), a direct computation finds the largest non-trivial channel weights at $(3,1)$ and $(2,1,1)$, matching $T_{3,5}$ and $T_{2,9}$, with zero weight at $(2,2)$. No case with $n \ne 4$ has been computed.
