*Let $q > 1$, $h = q - q^{-1}$, and let $V_k$ be the simple $U_q(\mathfrak{sl}_2)$-module of highest weight $k$. The* representation ring *$K_0(\mathrm{Rep}\,U_q(\mathfrak{sl}_2))$ is the free abelian group on the simple isomorphism classes $\{[V_k]\}_{k \ge 0}$, with unit $[V_0]$ and product given by the Clebsch–Gordan rule*

$$
  [V_1]\,[V_{k+1}] = [V_{k+2}] + [V_k].
$$

*For a braid word $W$ with slot arguments $x_k(W)$ and slot functional $f$ as in the [colour–fidelity binding cost](#def:mass-tower-colour-fidelity), the* $K_0$-valued binding cost *of $W$ is*

$$
  \mathbf M(W) = \sum_{k \ge 0} \bigl(f\bigl(x_k(W)\bigr) - f(1)\bigr)\,[V_k]
  \;\in\; K_0(\mathrm{Rep}\,U_q(\mathfrak{sl}_2)) \otimes \mathbb R .
$$

*Its coefficient on $[V_k]$ is the colour-$k$ slot. A* state *is an additive map $\varphi : K_0 \otimes \mathbb R \to \mathbb R$ with $\varphi[V_0] = 1$, and the scalar binding cost in the state $\varphi$ is $\varphi(\mathbf M(W))$.*

Equivalently, with the slot arguments collected as $\sum_k [V_k] \otimes x_k(W)$ and the vacuum-loop-subtracted slot map $S : x \mapsto f(x) - f(1)$ applied coefficientwise, $\mathbf M(W) = S\bigl(\sum_k [V_k] \otimes x_k(W)\bigr)$, and the vacuum, with every $x_k = 1$, has $\mathbf M = 0$. The [colour–fidelity binding cost](#def:mass-tower-colour-fidelity) is the Markov state applied to $\mathbf M(W)$:

$$
  \mathcal M(W) = \varphi_{\mathrm{M}}\bigl(\mathbf M(W)\bigr),
  \qquad
  \varphi_{\mathrm{M}}[V_k] = \tau(P_k) = \frac{[k+1]_q}{[2]_q^{\,k}},
$$

so that $\mathcal M = \varphi_{\mathrm M} \circ S$ on $\sum_k [V_k] \otimes x_k(W)$. This is the same number as the scalar definition, not a modification of it. The Molien colour measure enters only inside $f$ ([assumed principles](#rem:mtower-assumed-principles), item 11); the outer weights are those of the Markov state. The vector $\mathbf M(W)$ carries the colour slots separately; passing to a number is the choice of a state, and the states and the axioms that force them are classified in the proposition that follows.
