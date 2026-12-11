The framework's particle catalogue and operator algebra share a single six-element basis. Fundamentally, each particle is a knot or link on :refterm[Bring's surface]{#brings-surface}. Interaction operators form the six-dimensional Iwahori--Hecke algebra $H_3(q)$.

| Particle | Knot / link | Type | Braid word | $q$-invariant |
|---|---|---|---|---|
| :refterm[neutrino]{#neutrino-knot} $\nu$ | unknot $0_1$ | trivial | $\mathbf{1}$ | $\mathrm{Vol}=0$, $J=1$ |
| :refterm[electron]{#electron-knot} $e^-$ | Hopf link $T(2,2)$, closure of $\sigma_0\sigma_1\sigma_0 \in B_3$ (backup: trefoil $3_1$) | torus | $\sigma_0\sigma_1\sigma_0$ | $\mathrm{Vol}=0$ |
| strong force | Hopf link $L2a1 = T(2,2)$ | torus | $\sigma_1^2$ | $\mathrm{Vol}=0$ |
| Higgs $h$ | figure-eight $4_1$ | hyperbolic | $(\sigma_1\sigma_2^{-1})^2$ | $\mathrm{Vol}\approx 2.0299$ |
| nucleon $\mathfrak{p},\mathfrak{n}$ | Borromean rings $L6a4$ | hyperbolic | $(\sigma_1\sigma_2^{-1})^3$ | $\mathrm{Vol}\approx 7.328 = 8G$ |
| :refterm[photon]{#photon} $\gamma$ | — (not a knot) | Hecke element | $\mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\sigma_0\sigma_1^{-1}$ | $J=1$ (bare) |

Torus knots carry zero hyperbolic volume, representing the massless, force-carrying sector. Hyperbolic knots carry positive volume, which translates to mass via $\mathrm{Vol}(K)/\hbar_q^{2}$. The photon is not a knot but a four-term element of $H_3(q)$ whose products generate the rest of the spectrum.

The statement $\mathrm{Vol}=0$ for torus knots is about the hyperbolic volume of the knot complement, not about the absence of every volume invariant. A topological volume is defined for every closed $3$-manifold $M$ as the smallest volume of the complement of a possibly empty hyperbolic link in $M$, and the minimising link has no components exactly when $M$ is hyperbolic \cite[§1--2]{kegel2024}. That invariant is defined for closed manifolds, whereas $\mathrm{Vol}(K)$ in the table is the volume of the knot complement $S^3\setminus K$, so it is not a replacement for the column above.

The six Gröbner--Shirshov normal-form words span $H_3(q)$:

| Operator | Braid word | Permutation | $\mathrm{tr}_M$ at $q_0$ |
|---|---|---|---|
| $\gamma$ (identity) | $\varnothing$ | $e$ | $1.000$ |
| $\sigma_0$ | $(0)$ | $(1\;2)$ | $0.613$ |
| $\sigma_1$ | $(1)$ | $(2\;3)$ | $0.613$ |
| $L_+$ | $(0,1)$ | $(1\;2\;3)$ | $0.375$ |
| $L_-$ | $(1,0)$ | $(1\;3\;2)$ | $0.375$ |
| $e^-$ | $(0,1,0)$ | $(1\;3)$ | $0.691$ |

These basis operators are algebraically distinct from the topological knots sharing their names. Their Markov traces at the :refterm[aether deformation parameter]{#aether-parameter} $q_0$ provide the weights used for mass and binding computations. Evaluating at the Markov parameter $z = q^3/(q^2+1)$ ([notation register](../notation/notation-register-table3-data.md)) gives $\mathrm{tr}_M(\sigma_i) = z$, $\mathrm{tr}_M(L_\pm) = z^2$, and $\mathrm{tr}_M(e^-) = z + (q - q^{-1})z^2$.
