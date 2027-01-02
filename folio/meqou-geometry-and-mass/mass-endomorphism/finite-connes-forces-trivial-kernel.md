*Suppose the Connes supremum is finite: some $M$ bounds $|\varphi(b) - \psi(b)|$ over
every $b$ with $L(b) \le 1$. Then no kernel element of $L$ separates $\varphi$ from
$\psi$: for every $k$ with $L(k) = 0$ one has $\varphi(k) = \psi(k)$.*

This is the contrapositive of [the obstruction](#prop:gram-degeneracy-blocks-connes). Finiteness of the Connes distance holds if and only if the seminorm $L$ has no kernel element separating $\varphi$ from $\psi$, so any construction yielding a finite distance must factor out the separating kernel first.

On the Markov--Gram form this quotient is unique: the kernel is the radical of the pairing, which coincides with the Temperley--Lieb ideal by [the Catalan count](#rem:hecke-radical-is-temperley-lieb). Passing to the quotient produces $H_n(q)/\mathrm{rad} \cong TL_n(q)$, an algebra with its own diagrammatic calculus and standard form.

On the quotient the star form is positive definite, since the surviving blocks are
exactly those with $y_\lambda > 0$ and each contributes a sum of squares. A definite
form supports a Rieffel Lipschitz seminorm, so the construction proceeds on $TL_n(q)$.

Deleting the radical leaves all Markov trace values unchanged, because elements of the radical already have zero trace.
