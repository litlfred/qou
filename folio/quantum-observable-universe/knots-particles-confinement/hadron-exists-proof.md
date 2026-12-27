Three things have to be shown for the witness: that its braid word is pure, that
its closure is a non-split link, and that its crossing energy is negative.
Purity comes from following the strands through the word. Non-splitness comes
from the linking number: a split link has linking number $0$, and the two
components of the witness have linking number $-1$. The energy comes from the
signs of the crossings.

The [crossing energy](#def:crossing-energy) adds one term per crossing of the
braid word, $q$ for a positive crossing and $-q^{-1}$ for a negative one.
A word with only negative crossings therefore has energy
$-n_-\,q^{-1}$, a negative multiple of $q^{-1}$, and $q^{-1}$ is positive
whenever $q$ is. So any composite whose word has at least one crossing, all
negative, has negative crossing energy, and the smallest example is enough.

*The energy of an all-negative word.* Summing the per-crossing weights over a
braid word whose $n_-$ crossings are all negative gives
$\mathfrak{E}_{\mathrm{cross}} = -n_-\,q^{-1}$; this is an identity in the
Laurent ring and needs no ordering (with $q^{-1}$ carried as a second parameter
$q'$ satisfying $q q' = 1$).

*Its sign.* If $q > 0$ then $q^{-1} > 0$, since $q \cdot q^{-1} = 1 > 0$; with
$n_- \geq 1$ the energy $-n_-\,q^{-1}$ is negative.

*The witness.* Let $\mathfrak{H}_p$ be the closure of the braid word
$\beta = \sigma_0^{-2} \in B_2$, the negative Hopf link. Each crossing of $\beta$
exchanges the two strands, so after its two crossings each strand is back in the
position where it started: $\beta$ is pure. Its closure therefore has two
components, one for each strand, and each component, taken alone, is the closure
of a braid on one strand, an unknot. So $\mathfrak{H}_p$ has the form of a
[hadron](#def:hadron) with two unknotted constituents, provided it is non-split,
which is shown below. Both crossings of $\beta$ are negative, so

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}_p) = -2\,q^{-1} < 0,
$$

and $\mathfrak{H}_p$ has negative crossing energy.

*The link is non-split.* Realise the closed braid as polygons in
$\mathbb{R}^3$: the strands run along a strip, each crossing is a small
over/under bump, and each strand closes up around a rectangle. The linking
number of two disjoint polygons $P$ and $Q$ is the signed number of times $Q$
crosses a surface bounded by $P$; the cone over $P$ from a point $o$ is such a
surface. After an infinitesimal move of all vertices into general position,
this count does not depend on $o$ and does not change under the
Δ-moves of the link, so it is an invariant of the link type.

For the closure of $\sigma_0^{-2}$ take $o = (-3, -3, -11)$, below the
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

A split link has linking number $0$. Suppose the link is Δ-equivalent to one
whose components lie on the two sides of a horizontal plane. Coning from a point
below the plane, the cone over the lower component stays below it, so the upper
component never crosses it, and the count is $0$. The linking number is
invariant, so it would be $0$ for the original link too, while it is $-1$. Hence
the closure is not split. This is the sense of non-split in the formal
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
horizontal plane splits.
