Let $\mathcal{B}_K$ be the nuclear core of a nucleus with nucleon set $N$, $|N| = A$, each nucleon a block of three strands. For $T \subseteq N$, let $\mathcal{B}_T$ be the braid on $3|T|$ strands obtained from $\mathcal{B}_K$ by deleting the strands of the nucleons outside $T$ (deleting strands of a geometric braid gives a braid, well defined up to isotopy). Write $\mathrm{tr}_M(\mathcal{B}_T)$ for the normalised [Markov trace](#meqou-foundations:thm:jones-markov-trace) of the image of $\mathcal{B}_T$ in $H_{3|T|}(q)$, with $\mathrm{tr}_M(\mathcal{B}_\varnothing) = 1$. Take $q$ real and positive with $\mathrm{tr}_M(\mathcal{B}_T) > 0$ for every $T \subseteq N$. The **:defterm[$n$-body term]{#cluster-n-body-term}** of the nucleus is the sum, over the clusters of $n$ nucleons, of the [cell terms](#meqou-foundations:def:cell-term) of $\log \mathrm{tr}_M$:

```tex
\[
  V_n \;=\; \sum_{\substack{S \subseteq N \\ |S| = n}} \;\sum_{T \subseteq S} (-1)^{|S| - |T|}\, \log \mathrm{tr}_M(\mathcal{B}_T),
  \qquad 1 \le n \le A .
\]
```

The terms add up to the logarithm of the whole trace, $\sum_{n=1}^{A} V_n = \log \mathrm{tr}_M(\mathcal{B}_K)$, because [the cell expansion is exhaustive](#meqou-foundations:thm:cell-expansion-exhaustive). The trace multiplies over split unions, so its logarithm adds over them. By [the cell expansion theorem](#meqou-foundations:thm:cell-expansion-connected), a cluster of nucleons that splits into two unlinked parts therefore contributes zero. This is why the logarithm is expanded and not the trace itself, whose cell terms do not vanish on unlinked nucleons.

Without a logarithm, the same data are the cell factors $\prod_{T \subseteq S} \mathrm{tr}_M(\mathcal{B}_T)^{(-1)^{|S| - |T|}}$, which are defined wherever the traces are units.
