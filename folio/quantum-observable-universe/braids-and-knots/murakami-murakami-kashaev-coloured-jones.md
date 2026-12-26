Let $R$ be a commutative ring, let $N \ge 1$ be an integer that is invertible in $R$, and let $r \in R$ be a unit that is a root of the cyclotomic polynomial $\Phi_{4N}$. Put $s = r^2$. Let $\mathcal{L}$ be the set of link types of polygonal links in $\mathbb{R}^3$ with at least one component (Definition \ref{def:polygonal-link-type}), and write $\hat\beta \in \mathcal{L}$ for the closure of a braid $\beta$.

Let $S_K = (R_K, \mu_K, -s, 1)$ be Kashaev's enhanced Yang–Baxter operator on $R^N$, in the form given by Murakami and Murakami \cite{murakami-murakami2001} (their Proposition 4.4 and Lemma 4.7), built from Kashaev's operator \cite{kashaev1997}. For a braid $\beta$ on $n$ strands with exponent sum $w(\beta)$, its open invariant is the operator on the first factor $R^N$
$$
T_{S_K,1}(\beta) = (-s)^{-w(\beta)}\,\mathrm{Sp}_2\cdots\mathrm{Sp}_n\bigl(b_{R_K}(\beta)\,(1 \otimes \mu_K \otimes \cdots \otimes \mu_K)\bigr),
$$
where $b_{R_K}$ is the representation of the braid group on $(R^N)^{\otimes n}$ in which $\sigma_i$ ($0 \le i \le n - 2$) acts by $R_K$ on the factors $i + 1$ and $i + 2$, and $\mathrm{Sp}_j$ is the trace over the $j$-th factor.

1. *There is exactly one function $\mathcal{K} \colon \mathcal{L} \to R$ such that*
$$
T_{S_K,1}(\beta) = \mathcal{K}(\hat\beta)\cdot \mathrm{id}_{R^N} \qquad \text{for every braid } \beta .
$$
2. *This function is the $N$-dimensional coloured Jones polynomial $J_N(\,\cdot\,; r)$, defined by $T_{S_J,1}(\beta) = J_N(\hat\beta; r)\cdot\mathrm{id}_{R^N}$, where $S_J = (R_J, \mu_J, r^{N^2-1}, 1)$ is the enhanced Yang–Baxter operator of Murakami and Murakami \cite{murakami-murakami2001} for the $N$-dimensional representation (it takes the value $1$ on the unknot): $\mathcal{K}(\hat\beta) = J_N(\hat\beta; r)$.*

This is Theorem 4.9 of Murakami and Murakami \cite{murakami-murakami2001}, stated for links in $\mathbb{R}^3$ through the theorems of Alexander and Markov (Propositions \ref{prop:alexander-theorem} and \ref{prop:markov-theorem}). The statement needs only that $N$ is invertible in $R$ and that $r$ is a unit with $\Phi_{4N}(r) = 0$; no complex numbers are used. For $R = \mathbb{C}$ and $r = e^{\pi i/2N}$, so that $r^4 = e^{2\pi i/N}$, Murakami and Murakami identify $T_{S_K,1}$ with Kashaev's invariant \cite{kashaev1997}; with that identification, which is cited and not proved here, the proposition gives their classical statement that Kashaev's invariant of a link is its $N$-dimensional coloured Jones polynomial evaluated at $e^{2\pi i/N}$ \cite{murakami-murakami2001}.
