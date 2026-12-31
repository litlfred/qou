*The categorical mass of the vortex $\varrho$ is:*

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

The descended piece evaluates the basic topological trace. The :refterm[brane]{#meqou-annexes:brane} tower resolves the computational cost of the braid diagram. The Frobenius co-Casimir accounts for the :refterm[aether]{#meqou-annexes:aether}'s universal algebra representation overhead.

The terms $-\mathrm{Li}_2^q(-|\hat V_i|)$ contain an absolute value, so they are archimedean. The tower is [not invariant under conjugation or the Markov moves](#ident:mass-endomorphism-tower).

**Comparison with measurement.** For the proton the formula falls far short of the measured mass. Evaluated on the full-channel volumes, together with the chirality and cyclotomic terms of the [six-term mass expression](#def:six-term-mass-expression), it gives $\mathfrak{m}(\varrho_{\mathfrak{p}})/m_e \approx 17.626$, against $m_{\mathfrak{p}}/m_e \approx 1836.15$ \cite{codata2022}: a factor of about $104$. The mass used in the paper is the closed braid trace, with no geometric factor ([the braid trace is never zero](#meqou-geometry-and-mass:prop:braid-trace-never-zero)); the formula above is a separate conjecture and is not that mass.
