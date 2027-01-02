**A single trace object**

The embeddable strand counts give a single trace algebra $H_2(q) \oplus H_3(q)$ carrying $2+3=5$ irreducible representations ([Cohomological embedding: torus knot representations exhaust $H^1(\Sigma_g)$](#prop:cohomological-embedding)). These match Bring's five homogeneous coordinates, partitioned into the two pair coordinates and the three color coordinates ([`brings-qou-4tuple`](../q-geometry/brings-qou-4tuple.md)). Color content is recorded in $H_3(q)$, where the generators $\sigma_0, \sigma_1$ serve as the color axes ([`knot-basis-color-content`](../../meqou-standard-model/particles-defined/knot-basis-color-content.md)). Color therefore provides a grading on the trace algebra itself, rather than a separate object.

The aether symmetry $S_5$ acts on all five coordinates. Its block-diagonal subgroup $S_2 \times S_3$ permutes the pair coordinates and the color coordinates separately. The $S_3$ permutes the three color sheets while preserving the pair coordinates ([`color-sector-coords`](../brings-surface/color-sector-coords.md), [Chirality and trefoil subgroups](#rem:chirality-trefoil)). The $S_2$ permutes the two pair coordinates while preserving color. Parts (1) and (2) make this precise. The product embeds faithfully, and each factor fixes the opposing sector pointwise. Color and the pair coordinates function as independent coordinates on a single object. They couple only through $S_5$ elements outside $S_2 \times S_3$, which rotate pair indices into color indices.

**Discreteness**

Part (3) enforces rigidity on the continuous sector. The connected group $\mathbb{R}$ is divisible, so any homomorphism to a finite group $G$ vanishes. For each $x$, $f(x) = f\big(|G| \cdot \tfrac{x}{|G|}\big) = |G| \cdot f(\tfrac{x}{|G|}) = 0$, because $|G| \cdot g = 0$ for every $g \in G$. A continuous winding parameter cannot carry a finite-group (e.g. $\mu_5$) character. Physically, this means that the continuous trace phase does not constitute the discrete color charge ([Mass is the modulus, electromagnetism the phase, color the $S_3$ grading of one trace](#rem:mass-modulus-em-phase-color-grading)).

**Scope**

The construction is generic. The embedding and divisibility arguments use only combinatorial data and no archimedean input.
