Let us denote by $\cdot$ the multiplication of $S\mathfrak{g}$. We note that $S\mathfrak{g}$ has a $k$-basis given by $S\mathfrak{g} = k\langle x^I\rangle$ where $I$ ranges over all multi-indices $I = (I_1,\dots,I_n)$ and we denote $x^I = x_1^{I_1}\cdots x_n^{I_n}$. Then $x^I\cdot x^J = x^{I+J}$ for multi-indices $I$ and $J$ where $I + J = (I_1+J_1,\dots,I_n+J_n)$.

Let $I$, $J$ and $K$ be multi-indices. We show that $\pi_<$ is a derivation in the left slot. On the one hand we have

$$
\pi_<(x^I\cdot x^J, x^K) = \pi_<(x^{I+J}, x^K) = \sum_{i>j}(I+J)_i K_j\, x^{I+J-\epsilon_i}\cdot x^{K-\epsilon_j}\cdot[x_i, x_j]
$$

while on the other hand we have

```tex
\[
\begin{aligned}
x^I\cdot\pi_<(x^J, x^K) + x^J\cdot\pi_<(x^I, x^K)
&= \sum_{i>j} x^I\cdot\bigl(J_iK_j\, x^{J-\epsilon_i}\cdot x^{K-\epsilon_j}\cdot[x_i,x_j]\bigr) + \sum_{i>j} x^J\cdot\bigl(I_iK_j\, x^{I-\epsilon_i}\cdot x^{K-\epsilon_j}\cdot[x_i,x_j]\bigr)\\
&= \sum_{i>j}(I_i+J_i)K_j\, x^{I+J-\epsilon_i}\cdot x^{K-\epsilon_j}\cdot[x_i,x_j].
\end{aligned}
\]
```

A similar argument shows that $\pi_<$ is a derivation in the right slot. $\square$

*Editor's note.* The argument uses no division, so the hypothesis that $k$ is a $\mathbb{Q}$-algebra is not needed for this proposition.
