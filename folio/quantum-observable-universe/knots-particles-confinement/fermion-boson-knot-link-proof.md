**Proof sketch.** Only the component count $\gcd(2, n)$ is established below. The link between component count and the non-zero-weight projection $\mathrm{wt}_{\neq 0}$ is asserted: for $n$ odd the non-vanishing of $\mathrm{wt}_{\neq 0}(\alpha)$ is not derived, and for $n$ even the cancellation uses the antiparallel orientation fixed in the statement together with the assumption that the torus weight of a two-component configuration is the sum of the weights of its components. The spin statements are likewise asserted rather than derived.

The torus knot $T(2,n)$ on :refterm[Bring's surface]{#brings-surface} wraps $2$ times around the meridian and $n$ times around the longitude. The number of connected components is $\gcd(2, n)$.

**Case $n$ odd** ($\gcd(2,n) = 1$): $T(2,n)$ is a knot with one connected component. This single component winds around the Reeb direction with nonzero winding number. Since the [categorical Reeb generator](#def:categorical-reeb) $\xi$ generates the action of the maximal torus $T$, a winding number around the Reeb direction is a torus weight, and in the :refterm[weight decomposition]{#weight-decomposition} the projection $\mathrm{wt}_{\neq 0}$ detects it: $\mathrm{wt}_{\neq 0}(\alpha) \neq 0$. The particle is a **fermion**.

**Case $n$ even** ($\gcd(2,n) = 2$): $T(2,n)$ is a link with two connected components. Each component winds $1$ time around the meridian and $n/2$ times around the longitude. With the antiparallel orientation of the statement the two components possess **opposite winding**: one winds $+1$ and the other $-1$ around the Reeb direction. They are related by the fiber adjoint involution. Their torus weights cancel, $(+1) + (-1) = 0$, so the configuration has total weight zero: it is $T$-invariant and its non-zero-weight component vanishes, $\alpha_{\neq 0} = 0$. The particle is a **boson**.

**The T(2,n) particle table.**
See [Table](#tbl:fermion-boson-knot-link-table-data).

**Spin--statistics from topology.**
The spin--statistics theorem (fermions have half-integer spin, bosons have integer spin) becomes a topological statement:

- **Half-integer spin**: A knot (1 component) requires a $4\pi$ rotation to return to its original configuration. The single strand winds through the Reeb flow with an odd winding number. The monodromy of the fiber adjoint involution has order $2$.
- **Integer spin**: A link (2 components) returns to its original configuration after a $2\pi$ rotation. The two strands can be exchanged by the fiber adjoint involution without altering the :refterm[link type]{#link-type}.

$\square$
