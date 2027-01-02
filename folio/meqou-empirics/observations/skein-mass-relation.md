The Jones polynomial obeys the Hecke skein relation,
$\sigma_i - \sigma_i^{-1} = (q - q^{-1})$, read as

$$
J(L_+) - J(L_-) = (q - q^{-1})\,J(L_0)
$$

up to the framing and normalisation of the Markov trace. The single-level mass
$\mathfrak{m} = \mathrm{tr}_M(\rho(\cdot))$ is a linear functional on the Hecke
algebra, so it obeys the same relation on braids with a fixed number of strands:

$$
\mathfrak{m}(L_+) - \mathfrak{m}(L_-) = (q - q^{-1})\,\mathfrak{m}(L_0).
$$

Its absolute value, the number compared with a measured mass, satisfies only the
inequality
$\bigl||\mathfrak{m}(L_+)| - |\mathfrak{m}(L_-)|\bigr| \le |q - q^{-1}|\,|\mathfrak{m}(L_0)|$.

A mass proportional to hyperbolic volume obeys no skein relation. This is
[the no-skein proposition](#meqou-geometry-and-mass:prop:hyperbolic-volume-no-linear-skein-relation), whose counterexample is
one crossing of the figure-eight knot $4_1$, where the crossing change and the
smoothing (the unknot and the Hopf link) have hyperbolic volume $0$ while $4_1$ does not.

Evaluating the lepton mass ratio $m_{\mu}/m_{e}$ determines the local :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$:

$$
\frac{m_{\mu}}{m_{e}} \;\stackrel{\text{LO}}{=}\; \frac{\mathrm{Vol}(4_1)}{\hbar_q^2}
  \approx \frac{{{ qou.computations.q-pinning-50-digit.calibration_inputs.Vol_4_1_str | precision: 6 }}}{(1 - q^{-1})^2},
\qquad 206.7683 \implies q \approx 1.10998.
$$

This relation is the second calibration: it is the equation solved for $q_0$, so it holds by construction and is not a derived mass ratio. Under the three-strand lepton assignment the muon is the closure of $\sigma_0^4\sigma_1^{-1}$, the torus link $T(2,4)$, and $4_1$ is the neutral word; no result in this paper derives the relation. The two closures are different links, so $\mathrm{Vol}(4_1)$ is not the volume of the muon's own closure; $T(2,4)$ is a torus link, of hyperbolic volume $0$.
