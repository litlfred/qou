The [crossing energy](#def:crossing-energy) adds one term per crossing of the
linking braid, $q$ for a positive crossing and $-q^{-1}$ for a negative one.
A linking with only negative crossings therefore has energy
$-n_-\,q^{-1}$, a negative multiple of $q^{-1}$, and $q^{-1}$ is positive
whenever $q$ is. So any composite whose linking has at least one crossing, all
negative, is stable, and the smallest example is enough.

*The energy of an all-negative linking.* Summing the per-crossing weights over a
braid word whose $n_-$ crossings are all negative gives
$\mathfrak{E}_{\mathrm{cross}} = -n_-\,q^{-1}$; this is an identity in the
Laurent ring and needs no ordering (with $q^{-1}$ carried as a second parameter
$q'$ satisfying $q q' = 1$).

*Its sign.* If $q > 0$ then $q^{-1} > 0$, since $q \cdot q^{-1} = 1 > 0$; with
$n_- \geq 1$ the energy $-n_-\,q^{-1}$ is negative.

*The witness.* Let $\mathfrak{H}_p$ be the composite of two left-handed trefoils
$K_1 = K_2 = 3_1^{*}$, each the closure of $\sigma_1^{-3} \in B_2$, linked by the
negative Hopf link, with linking braid word $\beta = \sigma_1^{-2} \in B_2$, one
strand for each constituent; the closure of $\beta$ has two components, one for
each trefoil. Both crossings of $\beta$ are negative, so

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}_p) = -2\,q^{-1} < 0,
$$

and $\mathfrak{H}_p$ satisfies the stability condition. The constituents' words
$\sigma_1^{-3}$ are all-negative as well, so the same two steps give each of them
energy $-3\,q^{-1} < 0$: counting their crossings too would not change the sign.

*The constituents are prime*, as [hadron](#def:hadron) requires. The trefoil $T(2, 3)$ has
[genus one](#prop:positive-braid-genus), and its mirror image $3_1^{*}$ has the same genus,
since a reflection carries surfaces to surfaces. So it is enough that every knot $K$ of
genus one is prime.

Let $K$ be the connected sum of $K_1$ and $K_2$: a plane meets $K$ in two points, and $K_1$
and $K_2$ are the two parts of $K$, each closed by a segment in the plane. Let $K$ bound a
connected surface $S$ of genus $g$. After a small move of the plane it cuts $S$ in finitely
many circles and in one arc, which joins the two points of $K$. Each circle bounds a disc in
the plane. Cut $S$ along the circles and close every cut with a copy of its disc, an
innermost one first and the copies at different heights, so that they are disjoint. Each
circle raises the Euler characteristic by two. Then cut along the arc, which raises it by one.
Each side of the plane now has one piece that contains the arc, and these two pieces are
bounded by knots of the types of $K_1$ and $K_2$: the arc may be pulled to the segment in the
plane without meeting the knot, which lies on one side. The other pieces are closed surfaces.
There are at most as many of them as circles, because $S$ is connected, and each has Euler
characteristic at most two. So $K_1$ and $K_2$ bound connected surfaces with
$\chi_1 + \chi_2 \geq \chi(S) + 1$, that is, with genera $g_1 + g_2 \leq g$.

For $g = 1$ one of the two genera is zero. A knot that bounds a disc is trivial, since the
triangles of the disc can be removed one at a time. So one of $K_1$, $K_2$ is trivial. The
knot $K$ itself is not trivial, because the trivial knot has genus zero. Hence $K$ is
prime. $\square$
