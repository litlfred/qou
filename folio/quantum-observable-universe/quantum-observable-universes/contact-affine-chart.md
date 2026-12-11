Let $R$ be a field, $A$ an algebra with forms $\Omega^\bullet(A)$ over $R$, and fix a *vertical direction*: a derivation $\xi$ of $A$ with contraction $\iota_\xi$ and a $1$-form $\varTheta$ with $\iota_\xi\varTheta = 1$. Every $1$-form then splits as $\alpha = \alpha_H + \varTheta\,\iota_\xi \alpha$, with horizontal part $\alpha_H = \alpha - \varTheta\,\iota_\xi\alpha$ in $H = \ker\iota_\xi$ and vertical component $\iota_\xi\alpha \in A$. Let $V \subseteq \Omega^1(A)$ be a space of $1$-forms on which $\iota_\xi$ takes values in $R$, and $\mathbb{P}(V)$ its lines. The **:defterm[contact affine chart]{#contact-affine-chart}** $U_\xi \subset \mathbb{P}(V)$ is the subset where the vertical component does not vanish:

$$
  U_\xi =  \bigl\{ [\alpha] \in \mathbb{P}(V)
   \big|  \iota_\xi\alpha \neq 0 \bigr\}.
$$

On $U_\xi$, the affine coordinate $Z$ is the ratio of the horizontal component to the vertical component:

$$
  Z([\alpha]) =  \frac{\alpha_H}{\iota_\xi\alpha}.
$$

It does not depend on the representative $\alpha$ of the line, because both components scale together, and it is defined because a non-zero element of the field $R$ is a unit.

```tex
\begin{equation}\label{eq:contact-affine-chart-diagram}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  U_\xi \ar[r, hook] \ar[d, "Z"']
  & \mathbb{P}(V) \\
  H = \ker\iota_\xi
  &
\end{tikzcd}
\end{equation}
```

The coordinate $Z$ takes values in the horizontal $1$-forms $H$. Only the splitting enters; the [remark on the chart](#rem:contact-affine-chart-remark) gives the instance used for observables.
