*Let $V$ be a representation of $\pi_1(S^3 \setminus K)$ that factors through
$\mathrm{SL}(2, \mathbb{C})$. Assume (a) $V$ is self-dual, through the invariant alternating form;
(b) $\mathrm{Sym}^2$ commutes with duals, $\mathrm{Sym}^2(V^{*}) \cong (\mathrm{Sym}^2 V)^{*}$, and
respects isomorphism; (c) if the candidate $\mathrm{Sym}^2 V$ is self-dual, every simple occurring
in it has real or quaternionic type; and (d) a quaternionic simple has even dimension. Then
$\mathrm{Sym}^2 V$ is self-dual, and if it passes the symmetric-square gate its dimension is not
three.*

At dimension three, an object whose symmetric square has no singlet must contain a complex-type
simple ([the octonionic proposition](#prop:color-su3-from-g2) uses this trichotomy). A hyperbolic
knot complement has a holonomy $\rho_2 : \pi_1(S^3 \setminus K) \to \mathrm{SL}(2, \mathbb{C})$,
and the cheapest way to reach three dimensions is $\mathrm{Sym}^2 \circ \rho_2$. The proposition
says this route never supplies the missing object: by (a) and (b), $V \cong V^{*}$ gives
$\mathrm{Sym}^2 V \cong (\mathrm{Sym}^2 V)^{*}$, for every knot. This uses neither hyperbolicity
nor any property of $K$; it is a property of the map $\mathrm{SL}(2) \to \mathrm{SL}(3)$.

Hypothesis (c) is a condition on the candidate, not a consequence of self-duality: a sum
$U \oplus U^{*}$ of a complex simple and its dual is self-dual and fails it. It holds when
$\mathrm{Sym}^2 V$ is irreducible, for example when $\rho_2$ has Zariski-dense image, as the
holonomy of a hyperbolic knot does.

A surviving three-dimensional representation must therefore lie in the $\mathrm{PGL}(3, \mathbb{C})$
character variety away from the image of $\mathrm{PGL}(2, \mathbb{C})$, and must not be conjugate
into a real form. Amphichirality does not prune further: [the remark on the amphichiral
route](#rem:knot-holonomy-amphichiral-route-fails) shows that the holonomy of the amphichiral knot
$4_1$ is not isomorphic to its complex conjugate.

> **Scope.** The inputs (a)--(d) are hypotheses, standard for $\mathrm{SL}(2)$ and not formalised;
> the proposition proves how they compose.
