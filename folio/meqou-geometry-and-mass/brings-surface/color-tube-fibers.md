Let $z \in \mathbb{P}^1(\mathbb{C})$. The **:defterm[color tube]{#color-tube-fibers}** at $z$ is the zero-dimensional subscheme of $\mathbb{A}^1$ defined over $\mathbb{Z}[z]$ by the color tube cubic; for $z$ off the branch locus it consists of three points. It is denoted $R_z$, $G_z$, or $B_z$ according to which color tube coordinate $\mathbf{r}_z$, $\mathbf{g}_z$, or $\mathbf{b}_z$ is used:

```tex
\begin{equation}\label{eq:color-tube-fiber-def}
  R_z  := 
  \bigl\{\mathbf{r}_z \in \mathbb{A}^1 :
    \mathbf{r}_z^{3} + (4z+1)\mathbf{r}_z^{2}
    + (6z^2+3z+1)\mathbf{r}_z
    + (4z^3+3z^2+2z+1) = 0\bigr\}.
\end{equation}
```

The curves $G_z$ and $B_z$ are defined by the same equation with coordinates $\mathbf{g}_z$ and $\mathbf{b}_z$, respectively. At a point of Bring's surface over $z$, the three roots are the shifted color coordinates

$$
  \mathbf{r}_z = \frac{x_2}{x_1} - z, \qquad \mathbf{g}_z = \frac{x_3}{x_1} - z, \qquad
  \mathbf{b}_z = \frac{x_4}{x_1} - z.
$$
