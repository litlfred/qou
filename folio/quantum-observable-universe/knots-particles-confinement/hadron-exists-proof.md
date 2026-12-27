Two things have to be shown for the witness: that it is a hadron, that is, a
non-split link, and that its crossing energy is negative. Non-splitness comes
from the linking number: a split link has linking number $0$, and the two
components of the witness have linking number $-1$. The energy comes from the
signs of the crossings.

The [crossing energy](#def:crossing-energy) adds one term per crossing of the
linking braid, $q$ for a positive crossing and $-q^{-1}$ for a negative one.
A linking with only negative crossings therefore has energy
$-n_-\,q^{-1}$, a negative multiple of $q^{-1}$, and $q^{-1}$ is positive
whenever $q$ is. So any composite whose linking has at least one crossing, all
negative, has negative crossing energy, and the smallest example is enough.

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

and $\mathfrak{H}_p$ has negative crossing energy. The constituents' words
$\sigma_1^{-3}$ are all-negative as well, so the same two steps give each of them
energy $-3\,q^{-1} < 0$: counting their crossings too would not change the sign.

*The link is non-split.* Realise the closed braids as polygons in
$\mathbb{R}^3$: the strands run along a strip, each crossing is a small
over/under bump, and each strand closes up around a rectangle. The linking
number of two disjoint polygons $P$ and $Q$ is the signed number of times $Q$
crosses a surface bounded by $P$; the cone over $P$ from a point $o$ is such a
surface. After an infinitesimal move of all vertices into general position,
this count does not depend on $o$ and does not change under the
Δ-moves of the link, so it is an invariant of the link type.

For the closure of $\sigma_1^{-2}$ take $o = (-3, -3, -11)$, below the
diagram. Almost every pair of an edge of $Q$ and a cone triangle
$o\,P_i\,P_{i+1}$ is separated by a plane, with the edge on one side and the
triangle on the other, so it contributes nothing whether or not the points are
moved. The few pairs
that are not separated are already in general position: the five orientations
that decide the sign of a crossing are nonzero, so the infinitesimal move
leaves them alone. All vertices are half-integers, so these signs are signs of
integer determinants. Exactly one pair crosses, with sign $-1$, so
$\mathrm{lk} = -1$: half the signed count of the two negative crossings between
the components, as the diagram formula says.

The trefoils do not change this. The composite itself is the closure of
$\sigma_1^{-3}\sigma_2^{-2}\sigma_3^{-3} \in B_4$: the strands $1, 2$ close to one
component through $\sigma_1^{-3}$, the strands $3, 4$ to the other through
$\sigma_3^{-3}$, and the two components meet only in the clasp $\sigma_2^{-2}$.
The same cone count, from the same point, has again a single crossing pair, of
sign $-1$, among its $42 \times 42$ pairs.

Each component, taken alone, is a left-handed trefoil. The component through
strands $1, 2$ consists of exactly the pieces of those two strands and their
closing arcs. Through the clasp $\sigma_2^{-2}$, strand $2$ makes a short
excursion to position $3$ and back, and once the other component is
removed nothing stands in its way. Pull that excursion straight while every
other vertex stays fixed. On each piece of the braid the two strands either
move by a common translation or keep their order in depth, so they never meet
along the way. The end of the motion is the closure of $\sigma_1^{-3}$ on two
strands, the left-handed trefoil. The component through strands $3, 4$ is
treated in the same way, with its closing arcs lowered to the levels of
strands $1, 2$ during the same straight-line motion, which carries
$\sigma_3^{-3}$ onto $\sigma_1^{-3}$. A straight-line motion of a polygonal
link that stays embedded is a sequence of Δ-moves, so the components have the
constituents' knot type.

A split link has linking number $0$. Suppose the link is Δ-equivalent to one
whose components lie on the two sides of a horizontal plane. Coning from a point
below the plane, the cone over the lower component stays below it, so the upper
component never crosses it, and the count is $0$. The linking number is
invariant, so it would be $0$ for the original link too, while it is $-1$. Hence
neither closure is split. This is the sense of non-split in the formal
statement: no Δ-equivalent link has its components in two groups on the two
sides of a plane. It agrees with the sphere wording of the [definition](#def:hadron).
One direction is immediate: if a plane separates the groups, the surface of a
large box on one side of the plane separates them too. For the other direction,
let a polyhedral $2$-sphere miss the link and have parts of the link on both
sides. By Alexander's theorem [@alexander1924] the sphere bounds a polyhedral
ball. A piecewise-linear homeomorphism of space carries that ball onto a
tetrahedron, and it carries Δ-equivalent links to Δ-equivalent links, because
a Δ-move's triangle can be cut along the pieces of the homeomorphism into small
triangles with affine images. In the picture where the ball is a tetrahedron,
lift the tetrahedron, and the part of the link inside it, above every other
part of the link by a motion whose displacement shortens distances. Each edge
then moves along straight lines without meeting another edge, which is a
sequence of Δ-moves. Carried back, the link is Δ-equivalent to one that a
horizontal plane splits. This direction, Alexander's theorem included, is
proved in the Lean.

*The constituents are prime.* The trefoil $T(2, 3)$ has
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
