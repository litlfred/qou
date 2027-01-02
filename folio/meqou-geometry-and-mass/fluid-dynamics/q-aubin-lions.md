> **Summary.** A $q$-deformed Aubin–Lions compactness conjecture: the family $\{v_q\}_{q>1}$ of $q$-NS solutions admits a subsequence converging weakly in $L^2(0,T; \mathcal{H})$ to a distributional solution of the Euler equation as $q \to 1$. Because the viscosity $\nu_q$ tends to zero, the limit of the $q$-NS family itself is inviscid; a Navier--Stokes limit requires a modified family with a separate fixed viscosity (Step 6).

**Setting.** Fix a time $T > 0$ and smooth divergence-free initial data $v_0$ of finite energy, the same for every $q$. For $q > 1$ let $v_q$ be a solution of the [$q$-Navier--Stokes system](#def:q-navier-stokes) on $[0, T]$ that starts from $v_0$ and satisfies the energy inequality.

**Step 1: Uniform embedding.**
Introduce the $q$-independent space $\mathcal{H} = L^2(\mathcal{S}; T\mathcal{S})$. For each $q > 1$, the fibre functor embeds $L^2_q(A) \hookrightarrow \mathcal{H}$ with uniformly bounded embeddings. The fibre functor preserves inner products up to a factor controlled by the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter}.

**Step 2: Uniform energy bound.**
The energy inequality gives $\sup_{t \geq 0} \lVert v_q(t) \rVert_{L^2_q}^2 \leq 2\lVert v_0 \rVert_{\mathcal{H}}^2$ for $q$ close to $1$. The bound is uniform in $q$.

**Step 3: Uniform dissipation bound.**
The energy inequality bounds $\nu_q \int_0^T \lVert \nabla v_q \rVert^2\,dt$ uniformly. Since $\nu_q \to 0$, this bounds no Sobolev norm of positive order uniformly in $q$: interpolation with the energy gives an $H^s$ bound that grows at most like $\nu_q^{-s/2}$. Truncation is necessary. The finite cascade depth means only $N_{\mathrm{eff}}(q)$ modes are active. The truncated family lives in a finite-dimensional subspace. For any fixed $N$, the family is precompact.

**Step 4: Diagonal extraction.**
Extract a diagonal subsequence $q_n \to 1$ such that for every fixed $N$, the truncated solution converges. The limit is constructed mode by mode.

**Step 5: The goal, a distributional solution.**
Taking $q = q_n \to 1$ along the diagonal, the viscous term vanishes. The $q$-Laplacian becomes the classical Laplacian. The limit of the truncated solutions satisfies the truncated Euler equation. One then wants to take $N \to \infty$ and conclude that the limit satisfies the inviscid Euler equation distributionally. This last step is not proved and is the content of the conjecture. The goal is consistent with the quantum viscosity vanishing at $q = 1$.

**Step 6: A modified family with fixed viscosity.**
The $q$-NS family itself does not converge to Navier--Stokes. To obtain a Navier--Stokes limit one must change the family, adding an independent classical viscosity $\nu > 0$ that does not vanish with $q - 1$. For that modified family the same compactness argument would give a weak Navier--Stokes solution with viscosity $\nu$; the modified family is a separate object, not the :refterm[brane]{#meqou-annexes:brane} $q$-NS of this chapter.

**Step 7: Conjectured loss of smoothness in the limit.**
Under the anti-parallel vortex-pair collision scenario of [the vortex-collision conjecture](#conj:ns-counterexample), the filaments are posited to approach at rate $d(t) \sim \sqrt{T^* - t}$ with diverging vorticity as $t \to T^{*-}$: for $q > 1$, :refterm[quantum pressure]{#quantum-pressure} opposes core overlap, whereas in the $q \to 1^+$ limit $Q_q \to 0$.

**Conjecture (q-Aubin--Lions).**
In the setting above, there exists a subsequence $q_n \to 1$ such that $v_{q_n} \to v^*$ weakly in $L^2$. $v^*$ is a weak solution of the Euler equation (of the Navier--Stokes equation with viscosity $\nu$ for the modified family of Step 6) and satisfies the energy inequality.

**What is known.** The energy bound of Step 2 already gives a subsequence that converges weakly in $L^2$, because bounded sets in a Hilbert space are weakly sequentially compact. The open part is that the limit solves the equation: weak convergence does not pass through the quadratic advection term. No bound on the size of the singular set is claimed. [A shear flow with a jump](#prop:rough-shear-flow) has finite energy per unit volume, is a limit of viscous flows, and is discontinuous on a surface.
