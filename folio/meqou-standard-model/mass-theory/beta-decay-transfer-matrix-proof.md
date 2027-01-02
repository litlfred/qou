The crossing matrix $T(c, d)$ depends on $d$ only through the term $d\,\mathbb{I}$: from the definition,

$$
  T(c, d) = c\begin{pmatrix} q - q^{-1} & 1 \\ 1 & 0 \end{pmatrix} + d\,\mathbb{I}.
$$

The matrix $T(1, 0)$ stands for the crossing $\sigma$. Its inverse is $T(1, 0) - h\,\mathbb{I} = T(1, -h)$ with $h = q - q^{-1}$, because $T(1,0)^2 = h\,T(1,0) + \mathbb{I}$. Since $T(1,0)$ and $\mathbb{I}$ are linearly independent, $(1, -h)$ is the only pair $(c, d)$ that gives $\sigma^{-1}$.

All three crossing types have $c = 1$, so any two of them differ by $(d - d')\,\mathbb{I}$, a scalar matrix. The three $d$-values are $d_{nn} = -h$, $d_{\mathrm{mix}} = -h/2$ and $d_{pp} = 0$. They are equally spaced, because the mixed weight $\tfrac12(\sigma + \sigma^{-1})$, the trace average of one crossing $\sigma^{\pm 1}$, is the average of the other two and $T$ is affine in the crossing element. Hence

$$
  T_{\mathrm{mix}} - T_{nn} = \bigl(-\tfrac{h}{2} + h\bigr)\mathbb{I} = \tfrac{h}{2}\,\mathbb{I},
  \qquad
  T_{pp} - T_{\mathrm{mix}} = \bigl(0 + \tfrac{h}{2}\bigr)\mathbb{I} = \tfrac{h}{2}\,\mathbb{I},
$$

and the two elementary decay matrices coincide with $\Delta_\beta = \tfrac12(q - q^{-1})\,\mathbb{I}$. The determinant of $T(c, d)$ is $cdh + d^2 - c^2$. At $c = 1$ it is $-1$ for $d = 0$ and for $d = -h$, and $-1 - \tfrac{h^2}{4}$ for $d = -\tfrac{h}{2}$. The coefficient $\tfrac12$ is why $\Delta_\beta$ lies in $\mathrm{M}_2(\mathbb{Z}[\tfrac12][q^{\pm 1}])$ rather than over $\mathbb{Z}[q^{\pm1}]$.

The word *universal* in the statement refers to what a scalar insertion does inside a chain. If a converting crossing sits between a left product $L_i$ and a right product $R_i$, replacing its transfer matrix $T$ by $T + \Delta_\beta$, where $T$ is $T_{nn}$ or $T_{\mathrm{mix}}$, changes the chain by

$$
  L_i\,\Delta_\beta\,R_i = \tfrac{h}{2}\,L_i R_i ,
$$

since a scalar matrix commutes with everything. The change from one crossing therefore depends on the surrounding nucleus only through the product of the other crossings, and not on which of the two elementary conversions ($nn \to \mathrm{mix}$ or $\mathrm{mix} \to pp$) takes place. $\square$
