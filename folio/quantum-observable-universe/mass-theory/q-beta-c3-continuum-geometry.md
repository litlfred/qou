The third topological mass gap observable $c_3$ was initially measured via empirical extrapolation of the $N=3$ operator-valued calculations across the $Q_\beta$ manifold, resulting in a near-match physical measurement of:
$$ c_3^{\text{emp}} \approx -1.7605 \pm 0.79 \quad (\text{proton anchor, CODATA-2022 } Q_\beta) $$

The earlier value $-2.0693$ (proton) and $-2.0202$ (muon) used the AME-2020 direct $Q_\beta$; on the live CODATA-2022 derived $Q_\beta$ the extraction gives $-1.7605$ (proton) and $-1.7110$ (muon), with propagated $\sigma(c_3) \approx 0.79$.

The canonical $q = 1$ shadow of this quantity is $J_{\text{Hopf}}(1) = -2$ (with Hopf shadow $C_{\mathrm{Hopf}}(2) = -2$). The gap between $c_3^{\text{emp}}$ and $-2$ is $\approx 0.24$, i.e. about $0.3\sigma$ at the proton anchor, so on the current dataset $-2$ is statistically indistinguishable from the extraction; the question below is whether any continuum-geometric description is supported. (Combinatorial constraints proposed over $S_5$ cells did not survive scrutiny.)

## The Continuum Limit Kashaev Integral

By transitioning to the full continuous Faddeev non-compact integration $\Phi_b(z)$ over the analytic contour $\mathbb{R} + i\delta$, the operator expansion is replaced entirely by the thermodynamic saddle point of the continuum potential. 

For the ground-state $4_1$ (figure-eight pion) topology, the non-compact potential transforms exactly into the imaginary part of the quantum dilogarithm:
$$ V(\theta) = \text{Im}(\text{Li}_2(e^{i\theta})) $$

## The Saddle Point Construction

The critical saddle point of the continuous action sits at $\theta = \pi/3$, where the potential evaluates to the volume of a regular ideal tetrahedron ($V(\pi/3) \approx 1.01494$) and the two-tetrahedron gluing of the $4_1$ complement gives the total macroscopic physical action $\text{Vol}(4_1) \approx 2.02988$; the saddle derivation is carried out once in [the dilog saddle regime](#rem:dilog-saddle-regime).

## The asymptotic bound (scope-limited)

The full non-perturbative Kashaev invariant (calculated via high-precision Borel–Padé extrapolation across $N \in [1000, 2050]$) pins the topological action of the geometric envelope:
$$ A = \frac{\text{Vol}(4_1)}{\pi} \approx 0.6461318 $$

The candidate identification
$$ c_3 \xrightarrow{N \to \infty} -\text{Vol}(4_1) \approx -2.02988 $$
is **scope-limited, not exact**: $-\text{Vol}(4_1)$ is anchor-blind and differs from the measured $c_3$ by $+15.3\%$ at the proton anchor and $+18.6\%$ at the muon anchor ($\approx 0.34\sigma$ and $0.40\sigma$ with $\sigma(c_3)\approx 0.79$), while $c_3$ itself swings $2.89\%$ across anchors (muon $-1.7110$, proton $-1.7605$). At this resolution the data neither support nor exclude the identification; the earlier near-match claims (muon $0.48\%$, and the precision-ladder form $-\text{Vol}(4_1)+u-(10/3)u^2$) were properties of the AME-2020 $Q_\beta$ and are withdrawn.

What stands is the hyperbolic geometry: $\text{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$, with the Lobachevsky saddle at $\theta = \pi/3$, supplies the geometric envelope that anchor-sensitive corrections (the precision ladder) refine — not a rigorous continuum evaluation of $c_3$.

Every $c_3$ figure quoted above was extracted using the half-argument phase weight $z = \sqrt{q}/(q+1)$ on the retired $z = 1$ base. Under the canonical Markov parameter $z = q^3/(q^2+1)$, the $\mathfrak{Q}_\beta$ precision ladder has not been re-derived; the figures are scoped to that extraction rather than altered. The hyperbolic geometry — $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$, with the saddle at $\theta = \pi/3$ — is independent of $z$ and is unaffected.
