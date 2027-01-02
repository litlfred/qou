*Within a QOU $(\mathbf{C}, A, \tau)$.* Part A below concerns the QOU's internal $q$-Navier--Stokes flow. Part B is a statement about the classical Navier--Stokes equation on $\mathbb{R}^3$. Identifying the internal flow with the classical equation is the separate open categorical-to-classical bridge and is not asserted here.

The [$q$-NS well-posedness conjecture](#conj:q-ns-wellposedness) asserts global regularity for every $q > 1$. The present conjecture concerns the endpoint $q = 1$. Here $\nu_q$ is read as a viscosity through the identification [N75](#meqou-foundations:named-choice-n75), which this statement uses as a hypothesis.

**Conjecture (regularity breakdown).**

*Part A (the $q$-family).* Define the enstrophy order parameter

$$
\Omega(q) = \sup_{t \geq 0} \sum_k [k]_q^2\, |\hat{v}_k(t)|^2 .
$$

The initial amplitudes $|\hat{v}_k(0)|$ are held fixed in the algebraic layer of [the unit layers](#def:qns-unit-layers), independently of $q$. For each $q > 1$, $\Omega(q) < \infty$. Part A asserts that, for suitable such data, $\Omega(q) \to +\infty$ as $q \to 1^+$, with $\Omega(q) \sim (q - 1)^{-\alpha}$ for some critical exponent $\alpha > 0$.

*Part B (classical model).* There exists a nonzero backward discretely self-similar solution of the classical Navier--Stokes equation on $\mathbb{R}^3$ with fixed viscosity, in the sense of [the discretely self-similar Leray profile](#def:leray-profile): a smooth profile $V(y, s)$, periodic in $s = -\log(T^* - t)$ with some period $P > 0$, with $|V(y, s)| = O(|y|^{-1})$ as $|y| \to \infty$ and $V(\cdot, s) \notin L^3(\mathbb{R}^3)$. No value of $P$ is asserted.

**Consequences and constraints.**

1. **Enstrophy blow-up is a consequence of Part B.** The enstrophy of the field is $(T^* - t)^{-1/2} E(s)$ with $E(s) = \|\nabla_y V(\cdot, s)\|_{L^2}^2$. A periodic $E$ that is positive somewhere makes the enstrophy unbounded as $t \to T^{*-}$. Independently, at any blow-up time $\|\nabla v(t)\|_{L^2}^2 \geq c\,(T^* - t)^{-1/2}$ \cite{leray1934}.
2. **The singular set is a point.** A discretely self-similar blow-up has a single singular point $(x_0, T^*)$ \cite{chae-wolf2016dss}.
3. **The decay class is forced.** A steady profile in $L^3$ is trivial \cite{necas-ruzicka-sverak1996}, extended to $L^q$, $3 < q \leq \infty$, and to local energy estimates \cite{tsai1998}. The $L^3$ norm is invariant under the Leray rescaling, so along a discretely self-similar solution it is periodic in $s$; if it is continuous it is bounded, while $\|v(t)\|_{L^3} \to \infty$ at any blow-up time \cite{seregin2012}. Hence no discretely self-similar blow-up has a profile continuous in $s$ with values in $L^3$ \cite{chae2013adss}. A bounded square-integrable profile lies in $L^3$, so it is excluded as well. Faster decay than $|y|^{-1}$ puts the profile in $L^3$; slower decay makes $v(\cdot, T^*)$ unbounded away from $x_0$. This leaves $|V| \sim |y|^{-1}$.
4. **The scaling factor.** Write $P = 2 \log \lambda$ with $\lambda > 1$. Scaling factors $\lambda$ close to $1$ are excluded under a scale-critical bound \cite{chae-wolf2016dss}; the case of $\lambda$ well above $1$ is open \cite{bradshaw-tsai2018survey}. The period is not tied to the root-of-unity ladder $q_\kappa = e^{i\pi/\kappa}$: $q_\kappa^{2\kappa} = 1$, and [the aether deformation parameter](#meqou-foundations:def:aether-parameter) is not a root of unity.
5. **Integer angular degrees only.** On the spin-$j$ summand the central element $-1 \in \mathrm{SU}(2)$ acts by $(-1)^{2j}$, and on velocity fields on $\mathbb{R}^3$ it acts trivially, since the action factors through $\mathrm{SO}(3)$. So only integer $j$ occur.

**Heuristics for Part A.** The following explain why Part A is expected; none is a proof ingredient.

*Loss of UV regularisation.* At $q = 1$ the $q$-Laplacian eigenvalues degenerate from exponential to polynomial growth, $[k]_1 = k$, so the spectral gap that controls the cubic term in the enstrophy equation closes.

*Viscosity vanishes.* The quantum viscosity is $\nu_q = (q - 1)/(2q)$, and $\nu_q \to 0$ as $q \to 1^+$. The formal $q \to 1$ endpoint of the $q$-family is therefore the Euler equation, not the Navier--Stokes equation with fixed viscosity. This is why Part A does not by itself say anything about Part B.

*Cascade becomes continuous.* The depth of [the cascade](#prop:critical-exponent) is finite for $q > 1$ and grows without bound as $q \to 1$, so at $q = 1$ the cascade has no cut-off.

**What $\Omega(1) = +\infty$ does and does not mean.** $\Omega(q)$ is a supremum over all $t \geq 0$. A quantity can be unbounded on $[0, \infty)$ while bounded on every $[0, T]$, so divergence of $\Omega$ is not finite-time blow-up. The analogy with a second-order phase transition, with $q$ in the role of temperature and $\Omega$ as order parameter, is a heuristic; it is not derived from the QOU axioms.

**Relation to classical finite-energy regularity.** Classical three-dimensional regularity asks whether smooth finite-energy data for the unforced Navier--Stokes equation with fixed viscosity can blow up in finite time. A discretely self-similar solution with $|V| \sim |y|^{-1}$ has infinite global energy, so Part B bears on finite-energy blow-up only as a candidate local asymptotic profile near $(x_0, T^*)$; local asymptotics of this kind with profile continuous in $s$ with values in $L^3 \cap C^2$ are again excluded \cite{chae2013adss}. Part B records a local profile scenario that survives the exclusions listed above and remains open. Part A concerns an internal $q$-family whose unrescaled $q \to 1^+$ endpoint is inviscid Euler, so it does not reduce fixed-viscosity classical Navier--Stokes regularity to the limit $q \to 1^+$. Fixed-viscosity classical Navier--Stokes flow instead emerges on the fourth-rank-isotropic $A_4^*$ Voronoi stencil $3 S_1(A_4^*) + S_2(A_4^*)$ ($c_s^2 = 1/6$) from ensemble pullback through the relaxation transfer operator, giving Chapman--Enskog viscosity $\nu_{\mathrm{ens}} = c_s^2(\tau_{\mathrm{coll}} - \tfrac{1}{2}\Delta t) > 0$ at $q = 1$ for interacting ensembles; that derivation resolves the $\nu_q \to 0$ Euler collapse without settling the classical three-dimensional global smoothness problem.
