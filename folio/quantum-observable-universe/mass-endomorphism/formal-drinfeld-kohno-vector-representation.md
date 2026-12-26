Let $k$ be a commutative $\mathbb{Q}$-algebra, let $c \in k$ with $c^m = 0$, and let $V$ be a free $k$-module with a basis $b_1, \ldots, b_d$. Let $\mathfrak{gl}(V) = \mathrm{End}_k(V)$ with the commutator bracket, and let $t \in \mathfrak{gl}(V) \otimes \mathfrak{gl}(V)$ be the element that acts on $V \otimes V$ by the flip $P(v \otimes w) = w \otimes v$; in the basis, $t = \sum_{i,j} E_{ij} \otimes E_{ji}$. It is symmetric and invariant. Put
$$
  E(x) = \sum_{j < m+2} \frac{x^j}{2^j\, j!}, \qquad q = E(c) = e^{c/2},
$$
a unit of $k$ because $c$ is nilpotent. Identify $V^{\otimes(n+1)}$ with the $k$-valued functions $f$ on $\{1, \ldots, d\}^{n+1}$ through the basis. *Jimbo's representation* $J$ of the braid group $B_{n+1}$ sends the generator $\sigma_i$ ($1 \le i \le n$) to the operator $\check R_i$ that acts on the coordinates $i$, $i + 1$ of the argument $v$:
$$
  (\check R_i f)(v) =
  \begin{cases}
    q\, f(v) & \text{if } v_i = v_{i+1}, \\
    f(s_i v) & \text{if } v_i < v_{i+1}, \\
    f(s_i v) + (q - q^{-1})\, f(v) & \text{if } v_i > v_{i+1},
  \end{cases}
$$
where $s_i v$ exchanges $v_i$ and $v_{i+1}$. Each $\check R_i$ satisfies $\check R_i^2 = (q - q^{-1})\check R_i + 1$.

Then there are $N$ with $c^N = 0$ and an associator $\Phi \in \mathbb{Q}\langle A, B\rangle$ modulo degree $N$ for the exponential $E$ (constant term $1$, inversion, pentagon and hexagon with $E$, all modulo words of length $N$ in the Drinfeld–Kohno generators), with the following property. Make the representations of $\mathfrak{gl}(V)$ into a braided monoidal category $\mathcal{C}_\Phi$, the Drinfeld category, with associativity constraints given by $\Phi$ evaluated at $c\, t_{12}$, $c\, t_{23}$ and braiding $P \circ E(c\, t)$. Let $D$ be the action of $B_{n+1}$ on $V^{\otimes(n+1)}$ by the braidings and associativity constraints of $\mathcal{C}_\Phi$, written in the same coordinates. Then for every $n \ge 0$ there is an invertible operator $U$ on $V^{\otimes(n+1)}$ with $U - 1 \in c \cdot \mathrm{End}_k(V^{\otimes(n+1)})$ and
$$
  D(x)\, U = U\, J(x) \qquad \text{for every } x \in B_{n+1} .
$$

This is the Drinfeld–Kohno theorem \cite{kohno1987, drinfeld1990} for the vector representation of $\mathfrak{gl}(V)$, in its formal form: the parameter is any nilpotent element of any commutative $\mathbb{Q}$-algebra, for example $h \in \mathbb{Q}[h]/(h^m)$, and no analysis is involved. Jimbo's $R$-matrix \cite{jimbo1986} appears at $q = e^{c/2}$. It is a different statement from Proposition \ref{prop:drinfeld-kohno-theorem}, which concerns the monodromy of the Knizhnik–Zamolodchikov connection over $\mathbb{C}$ for $\mathfrak{sl}_2$-modules, at a complex coupling with $q$ not a root of unity. The proof works for every associator modulo degree $N$ for $E$, so the conjugacy class of $D$ does not depend on which associator is used.
