*This definition records a choice of the model, not a derived statement. It defines a family of inter-nucleon crossing weights with free colour-pair weights $W_{c_1c_2}$; production uses only its uniform-flavor projection.* The inter-nucleon Hecke channel assignment for the :refterm[atomic braid]{#atomic-braid} word is currently realised as the uniform-flavor map $\mathrm{pp} \mapsto \sigma$, $\mathrm{nn} \mapsto \sigma^{-1}$, $\mathrm{pn} \mapsto \sigma_{\mathrm{avg}} = (\sigma + \sigma^{-1})/2$, the trace-averaged weight of one crossing $\sigma^{\pm 1}$. The *color-tube weighted* assignment below refines it.

**Setup**

Each nucleon carries 3 quark color sheets. The nucleon type fixes the quark-flavor content:

- **proton** (uud): color sheets $(\mu_u, \mu_u, \mu_d)$
- **neutron** (udd): color sheets $(\mu_u, \mu_d, \mu_d)$

The atomic braid word places one inter-nucleon crossing $\sigma^{\pm 1}$ at every position $3k + 2$ for each adjacent nucleon pair $k, k+1$ with $k = 0, \ldots, A - 2$. This gives $A - 1$ inter-nucleon arcs total (matching [Canonical-braid interface composition $(n_{pp}, n_{pn}, n_{nn})$ for atom $(Z, N)$ in pppnnn ordering](#def:canonical-braid-interface-composition)). The current production assignment weights each such crossing by a single element of the Hecke algebra $H_{3A}(q)$—$\sigma$ for pp, $\sigma^{-1}$ for nn, and for pn the trace-averaged weight $\sigma_{\mathrm{avg}}$ of its crossing $\sigma^{\pm 1}$, the average over the two crossing signs—regardless of which flavor triple across the three color sheets pairs across the inter-nucleon arc.

**Colour-tube weighted assignment.** For each inter-nucleon arc with nucleon-pair flavor triples $(F_1, F_2) \in \{u, d\}^3 \times \{u, d\}^3$ across the three color sheets, the canonical Hecke generator is the color-sheet-weighted sum

$$
  \sigma^{(F_1, F_2)}_{\text{int}}
  \;=\;
  \sum_{(c_1, c_2) \in \{r, g, b\}^2}
    W_{c_1 c_2}(F_1, F_2) \cdot \sigma^{\epsilon(c_1, c_2, F_1, F_2)}
$$

where:

- $W_{c_1 c_2}(F_1, F_2) \in \mathbb{Q}_{\geq 0}$ is a color-sheet pair weight, **normalised to** $\sum_{c_1, c_2} W_{c_1 c_2} = 1$ for each $(F_1, F_2)$ flavor pair (so the refined generator is a categorical average over the 9 color-sheet pairs).
- $\epsilon(c_1, c_2, F_1, F_2) \in \{+1, -1, 0\}$ is the chirality sign for the color-sheet pair $(c_1, c_2)$ given the flavor triples $(F_1, F_2)$. It is $+1$ when the flavor at $c_1$ in $F_1$ equals the flavor at $c_2$ in $F_2$ (matter–matter). It is $-1$ when they are flavor-conjugate (matter–antimatter). It is $0$ for mixed-flavor pn pairs that average to $\sigma_{\mathrm{avg}}$.

**Uniform-flavor projection.** Setting $W_{c_1 c_2} = 1/9$ uniformly and collapsing $\epsilon$ to its flavor-only majority sign recovers the current production assignment.

Whatever the weights, the refined generator lies on a single line in the Hecke algebra: [the collapse proposition](#meqou-geometry-and-mass:prop:colour-weighted-channel-collapse) shows that it equals $\sigma - w h$ with $w = W_- + \tfrac12 W_0$, where $W_\pm$ and $W_0$ are the total weights of the colour pairs with $\epsilon = \pm 1$ and $\epsilon = 0$. The nine weights therefore enter the Hecke algebra only through $w(F_1, F_2)$, and what the definition leaves open is the value of that one scalar for each flavor pair.

A reading of where the weights would come from, and the evidence discussed for it, is in [the colour-tube reading](#rem:inter-nucleon-channel-color-tube-reading).
