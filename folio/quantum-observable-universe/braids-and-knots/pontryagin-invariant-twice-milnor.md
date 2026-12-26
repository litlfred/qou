Regard $S^3$ as the unit quaternions and $S^2$ as the unit imaginary quaternions, and write $T^3 = (\mathbb{R}/\mathbb{Z})^3$. A *three-component link* $L = (K_1, K_2, K_3)$ consists of three knots $K_a \colon \mathbb{R} \to S^3$ of period $1$, each continuously differentiable with nowhere vanishing derivative and injective on $[0, 1)$, whose images are pairwise disjoint. Let $p$, $q$, $r$ be the linking numbers of $(K_2, K_3)$, $(K_3, K_1)$ and $(K_1, K_2)$, each the Gauss linking integral of the stereographic projections of the two curves to $\mathbb{R}^3$ from a point off both curves (the value is the same for every such point), and let $d = \gcd(p, q, r) \in \mathbb{N}$. When $d = 0$, $\mathbb{Z}/0 = \mathbb{Z}$ and congruence modulo $0$ means equality.

*The characteristic map.* Following DeTurck, Gluck, Komendarczyk, Melvin, Shonkwiler and Vela-Vick \cite{dgkmsv2009}, for $x, y, z \in S^3 \subset \mathbb{R}^4$ let $F(x, y, z) \in \mathbb{R}^3$ have the components
$$
  \langle ix, y\rangle + \langle iy, z\rangle + \langle iz, x\rangle, \qquad \langle jx, y\rangle + \langle jy, z\rangle + \langle jz, x\rangle, \qquad \langle kx, y\rangle + \langle ky, z\rangle + \langle kz, x\rangle .
$$
(This is the negative of the map $F$ of \cite{dgkmsv2009}, so $g_L$ below is the antipode of their characteristic map; item 2 is unaffected because conjugation commutes with $v \mapsto -v$.) For three distinct points $|F|^2$ is the Gram determinant of $y - x$ and $z - x$, so $F \ne 0$. The characteristic map of $L$ is $g_L \colon T^3 \to S^2$, $g_L(s, t, u) = F/|F|$ evaluated at $(K_1(s), K_2(t), K_3(u))$.

*Pontryagin's invariant.* For maps $g, g' \colon T^3 \to S^2$ and $n \in \mathbb{Z}$, say $\nu(g, g') = n$ if there is a continuously differentiable map $w \colon T^3 \to S^3$ of degree $-n$ such that $g$ is homotopic, through continuous maps $T^3 \to S^2$, to $x \mapsto w(x)\, g'(x)\, w(x)^{-1}$. Here the degree is $\deg w = \frac{1}{2\pi^2}\int_{[0,1]^3} \det\bigl(w, \partial_1 w, \partial_2 w, \partial_3 w\bigr)$, with $S^3$ oriented by the basis $1, i, j, k$.

*Milnor's invariant.* Let $M_d$ be the group of truncated Magnus series $1 + aX + bY + c\,XY$ with $a, b, c \in \mathbb{Z}/d$, multiplied as series in two non-commuting variables in which every monomial other than $1, X, Y, XY$ is dropped:
$$
  (1 + aX + bY + c\,XY)(1 + a'X + b'Y + c'XY) = 1 + (a + a')X + (b + b')Y + (c + c' + ab')\,XY .
$$
For $m \in \mathbb{Z}/d$ say $\mu(L) = m$ if there is a homomorphism $\varphi$ from the fundamental group of $S^3 \setminus (K_1 \cup K_2)$ at the base point $K_3(0)$ to $M_d$ such that

- for every loop that runs once along a closed curve $\gamma$ (continuous, and differentiable with bounded derivative off a countable set) whose linking numbers with $K_1$ and $K_2$ are $k$ and $l$, the coefficients of $X$ and $Y$ in its image are $k$ and $l$ modulo $d$;
- the loop that runs once along $K_3$ is sent to $1 + m\,XY$.

Now let $L$ and $L'$ be three-component links with the same linking numbers $p$, $q$, $r$, and $d = \gcd(p, q, r)$.

1. There is exactly one $m \in \mathbb{Z}/d$ with $\mu(L) = m$.
2. Let $k, k' \in \mathbb{Z}$ with $\mu(L) = k \bmod d$ and $\mu(L') = k' \bmod d$. Then for every $n \in \mathbb{Z}$,
$$
  \nu(g_L, g_{L'}) = n \iff n \equiv 2(k - k') \pmod{2d} .
$$

As immediate consequences, $\nu(g_L, g_{L'})$ exists (take $n = 2(k - k')$, using item 1 for $L$ and $L'$), it is determined exactly modulo $2d$, and $2\bigl(\mu(L) - \mu(L')\bigr) \equiv \nu(g_L, g_{L'}) \pmod{2d}$. With $\nu$ defined by conjugation and $\mu$ as above, this is the analogue of the second statement of Theorem A of \cite{dgkmsv2009} in the form of their Remark 1; that these definitions agree with the source's difference-cocycle $\nu$ and with Milnor's $\bar\mu_{123}$, including signs, is not shown here. Their first statement, that the restrictions of $g_L$ to the three coordinate 2-tori have degrees $p$, $q$, $r$ with the orientations used here, is proved separately, and the same computation enters the proof.

The invariant $\mu$ above is a form of Milnor's triple linking number via the link group of $K_1 \cup K_2$ \cite{milnor1954}. Proposition \ref{prop:milnor-triple-number} defines the same invariant through colourings of a braid; that the two definitions agree is not part of this result. The source defines $\nu$ by a difference cocycle with values in $\pi_3(S^2) = \mathbb{Z}$; the definition above, by conjugation with a map $T^3 \to S^3$, is the one used here. All maps and integrals are over $\mathbb{R}$; the invariants take values in $\mathbb{Z}$ and $\mathbb{Z}/d$.
