Links are polygonal links in $\mathbb{R}^3 \subset S^3$, up to ambient isotopy. A link complement *has the hyperbolic volume $v$* if it is the quotient of $\mathbb{H}^3$ by a subgroup of $\mathrm{SL}_2(\mathbb{C})$ that acts freely, by a covering whose fibres are the orbits, and $v < \infty$ is the volume of a measurable set that meets every orbit once. Say that *the volume conjecture holds for the link $L$* if, whenever $S^3 \setminus L$ has the hyperbolic volume $v$,
$$
  \lim_{N \to \infty} \frac{2\pi}{N} \log \bigl| J_N(L; e^{2\pi i/N}) \bigr| = v ,
$$
where $J_N$ is the $N$-dimensional coloured Jones polynomial with the value $1$ on the unknot. The [volume conjecture](#conj:kashaev-volume-conjecture) says that it holds for every knot.

1. *A link complement has at most one hyperbolic volume.*
2. *Let $L$ and $L'$ be isotopic links. Then $S^3 \setminus L$ has the hyperbolic volume $v$ if and only if $S^3 \setminus L'$ has, and the volume conjecture holds for $L$ if and only if it holds for $L'$.*
3. *Let $L$ be a link isotopic to the closure of the braid $(\sigma_1\sigma_2^{-1})^3$, the Borromean rings. Then $S^3 \setminus L$ has the hyperbolic volume $8G$, where $G$ is Catalan's constant, and the volume conjecture holds for $L$.*

The group is taken in $\mathrm{SL}_2(\mathbb{C})$, not in $\mathrm{PSL}_2(\mathbb{C})$. This is no restriction, because the group of a complete orientable hyperbolic 3-manifold lifts \cite{culler1986}. The limit in item 3 is known \cite{garoufalidis-le-2011, vanderveen2008}. If $S^3 \setminus L$ is not hyperbolic, the conjecture holds for $L$ for the trivial reason that it asserts nothing.

**Proof.** *Item 1.* Two hyperbolic structures of finite volume on one space have the same volume, because [the volume is a topological invariant](#thm:hyperbolic-volume-topological-invariant). Apply this to the identity of $S^3 \setminus L$.

*Item 2.* An ambient isotopy ends in a homeomorphism of $\mathbb{R}^3$ that carries $L$ to $L'$. It extends to $S^3 = \mathbb{R}^3 \cup \{\infty\}$, so the two complements are homeomorphic, and a covering $\mathbb{H}^3 \to S^3 \setminus L$ composed with this homeomorphism is a covering of $S^3 \setminus L'$ with the same group. So the two links have the same volume, if they have one. They also have the same coloured Jones polynomials, which are isotopy invariants. Hence the two sides of the conjecture agree for $L$ and for $L'$.

*Item 3.* By item 2 let $L$ be the closed braid itself. [Its complement](#thm:borromean-complement) is the quotient of $\mathbb{H}^3$ by the Borromean group $\Gamma \subset \mathrm{SL}(2, \mathbb{Z}[i])$. Eight ideal tetrahedra, which form two regular ideal octahedra, are a fundamental domain of $\Gamma$, and their volume is $8G$. The group acts freely and it moves each compact set off itself with finitely many exceptions, because its translates of the tetrahedra tile $\mathbb{H}^3$; so the quotient map is a covering. This is a hyperbolic structure of the volume $8G$, and by item 1 there is no other volume to consider. On the other side, [the coloured Jones polynomials of this braid](#meqou-geometry-and-mass:thm:borromean-n-dim-jones) at $e^{2\pi i/N}$ are Habiro's sums, up to sign, and [their growth rate](#meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture) is $8\,\mathrm{Cl}_2(\pi/2) = 8G$. The two numbers agree. $\square$
