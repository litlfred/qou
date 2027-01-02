The weights of the Markov trace on the blocks of $H_n(R, q)$ are known, so what remains is to write the Schur polynomial as a product over contents and hooks.

**The decomposition.** Since every $1 - q^m$ with $m \neq 0$ is a unit, so are $[2]_q$ and the sums $1 + q^2 + \cdots + q^{2(k-1)}$ for $k \geq 2$. By [the Jones–Markov trace theorem](#meqou-foundations:thm:jones-markov-trace) (the part on the blocks), for every $n$ and every $x \in H_n(R, q)$,

$$
\mathrm{tr}_M(x) = \sum_{\lambda \vdash n} \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}}\,\chi^\lambda(x),
$$

where $s_\lambda(q, q^{-1}) = [a - b + 1]_q$ for $\lambda = (a, b)$ and $s_\lambda(q, q^{-1}) = 0$ when $\lambda$ has three or more rows.

**Why a Schur polynomial in two variables.** This paragraph explains the weights and is not needed for the proof. Let $R = \mathbb{C}$ and let $V$ be two-dimensional. The proof of that theorem builds $\mathrm{tr}_M(x)$ as the trace of $D^{\otimes n} x$ on $V^{\otimes n}$ divided by $[2]_q^{\,n}$, with $D = \mathrm{diag}(q, q^{-1})$. By [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality) \cite{jimbo1986}, $V^{\otimes n} \cong \bigoplus_\lambda V(\lambda) \otimes S^\lambda$ over the partitions with at most two rows; $D^{\otimes n}$ acts on $V(\lambda)$ and $x$ on $S^\lambda$. So the weight of $\lambda$ is the trace of $D^{\otimes n}$ on $V(\lambda)$, the quantum dimension of that summand, which is the character $s_\lambda(q, q^{-1})$. A partition with three rows has weight zero because its module does not occur in $V^{\otimes n}$.

**The hook form.** For $\lambda = (a, b)$ the contents are $0, \dots, a-1$ in row 1 and $-1, \dots, b-2$ in row 2, so $\prod_{x \in \lambda} [2 + c(x)]_q = [a+1]_q!\,[b]_q!$. The hook lengths in row 2 are $b, \dots, 1$. In row 1 they are $a+1, \dots, a-b+2$ over the first $b$ columns, then $a-b, \dots, 1$: every number from $1$ to $a+1$ except $a - b + 1$. So $H_q(\lambda) = [a+1]_q!\,[b]_q!/[a-b+1]_q$, and the quotient is $[a-b+1]_q = s_\lambda(q, q^{-1})$. If $\lambda$ has a third row, its first cell has content $-2$, the factor $[0]_q$ appears, and both sides are $0$. This is the case of two variables of the hook-content formula \cite{macdonald1995}.

**Check at $n = 3$.** The weights are $w_{(3)} = [4]_q/[2]_q^3$, $w_{(2,1)} = [2]_q/[2]_q^3$ and $w_{(1,1,1)} = 0$. From $[2]_q^3 = [4]_q + 2[2]_q$ it follows that $\mathrm{tr}_M(1) = ([4]_q + 2[2]_q)/[2]_q^3 = 1$. Also $\mathrm{tr}_M(\sigma_1) = (q[4]_q + [2]_q(q - q^{-1}))/[2]_q^3 = (q^2+1)^2/[2]_q^3 = q^3/(q^2+1)$. So all three Wedderburn blocks of $H_3(q)$ are present, but the alternating block $(1,1,1)$ carries zero weight in $\mathrm{tr}_M$. ∎
