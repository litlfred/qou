For a particle $\varrho$ with canonical braid word $T_w$ at :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0$, the **six-term mass expression** $\mathfrak{m}_6(\varrho)$ is the sum of six terms:

$$
\begin{aligned}
  \mathfrak{m}_6(\varrho)
  \;=\;&
  \underbrace{|\mathrm{tr}_M(T_w)|}_{\text{Term 1}}
  \;+\;
  \underbrace{\Bigl(-\sum_{i=0}^{n-2} \mathrm{Li}_2^q(-|\hat V_i^{\mathrm{full}}|)\Bigr)}_{\text{Term 2}}
  \;+\;
  \underbrace{\Bigl(-z^2 \sum_{i < j} \mathrm{Li}_2^q(-|\hat V_i^{\mathrm{full}} \hat V_j^{\mathrm{full}}|)\Bigr)}_{\text{Term 3}}
  \\[2pt]
  &+\;
  \underbrace{m_e \cdot \tau(C_{\dim_q})}_{\text{Term 4}}
  \;+\;
  \underbrace{a_K \cdot \mathcal{C}_K}_{\text{Term 5}}
  \;+\;
  \underbrace{\sum_{\ell \geq 2} \frac{\mathrm{Res}_{q = \zeta_\ell}[\cdot]}{q_0 - \zeta_\ell}}_{\text{Term 6}}.
\end{aligned}
$$

Here $\mathrm{Li}_2^q$ is the [symmetric q-dilogarithm](#meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation). Term 1 carries the core topological invariant. Terms 2 and 3 evaluate the specific knot's processing cost on the :refterm[aether]{#meqou-annexes:aether}. Term 4 captures the universal vacuum representation overhead. Term 5 measures the chirality of the knot, separating particles from antiparticles. Term 6 adds the higher-stratum cyclotomic poles.
