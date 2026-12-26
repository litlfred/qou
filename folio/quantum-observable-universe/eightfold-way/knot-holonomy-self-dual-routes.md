*Two ways of building a three-dimensional representation from a knot complement give self-dual
representations, and so cannot pass the symmetric-square gate at dimension three: the symmetric
square of the hyperbolic holonomy, for every knot, and the holonomy of an amphichiral knot.*

At dimension three, an object whose symmetric square has no singlet must contain a complex-type
simple ([the octonionic proposition](#prop:color-su3-from-g2) uses this trichotomy). A hyperbolic
knot complement has a holonomy $\rho_2 : \pi_1(S^3 \setminus K) \to \mathrm{SL}(2, \mathbb{C})$,
and the cheapest way to reach three dimensions is $\mathrm{Sym}^2 \circ \rho_2$.

- Every $\mathrm{SL}(2)$ representation is self-dual, through its invariant alternating form, and
  $\mathrm{Sym}^2$ preserves self-duality: $V \cong V^{*}$ gives
  $\mathrm{Sym}^2 V \cong (\mathrm{Sym}^2 V)^{*}$. So $\mathrm{Sym}^2 \circ \rho_2$ is self-dual for
  every knot, and fails the gate. This uses neither hyperbolicity nor any property of $K$; it is a
  property of the map $\mathrm{SL}(2) \to \mathrm{SL}(3)$.
- If the complex conjugate of a holonomy is the holonomy of the mirror, then an amphichiral knot,
  with $\mathrm{mirror}\, K = K$, has $\bar\rho_K \cong \rho_K$, so its holonomy is self-dual and is
  excluded too. Among the knots of the particle dictionary this removes the figure-eight knot $4_1$.
  The trefoil is a torus knot and has no hyperbolic holonomy.

A surviving three-dimensional representation must therefore lie in the $\mathrm{PGL}(3, \mathbb{C})$
character variety away from the image of $\mathrm{PGL}(2, \mathbb{C})$, and must not be conjugate
into a real form.

> **Scope.** The mirror--conjugate relation is a hypothesis (`MirrorConjugate`), standard for
> hyperbolic manifolds and not formalised. Whether the Borromean link of the dictionary is
> amphichiral depends on whether components may be permuted; the corpus reads it as chiral through
> $\bar\mu(123)$, and the classical literature calls it amphichiral. This proposition does not
> decide that.
