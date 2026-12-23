A linear map that vanishes on a spanning set vanishes everywhere. For $n = 3$ there is a spanning set of words whose closures have volume $0$, and there is a word whose closure has nonzero volume. For $n \ge 4$ a stabilisation reduces the question to $n = 3$.

**Three strands.** The
six positive permutation braids $\mathbf{1}, \sigma_1, \sigma_2, \sigma_1\sigma_2,
\sigma_2\sigma_1, \sigma_1\sigma_2\sigma_1$ span $H_3(q)$, and their closures
all have volume $0$: they are unlinks and the unknot, which are [not hyperbolic](#lem:degree-one-braid-trivial-volume), and the Hopf link $\overline{\sigma_1\sigma_2\sigma_1}$, which is a torus link and so is not hyperbolic \cite{martelli2016}. A linear map that
agreed with $\mathrm{Vol}$ on them would vanish on all of $H_3(q)$, including on
$\beta = \sigma_1\sigma_2^{-1}\sigma_1\sigma_2^{-1}$, whose closure is $4_1$ with
$\mathrm{Vol}(4_1) = 2.0299\ldots \neq 0$ \cite{thurston1978}.

**More strands.** For $n \ge 4$, put $s = \sigma_3\sigma_4\cdots\sigma_{n-1} \in H_n(q)$. The assignment $\sigma_i \mapsto \sigma_i$ ($i = 1, 2$) is an algebra map $H_3(q) \to H_n(q)$, because the defining relations of $H_3(q)$ hold in $H_n(q)$. So the expansion $\beta = \sum_w c_w T_w$ over the six permutation braids $T_w$ also holds in $H_n(q)$, and multiplying on the right by $s$ gives $\beta s = \sum_w c_w\, T_w s$. Each word $T_w s$ is obtained from the $3$-strand braid $T_w$ by $n - 3$ Markov stabilisations ($b \mapsto b\,\sigma_k$ from $k$ to $k+1$ strands, for $k = 3, \dots, n-1$), and a stabilisation does not change the closure. So $\overline{T_w s} = \overline{T_w}$ has volume $0$, while $\overline{\beta s} = \overline{\beta} = 4_1$ has nonzero volume. A linear map agreeing with $\mathrm{Vol}$ on braid words would give $0 = \sum_w c_w \mathrm{Vol}(\overline{T_w s}) = \mathrm{Vol}(4_1) \neq 0$. The argument uses three facts: a linear map that vanishes on a set vanishes on its span, Markov stabilisation preserves the closure, and the figure-eight knot complement is hyperbolic with nonzero volume.

**Two strands.** Every braid word in $B_2$ is $\sigma_1^k$, its closure is the $(2,k)$-torus link (an unlink or unknot for $|k| \le 1$), none of these is hyperbolic, and the zero map agrees with the volume on all of them. $\blacksquare$
