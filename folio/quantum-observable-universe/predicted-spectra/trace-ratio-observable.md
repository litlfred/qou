The Markov trace of the nuclear braid is a link invariant that grows exponentially with $A$ ([Markov trace factorization](#thm:markov-trace-factorization)). The physical observable — the transition matrix element $|\mathcal{M}_q|^2$ — is the ratio of parent and daughter traces, where the exponential growth cancels.

*Take as a modelling postulate that the beta-decay matrix element squared is proportional to the ratio of Markov-traced generator volumes:*

$$
  |\mathcal{M}_q|^2
   \propto 
  \prod_{i=0}^{p}
  \left|
    \frac{\hat{V}_i^{\mathrm{par}}}{\hat{V}_i^{\mathrm{dau}}}
  \right|^2
$$

*where $\hat{V}_i = z \cdot a_i + b_i$ is the Markov-traced generator volume at $\sigma_i$. The product runs only over generators $i \leq p$ (those affected by the conversion of nucleon $p$ from :refterm[neutron]{#categorical-neutron} to :refterm[proton]{#categorical-proton}). Generators $i > p$ cancel exactly between parent and daughter, which is the part of the statement that follows from the trace factorisation; the identification with $|\mathcal{M}_q|^2$ is the postulate.*

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs — real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the :refterm[aether deformation parameter]{#aether-parameter} $q_0$. Any generic categorical / $q$-deformation identities it draws on remain valid over an abstract coefficient ring; only their archimedean realization is specialized here.
