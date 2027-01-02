The relation lets a map of strands pass from the functional to the state. So a crossing of the functional is the same as a crossing of the state, and it is undone there by its inverse.

*Item 1.* Move $c$ from the functional to the state: $\pi(\varphi \circ c,\; c^{-1} \circ x) = \pi(\varphi,\; c \circ c^{-1} \circ x) = \pi(\varphi, x)$.

*Item 2.* Since $\pi$ determines the composite of its labels, the hypothesis gives $\varphi \circ c \circ g(x) = \varphi \circ x$ for every functional $\varphi$. Functionals separate states, so $c \circ g(x) = x$, and therefore $g(x) = c^{-1} \circ x$.

*Item 3.* By item 1 each step leaves the coefficient unchanged. Apply it $m$ times.

*Item 4.* By item 2, $c \circ x = c^{-1} \circ x$ for every state, so $c^2 \circ x = x$. Put $c^2 = c\,s + 1$ into this. It leaves $c \circ s \circ x = 0$, and $c$ is invertible, so $s \circ x = 0$. $\square$
