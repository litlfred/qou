At a root of unity the growth rate of the quantum $6j$ symbol is twice the volume of a truncated hyperbolic tetrahedron \cite{costantino2007}.

Label the six edges of a tetrahedron by $i = 1, \dots, 6$, and call $\theta = (\theta_i) \in [0,1]^6$ *of hyperbolic type* when each of the four triples $(i, j, k)$ of the $6j$ symbol (the triples that carry its triangle coefficients) satisfies
$$
  1 < \theta_i + \theta_j + \theta_k < 2
  \qquad\text{and}\qquad
  0 < \theta_i + \theta_j - \theta_k < 1 \quad\text{for each of the three choices of } k.
$$
Let $c^{(n)} \in \mathbb{N}^6$ be labels (twice the spins), admissible on each of the four triples, with $c^{(n)}_i/(2n) \to \theta_i$. Then there is a truncated hyperbolic tetrahedron $T(\alpha)$ with dihedral angles $\alpha_i = \lvert 2\pi(\theta_i - \tfrac12) \rvert$, and for every such $T(\alpha)$
$$
  \lim_{n \to \infty} \frac{\pi}{n}\,\log \Bigl\lvert \mathrm{ev}_n\bigl( \{6j\}(c^{(n)})^2 \bigr) \Bigr\rvert \;=\; 2\,\mathrm{Vol}\bigl(T(\alpha)\bigr),
$$
where $\mathrm{ev}_n$ takes the leading coefficient of the Laurent expansion at $q = e^{2\pi i/n}$ of the squared $6j$ symbol, a meromorphic function of $q$.

This is Theorem 1.2 of \cite{costantino2007}; the volume is given by the formula of Murakami--Yano and Ushijima.

*Regime.* The evaluation is at the root of unity $e^{2\pi i/n}$ with $n \to \infty$, in the second regime of [the root-of-unity truncation](#conj:root-of-unity-truncation). It is not a statement at real $q$, and it concerns one $6j$ symbol, not a state sum.
