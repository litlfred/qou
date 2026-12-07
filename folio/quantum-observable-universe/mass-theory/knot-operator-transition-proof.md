**Idea.** Reducing modulo $h$ is setting $q = 1$, where the Hecke algebra becomes the group algebra of $S_3$. There a crossing, its inverse and a shifted crossing $\sigma - c\,h$ all become the same transposition. So each operator reduces to a single permutation, and its dominant term is the basis element of that permutation. The knot type is then the closure of a positive permutation braid, which a few Markov moves identify.

**Step 1: every factor is a generator plus a multiple of $h$.** The quadratic relation $\sigma^2 = h\,\sigma + 1$ gives $\sigma^{-1} = \sigma - h$. So every factor that occurs in the five operators has the form $\sigma_i + h\,c$ with $c \in R$: $c = 0$ for $\sigma_i$, $c = -1$ for $\sigma_i^{-1}$, $c = -\tfrac12$ for $\sigma_i - h/2$, and $c = -(\tfrac12 - \tfrac{\delta}{4})$ for the colour-tube-weighted factor. This is the only place the choice of shift enters, and every choice is a multiple of $h$.

**Step 2: the leading word gives the dominant term.** Expand a product of $k$ such factors. The term that takes $\sigma_{i_j}$ from every factor is the word $\sigma_{i_1}\cdots\sigma_{i_k}$; every other term carries at least one factor $h$ and is $h$ times a product of at most $k - 1$ generators. In each of the five operators the underlying word is reduced: $s_0$ has length $1$, $s_1 s_0$ has length $2$, and $s_0 s_1 s_0$ has length $3$, which equals the number of letters. For a reduced word the product $\sigma_{i_1}\cdots\sigma_{i_k}$ is the basis element $T_w$ itself, where $w = s_{i_1}\cdots s_{i_k}$ \cite[Ch.~4]{geckpfeiffer2000}. A product of $j$ generators lies in the span of the $T_v$ with $\ell(v) \le j$, because multiplying by one generator either lengthens $T_v$ to $T_{vs}$ or, through the quadratic relation, returns $h\,T_v + T_{vs}$ with $\ell(vs) < \ell(v)$. Hence the correction terms never reach $T_w$, whose length is $k$. The coefficient of $T_w$ is therefore exactly $1$, and every other coefficient lies in $h R$. This is the defining property of the dominant normal-form term, with $w = s_0$ in the first row, $w = s_1 s_0$ ($T_w = L_-$) in the second and third, and $w = s_0 s_1 s_0$ ($T_w = e^-$) in the last two. Written out at $\delta = 0$:

$$
\begin{aligned}
\sigma_0 - \tfrac h2 &= \sigma_0 - \tfrac h2\,\mathbf{1},\\
\sigma_1^{-1}(\sigma_0 - \tfrac h2) &= L_- - h\,\sigma_0 - \tfrac h2\,\sigma_1 + \tfrac{h^2}{2}\,\mathbf{1},\\
(\sigma_1 - \tfrac h2)\,\sigma_0 &= L_- - \tfrac h2\,\sigma_0,\\
(\sigma_0 - \tfrac h2)(\sigma_1 - \tfrac h2)\,\sigma_0 &= e^- - \tfrac h2\,L_- - \tfrac{h^2}{4}\,\sigma_0 - \tfrac h2\,\mathbf{1},\\
(\sigma_0 - \tfrac h2)\,\sigma_1^{-1}(\sigma_0 - \tfrac h2) &= e^- - \tfrac h2\,L_+ - \tfrac h2\,L_- + \tfrac{h^2}{4}\,\sigma_1 - \tfrac{h(h^2 + 4)}{4}\,\mathbf{1}.
\end{aligned}
$$

Since Step 1 shows that the shift enters only through multiples of $h$, the same argument gives the same dominant terms for every $\delta$. No numerical margin is needed: the statement is about coefficients modulo $h$, not about their sizes at a particular $q$.

**Step 3: the closures.** The knot type depends only on the dominant term, so it remains to close three positive permutation braids. Conjugation and stabilisation $\gamma \mapsto \gamma\,\sigma^{\pm1}$ change a closure only by an isotopy, which is the easy direction of [Markov's theorem](#prop:markov-theorem) \cite{markov1936,birman1974}.

- $\sigma_0 \in B_2$ is the stabilisation of the trivial braid in $B_1$, so its closure is the unknot, drawn with one crossing.
- $L_- = \sigma_1\sigma_0 \in B_3$ is conjugate to $\sigma_0\sigma_1$, the stabilisation of $\sigma_0 \in B_2$. Its closure is therefore that of $\sigma_0 \in B_2$, the unknot. This matches the count of components: the permutation $s_1 s_0$ is a $3$-cycle, so the closure has one component.
- $e^- = \sigma_0\sigma_1\sigma_0 \in B_3$ is conjugate by $\sigma_0$ to $\sigma_0^2\,\sigma_1$, the stabilisation of $\sigma_0^2 \in B_2$. The closure of $\sigma_0^2$ is the torus link $T(2,2)$, the Hopf link: two components, since $s_0 s_1 s_0$ is a transposition fixing one strand, with linking number $1$ from its two positive crossings between them.

The operators' own braid words, with the shifts dropped, close to the same links: $\sigma_1^{-1}\sigma_0$ is conjugate to $\sigma_0\sigma_1^{-1}$, a stabilisation of $\sigma_0$, and $\sigma_0\sigma_1^{-1}\sigma_0$ is conjugate to $\sigma_0^2\sigma_1^{-1}$, a stabilisation of $\sigma_0^2$. So the knot types do not depend on reading the operator through its dominant term rather than its word.

**Step 4: the progression.** Reading the table down the rows, the closures are the unknot for the second and third nucleons and the Hopf link for the fourth. So the fourth nucleon is the first whose addition operator closes to a link that is not the unknot, and its dominant term is the word $\sigma_0\sigma_1\sigma_0$. ∎
