**Conditional on the pentagon coherence (C1).** The Bloch-Suslin pentagon-uniqueness (C2) [`suslin1991`] is a theorem, used here as proved.
*Let $\tau_{\text{arch}} = \pi_\infty \circ \tau$ be the archimedean
realization functor of the QOU :refterm[aether]{#meqou-annexes:aether}
([archimedean realization functor](#def:archimedean-realization-functor)),
acting on motivic inputs assembled from braid / knot data. Under
hypotheses (C1)–(C2) below, $\tau_{\text{arch}}$ is uniquely
determined, up to a single multiplicative real scalar, by the
requirement that*

$$
  \lim_{q \to 1}\;\tau_{\text{arch}}\bigl(\Phi_q(z)\bigr)
  \;=\;
  D(z)
  \;:=\;
  \mathrm{Im}\,\mathrm{Li}_2(z) + \log|z|\,\arg(1-z)
$$

*equal the **Bloch-Wigner dilogarithm** on every shape parameter
$z \in \mathbb{C} \setminus \{0,1\}$, where:*

- *(C1) The aether's mass-formula state sum is pentagon-coherent:
   $\tau_{\text{arch}}$ is a continuous, antisymmetric, real-valued
   functional on $B(\mathbb{C})$, so that $f(z)=\tau_{\text{arch}}([z])$ is continuous on $\mathbb{C}\setminus\{0,1\}$, satisfies $f(z^{-1})=-f(z)$ and $f(\bar z)=-f(z)$, and satisfies the five-term relation below — the structural content provided by
   the cosimplicial / :refterm[Yekutieli triple]{#meqou-foundations:yekutieli-triple} machinery
   ([Cosimplicial crossed groupoid](#meqou-foundations:conj:cosimplicial-crossed-groupoid))
   together with the [archimedean limit](#meqou-geometry-and-mass:thm:q-pochhammer-dilogarithm-limit).*
- *(C2) Bloch-Suslin pentagon-uniqueness [`suslin1991`,
   `bloch2000`]: any continuous antisymmetric pentagon-coherent
   real-valued function on $\mathbb{C} \setminus \{0,1\}$ is a
   constant scalar multiple of the Bloch-Wigner dilogarithm $D$.*

*The uniqueness reduces to the Bloch-Suslin pentagon
characterisation: $D$ is the unique (up to a real scalar)
continuous, antisymmetric, real-valued function on
$\mathbb{C} \setminus \{0,1\}$ satisfying the 5-term pentagon
identity*

$$
  D(x) - D(y) + D\!\left(\tfrac{y}{x}\right)
  - D\!\left(\tfrac{1-x^{-1}}{1-y^{-1}}\right)
  + D\!\left(\tfrac{1-x}{1-y}\right) \;=\; 0
$$

(Suslin's orientation \cite{suslin1991}. The order of the last two arguments matters: with them swapped the relation fails for $D$, for example at $x=0.3+0.7i$, $y=-0.4+0.2i$.)

> **Proposition (conditional on (C1)).**
> The archimedean limit is a theorem, and so is the Bloch-Suslin rigidity (C2): it is the Lean instance `QOU.Archimedean.blochSuslinRigidity_blochD` for the Bloch-Wigner function. Pentagon coherence (C1) is the one hypothesis. It rests on the open [cosimplicial crossed groupoid](#meqou-foundations:conj:cosimplicial-crossed-groupoid) conjecture, so the statement is a conditional proposition.
