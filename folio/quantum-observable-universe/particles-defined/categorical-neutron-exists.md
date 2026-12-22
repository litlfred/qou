The [categorical neutron](#def:categorical-neutron) exists as a well-defined element of the Hecke algebra $H_3(q)$:

$$
\mathfrak{n} = \mathcal{B}_3(\mathfrak{u}, \mathfrak{d}, \mathfrak{d}) \in H_3(q).
$$

Here the underlying element is the Borromean word $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$; the strand weights $(\mathfrak{u}, \mathfrak{d}, \mathfrak{d})$ label its three strands and do not change the word. Precisely: there is one coordinate vector in the normal-form basis $\{1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0\}$ that evaluates to $(\sigma_0\sigma_1^{-1})^3$ in every algebra over $R$ (with $q$ a unit) whose two generators satisfy the Hecke quadratic relation and the braid relation, and in every such algebra $\sigma_1 - (q - q^{-1})$ is a two-sided inverse of $\sigma_1$.

As elements of $H_3(q)$, $\mathfrak{n}$ and the [categorical proton](#prop:categorical-proton-exists) are the same, so they have the same LP stability; a stability condition that could tell them apart would have to use the strand weights, and none is defined. At the Markov parameter $z = q^3/(q^2+1)$, with $h = q - q^{-1}$, whether $\mathfrak{n}$ is :refterm[LP-stable]{#lp-stable} depends on $q$. It is LP-stable at $q = 11/10$, and it is not LP-stable for every $q > 1$: at $q = 2$ it is not LP-stable. Among the values $q > 1$, it is LP-stable exactly for $q \le q^*$, where $q^*$, which lies between $31/20$ and $311/200$ (numerically $q^* \approx 1.5548$), is the only root greater than $1$ of $q^{14} - 3q^{12} + 3q^{10} - 5q^8 + 4q^6 - 4q^4 + 3q^2 - 1$.

**The strand weights.** The weights enter through the action of the word on labelled strands. Label each of the three strands $\mathfrak{u}$ or $\mathfrak{d}$, and let a crossing act on two neighbouring strands by the Jimbo braiding with ordered basis $\mathfrak{d}, \mathfrak{u}$. The number of labels $\mathfrak{d}$ is preserved, so the word acts on the span of the three labellings of type $\{\mathfrak{u},\mathfrak{d},\mathfrak{d}\}$ (the neutron) and on the span of the three of type $\{\mathfrak{u},\mathfrak{u},\mathfrak{d}\}$ (the proton). With $K = \mathrm{diag}(q, q^{-1})$ on every strand and $y = q^2 + q^{-2}$, the two quantum traces are

$$
\mathrm{Tr}_{\{\mathfrak{u},\mathfrak{d},\mathfrak{d}\}}\bigl(K^{\otimes 3}\mathcal{B}_3\bigr) = -q\,(y^3 - 3y^2 + 1),
\qquad
\mathrm{Tr}_{\{\mathfrak{u},\mathfrak{u},\mathfrak{d}\}}\bigl(K^{\otimes 3}\mathcal{B}_3\bigr) = -q^{-1}\,(y^3 - 3y^2 + 1).
$$

They differ over $\mathbb{Z}[q, q^{-1}]$, and over any integral domain in which $q^2 \ne 1$ and $y^3 - 3y^2 + 1 \ne 0$. So $\mathfrak{n}$ and $\mathfrak{p}$ have the same word and different labelled traces.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the :refterm[aether parameter]{#aether-parameter} $q_0$. The categorical identities hold over an abstract coefficient ring. Only the archimedean realization requires specialization.
