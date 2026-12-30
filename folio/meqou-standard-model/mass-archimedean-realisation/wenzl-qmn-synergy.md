*Let $H_n$ be the Hecke algebra over $\mathbb{Q}(q)$, let $\chi_\lambda$, $\lambda \vdash n$, be its irreducible characters, and let $\mathrm{tr}_M$ be the Markov trace at $z = q^3/(q^2+1)$. For every $w \in S_n$, with $T_w$ the element of a reduced word of $w$ and $y_\lambda(q)$ given by the Wenzl-bridge closed form, the Markov trace has the character expansion*

$$
  \mathrm{tr}_M(T_w) \;=\; \sum_{\lambda \,\vdash\, n} y_\lambda(q) \cdot \chi_\lambda(T_w; q).
$$

*Algorithmic reading.* Combining this expansion with the $q$-Murnaghan–Nakayama rule for the characters \cite{ram1991} is expected to evaluate the Markov trace in $O(p(n) \cdot (\max\text{hooks} + n^2))$ time, bypassing the $O(p(n) \cdot \dim_\lambda^2 \cdot \ell(w))$ Hoefsmit-seminormal bottleneck. This cost bound is not part of the proposition. The $q$-Murnaghan–Nakayama rule evaluates $\chi_\lambda$ on particular representatives of each conjugacy class, while $\chi_\lambda(T_w; q)$ depends on $w$ and not only on its conjugacy class, so for an arbitrary $w$ the rule applies only after $T_w$ is reduced to those representatives.

This synergy drops mass-formula calculation times from hours to seconds for large $n$. The identity $\mathrm{tr}_M(T_w) = z^{\ell(w)}$ is **not** a valid cross-check in general. It holds when the reduced word of $w$ uses each generator at most once: the largest generator then occurs once, cyclicity moves it to the end, and the Markov property removes it with a factor $z$. It fails as soon as a generator repeats. For $w = s_1 s_2 s_1$ at $z = q^{3}/(q^{2}+1)$, $\mathrm{tr}_M(T_w) = hz^2 + z = q^{3}(q^{4}+1)/(q^{2}+1)^{2}$, while $z^{3} = q^{9}/(q^{2}+1)^{3}$; at $q = 2$ these are $136/25$ and $512/125$ ([corrected Markov trace](#meqou-geometry-and-mass:prop:corrected-markov-trace)).
