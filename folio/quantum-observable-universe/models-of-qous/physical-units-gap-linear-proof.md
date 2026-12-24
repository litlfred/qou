The categorical bound $\Delta_q$ is a product of three factors that each vanish at $q = 1$: $q - q^{-1}$ once and $(q - 1)^2$ twice. Dividing by $\hbar_q^2 = (q - 1)^2/q^2$ cancels the squared factor exactly, so one vanishing order remains.

*The identity.* With $\mathfrak{E}_\times(q) = \tfrac12(q - q^{-1})$ and $\hbar_q = (q - 1)/q$, which is defined because $q \neq 0$ and nonzero because $q \neq 1$,
$$
  \frac{\Delta_q}{\hbar_q^2}
  = \tfrac{1}{2}(q - q^{-1})(q - 1)^2 \cdot \frac{q^2}{(q - 1)^2}
  = \tfrac{1}{2}\,q^2\,(q - q^{-1})
  = \tfrac{1}{2}\,q\,(q^2 - 1)
  = \frac{q\,(q - 1)(q + 1)}{2}.
$$

*Vanishing orders.* Put $h = q - 1$. The right-hand side is $\tfrac12(1 + h)\,h\,(2 + h) = h + \tfrac32 h^2 + \tfrac12 h^3$, so the normalised gap vanishes to first order in $h$ with leading coefficient $1$. The bound itself is $\Delta_q = \tfrac12(q - q^{-1})h^2$, and $q - q^{-1} = h(2 + h)/(1 + h)$ vanishes to first order, so $\Delta_q = \dfrac{h^3(2+h)}{2(1+h)} = h^3 - \dfrac{h^4}{2(1+h)}$ vanishes to third order, with the remainder after $h^3$ given exactly. Both expressions extend continuously by $0$ to $q = 1$.

The linear order matches the first-order Reeb coupling $1 - q^{-1}$ of the [categorical Dirac operator](#def:categorical-dirac-operator), which also vanishes to first order in $h$. $\square$
