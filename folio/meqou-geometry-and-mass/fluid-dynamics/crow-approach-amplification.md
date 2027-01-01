The two-regime collision model of [the Biot–Savart approach](#rem:townsend-biot-savart-strain) and [the hyperbolic-overlap saturation](#rem:hyperbolic-overlap-saturation) treats the anti-parallel pair as two-dimensional. The primary three-dimensional mechanism outside that planar reduction is the Crow instability \cite{crow1970,saffman1992}: sinusoidal symmetric-mode transverse displacements of an anti-parallel filament pair at separation $d$, core radius $a$, and dimensionless axial wavenumber $\beta = k d$ grow at rate $\sigma(\beta) = s(\beta)\,\Gamma/(2\pi d^2)$, governed by the dispersion relation

$$
  s(\beta)^2
  \;=\;
  \bigl(1 - \psi(\beta) + \beta^2\,\varpi(\beta\delta/d)\bigr)\,
  \bigl(1 + \chi(\beta) - \beta^2\,\varpi(\beta\delta/d)\bigr),
$$

where $\chi(\beta) = \beta K_1(\beta)$ and $\psi(\beta) = \beta^2 K_0(\beta) + \beta K_1(\beta)$ are the modified-Bessel mutual-induction kernels and $\varpi(\eta) = (\cos\eta - 1)/(2\eta^2) + \sin\eta/(2\eta) - \mathrm{Ci}(\eta)/2$ is the self-induction cutoff integral at Rankine-matched cutoff $\delta/a = \tfrac{1}{2}e^{1/4} \approx 0.642$. At core-to-separation ratio $a/d = 0.1$, the unstable band peaks at $\beta^* \approx 0.738$ ($\lambda^* \approx 8.51\,d$) with dimensionless growth rate $s^* \approx 0.827$ (and $s^* \approx 0.806$ at $a/d = 0.2$) in an eigenmode plane inclined at $\theta^* \approx 47.7^\circ$.

Along the phase-1 approach $d^2(t) = d_0^2 - (\Gamma/\pi)\,t$, holding $s^*$ constant integrates the accumulated perturbation growth up to the overlap engagement $d^2_{\mathrm{ov}}$ in closed form:

$$
  N_e \;=\; \int_0^{t_{\mathrm{ov}}} \sigma \, dt
      \;=\; \frac{s^*}{2}\,\ln\!\frac{d_0^2}{d^2_{\mathrm{ov}}}.
$$

The [Townsend equation](#rem:townsend-biot-savart-strain) without viscosity, $V_1' = 2\alpha V_1$ with $\alpha = \Gamma/(2\pi d^2)$, keeps the product $V_1 d^2$ constant during this phase. So the cores overlap, $V_1 = d^2$, at the circulation-independent strain-race engagement $d^2_{\mathrm{ov}} = d_0^2\,(V_{1,0}/d_0^2)^{1/2}$, and the total linear amplification is the power law

$$
  A \;=\; e^{N_e} \;=\; \left(\frac{d_0^2}{V_{1,0}}\right)^{s^*/4}
  \;\approx\; \left(\frac{d_0^2}{V_{1,0}}\right)^{0.21}.
$$

These formulas bear directly on the two-dimensional reduction of the collision model. Because the e-fold count is logarithmic in the core ratio, linear theory produces no finite-time three-dimensional runaway during the approach: the perturbation amplification remains finite for every positive core volume. Viscosity tightens the bound uniformly. When the Lamb--Oseen viscous core-growth engagement $d^2_{\mathrm{visc}} = (4\nu d_0^2 + (\Gamma/\pi)a_0^2)/(\Gamma/\pi + 4\nu)$ precedes the strain-race engagement, the separation-shrinkage ratio $d_0^2/d^2_{\mathrm{ov}}$ is bounded above by $1 + \Gamma/(4\pi\nu)$ for every core ratio, capping the amplification at $(1 + \Gamma/(4\pi\nu))^{s^*/2}$ (numerically $A \approx 5.79$ at $s^* = 0.8$ and $A \approx 6.14$ at $s^* = 0.827$ for $\Gamma = 1$, $\nu = 10^{-3}$, independent of $V_{1,0}/d_0^2$ below $10^{-4}$). Bounded linear amplification does not decide the fate of perturbations that enter the overlap regime at finite amplitude: the nonlinear stage of the Crow instability drives vortex reconnection, a topology-changing process outside the two-regime model. Escaping the planar regularisation picture in three dimensions therefore requires either finite-amplitude initial seeds or nonlinear reconnection; the linear Crow stage degrades the two-dimensional reduction only algebraically in the core ratio.

**Relation to the Levi degeneracy conjecture.** The Crow mode bends the filaments, and filament curvature governs the direction geometry addressed in [the Levi degeneracy conjecture](#conj:levi-degeneracy). That conjecture records the necessary condition for blow-up that the vorticity line field lose $\tfrac{1}{2}$-Hölder control on the high-vorticity set. A straight anti-parallel pair has constant filament direction and satisfies that control automatically. Bounded linear amplification yields bounded filament bending from any fixed seed up to the overlap separation, so linear Crow growth alone does not generate the required loss of Hölder regularity; whether the nonlinear reconnection stage can do so remains open.
