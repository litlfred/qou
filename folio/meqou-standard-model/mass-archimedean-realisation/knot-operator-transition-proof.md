**Idea.** Reducing modulo $h$ is setting $q = 1$, where the Hecke algebra becomes the group algebra of $S_3$. There a crossing, its inverse and a shifted crossing $\sigma - c\,h$ all become the same transposition. So each operator reduces to a single permutation, and its dominant term is the basis element of that permutation.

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

Since Step 1 shows that the shift enters only through multiples of $h$, the same argument gives the same dominant terms for every $\delta$. No numerical margin is needed: the statement is about coefficients modulo $h$, not about their sizes at a particular $q$. $\square$
