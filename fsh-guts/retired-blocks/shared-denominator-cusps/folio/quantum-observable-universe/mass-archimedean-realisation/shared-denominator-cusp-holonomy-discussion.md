Stated conditional on
([algebraic-geometric dilog equivalence](#conj:algebraic-geometric-dilog-equivalence))
and
([Archimedean limit](#thm:dilogarithm-archimedean-limit)). The
shared-denominator statement is a conditional result over a hypothesis
that is **not known to hold**: the conjecture is open.

What keeps the hypothesis from being satisfiable by fiat is that the cusp shape
assignment $k \mapsto z_k$ is one of its parameters. Requiring a geometric
shape, $\mathrm{Im}\, z > 0$, excludes real constants such as $z = 2$,
but a clause asserting only
that *some* geometric shape exists is discharged by $z = i$ for every $q$,
$x$ and $n$, since that existential is unlinked to the root index. Binding
the shape as a parameter is what makes the conjecture constrain the cusp
data supplied to it.

The conjecture then yields one consequence directly: at a root index the
matched shape has $\mathrm{Im}\, z_k > 0$, so $z_k$ is not real and in
particular is not the bare algebraic seed $q_0^{-k}$. The SnapPy evaluation
below reaches the same conclusion numerically.

**Empirical scope of the seeding procedure**

Two numerical evaluations bracket the conjecture's strong form:

- **Color-tube cubic** (succeeds):
  Newton–Raphson on $\Delta(z) = 0$ from the algebraic seeds
  $q_0^{-k} + 0.1i$ at depths $n \leq 3$ converges to
  machine-precision residual ($\lesssim 10^{-13}$) in 9–11 iterations,
  empirically supporting the $O(1)$-steps-per-cusp prediction.

- **SnapPy Thurston gluing system** (bounds the strong form):
  comparing the bare algebraic seeds against SnapPy's
  tetrahedral shape parameters for $\mathtt{m004}$, $\mathtt{m003}$,
  and the Borromean rings $\mathtt{L6a4}$ places the bare seeds at
  distance $\approx 0.4$–$0.9$ from the converged $z_k$, so the
  pole-to-shape correspondence is not the literal identity
  $q_0^{-k} = z_k$. Each seed is paired against
  the tetrahedral shape parameters, so what is measured is indexed by
  **tetrahedron**, not by cusp.

The two witnesses together support the conjecture's *structural*
content (algebraic poles label the ideal tetrahedra) while bounding its
*canonical* form (the bare $q_0^{-k}$ are not literally the shape
parameters).

**No function of the seed can carry the index**

The identity $q_0^{-k} = z_k$ is excluded twice over, and neither
exclusion needs the distances above.

**It is already a (conditional) theorem.** Conditional on the hypothesis above, $z_k \neq r$ for every real $r$,
because the requirement $\mathrm{Im}\, z_k > 0$ excludes every real shape and the seeds $q_0^{-k}$ are
real. So the identity fails for a reason internal to the conjecture.

**The stronger statement is that the shapes do not separate the
indices at all.** An ideal tetrahedron carries three shape parameters, related by
the relabelling orbit $z \mapsto 1/(1-z) \mapsto 1 - 1/z$, which
leaves the
tetrahedron unchanged. So two distinct recorded values may be one
tetrahedron. Reading the recorded shape parameters through that orbit:

| manifold | $n$ roots $q_0^{-k}$, pairwise distinct | distinct recorded values | tetrahedra up to isometry |
|---|---|---|---|
| $\mathtt{m004}$ | 2 | 1 | 1 |
| $\mathtt{m003}$ | 2 | 1 | 1 |
| $\mathtt{L6a4}$ | 8 | 2 | 1 |

$\mathtt{L6a4}$'s two values $1 + i$ and $(1+i)/2$ lie in one orbit, both
with dihedral angles $\{\pi/4, \pi/4, \pi/2\}$; $\mathtt{m004}$ and
$\mathtt{m003}$ are two copies of the regular ideal tetrahedron
$e^{i\pi/3}$, the orbit's fixed point. The roots are pairwise distinct
since $q_0 \neq 1$. So on each of these triangulations an assignment
*seed value* $\mapsto$ *shape* is **constant up to isometry**, and a
constant map cannot recover $k$.

This excludes every candidate function of the seed value — injective or
not — on the three triangulations above. It is a counting
argument, and its invariant is the pigeonhole principle on a finite set;
it does **not** exclude the conjecture.

**The conjecture does not assert the shape.** Its displayed
right-hand side is the pair of holonomies
$\mathrm{Hol}_{\mu_k}, \mathrm{Hol}_{\lambda_k}$, each a product of
shape parameters along a meridian or longitude path. A holonomy is
path-dependent, hence index-dependent even where the shapes are all
equal. That is exactly the property the shapes lack. The quantity that tests
the conjecture is therefore the gluing residual
$\lvert \mathrm{Hol}_{\mu_k} - 1 \rvert$ evaluated at the algebraic
seeds, which neither evaluation computes.

**Two indexings remain in tension and the resolution is open.** The left
side has $n$ roots with $n$ the partial-product order; the right side is
indexed by cusps, and the two counts differ on every manifold probed
above (2 against 1, 2 against 1, 8 against 3). A companion cardinality
argument reaches the same conclusion from the ideal vertices of a single
tetrahedron. Substituting "tetrahedron" for "cusp" is not available as a
repair, since a holonomy is cusp data; for an ideal triangulation of a
cusped manifold the tetrahedron-indexed gluing data is the **edge**
equation, with one edge per tetrahedron, and the cusp-completeness
conditions are the complementary set. Which of these the conjecture
intends is not settled here.
