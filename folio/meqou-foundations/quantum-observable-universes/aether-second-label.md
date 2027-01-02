Let $X$ be an object of a category, and let $I$ and $J$ be two more objects. A *state* of $X$ is a map $x \colon I \to X$ and a *functional* is a map $\varphi \colon X \to J$. Let $\pi(\varphi, x)$ be elements of a set that satisfy the relation by which [the aether](#thm:aether-as-observer-colimit) is built from matrix coefficients: for every $f \colon X \to X$

$$
  \pi(\varphi \circ f,\; x) = \pi(\varphi,\; f \circ x) .
$$

So a coefficient has two labels, $\varphi$ and $x$. Let $c \colon X \to X$ be invertible, for instance a crossing of two strands of $X = Y^{\otimes n}$.

1. ***(The inverse on the second label.)*** $\pi(\varphi \circ c,\; c^{-1} \circ x) = \pi(\varphi, x)$ for all $\varphi$ and $x$.
2. ***(Nothing else.)*** Suppose that $\pi(\varphi, x)$ determines $\varphi \circ x$, and that two states $x, y$ with $\varphi \circ x = \varphi \circ y$ for every $\varphi$ are equal. If $g$ is a map from states to states with $\pi(\varphi \circ c,\; g(x)) = \pi(\varphi, x)$ for all $\varphi$ and $x$, then $g(x) = c^{-1} \circ x$.
3. ***(Words.)*** Apply invertible maps $c_1, \ldots, c_m$ to the functional one after the other, $\varphi \mapsto \varphi \circ c_i$, and apply $x \mapsto c_i^{-1} \circ x$ to the state in the same order. The coefficient does not change.
4. ***(Not the same crossing.)*** Let the category be preadditive, let $c^2 = c\,s + 1$ for some $s \colon X \to X$, and keep the hypotheses of item 2. If $\pi(\varphi \circ c,\; c \circ x) = \pi(\varphi, x)$ for all $\varphi$ and $x$, then $s \circ x = 0$ for every state $x$.

For a [Hecke strand](#def:hecke-strand) $s$ is $q - q^{-1}$. So if an exchange of whole coefficients is to change nothing, the second label must cross by the inverse crossing, at the same $q$. That an exchange changes nothing is a hypothesis of items 2 and 4 and is not part of the relation.

**Where it holds.** In the algebra of functions $\mathcal{O}_q(\mathrm{SU}(2))$ the products of coefficients obey it. Inside the category $\mathbf{C}$ of a [quantum universe](#def:quantum-universe) they do not: there both labels cross by the braiding of $\mathbf{C}$, in the same direction, and by equation (1) of the definition an exchange of two factors of the aether costs one turn of time.
