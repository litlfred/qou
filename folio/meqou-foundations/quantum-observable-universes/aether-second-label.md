Let $X$ be an object of a category, and let $I$ and $J$ be two more objects. A *state* of $X$ is a map $x \colon I \to X$ and a *functional* is a map $\varphi \colon X \to J$. For modules over a ring $R$ take $I = J = R$, so that a state is a vector of $X$ and a functional a linear form on it. Let some of the maps $X \to X$ be given as *maps of strands*, for instance the maps of comodules of $\mathcal{O}_q(\mathrm{SU}(2))$. Let $\pi(\varphi, x)$ be elements of a set that satisfy the relation by which [the aether](#thm:aether-as-observer-colimit) is built from matrix coefficients: for every map of strands $f \colon X \to X$

$$
  \pi(\varphi \circ f,\; x) = \pi(\varphi,\; f \circ x) .
$$

So a coefficient has two labels, $\varphi$ and $x$. Let $c \colon X \to X$ be an invertible map of strands, for instance a crossing of two strands of $X = Y^{\otimes n}$.

1. ***(The inverse on the second label.)*** $\pi(\varphi \circ c,\; c^{-1} \circ x) = \pi(\varphi, x)$ for all $\varphi$ and $x$.
2. ***(Nothing else.)*** Suppose that $\pi(\varphi, x)$ determines $\varphi \circ x$, and that two states $x, y$ with $\varphi \circ x = \varphi \circ y$ for every $\varphi$ are equal. If $g$ is a map from states to states with $\pi(\varphi \circ c,\; g(x)) = \pi(\varphi, x)$ for all $\varphi$ and $x$, then $g(x) = c^{-1} \circ x$.
3. ***(Words.)*** Apply invertible maps of strands $c_1, \ldots, c_m$ to the functional one after the other, $\varphi \mapsto \varphi \circ c_i$, and apply $x \mapsto c_i^{-1} \circ x$ to the state in the same order. The coefficient does not change.
4. ***(Not the same crossing.)*** Let the category be preadditive, let $c^2 = c\,s + 1$ for some $s \colon X \to X$, and keep the hypotheses of item 2. If $\pi(\varphi \circ c,\; c \circ x) = \pi(\varphi, x)$ for all $\varphi$ and $x$, then $s \circ x = 0$ for every state $x$.

For a [Hecke strand](#def:hecke-strand), with $c$ its crossing divided by the scale, $s$ is $q - q^{-1}$ times the identity, and item 4 says $(q - q^{-1})\,x = 0$. So, under the hypotheses of item 2, an exchange that moves the first label by the crossing and changes no coefficient must move the second label by the inverse crossing, at the same $q$. That an exchange changes no coefficient is a hypothesis. It is not part of the relation above.

**Where the hypothesis holds.** Items 1 to 4 hold in every category. What differs is how an exchange of two coefficients acts on their labels. In the algebra of functions $\mathcal{O}_q(\mathrm{SU}(2))$ the product of two coefficients is the coefficient of the product strand. There the two factors are exchanged by $c$ on one label and $c^{-1}$ on the other, and the product does not change. The product of the aether inside a [quantum universe](#def:quantum-universe) $\mathbf{C}$ is [a different one](#rem:internal-coend-reflection-equation-algebra). There the braiding of two factors moves both labels in the same direction, and it also crosses each label with the other label of the second factor. By equation (1) of the definition, undoing this braiding under a map to the empty strand costs one turn of time.
