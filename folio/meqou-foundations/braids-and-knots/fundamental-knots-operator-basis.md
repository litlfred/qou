Four links recur throughout: the unknot, the Hopf link, the figure-eight knot and the Borromean rings. They are the closures of short words in $B_2$ and $B_3$, and two of them are hyperbolic. The Iwahori--Hecke algebra $H_3(q)$ in which their words are evaluated is six-dimensional, with a basis of normal-form words.

| Knot / link | Type | Braid word | $q$-invariant |
|---|---|---|---|
| unknot $\unknot$ | trivial | $\mathbf{1}$ | $\mathrm{Vol}=0$, $J=1$ |
| Hopf link $L2a1 = T(2,2)$ | torus | $\sigma_0^2 \in B_2$; also the closure of $\sigma_0\sigma_1\sigma_0 \in B_3$ | $\mathrm{Vol}=0$ |
| figure-eight $4_1$ | hyperbolic | $(\sigma_0\sigma_1^{-1})^2$ | $\mathrm{Vol}\approx 2.0299$ |
| Borromean rings $L6a4$ | hyperbolic | $(\sigma_0\sigma_1^{-1})^3$ | $\mathrm{Vol}\approx 7.328 = 8G$ |

Torus knots and links carry zero hyperbolic volume; hyperbolic knots carry positive volume. The volume is geometry and not a mass: the mass of [the mass chapter](#meqou-geometry-and-mass:chap:mass-endomorphism) is a trace, and it is [not $\mathrm{Vol}(K)/\hbar_q^{2}$](#meqou-standard-model:prop:vacuum-volume-scale-not-mass).

The statement $\mathrm{Vol}=0$ for torus knots is about the hyperbolic volume of the knot complement, not about the absence of every volume invariant. A topological volume is defined for every closed $3$-manifold $M$ as the smallest volume of the complement of a possibly empty hyperbolic link in $M$, and the minimising link has no components exactly when $M$ is hyperbolic \cite[§1--2]{kegel2024}. That invariant is defined for closed manifolds, whereas $\mathrm{Vol}(K)$ in the table is the volume of the knot complement $S^3\setminus K$, so it is not a replacement for the column above.

The six Gröbner--Shirshov normal-form words span $H_3(q)$:

| Operator | Braid word | Permutation | $\mathrm{tr}_M$ at $q_0$ |
|---|---|---|---|
| $\mathbf{1}$ (identity) | $\varnothing$ | $e$ | $1.000$ |
| $\sigma_0$ | $(0)$ | $(1\;2)$ | $0.613$ |
| $\sigma_1$ | $(1)$ | $(2\;3)$ | $0.613$ |
| $L_+$ | $(0,1)$ | $(1\;2\;3)$ | $0.375$ |
| $L_-$ | $(1,0)$ | $(1\;3\;2)$ | $0.375$ |
| $\Delta$ | $(0,1,0)$ | $(1\;3)$ | $0.691$ |

The word $\Delta = \sigma_0\sigma_1\sigma_0$ is the half twist, and $L_\pm$ are the two three-cycles. Their Markov traces at the :refterm[aether deformation parameter]{#aether-parameter} $q_0$ provide the weights used for mass and binding computations. Evaluating at the Markov parameter $z = q^3/(q^2+1)$ ([notation register](../../meqou-annexes/notation/notation-register-table3-data.md)) gives $\mathrm{tr}_M(\sigma_i) = z$, $\mathrm{tr}_M(L_\pm) = z^2$, and $\mathrm{tr}_M(\Delta) = z + (q - q^{-1})z^2$.
