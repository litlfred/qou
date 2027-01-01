At $q = e^{i\pi/\kappa}$ with $\kappa \in \mathbb{Z}_{\geq 2}$ the $q$-integer $[\kappa]_q$ vanishes, and the representation theory of $\mathrm{SU}_q(2)$ truncates. The three regimes are:

1. **Generic $q > 1$ (QOU regime).** There are infinitely many simple objects $V_j$, $j = 0, 1/2, 1, \ldots$, with quantum dimensions $[2j+1]_q > 0$ and $q$-Laplacian tower values $[k]_q^2 \sim q^{2k}$ growing exponentially ([the $q$-Laplacian spectral tower](#meqou-foundations:prop:q-laplacian-spectral-tower)).
2. **Root of unity $q = e^{i\pi/\kappa}$, $\kappa \geq 2$.** The semisimplified category has **finitely many** simple objects, $j = 0, 1/2, \ldots, (\kappa-2)/2$, since $[2j+1]_q = 0$ at $j = (\kappa-1)/2$. They form a [modular category](#prop:observable-mtc-modular), in which the [Verlinde formula](#prop:observable-mtc-verlinde) gives the fusion multiplicities:

 $$
     N_{ij}^m
     = \frac{1}{D^2} \sum_l \frac{S_{li}S_{lj}S_{lm}}{S_{l0}},
     \qquad D^2 = \sum_l S_{l0}^2 .
   $$

 Here $S$ is the matrix of Hopf links, and the sums run over the simple objects.
3. **$q = 1$ (:refterm[classical limit]{#meqou-foundations:classical-limit-functor}).** There are infinitely many simple objects with $[k]_1 = k$ (polynomial scaling); both the root-of-unity truncation and the exponential $q > 1$ growth disappear.

As $\kappa \to \infty$ the cutoff $j_{\max} = (\kappa-2)/2$ tends to infinity. The QOU axiom requires $q$ not a root of unity ([aether parameter](#meqou-foundations:def:aether-parameter)), so the truncated categories occur here only as a family approaching $q = 1$.

*Proof.* Item 1 is [the $q$-Laplacian spectral tower](#meqou-foundations:prop:q-laplacian-spectral-tower). Item 2 is the standard truncation at a root of unity: the tilting modules of nonzero quantum dimension form a modular category with simple objects $V_0, \ldots, V_{(\kappa-2)/2}$ \cite{reshetikhin-turaev1990,kirbymelvin1991,bakalovkirillov2001}, with fusion given by the Verlinde formula \cite{verlinde1988}, as recorded in [the modular proposition](#prop:observable-mtc-modular) and [the Verlinde proposition](#prop:observable-mtc-verlinde). Item 3 is $[k]_q \to k$ as $q \to 1$. A reading of this truncation for the $q$-deformed fluid model is in [the fluid reading](#rem:root-of-unity-truncation-fluid-reading). $\square$
