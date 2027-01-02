The function $g = \int \circ\, S$ is invariant on the other side from $\int$. Integrating one coproduct with both of them gives the same number twice, once as $g$ and once as $\int$, so the two agree. Write $\Delta a = a_{(1)} \otimes a_{(2)}$; the crossings of $\mathbf{C}$ that this notation hides only move maps into $\emptystrand$ past other strands, where they act trivially.

*The invariance of $g$.* The antipode reverses the coproduct, $\Delta \circ S = (S \otimes S) \circ \beta_{A,A} \circ \Delta$. Putting $S(a)$ into the invariance of $\int$ therefore gives
$$
  g(a_{(1)})\, S(a_{(2)}) \;=\; g(a)\, 1 . \tag{1}
$$
Now compute $g(a_{(1)})\, S(a_{(2)})\, a_{(3)}$ in two ways. By (1), applied to the first two factors, it is $g(a_{(1)})\, a_{(2)}$. By the antipode law $S(a_{(2)})\, a_{(3)} = \varepsilon(a_{(2)})\, 1$ it is $g(a)\, 1$. So
$$
  g(a_{(1)})\, a_{(2)} \;=\; g(a)\, 1 . \tag{2}
$$

*Two integrals are proportional.* Let $J'$ satisfy (2) in place of $g$. Apply $\int$ to the second factor of $J'(a_{(1)})\, a_{(2)} = J'(a)\, 1$, and $J'$ to the first factor of $a_{(1)} \int a_{(2)} = (\int a)\, 1$. The left sides agree, so
$$
  J'(a)\, \textstyle\int 1 \;=\; \int a \; J'(1) . \tag{3}
$$

*Item 1.* Take $J' = g$. Since $S(1) = 1$, $g(1) = \int 1$, and (3) reads $g(a) \int 1 = \int a \int 1$. The scalar $\int 1$ is invertible, so $g = \int$.

*Item 2.* This is (2) with $g = \int$.

*Item 3.* The integral $J$ satisfies the same hypotheses as $\int$, because $J(1) = \int 1$ is invertible. By item 2 it satisfies (2), so (3) holds for it, and $J(1) = \int 1$ cancels. $\square$
