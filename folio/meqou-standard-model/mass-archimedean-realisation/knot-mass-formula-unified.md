*This conjecture proposes that the categorical mass of the vortex $\varrho$ takes the form:*

$$
  \boxed{
    \mathfrak{m}(\varrho)
    \;=\;
    \underbrace{\bigl|\mathrm{tr}_M(T_w)\bigr|}_{\text{descended}}
    \;-\;
    \underbrace{\Bigl(\sum_{i=0}^{n-2} \mathrm{Li}_2^q\bigl(-|\hat V_i^{\mathrm{full}}|\bigr)
               + z^2 \sum_{0 \leq i < j \leq n-2}
                  \mathrm{Li}_2^q\bigl(-|\hat V_i^{\mathrm{full}} \hat V_j^{\mathrm{full}}|\bigr)\Bigr)}_{\text{brane tower}}
    \;+\;
    \underbrace{m_e \cdot \mathrm{tr}_M\bigl(C_{\dim_q}^{H_n(R, q)}\bigr)}_{\text{Frobenius co-Casimir}}
  }
$$

*where $\mathrm{Li}_2^q(z)$ is the symmetric q-dilogarithm. This integrates the Briggs–Klein expansion over each resolved defect.*

The descended term evaluates the base Markov trace. The :refterm[brane]{#meqou-annexes:brane} tower sums the single-generator and pairwise $q$-dilogarithm contributions of the braid diagram, and the Frobenius co-Casimir term adds the $m_e$-scaled trace of $C_{\dim_q}^{H_n(R, q)}$ over the :refterm[aether]{#meqou-annexes:aether} algebra.

The terms $-\mathrm{Li}_2^q(-|\hat V_i|)$ contain an absolute value, so they are archimedean. The tower is [not invariant under conjugation or the Markov moves](#ident:mass-endomorphism-tower).

**Comparison with measurement.** For the proton the formula falls far short of the measured mass. Evaluated on the full-channel volumes, its three terms give $\mathfrak{m}(\varrho_{\mathfrak{p}})/m_e \approx 4.64$, against $m_{\mathfrak{p}}/m_e \approx 1836.15$ \cite{codata2022}: too small by a factor of about $396$. The mass used in the paper is the closed braid trace, with no geometric factor ([the braid trace is never zero](#meqou-geometry-and-mass:prop:braid-trace-never-zero)); the formula above is a separate conjecture and is not that mass.
