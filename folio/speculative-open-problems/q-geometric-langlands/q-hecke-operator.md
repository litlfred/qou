Let $(\mathbf{C}, A, \tau)$ be a [quantum observable universe](#quantum-observable-universe:def:quantum-observable-universe) with [brane](#quantum-observable-universe:rem:glossary-brane) curve $X$ and quantum gauge group $G_q$ ([quantum gauge group](#quantum-observable-universe:def:quantum-gauge-group)). Let $x \in X$ be a closed point and $\lambda$ a dominant coweight of $G_q$. The **:defterm[$q$-Hecke operator]{#q-hecke-operator}** $\mathbf{T}_{x,\lambda}^{(q)}$ is the integral transform

$$
  \mathbf{T}_{x,\lambda}^{(q)} \colon
  \mathcal{D}_q\text{-}\mathrm{mod}(\mathrm{Bun}_{G_q})
  \longrightarrow
  \mathcal{D}_q\text{-}\mathrm{mod}(\mathrm{Bun}_{G_q})
$$

defined by the $q$-Hecke correspondence:

```tex
\begin{tikzcd}
  & \mathrm{Hecke}_{x,\lambda}^{(q)} \arrow[dl, "h_\leftarrow"'] \arrow[dr, "h_\rightarrow"] & \\
  \mathrm{Bun}_{G_q}(X) & & \mathrm{Bun}_{G_q}(X)
\end{tikzcd}
```

Here, $\mathrm{Hecke}_{x,\lambda}^{(q)}$ parametrises pairs $(\mathcal{P}, \mathcal{P}')$ of $G_q$-bundles on $X$ equipped with an isomorphism $\mathcal{P}|_{X \setminus x} \xrightarrow{\sim} \mathcal{P}'|_{X \setminus x}$ of relative position $\lambda$.
