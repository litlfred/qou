**How far the exact gluing verification reaches**

Shape fields identified from a triangulation give the edge and cusp equations a purely algebraic form: with $P$ the minimal polynomial and each shape $z_j = Q_j(\theta)$ an explicit element of $\mathbb{Q}(\theta)$, the verification lives in $\mathbb{Q}[x]/(P)$ using exact polynomial arithmetic rather than floating-point approximation.

*For each of the twenty-seven ideal triangulations $4_1$, $5_2$, $6_1$, $7_2$, $6_2$, $6_3$, $7_3$, $7_4$, $7_5$, $7_6$, $7_7$, $8_1$, $8_2$, $8_3$, $8_{20}$, $8_{21}$, $9_2$, $9_{35}$, $9_{42}$, $10_1$, $10_{100}$, $12n_{242}$, $m371$, $s776$, $v3227$, $t12000$ and $o9\_00000$, with its integer edge gluing matrix and its shapes $z_j = Q_j(\theta)$ written as polynomials in a root $\theta$ of the minimal polynomial $P$ of its shape field, every $z_j$ lies in $\mathbb{C} \setminus \{0, 1\}$ and every edge equation holds, at every root $\theta$ of $P$.*

The shape-field degrees in the list run from $2$ to $14$ and the tetrahedron counts from $2$ to $14$; $10_{100}$ reaches both maxima.

Two features make the verification mechanical.

**Every identity holds at an arbitrary root.** Because the computation takes place in the quotient ring $\mathbb{Q}[x]/(P)$, each equation holds at *every* root of $P$, including non-geometric conjugates. This decouples the algebraic certificate from root selection; identifying which root lies in the upper half plane is a separate numerical check.

**Each proof reduces to a deterministic polynomial identity.** Clearing denominators turns $\prod z^{a} (z')^{b} (z'')^{c} = 1$ into the polynomial identity

$$
  \prod_j z_j^{a_j}\,\prod_j (z_j-1)^{c_j}
  \;=\;
  \prod_j (1-z_j)^{b_j}\,\prod_j z_j^{c_j},
$$

whose difference is divisible by $P$. The cofactor is obtained by exact polynomial division and verified in a single linear-combination step; non-vanishing of each $z_j$ and $1-z_j$ follows from a Bézout certificate. An invalid candidate fails during exact division before proof checking begins.

**Cusp equations reduce to the edge case**

Cusp equations carry **negative** exponents. Because every edge parameter is a unit,

$$
  \prod \mathrm{param}^{e} = 1
  \quad\Longleftrightarrow\quad
  \prod_{e>0} \mathrm{param}^{e} \;=\; \prod_{e<0} \mathrm{param}^{-e},
$$

which leaves only **natural** exponents on both sides. Clearing denominators then reduces each cusp equation to the same polynomial form as an edge equation, without requiring integer-power simplification lemmas.

**Remark: scaling with triangulation size**

Two scaling dimensions govern the verification: the degree of the shape field $P$ and the number of tetrahedra in the triangulation.

**Degree.** Cofactor degrees and certificate sizes grow with the degree of $P$, up to the degree-14 triangulation $10_{100}$ certified in the theorem above. In practice, verification cost is governed primarily by the number of ring-normalisation calls rather than the polynomial degree of an individual call.

**Tetrahedron count.** Although the standard off-the-shelf finite-product lemmas stop at eight factors, unfolding finite products inductively by the successor step handles arbitrary tetrahedron counts uniformly, from $2$ up to $14$ tetrahedra, via the same single-step certificate structure.

In total, the theorem covers shape-field degrees $2$ through $14$ and triangulations of $2$ through $14$ tetrahedra, packaging each manifold's edge equations into a unified triangulation certificate.

**Scope and limitations**

The identities hold at an **arbitrary root**, so flat shapes are permitted throughout and **hyperbolicity is not established here**. Hyperbolicity requires $\mathrm{Im}\,z_j > 0$ for all $j$, which is a separate condition illustrated by the trefoil, whose flat shapes satisfy the edge equations.

Likewise, these certificates do not prove that any listed triangulation is homeomorphic to a given knot complement; that relies on Thurston hyperbolisation and Mostow rigidity from the theory of hyperbolic $3$-manifolds, which is external to this formalisation.

The underlying gluing equations and shape fields are classical; this result records their exact polynomial certificates across the twenty-seven listed triangulations up to degree $14$ and $14$ tetrahedra.
