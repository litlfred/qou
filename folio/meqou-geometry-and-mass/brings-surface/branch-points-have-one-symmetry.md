*Let $K$ be a field of characteristic zero, and let*
$$
  D(z, w) = 16z^6 + 24z^5w + 35z^4w^2 + 50z^3w^3 + 35z^2w^4 + 24zw^5 + 16w^6
$$
*be [the form whose zeros are the branch points of the colour projection](#prop:color-elliptic).*

*(a) Let $a, b, c, d, k \in K$ with $ad - bc \ne 0$ and*
$$
  D(az + bw,\; cz + dw) = k\,D(z, w)
$$
*for all $z, w \in K$. Then $(a, b, c, d) = (a, 0, 0, a)$ or $(a, b, c, d) = (0, b, b, 0)$.*

*(b) $D(z, 1) > 0$ for every real number $z$. So no branch point is real.*

The two cases in (a) are the identity and $z \mapsto 1/z$ as maps of the pair ratio. The six zeros of $D$ in $\mathbb C$ are different from each other, because the discriminant of $D(z, 1)$ is $-5\,120\,000\,000\,000$. So a Möbius map that permutes the branch points multiplies $D$ by a constant, and by (a) it is the identity or $z \mapsto 1/z$.

[The inversion $(X, z) \mapsto (X/z, 1/z)$](#prop:colour-cubic-inversion-symmetry) does come from a symmetry of the colour curve. The result says that there is no other holomorphic one on the base. If a holomorphic symmetry of the colour curve maps fibres of the projection to fibres, it acts on the pair ratio by a Möbius map. This map carries branch points to branch points, so it is the identity or the inversion. In particular $z \mapsto q^2z$ is not such a symmetry for $q^2 \ne 1$.
