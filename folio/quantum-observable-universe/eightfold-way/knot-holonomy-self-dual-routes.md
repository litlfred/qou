*Take as inputs four standard facts: (a) every representation of $\pi_1(S^3 \setminus K)$ through
$\mathrm{SL}(2, \mathbb{C})$ is self-dual, through the invariant alternating form; (b) $\mathrm{Sym}^2$
commutes with duals, $\mathrm{Sym}^2(V^{*}) \cong (\mathrm{Sym}^2 V)^{*}$, and respects isomorphism;
(c) the Frobenius--Schur reading: every simple occurring in a self-dual candidate has real or
quaternionic type, as holds when the candidate is irreducible; and (d) a quaternionic simple has even
dimension. Then two ways of building a three-dimensional representation from a knot complement give
self-dual representations, and neither passes the symmetric-square gate at dimension three: the
symmetric square of the hyperbolic holonomy, for every knot; and, if (e) the complex conjugate of a
holonomy is the holonomy of the mirror, the holonomy of an amphichiral knot.*

At dimension three, an object whose symmetric square has no singlet must contain a complex-type
simple ([the octonionic proposition](#prop:color-su3-from-g2) uses this trichotomy). A hyperbolic
knot complement has a holonomy $\rho_2 : \pi_1(S^3 \setminus K) \to \mathrm{SL}(2, \mathbb{C})$,
and the cheapest way to reach three dimensions is $\mathrm{Sym}^2 \circ \rho_2$.

- By (a) and (b), $V \cong V^{*}$ gives $\mathrm{Sym}^2 V \cong (\mathrm{Sym}^2 V)^{*}$, so
  $\mathrm{Sym}^2 \circ \rho_2$ is self-dual for every knot. This uses neither hyperbolicity nor
  any property of $K$; it is a property of the map $\mathrm{SL}(2) \to \mathrm{SL}(3)$.
- By (e), an amphichiral knot, with $\mathrm{mirror}\, K = K$, has $\bar\rho_K \cong \rho_K$, so its
  holonomy is self-dual. Among the knots of the particle dictionary this removes the figure-eight
  knot $4_1$. The trefoil is a torus knot and has no hyperbolic holonomy.

A surviving three-dimensional representation must therefore lie in the $\mathrm{PGL}(3, \mathbb{C})$
character variety away from the image of $\mathrm{PGL}(2, \mathbb{C})$, and must not be conjugate
into a real form.

> **Scope.** The inputs (a)--(e) are hypotheses, standard and not formalised; the proposition
> proves how they compose. Whether the Borromean link of the dictionary is amphichiral depends on
> whether components may be permuted; the corpus reads it as chiral through $\bar\mu(123)$, and the
> classical literature calls it amphichiral. This proposition does not decide that.
