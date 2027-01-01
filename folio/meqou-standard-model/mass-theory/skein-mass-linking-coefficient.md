The coefficient $Q(q)$ and the hypothesis (L) of
[the skein-mass lemma](#lem:skein-mass-from-linking), in more detail.

*The coefficient is a Laurent polynomial.* Each application of the Skein relation
$L_+ - L_- = (q - q^{-1})\,L_0$ rewrites one diagram as another with
coefficient $\pm 1$, plus a smoothed diagram with coefficient
$\pm(q - q^{-1})$. Along any branch of the resolution the coefficient is
therefore a product of such factors, a Laurent polynomial in $q$ with
integer coefficients. By (T) every branch ends either in a Hopf-linked pair
or in the disjoint union of the constituents, so collecting the branches of
the first kind gives a single coefficient $Q(q) \in \mathbb{Z}[q^{\pm1}]$
in front of $\mathcal{L}_{\mathrm{Hopf}}$.

*Torus-knot constituents.* A torus knot has [volume $0$](#meqou-geometry-and-mass:prop:torus-link-simplicial-volume-zero), so for torus-knot constituents only the linking term remains,
$\mathfrak{m}(H) = Q(q)\,\mathfrak{m}(\mathcal{L}_{\mathrm{Hopf}})$.

*Why (L) is restricted to the terminal resolution.* Hypothesis (L) cannot
be a global skein relation for $\mathfrak{m}$. Comparing the
skein mass relation shows that a
volume-proportional mass obeys no relation
$a\,\mathfrak{m}(L_+) + b\,\mathfrak{m}(L_-) = c\,\mathfrak{m}(L_0)$:
one crossing of $4_1$ changes to the unknot and smooths to the Hopf link,
both of volume $0$, while $\mathrm{Vol}(4_1) > 0$. This is why the lemma
asks for linearity only along the chosen terminal resolution, with the
constituents $K_i$ left unresolved, and the lemma states (L) in
exactly that form: as a linear map on the span of the terminal pieces.
