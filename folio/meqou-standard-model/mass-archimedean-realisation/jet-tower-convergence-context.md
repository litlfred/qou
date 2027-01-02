**On the hypothesis.**

The hypothesis $|\Delta^{(n)}(\varrho)| \leq \Delta_{\max}(\varrho)$,
uniform boundedness of per-level binding across the :refterm[brane]{#meqou-annexes:brane} tower,
holds when the generator values at level $n$ are $z^{n-1}V_i$: then
[$\Delta^{(n)}$ decays geometrically](#prop:jet-tower-uniform-delta-max), provided the
level-one values and their products are below $1$.
That the values of the tower are these is a choice. For any other choice the
convergence still needs only one statement: that $\Delta^{(n)}$ is bounded, or grows
more slowly than $\hbar_q^{-2n}$.

Empirically, the per-level terms for $\mathrm{D}$,
$\mathrm{T}$, $\mathrm{^{3}He}$ satisfy
$|\hbar_q^{2n} \Delta^{(n)}| \leq |\hbar_q^{2(n-1)} \Delta^{(n-1)}|
\cdot \hbar_q^2$ to three significant figures, and the
computed values of $|\Delta^{(n)}|$ for D, T, ${}^{3}$He decrease across $n = 1, \dots, 7$,
as the proposition says they must.

**Engineering consequence**

Combined with the empirical level-1 residual $\varepsilon^{(1)} =
|\Delta^{(1)}|$ reported by the engine, the proposition gives a
constructive error budget: once the within-level $\hat{V}$ model is
improved so $\varepsilon^{(1)}$ is at the target precision, a single
extra jet level gives $O(\hbar_q^2)$ further reduction.  The jet
loop is therefore **not the bottleneck for sub-ppm precision** —
the level-1 $\hat{V}$ model is.

**Relation to confinement SDP**

The level-1 $\hat V^{(1)}$ baseline entering this proposition is
produced by the SDP-feasible confinement operator of
[the confinement semidefinite program](#meqou-geometry-and-mass:prop:confinement-sdp).  When the confinement
SDP is at a rank-1 solution (scalar LP regime) the baseline $\hat V$
is a real braid-word product and the boundedness hypothesis
$|\Delta^{(n)}| \le \Delta_{\max}$ holds empirically (numerically,
every real Hecke word has $x^T G x
\ge 0$).  At higher ranks the hypothesis is open, and the jet-tail
bound above remains conditional on the multi-operator binding
supporting a uniform $\Delta_{\max}$.  Closing that conditional is
the main outstanding piece of open subconjecture 1 on
[the jet-brane reformulation of the mass tower](#rem:mass-endomorphism-jet-tower).

*Formal asymptotic content. The geometric tail is the native
Jackson $d_q$-difference of the brane tower;
$\ordw(\text{tail}) = 2(N+1)\,\ordw(\hbar_q)$.*
