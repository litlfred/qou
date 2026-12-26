*Take $n$ strands, a state being a subset $S \subseteq \{0, \dots, n-1\}$, matter the even part, and $X = n - 2|S|$.*

1. *On the even part every state has $X \equiv n \pmod 4$, and $X$ is odd when $n$ is odd. For $n \geq 1$ the even part has $2^{n-1}$ states.*
2. *For $n \geq 1$, $16 \mid 2^{n-1}$ iff $n \geq 5$. Call $n$ admissible if it is odd and $16 \mid 2^{n-1}$. Then $5$ is the least admissible $n$, $3$ is not admissible, and every odd $n \geq 5$ is.*
3. *With a weak block of rank $2$, an admissible $n$ leaves a colour block of rank $n - 2$, which is odd and at least $3$, and equal to $3$ at $n = 5$.*

For odd $n$, $\exp(i\pi X/2)$ generates the centre $\mathbb{Z}/4$ of $\mathrm{Spin}(2n)$, and a Weyl fermion of $\mathbb{Z}/4$ charge $\pm 1$ contributes $\pm 1$ to the anomaly group $\mathbb{Z}/16$ (García-Etxebarria–Montero; Hsieh). By part 1 every state contributes the same unit, so the even part is anomaly-free iff $16$ divides its size. Chirality requires $n$ odd ([odd strands](#prop:odd-strands-force-chirality)), the weak block has rank two ([the transcription fibre](#prop:transcription-fibre-rank-two)), and [the mod-16 count](#prop:weyl-fermion-count-mod-sixteen) is the case $n = 5$. Together these give colour rank $3$ as the least admissible choice.

> **Scope.** The anomaly group and the contribution of each charge are cited, not formalised. Minimality of $n$ is the remaining input for N34; $n = 7$ is also admissible.
