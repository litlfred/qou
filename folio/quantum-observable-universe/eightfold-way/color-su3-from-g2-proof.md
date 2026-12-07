**Proof.** The proposition has one positive thread and one negative one. The
positive thread runs from the octonions to colour: the multiplication table of
the seven imaginary units is the Fano plane, the symmetry group of the Fano
plane is $\mathrm{PSL}(2,7)$, and that group has a pair of complex-conjugate
three-dimensional representations, which is exactly what the $\mathrm{Sym}^2$
gate asks of a colour triple. The negative thread concerns the attempt to reach
the Fano plane from Bring's surface. The two curves share the group $S_4$, but a
shared subgroup is too weak to carry one curve to the other: many curves of
genus $3$ have $S_4$ symmetry, and the specific degeneration proposed produces a
marked pair of points that no $S_4$-symmetric plane quartic can carry. The proof
takes the four parts in turn: the Fano symmetry, the $S_4$ bridge, the
exclusion of the genus degeneration, and the representation theory with the
gate. The octonions are an external input throughout.

*Fano symmetry.* The seven imaginary units $e_1, \dots, e_7$ of $\mathbb{O}$
and the seven multiplication triples $e_ie_j = \pm e_k$ form the points and
lines of the Fano plane $\mathbb{P}^2(\mathbb{F}_2)$. A permutation of the units
that sends triples to triples is a collineation, and the collineation group of
$\mathbb{P}^2(\mathbb{F}_2)$ is $\mathrm{GL}(3, \mathbb{F}_2) \cong
\mathrm{PSL}(2,7)$, of order $168$. That every collineation lifts, after sign
changes of the units, to an automorphism of $\mathbb{O}$, so that
$\mathrm{PSL}(2,7)$ is a quotient of a finite subgroup of $G_2$, is the standard
input and is not proved here.

*The $S_4$ bridge.* $\mathrm{GL}(3,\mathbb{F}_2)$ acts transitively on the $7$
points, so the stabiliser of a point $p$ has order $168/7 = 24$; it is the
stabiliser of a line in $\mathbb{F}_2^3$, which acts on $\mathbb{F}_2^3/p \cong
\mathbb{F}_2^2$ through $\mathrm{GL}(2,\mathbb{F}_2) \cong S_3$ with kernel
$(\mathbb{Z}/2)^2$, and is isomorphic to $S_4$. The three lines through $p$ are
the three points of $\mathbb{P}(\mathbb{F}_2^3/p)$, permuted transitively by
$S_3$. The group is $2$-transitive on points, so the stabiliser of $p$ is
transitive on the other six points. A line not through $p$ is a complement of
$p$ in $\mathbb{F}_2^3$; the $(\mathbb{Z}/2)^2$ kernel acts simply transitively on
the four complements, so the four lines not through $p$ form one orbit. Each line
through $p$ contains exactly two further points, so the three lines partition
the six points into three pairs. In $S_5$, $S_4$ is the stabiliser of a letter.

*Competitors.* The $S_4$-invariant ternary quartics in the standard
three-dimensional representation are spanned by $x^4 + y^4 + z^4$ and
$x^2y^2 + y^2z^2 + z^2x^2$, which gives the pencil $C_t$. Its singular members
are found from the discriminant, $t \in \{2, -2, -1\}$, and each other $C_t$ is a
smooth plane quartic, hence of genus $3$, with a faithful $S_4$ action. The map
$t \mapsto [C_t]$ to the moduli space has finite fibres (an argument that uses
only finiteness of automorphism groups of curves of genus at least $2$), so
infinitely many pairwise non-isomorphic curves of genus $3$ carry a faithful
$S_4$. The singular parameters, the finiteness of the fibres and the Fermat
element-order profile are computed in exact arithmetic, not in Lean.

*Exclusion of the degeneration.* Suppose $S_4$ acts faithfully on a smooth plane
quartic $\Sigma_3$ and preserves a pair $\{p, q\}$. Because $\Sigma_3$ is not
hyperelliptic, its canonical embedding is the plane embedding and every
automorphism is induced by $\mathrm{PGL}_3$, so $S_4$ acts linearly (after a
central extension, which does not change invariant subspaces) on
$\mathbb{C}^3$. The action on $\{p, q\}$ is a homomorphism $S_4 \to S_2$ whose
kernel $K$ is $S_4$ or $A_4$, and $K$ fixes $p$, so the line over $p$ is a
$K$-invariant line. The three-dimensional representation of $S_4$ is
irreducible and so is its restriction to $A_4$: the character values
$(3, -1, 0)$ on the identity, the three double transpositions and the
eight $3$-cycles (two classes of four in $A_4$) give
$\langle\chi,\chi\rangle = (9 + 3)/12 = 1$. Hence there is no invariant line,
and no such pair. A pinch of one non-separating $S_4$-invariant cycle on a
genus-$4$ curve produces exactly such a pair on the normalisation, so under the
three premises named in the statement the degeneration cannot end at the Klein
quartic, which is not hyperelliptic.

*Representations and the gate.* $\mathrm{PSL}(2,7)$ has six conjugacy classes
(orders $1, 2, 3, 4, 7, 7$), hence six irreducible representations; their
dimensions are $1, 3, 3, 6, 7, 8$ from the character table, and
$1 + 9 + 9 + 36 + 49 + 64 = 168$. The two classes of elements of order $7$ are
swapped by inversion, and the characters of the two $3$s take the values
$(-1 \pm i\sqrt7)/2$ there, so the two $3$s are complex conjugate and not
self-dual. A self-dual irreducible $3$ would be orthogonal or symplectic; an
irreducible symplectic representation has even dimension, so it would be
orthogonal and $\mathrm{Sym}^2$ would contain a singlet. The Lean statement
`QOU.Eightfold.Sym2GateFSTrichotomy.gate_forces_complex_of_dim_three` checks
exactly this implication: at dimension three, passing the gate forces complex
type. That the Günaydin--Gürsey triple \cite{gunaydin-gursey1973} is of complex
type is also proved: realise it as $\mathbb{Q}^6$ with the complex structure
of left multiplication by one imaginary unit, so that a complex-bilinear form
on $\mathbf{3}$ is a rational bilinear form compatible with that structure;
two explicit elements of the $\mathfrak{su}(3)$ stabiliser already force any
invariant such form to vanish
(`QOU.StandardModel.ColourTripletComplexType.colourTriple_not_selfConjugate`,
`colourTriple_sym2_singlet_eq_zero`). So the triple passes the gate. The step
from octonionic $G_2$ to the colour group $\mathrm{PSL}(2,7)$ is not
formalised. $\square$
