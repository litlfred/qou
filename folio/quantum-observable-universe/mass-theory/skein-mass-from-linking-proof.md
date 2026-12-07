Under the three hypotheses of the lemma the formula is bookkeeping: (T)
writes $H$ as a combination of two kinds of terminal pieces, (L) lets
$\mathfrak{m}$ be evaluated piece by piece, and (V) gives its value on the
constituents. What needs checking is that the coefficient of the Hopf
pieces lies in $\mathbb{Z}[q^{\pm1}]$, and in what sense (L) can hold.

*The coefficient $Q(q)$.* Each application of the Skein relation
$L_+ - L_- = (q - q^{-1})\,L_0$ rewrites one diagram as another with
coefficient $\pm 1$, plus a smoothed diagram with coefficient
$\pm(q - q^{-1})$. Along any branch of the resolution the coefficient is
therefore a product of such factors, a Laurent polynomial in $q$ with
integer coefficients. By (T) every branch ends either in a Hopf-linked pair
or in the disjoint union of the constituents, so collecting the branches of
the first kind gives a single coefficient $Q(q) \in \mathbb{Z}[q^{\pm1}]$
in front of $\mathcal{L}_{\mathrm{Hopf}}$.

*Evaluation.* By (L), $\mathfrak{m}(H)$ is $Q(q)\,\mathfrak{m}(\mathcal{L}_{\mathrm{Hopf}})$
plus the value of $\mathfrak{m}$ on the unlinked constituents, and by (V)
that value is $\sum_i \mathrm{Vol}(K_i)/\hbar_q^2$. This is the displayed
formula. A torus knot has a Seifert-fibred complement and hyperbolic
volume $0$, so for torus-knot constituents only the linking term remains,
$\mathfrak{m}(H) = Q(q)\,\mathfrak{m}(\mathcal{L}_{\mathrm{Hopf}})$.

*Why (L) is restricted to the terminal resolution.* Hypothesis (L) cannot
be a global skein relation for $\mathfrak{m}$. The
[skein mass relation](#rem:skein-mass-relation) shows that a
volume-proportional mass obeys no relation
$a\,\mathfrak{m}(L_+) + b\,\mathfrak{m}(L_-) = c\,\mathfrak{m}(L_0)$:
one crossing of $4_1$ changes to the unknot and smooths to the Hopf link,
both of volume $0$, while $\mathrm{Vol}(4_1) > 0$. This is why the lemma
asks for linearity only along the chosen terminal resolution, with the
constituents $K_i$ left unresolved, and the argument above uses (L) in
exactly that form. $\square$
