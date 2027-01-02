The volume of an ideal tetrahedron is a symmetric function of its three dihedral angles, and relabelling does nothing to the tetrahedron except decide which of the three angles is listed first. So the whole proof reduces to checking that the Möbius map $z \mapsto 1/(1-z)$ shifts the list of angles by one place; the two rational identities in the statement are exactly that check.

**Setting.** Normalise the ideal vertices to $0, 1, \infty, z$ with $\mathrm{Im}\, z > 0$ \cite{thurston1978}. The three pairs of opposite edges carry the edge parameters
$$
  z' = z, \qquad z'' = \frac{1}{1-z}, \qquad z''' = 1 - \frac{1}{z},
$$
and the dihedral angles are their arguments, $\theta_1 = \arg z$, $\theta_2 = \arg\frac{1}{1-z}$, $\theta_3 = \arg\bigl(1 - \frac{1}{z}\bigr)$. Each of the three Möbius maps preserves the upper half plane, so all three angles lie in $(0,\pi)$. The volume is [the sum of the values of the Lobachevsky function](#thm:ideal-tetrahedron-volume),
$$
  \mathrm{vol}(z) = \Lambda(\theta_1) + \Lambda(\theta_2) + \Lambda(\theta_3).
$$

**Step 1: the edge parameters cycle.** Put $w = 1/(1-z)$; it again lies in the upper half plane, so it is a legitimate shape. Its three edge parameters are $w$, $1/(1-w)$ and $1 - 1/w$. The first is $z''$ by definition. For the second, $1 - w = 1 - \frac{1}{1-z} = \frac{-z}{1-z}$, so
$$
  \frac{1}{1-w} = \frac{1-z}{-z} = 1 - \frac{1}{z} = z'''.
$$
For the third, $1/w = 1 - z$, so $1 - 1/w = z = z'$. The divisions are legitimate because $z \neq 0$ and $z \neq 1$ for a shape off the real axis. Thus relabelling sends the triple $(z', z'', z''')$ to $(z'', z''', z')$: the same three complex numbers, read starting from the second.

**Step 2: the angles cycle.** Taking arguments of the three equalities in Step 1 gives
$$
  \theta_1(w) = \theta_2(z), \qquad \theta_2(w) = \theta_3(z), \qquad \theta_3(w) = \theta_1(z).
$$
Geometrically this is the statement that $w$ describes the same tetrahedron with its edge pairs named in a rotated order.

**Step 3: the volume is unchanged.** Substituting Step 2 into the Lobachevsky sum,
$$
  \mathrm{vol}(w) = \Lambda(\theta_2) + \Lambda(\theta_3) + \Lambda(\theta_1) = \mathrm{vol}(z),
$$
since addition is commutative. No property of $\Lambda$ is used beyond its being a function of one angle at a time.

**The dilogarithm form.** By [Kummer's identity](#thm:kummer-bloch-wigner-identity), on $\mathrm{Im}\, z > 0$ the Lobachevsky sum equals $D(z) = \mathrm{Im}\,\mathrm{Li}_2(z) + \log\lVert z\rVert \arg(1-z)$. Hence Step 3 also gives $D\bigl(1/(1-z)\bigr) = D(z)$ for the dilogarithm expression, where the invariance is far from evident term by term. This is what lets a triangulation whose tetrahedra carry the shapes $(y, 1/(1-y), y)$ be given volume $3D(y)$.

**The law of sines.** The same normalisation gives the metric relation. In the Euclidean triangle with vertices $0, 1, z$, the angle at $0$ is $\arg z = \theta_1$, the angle at $1$ is $\arg\frac{1}{1-z} = \theta_2$, and so the angle at $z$ is $\pi - \theta_1 - \theta_2 = \theta_3$, which is why the three dihedral angles sum to $\pi$. The side opposite the vertex $1$ has length $\lVert z\rVert$ and the side opposite $z$ has length $1$, so the Euclidean law of sines reads $\lVert z\rVert / \sin\theta_2 = 1/\sin\theta_3$, that is $\lVert z\rVert = \sin\theta_2/\sin\theta_3$. ∎
