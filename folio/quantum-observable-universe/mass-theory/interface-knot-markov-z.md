*Let $\mathcal{B}_K \in H_{3A}(q)$ be the canonical :refterm[atomic braid]{#atomic-braid} for atom $K$. Let $\mathcal{B}_K^{\mathrm{vac}}$ be the disjoint Hecke product of its constituent nucleons. The interface knot $\bowtie_K$ connects the blocks: $\mathcal{B}_K = b_1\,\varepsilon_1\,b_2 \cdots \varepsilon_{A-1}\,b_A$, where $b_i$ is the word of the $i$-th nucleon on its own block of consecutive strands and each $\varepsilon_i = \sigma_{g_i}^{\pm 1}$ is a single generator joining blocks $i$ and $i+1$.*

*The Markov trace ratio identically satisfies:*

$$
  \boxed{\;
    \frac{\mathrm{tr}_M(\mathcal{B}_K)}{\mathrm{tr}_M(\mathcal{B}_K^{\mathrm{vac}})}
    \;=\; z(q)^{p_+(K)} \cdot \bigl(z(q) - h(q)\bigr)^{p_-(K)}
  \;}
$$

*where $z(q) = q^3/(q^2+1)$ is the Markov parameter, $h(q)$ is the Hecke skein parameter, and $p_+$ / $p_-$ count the positive / negative interface generators.*

This exact factorisation governs atomic assembly. Adding a :refterm[proton]{#categorical-proton} inserts a positive interface, scaling the trace by $z$. Adding a :refterm[neutron]{#categorical-neutron} after a proton also inserts a positive interface. Adding a neutron to an existing neutron inserts a negative interface, scaling the trace by $z-h$. 

The structural interface identity completely determines the trace scaling. The empirical single-block extraction correction operates independently at a different structural level.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real-analytic constructs. Any generic categorical identities remain valid over an abstract coefficient ring.
