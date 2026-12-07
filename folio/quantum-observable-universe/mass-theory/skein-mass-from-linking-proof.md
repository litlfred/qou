**Proof sketch.** This argument is conditional on three properties that
are not established here: (T) the Skein resolution of $H$ terminates in
terms that are each either a Hopf-linked pair or the disjoint union of the
constituent knots $K_1, \dots, K_n$; (L) the mass functional $\mathfrak{m}$
is linear over that resolution; and (V) $\mathfrak{m}$ takes the value
$\mathrm{Vol}(K_i)/\hbar_q^2$ on the constituent $K_i$. Granted these, the
formula is bookkeeping: the resolution writes $H$ as a combination of two
kinds of terminal pieces, and $\mathfrak{m}$ is evaluated piece by piece.

*The coefficient $Q(q)$.* Each application of the Skein relation
$L_+ - L_- = (q - q^{-1})\,L_0$ rewrites one diagram as another with
coefficient $\pm 1$, plus a smoothed diagram with coefficient
$\pm(q - q^{-1})$. Along any branch of the resolution the coefficient is
therefore a product of such factors, a Laurent polynomial in $q$ with
integer coefficients. By (T), collecting the branches that end in a
Hopf-linked pair gives a single coefficient $Q(q) \in \mathbb{Z}[q^{\pm1}]$
in front of $\mathcal{L}_{\mathrm{Hopf}}$.

*Evaluation.* By (L), $\mathfrak{m}(H)$ is $Q(q)\,\mathfrak{m}(\mathcal{L}_{\mathrm{Hopf}})$
plus the value of $\mathfrak{m}$ on the unlinked constituents, and by (V)
the latter is $\sum_i \mathrm{Vol}(K_i)/\hbar_q^2$. This is the displayed
formula. A torus knot has a Seifert-fibred complement and hyperbolic
volume $0$, so for torus-knot constituents only the linking term remains,
$\mathfrak{m}(H) = Q(q)\,\mathfrak{m}(\mathcal{L}_{\mathrm{Hopf}})$.

Property (L) cannot be a global skein relation for $\mathfrak{m}$. The
[skein mass relation](#rem:skein-mass-relation) shows that a
volume-proportional mass obeys no relation
$a\,\mathfrak{m}(L_+) + b\,\mathfrak{m}(L_-) = c\,\mathfrak{m}(L_0)$:
one crossing of $4_1$ changes to the unknot and smooths to the Hopf link,
both of volume $0$, while $\mathrm{Vol}(4_1) > 0$. So (L) can only mean
linearity along the chosen terminal resolution, with the constituents
$K_i$ left unresolved, and that is the sense in which it is assumed here.
