Let $\mathcal{B}_K$ be the canonical :refterm[atomic braid]{#atomic-braid} of a :refterm[nucleus]{#stable-nucleus} with $A$
nucleons — each nucleon a $3$-strand block, assembled by
the canonical atomic braid word — and equip $H_{3A}(q)$ with the confinement filtration by Wedderburn blocks, with graded pieces cut out by the block idempotents $\varepsilon_j$ of the
[jet-level prefix](#def:jet-prefix-block-idempotent). Then the
body-order decomposition of the trace coincides, term by term, with the
filtration: there is a level map $n \mapsto j(n)$ such that

$$
W_n \;=\; \mathrm{tr}_M\bigl(T_w\,\varepsilon_{j(n)}\bigr), \qquad 1 \le n \le A,
$$

where $T_w$ is the image of $\mathcal{B}_K$ and $W_n$ is the *trace cluster term*, the cluster (Möbius) expansion of the Markov traces themselves:

$$
W_n \;=\; \sum_{|S| = n} \; \sum_{\varnothing \neq T \subseteq S} (-1)^{|S| - |T|}\, \mathrm{tr}_M(\mathcal{B}_T),
$$

with $S$ running over sets of nucleons and $\mathcal{B}_T$ the sub-braid on the nucleons of $T$. It is not the [$n$-body term](#def:cluster-n-body-term) $V_n$, which expands the logarithm of the trace, so the conjecture makes no statement about binding energies. In words: the sub-braid spanning an $n$-nucleon cluster contributes only at confinement level $j(n)$, and the graded piece at that level carries exactly the trace cluster term. Summed over $n$ the identity says only that both sides add up to the total trace; the content is in the single terms.

Both sides are defined; the level map $j(n)$ is part of the conjecture. For each nucleus the statement is finite, to be tested exactly for the deuteron and ${}^4\mathrm{He}$.

The obligation-(C) identification, the exhaustiveness of the cluster
decomposition, and the physical framing are collected in
[the bond-order context](#rem:bond-order-eq-jet-degree-context).
