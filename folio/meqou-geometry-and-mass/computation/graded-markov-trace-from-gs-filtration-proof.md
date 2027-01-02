The question is whether $\mathrm{tr}_M|_{J^\ell}$ factors
through the quotient map $\pi : J^\ell \twoheadrightarrow J^\ell/J^{\ell+1}$.
That is a statement about the kernel $J^{\ell+1}$ of $\pi$, and the second
half of the proposition turns it into a statement about $J^{\ell+1}$ itself,
using that it is an ideal.

*Existence and uniqueness.* If some linear $f$ on $J^\ell/J^{\ell+1}$
satisfies $f \circ \pi = \mathrm{tr}_M|_{J^\ell}$, then $\mathrm{tr}_M$ is
$f(0) = 0$ on $\ker \pi = J^{\ell+1}$. Conversely, if $\mathrm{tr}_M$
vanishes on $J^{\ell+1}$, the universal property of the quotient gives a
unique linear $f$ with $f \circ \pi = \mathrm{tr}_M|_{J^\ell}$; uniqueness
holds because $\pi$ is surjective. This $f$ is a trace: for
$x \in J^\ell$ and $y \in H_n(q)$, both $xy$ and $yx$ lie in $J^\ell$
because the filtration is by two-sided ideals (by hypothesis; compare the
cell-ideal filtrations of \cite[Ch.~2]{mathas1999} and \cite{geckpfeiffer2000}), and
$f(\pi(xy)) - f(\pi(yx)) = \mathrm{tr}_M(xy) - \mathrm{tr}_M(yx) = 0$
since $\mathrm{tr}_M$ is a trace
([Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace)).

*The non-degenerate case.* If $J^{\ell+1} = 0$ the condition holds
trivially. Suppose instead the trace form is non-degenerate and
$\mathrm{tr}_M(J^{\ell+1}) = 0$. Take $x \in J^{\ell+1}$. For every
$y \in H_n(q)$ the product $xy$ is again in the two-sided ideal
$J^{\ell+1}$, so $\mathrm{tr}_M(xy) = 0$. Thus $x$ pairs to zero with the
whole algebra, and non-degeneracy forces $x = 0$. Hence $J^{\ell+1} = 0$.
$\square$

The argument uses only linear algebra and the ideal property, with no
analytic continuation or evaluation at a root of unity. The companion
block
[Cyclotomic residues of $\Phi_q \cdot \mathrm{tr}_{M, \ell}$](#prop:residue-at-root)
uses it to define the residues entering the
[length-filtration spectral sequence](#meqou-geometry-and-mass:prop:gb-spectral-sequence).
