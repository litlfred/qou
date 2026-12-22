Let $X^0, X^1, X^2, \dots$ be objects of a category, with *coface* maps $\delta^i \colon X^{n} \to X^{n+1}$ for $0 \le i \le n+1$ and *codegeneracy* maps $\sigma^j \colon X^{n+1} \to X^{n}$ for $0 \le j \le n$. These maps satisfy the :defterm[cosimplicial identities]{#ccg-cosimplicial-identities} if

$$
  \delta^j \circ \delta^i = \delta^i \circ \delta^{j-1} \;(i < j),
  \qquad
  \sigma^j \circ \sigma^i = \sigma^i \circ \sigma^{j+1} \;(i \leq j),
$$

and the *mixed identities* hold:

$$
  \sigma^j \circ \delta^i =
  \begin{cases}
    \delta^i \circ \sigma^{j-1} & i < j, \\
    \mathrm{id} & i = j \text{ or } i = j+1, \\
    \delta^{i-1} \circ \sigma^{j} & i > j+1.
  \end{cases}
$$
