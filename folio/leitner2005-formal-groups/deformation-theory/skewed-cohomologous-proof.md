We leave it to the reader to check, whenever $2$ is invertible, the difference of $\pi_<$ and $\frac12\{\ ,\ \}$ is given by the co-boundary $\delta_\cdot\varphi$ for $\varphi \colon A \to A$ given as follows:

```tex
\[
\varphi(x^I) := \begin{cases} 0 & I = \epsilon_i,\\[2pt]
-\tfrac12\displaystyle\sum_{1\le i_1<i_2\le n} I_{i_1}I_{i_2}\, x^{I-\epsilon_{i_1}-\epsilon_{i_2}}\cdot[x_{i_1}, x_{i_2}] & \text{otherwise.}\end{cases}
\]
```

> **Erratum E2.8.** Gap: the check is left to the reader. The editor's check: $D := \pi_< - \frac12\{\ ,\ \}$ is a bi-derivation with $D(x_i, x_j) = -\frac12[x_{\min(i,j)}, x_{\max(i,j)}]$ for $i\ne j$ and $D(x_i,x_i) = 0$, so $D$ is symmetric, $D(a,b) = \sum_{i,j} d_{ij}\,\partial_i a\,\partial_j b$ with $d_{ij} = D(x_i,x_j)$. For $\varphi = \frac12\sum_{i,j} d_{ij}\partial_i\partial_j$ one has $\varphi(ab) = a\varphi(b) + \varphi(a)b + D(a,b)$, hence $\delta_\cdot\varphi = -D = \frac12\{\ ,\ \} - \pi_<$ with the sign convention of [Remark 2.1.3](#rem:hochschild), and $\varphi$ is exactly the map displayed above. So the claim holds, with "the difference" read as $\frac12\{\ ,\ \} - \pi_<$. Also, $\varphi$ is a map $S\mathfrak{g} \to S\mathfrak{g}$ (the thesis writes $A \to A$), and "$\mathbb{Q}$-algebra" in the statement can be weakened to "$2$ invertible", as the proof says.
