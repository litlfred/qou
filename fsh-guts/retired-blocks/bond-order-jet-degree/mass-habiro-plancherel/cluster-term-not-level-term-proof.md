*The idea.* At $q = 1$ the Hecke algebra is the group algebra of the symmetric group, and a pure braid becomes the identity. Every trace $\mathrm{tr}_M(\mathcal{B}_T)$ is then $1$, so $W_n$ only counts sets, with a sign. The trace of a central idempotent, on the other hand, is a proportion: it lies between $0$ and $1$. The count is outside that interval. The proof makes this quantitative, so that it still holds for $q$ near $1$.

**The trace as an average.** The algebra $H_{m}(q)$ acts on the functions of $m$ colours, each $0$ or $1$. The generator $\sigma_k$ exchanges the colours of strands $k$ and $k+1$ and adds a multiple of the identity,

$$
\sigma_k\, c \;=\; c \circ (k\ k{+}1) \;+\; a_k(c)\, c, \qquad a_k(c) \in \{\, q - 1,\; q - q^{-1},\; 0 \,\},
$$

according to whether the two colours are equal, increasing or decreasing. For $\sigma_k^{-1} = \sigma_k - (q - q^{-1})$ the coefficient is $a_k(c) - (q - q^{-1})$. For $q \ge 1$ all these coefficients have absolute value at most $\delta = q - q^{-1}$. Write $x_{c c'}$ for the matrix entries of $x$, and $\mathbf{1}_{cc'}$ for those of the identity. With the weights $p_c = \prod_i q^{2 c_i} / (1 + q^2)^m$, which are positive and have sum $1$, the functional $x \mapsto \sum_c p_c\, x_{cc}$ has the Markov property with parameter $q^3/(1 + q^2)$. The Markov trace is determined by its parameter, so

$$
\mathrm{tr}_M(x) \;=\; \sum_c p_c\, x_{c c} .
$$

**A pure braid is near the identity.** Take a word with $\ell$ crossings and compare its entries with those of its permutation. Adding one crossing adds to each row at most $\delta$ times a row of the shorter word, whose absolute sum is at most $(1 + \delta)^{\ell - 1}$. By induction the difference has absolute row sums at most $(1 + \delta)^\ell - 1$. For a pure word the permutation is the identity. So with $\eta = (1 + \delta)^L - 1$,

$$
\sum_{c'} \bigl| (T_w)_{c c'} - \mathbf{1}_{c c'} \bigr| \;\le\; \eta \quad\text{for every } c,
\qquad\text{and}\qquad
\bigl|\mathrm{tr}_M(\mathcal{B}_T) - 1\bigr| \;\le\; \eta .
$$

**The trace on a central idempotent is near $[0, 1]$.** The generators have symmetric matrices, so the transpose of the matrix of any element is again the matrix of an element. Let $\varepsilon'$ be a transpose of $\varepsilon$. Put $X = \varepsilon - \varepsilon'\varepsilon$. Because $\varepsilon$ is central and idempotent,

$$
X^{\mathsf T} X \;=\; (\varepsilon' - \varepsilon'\varepsilon)(\varepsilon - \varepsilon'\varepsilon) \;=\; 0 .
$$

The diagonal entries of $X^{\mathsf T}X$ are sums of squares, so $X$ acts as zero. The matrix of $\varepsilon$ therefore equals that of $\varepsilon'\varepsilon$, which is symmetric. A symmetric idempotent satisfies $\varepsilon_{cc} = \sum_u \varepsilon_{uc}^2$. Hence $0 \le \varepsilon_{cc} \le 1$ and $|\varepsilon_{uc}| \le 1$ for all $u$. The diagonal entry of $T_w\varepsilon$ is $\varepsilon_{cc}$ plus $\sum_u \bigl((T_w)_{cu} - \mathbf{1}_{cu}\bigr)\varepsilon_{uc}$, and the second part is at most $\eta$ in absolute value. Averaging with the weights $p_c$ gives

$$
-\eta \;\le\; \mathrm{tr}_M(T_w\,\varepsilon) \;\le\; 1 + \eta .
$$

This step is where the hypothesis that $\varepsilon$ is central is used. For a general idempotent the matrix need not be symmetric and the diagonal entries need not lie in $[0, 1]$.

**The cluster terms are outside that interval.** Fix $S$ with $n$ elements. The signs over the nonempty subsets add up to

$$
\sum_{\varnothing \ne T \subseteq S} (-1)^{|S| - |T|} \;=\; (-1)^{n+1},
$$

because the sum over all subsets is $0$. There are $2^n - 1$ traces in the inner sum, each within $\eta$ of $1$, so the inner sum is within $(2^n - 1)\eta$ of $(-1)^{n+1}$. There are $\binom{A}{n}$ sets $S$.

The condition on $q$ gives $2^A \eta < 1$. Indeed $q - q^{-1} \le 2(q-1) \le 1$, and $(1 + \delta)^L \le 1 + (2^L - 1)\delta$ for $0 \le \delta \le 1$ by induction on $L$, so $\eta \le 2^{L+1}(q - 1)$.

* If $n$ is even, every inner sum is at most $-1 + (2^n - 1)\eta < 0$, and there is at least one. So $W_n \le -1 + (2^n - 1)\eta < -\eta$.
* If $n$ is odd and $n < A$, then $\binom{A}{n} \ge 2$ and $2^{n+1}\eta < 1$. So $W_n \ge 2\bigl(1 - (2^n - 1)\eta\bigr) > 1 + \eta$.

In both cases $W_n$ lies outside $[-\eta, 1 + \eta]$, which contains $\mathrm{tr}_M(T_w\,\varepsilon)$. $\square$

For $n = A$ odd the argument gives nothing, since at $q = 1$ there is one set and $W_A = 1$, which is the trace of $\varepsilon = 1$.
