*The categorical mass of the vortex $\varrho$ is exactly:*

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
