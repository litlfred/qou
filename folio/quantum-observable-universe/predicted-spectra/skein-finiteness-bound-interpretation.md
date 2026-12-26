The number of stable nuclear configurations at a given :refterm[aether deformation parameter]{#aether-parameter} $q$ is finite. The stability boundary precisely traces the zero locus of the Skein polynomial $P_{\mathcal{N}(p,n)}(q)$.

**The nuclear chart lattice**

The set of stable configurations forms a finite lattice in the $(p, n)$ plane:

$$
  \mathcal{L}(q)
  = 
  \bigl\{
    (p, n) \in \mathbb{N}^2 :
    P_{\mathcal{N}(p,n)}(q) > 0
  \bigr\}
$$

Three boundaries constrain this lattice:
- The beta-stability line $p^*(A)$ ([beta stability](#prop:beta-stability)). This defines the minimum-energy proton count at each $A$.
- The Skein polynomial zero $P(q) = 0$. This defines the drip line where the Skein polynomial changes sign.
- The shell closures ([shell closure](#prop:shell-closure-normal-form)). These are read as islands of enhanced stability; the palindromic word-length histogram has been computed at $A = 4$ and $A = 6$.

The lattice $\mathcal{L}(q)$ at $q = q_0$ reproduces the experimental nuclear chart. Stable isotopes cluster tightly along the valley of stability. They are anchored by magic-number shell closures at $N, Z \in \{2, 8, 20, 28, 50, 82, 126\}$.

**Particle finiteness**

The identical argument restricts elementary particles. A knot $K$ on the Bring surface ($\chi = -6$, genus $4$) must satisfy two conditions:

1. **Embeddability**: The torus knot $T_{m,n}$ embeds in genus $g$ only if $(m-1)(n-1)/2 \leq g$. For $g = 4$, this forces $(m-1)(n-1) \leq 8$.
2. **Positive Skein polynomial**: Necessarily $P_K(q) > 0$ at the physical $q$.

The embeddability constraint immediately produces a finite list of allowed torus knots: $T_{2,3}$, $T_{2,5}$, $T_{2,7}$, $T_{2,9}$, $T_{3,4}$, $T_{3,5}$. No other torus knot fits on the Bring surface. In the two-strand torus-knot model this list supplied the leptons and force carriers; for the three-strand [electron](#def:electron-knot) $\sigma_0\sigma_1\sigma_0$ the closure is the Hopf link (not a single-component torus knot), the three-strand muon and tau carriers close to two-component links, and the quarks are unknot strands rather than torus knots.
