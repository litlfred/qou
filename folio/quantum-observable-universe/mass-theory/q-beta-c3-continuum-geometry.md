The third topological mass gap observable $c_3$ was initially measured via empirical extrapolation of the $N=3$ operator-valued calculations across the $Q_\beta$ manifold, resulting in a near-match physical measurement of:
$$ c_3^{\text{emp}} \approx -1.7605 \pm 0.79 \quad (\text{proton anchor, CODATA-2022 } Q_\beta) $$

The earlier value $-2.0693$ (proton) and $-2.0202$ (muon) used the AME-2020 direct $Q_\beta$; on the live CODATA-2022 derived $Q_\beta$ the extraction gives $-1.7605$ (proton) and $-1.7110$ (muon), with propagated $\sigma(c_3) \approx 0.79$.

**What $c_3$ is, in plain words.** $c_3$ is a pure number with no unit. The model builds the neutron decay energy $Q_\beta$ in steps: a base value $Q_N2 \approx 0.78365\ \mathrm{MeV}$, then a small correction for each next rung of a ladder. The ladder is measured in powers of a tiny number $u \approx 0.0085$ (also unit-free), so rung $k$ changes the answer by a fraction $c_k u^k$. Rung 3 is the first one the model does not fix by itself, and $c_3$ is the leftover: $c_3 = (Q_{\beta}^{\mathrm{meas}}/Q_{N2} - 1)/u^3$. Here $Q_{\beta}^{\mathrm{meas}} = 0.78233356\ \mathrm{MeV}$ is the measured neutron decay energy. The measured value sits about one part in a million away from $Q_{N2}$ (a relative gap of $c_3 u^3 \approx -1.1\times10^{-6}$), and dividing by $u^3 \approx 6.2\times10^{-7}$ turns that tiny gap into a number of order one. Read $c_3$ as "how many $u^3$-sized steps the measurement is away from the base value".

**What $-1.7605$ and $-1.7110$ mean.** They are the same measurement read through two choices of the model's one dimensionless parameter $q_0$: pinned on the proton-to-electron mass ratio ($-1.7605$) or on the muon-to-electron mass ratio ($-1.7110$). The two pins differ by about 11.6 parts per billion in $q_0$; the ladder divides by $u^3$, so that small difference becomes a shift of $0.049$ in $c_3$. It is not a physical difference between a proton and a muon.

**What $\sigma(c_3) \approx 0.79$ means.** It is the one-standard-deviation uncertainty of $c_3$ coming from the measured $Q_\beta$ alone: $\sigma(Q_\beta) = 3.8\times10^{-7}\ \mathrm{MeV}$ (0.38 eV, a relative $4.9\times10^{-7}$), divided by $Q_{N2}\,u^3$. The size is large because $u^3$ is tiny: a part-in-ten-million uncertainty on the energy becomes an uncertainty of order one on $c_3$. Both values above are therefore within about $2.2\sigma$ of zero and within $0.4\sigma$ of each other.

**What changed from the AME-2020 value.** The earlier extraction used the neutron decay energy from the AME-2020 evaluation. The current one uses the CODATA-2022 value. The two inputs differ by about $1.5\times10^{-7}\ \mathrm{MeV}$ (0.15 eV), less than half of $\sigma(Q_\beta)$, yet the slope $dc_3/dQ_\beta = 1/(Q_{N2}u^3) \approx 2.07\times10^{6}\ \mathrm{MeV}^{-1}$ turns it into the shift from $-2.0693$ to $-1.7605$ (a change of $0.31$, about $0.4\sigma$). The shift is an input update, not new physics.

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
