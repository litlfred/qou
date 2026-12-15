Let $\mathcal{B}$ be the :refterm[atomic braid]{#atomic-braid} of a nucleus with nucleon set $N$, $|N| = A$, each nucleon a block of three strands. For $T \subseteq N$ let $\mathcal{B}_T$ be the braid on $3|T|$ strands obtained from $\mathcal{B}$ by deleting the strands of the nucleons outside $T$; deleting strands of a geometric braid gives a braid, well defined up to isotopy. Put $E(\varnothing) = 0$ and, for $T \neq \varnothing$, let $E(T) = \mathrm{tr}_M(\mathcal{B}_T)$ be the normalised [Markov trace](#thm:jones-markov-trace) of the image of $\mathcal{B}_T$ in $H_{3|T|}(q)$.

The **:defterm[$n$-body term]{#cluster-n-body-term}** of the nucleus is

```tex
\[
  V_n \;=\; \sum_{\substack{S \subseteq N \\ |S| = n}} \;\sum_{T \subseteq S} (-1)^{|S| - |T|}\, E(T),
  \qquad 1 \le n \le A .
\]
```

The inner sum is the Möbius inversion of $E$ on the lattice of subsets, the connected part of $E$ on the cluster $S$. Möbius inversion gives back $E$ from these parts, $E(N) = \sum_{\varnothing \neq S \subseteq N} \sum_{T \subseteq S} (-1)^{|S|-|T|} E(T)$, so the decomposition is exhaustive: $\sum_{n=1}^{A} V_n = E(N)$.
