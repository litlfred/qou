Let a knot $K$ be the closure of a braid word on $m + 1$ strands with $\ell$ letters. Letter $j$ is $\sigma_{c(j)}$ or $\sigma_{c(j)}^{-1}$, with $1 \le c(j) \le m$. Take one disc for each strand, and for each letter $j$ one band between the discs $c(j)$ and $c(j) + 1$. This is a connected surface with boundary $K$. Its genus $g$ satisfies $\ell = m + 2g$.

The first homology of the surface modulo $2$ consists of the vectors $x \in \mathbb{F}_2^\ell$ for which the sum of the $x_j$ with $c(j) = i$ is $0$, for every $i$. It has $2^{2g}$ elements. The Seifert form of the surface gives on it the quadratic form
$$
  \theta(x) = \sum_{\substack{j < k \\ c(j) - c(k) \in \{0, 1\}}} x_j x_k \;+ \sum_{j \text{ negative}} x_j .
$$
The *Arf invariant* $\mathrm{Arf}(K) \in \{0, 1\}$ is the value that $\theta$ takes more often.

*Let $V_K$ be the [Jones polynomial](#prop:jones-polynomial-of-a-knot-near-one) and $W_K$ the Laurent polynomial with $V_K = 1 - (1-t)(1-t^3)\,W_K$. Then*
$$
  W_K(i) = \mathrm{Arf}(K), \qquad V_K(i) = (-1)^{\mathrm{Arf}(K)} .
$$

*So the Arf invariant depends only on the knot. Let $\Delta_K$ be the Alexander polynomial with $\Delta_K(1) = 1$ and $\Delta_K(t^{-1}) = \Delta_K(t)$. Then $\Delta_K(-1)$ is $1$ modulo $8$ if $\mathrm{Arf}(K) = 0$, and $5$ modulo $8$ if $\mathrm{Arf}(K) = 1$.*

These are Theorem 19 and Corollary 20 of \cite{jones1985}. The second part is older and due to Levine.

*Examples.* The Arf invariant is $1$ for the trefoil and for the figure-eight knot, with $\Delta(-1) = -3$ and $5$. It is $0$ for the closure of $\sigma_1^7$, with $\Delta(-1) = -7$.
