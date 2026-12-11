*Let $\tau_{\text{arch}} = \pi_\infty \circ \tau$ be the archimedean
realization functor of the QOU :refterm[aether]{#aether}
([archimedean realization functor](#def:archimedean-realization-functor)),
acting on motivic inputs assembled from braid / knot data, and let*

$$
  D(z) \;:=\; \mathrm{Im}\,\mathrm{Li}_2(z) + \log|z|\,\arg(1-z)
$$

*be the **Bloch-Wigner dilogarithm** on $\mathbb{C} \setminus \{0,1\}$. Assume:*

- *(L) the archimedean limit of [the dilogarithm limit conjecture](#conj:dilogarithm-archimedean-limit): $\lim_{q \to 1}\tau_{\text{arch}}(\Phi_q(z)) = \tau_{\text{arch}}([z])$ for every shape parameter $z \in \mathbb{C} \setminus \{0,1\}$;*
- *(C1) the aether's mass-formula state sum is pentagon-coherent:
   $\tau_{\text{arch}}$ is a real-valued homomorphism on the Bloch group $B(\mathbb{C})$
   whose values $f(z) = \tau_{\text{arch}}([z])$ on the symbols are continuous on
   $\mathbb{C} \setminus \{0,1\}$ and have the two Bloch-Wigner symmetries
   $f(1/z) = -f(z)$ and $f(\bar z) = -f(z)$. This is the structural content
   provided by the cosimplicial / :refterm[Yekutieli triple]{#yekutieli-triple} machinery
   ([Cosimplicial crossed groupoid](#prop:cosimplicial-crossed-groupoid)).*

*Then $\tau_{\text{arch}}$ is a real multiple $c\,D$ of the Bloch-Wigner dilogarithm on $\mathbb{C} \setminus \{0,1\}$, and the requirement*

$$
  \lim_{q \to 1}\;\tau_{\text{arch}}\bigl(\Phi_q(z)\bigr) \;=\; D(z)
$$

*fixes $c = 1$, so $\tau_{\text{arch}} = D$ on $\mathbb{C} \setminus \{0,1\}$.*

The uniqueness rests on the Bloch-Suslin rigidity theorem \cite{suslin1991, bloch2000}, written (C2): every continuous real-valued function on $\mathbb{C} \setminus \{0,1\}$ with the two Bloch-Wigner symmetries that satisfies the five-term relation, in Suslin's orientation,

$$
  D(x) - D(y) + D\!\left(\tfrac{y}{x}\right)
  - D\!\left(\tfrac{1-x^{-1}}{1-y^{-1}}\right)
  + D\!\left(\tfrac{1-x}{1-y}\right) \;=\; 0,
$$

is a constant real multiple of $D$. (C2) is a theorem, not a hypothesis of the proposition; only (L) and (C1) are assumed.
