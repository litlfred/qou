Number the six edges of a tetrahedron $0, \ldots, 5$ so that $e$ and $e + 3$ are opposite, with vertex triples $(0,1,2)$, $(0,4,5)$, $(3,1,5)$, $(3,4,2)$ and the three quadruples of two opposite pairs $(0,3,1,4)$, $(0,3,2,5)$, $(1,4,2,5)$. A colouring by half-integers is written through its doubles $c \in \mathbb{N}^6$. A triple $x \in \mathbb{N}^3$ is *admissible* if $x_0 + x_1 + x_2$ is even and $2x_i \le x_0 + x_1 + x_2$ for each $i$, and $c$ is admissible if its four vertex triples are. For such $c$ let $T_1, \ldots, T_4$ be the half sums of the vertex triples and $Q_1, Q_2, Q_3$ the half sums of the quadruples.

*The $6j$-symbols.* For $r \in \mathbb{C}$ put $[k] = (r^{k} - r^{-k})/(r - r^{-1})$ and $[k]! = [1][2] \cdots [k]$. For a triple $x$ put $\Delta(x)^2 = \prod_{i} \bigl[\tfrac12(x_0 + x_1 + x_2) - x_i\bigr]! \,/\, \bigl[\tfrac12(x_0 + x_1 + x_2) + 1\bigr]!$. The square of the quantum $6j$-symbol of Costantino \cite{costantino2007} (Definitions 3.1 and 3.2) is
$$
  \{6j\}^2_c(r) = \prod_{i=1}^{4} \Delta(x^{(i)})^2 \cdot \Bigl( i^{-\sum_e c_e} \sum_{z} \frac{(-1)^z\, [z+1]!}{\prod_{i} [z - T_i]!\, \prod_{j} [Q_j - z]!} \Bigr)^{2},
$$
where $x^{(i)}$ are the vertex triples of $c$ and $z$ runs over the integers with $T_i \le z \le Q_j$ for all $i, j$. Let $r$ be the principal square root of $q$, a holomorphic function of $q$ near $q_n = e^{2\pi i/n}$ for $n \ge 3$, with $r^2 = q$. For $n \ge 3$ the *evaluation* $\mathrm{ev}_n$ of a function of $q$ meromorphic at $q_n$ is the first nonzero coefficient of its Laurent expansion at $q_n$ (for smaller $n$ the value of $G_n$ plays no role in the limit), and the *growth* of $c$ at level $n$ is
$$
  G_n(c) = \frac{\pi}{n} \log \bigl| \mathrm{ev}_n\bigl(\{6j\}^2_c(r)\bigr) \bigr| .
$$
Since $\mathrm{ev}_n$ is multiplicative, this is $\frac{2\pi}{n} \log |\mathrm{ev}_n(\{6j\}_c)|$ for the symbol itself, which contains square roots; working with the square avoids choosing them.

*Truncated tetrahedra.* Let $\langle \cdot, \cdot \rangle$ be the Lorentzian form of signature $(3,1)$ that models hyperbolic space $\mathbb{H}^3$; a vector $P$ with $\langle P, P \rangle = 1$ determines a closed half-space of $\mathbb{H}^3$ with outward unit normal $P$. For $\alpha \in \mathbb{R}^6$, a *truncated tetrahedron with dihedral angles $\alpha$* is a nonempty set $S = \bigcap_i H(P_i) \cap \bigcap_i H(K_i)$, where $P_0, \ldots, P_3$ (the faces, $P_i$ opposite the vertex $i$) and $K_0, \ldots, K_3$ (the truncation faces) are unit vectors with

- $\langle P_a, P_b \rangle = -\cos \alpha_e$ for the two faces $a, b$ that meet in the edge $e$, the edges $0, \ldots, 5$ being the face pairs $\{2,3\}, \{1,3\}, \{1,2\}, \{0,1\}, \{0,2\}, \{0,3\}$;
- $\langle K_i, P_j \rangle = 0$ for $j \ne i$, $\langle K_i, P_i \rangle < 0$, and $\langle K_i, K_j \rangle \le -1$ for $i \ne j$.

Angle $0$ is allowed: two faces may touch at infinity. A vector $\theta \in \mathbb{R}^6$ is *of hyperbolic type* if every $\theta_e \in [0, 1]$ and, for each vertex triple $(e_0, e_1, e_2)$, $1 < \theta_{e_0} + \theta_{e_1} + \theta_{e_2} < 2$ and $0 < \theta_{e_0} + \theta_{e_1} + \theta_{e_2} - 2\theta_{e_k} < 1$ for each $k$.

Let $\theta$ be of hyperbolic type and $\alpha_e = |2\pi(\theta_e - \tfrac12)|$.

1. A truncated tetrahedron with dihedral angles $\alpha$ exists.
2. Let $S$ be any truncated tetrahedron with dihedral angles $\alpha$, and let $(c^{(n)})_{n \ge 1}$ be admissible colourings with $c^{(n)}_e / (2n) \to \theta_e$ for every $e$. Then
$$
  \lim_{n \to \infty} G_n\bigl(c^{(n)}\bigr) = 2\, \mathrm{Vol}(S),
$$
where $\mathrm{Vol}$ is hyperbolic volume (finite, as the proof shows; finiteness is proved separately).

Here $\Lambda(x) = \tfrac12 \mathrm{Cl}_2(2x)$ is the Lobachevsky function of the proof. In the normalisation of Conjecture \ref{conj:kashaev-volume-conjecture} the statement reads $\lim_{n \to \infty} \frac{\pi}{n} \log \bigl|\mathrm{ev}_n(\{6j\}_{c^{(n)}})\bigr| = \mathrm{Vol}(S)$.

This is Theorem 1.2 of Costantino \cite{costantino2007}. Two immediate consequences: since admissible sequences with $c^{(n)}/(2n) \to \theta$ exist (take integer colours $c^{(n)}_e = 2\lfloor n\theta_e \rfloor$ for large $n$, as recalled in the proof), all truncated tetrahedra with the dihedral angles $\alpha$ have the same volume, and the limit does not depend on the choice of the sequence. On the way the proof recovers the classical volume formula for truncated tetrahedra of Murakami–Yano and Ushijima: twice the volume is the largest value, over an interval, of an explicit sum of Lobachevsky functions of the angles.

The evaluation at a root of unity, the absolute values and the limit are taken over $\mathbb{C}$ and $\mathbb{R}$; the combinatorics of the colourings (admissibility, the summation range) is over $\mathbb{N}$.
