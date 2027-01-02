*Write an outcome at one meeting as a pair $a = (a_0, a_1) \in R^2$: weight $a_0$ on "nothing happens" and $a_1$ on the crossing. Let $\operatorname{vol}(a, a') = a_0a'_1 - a_1a'_0$. The single step with outcomes $a$ and $b$ is the [passage](#def:photon) with weights $M_{ij} = a_ib_j$, written $ab^{\mathsf T}$.*

1. *It is outcome $a$ at the first meeting followed by outcome $b$ at the second:*
$$
  P(ab^{\mathsf T}) \;=\; (a_0\mathbf{1} + a_1\sigma_0)\,(b_0\mathbf{1} + b_1\sigma_1^{-1}) .
$$
2. *The determinant of a sum of two steps is the product of two areas:*
$$
  \det\bigl(ab^{\mathsf T} + a'b'^{\mathsf T}\bigr) \;=\; \operatorname{vol}(a, a')\,\operatorname{vol}(b, b') .
$$
*In particular a single step has determinant $0$. Conversely, a passage of determinant $0$ with a weight that is a unit is a single step.*
3. *Every matrix of weights is a sum of two steps.*
4. *On the [chart of the photon](#prop:photon-chart-coordinates), the weights $M_\varphi$ are those of a single step exactly when*
$$
  \varphi_{01} \;=\; (\varphi_0 - h\varphi_{01})\,\varphi_1 .
$$

*Equivalently, $\varphi = (f + hfg,\; g,\; fg)$ for some $f, g \in R$.*

Over a field the passages of determinant $0$ are therefore exactly the single steps: they form the quadric $M_{00}M_{11} = M_{10}M_{01}$ in the space of passages. Over a ring, away from the chart, the determinant can vanish for a passage that is not a single step. An example over $\mathbb{Z}[\sqrt{-5}]$ is $M_{00} = 2$, $M_{01} = 1 + \sqrt{-5}$, $M_{10} = 1 - \sqrt{-5}$, $M_{11} = 3$, because $2$ is irreducible there and divides neither $M_{01}$ nor $M_{10}$. On the chart, item 4 holds over every ring, and the single steps on it are the [ordered wave steps](#def:wave-step) $S(f, g)$.
