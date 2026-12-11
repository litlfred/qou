We recall that for a formal group $G$ the co-multiplication map $\Delta$ of $\mathrm{Dist}(G)$ is obtained as the transpose of the multiplication map of $k[[G]]$. If we have chosen a coordinate system $x = \{x_1,\dots,x_n\}$ for $G$, we may identify $k[[G]] = k[[x_1,\dots,x_n]]$. Then one may verify (c.f. \cite{dieudonne1973} I.2.1, II.2.6 and II.3.1) that $\mathrm{Dist}(G)$ is a free $k$-module with basis given by $\{\delta_I\}$ where $I$ ranges over multi-indices on the set $\{1,\dots,n\}$, $\mathrm{Dist}(G) = k\langle\delta_I\rangle$, and where $\delta_I\in\mathrm{Dist}(G)$ is defined by

```tex
\[
\delta_I(x^J) := \begin{cases} 1 & I = J\\ 0 & I\ne J\end{cases}
\]
```

for all multi-indices $J$ on the set $\{1,\dots,n\}$ and for $x^J := x_1^{J_1}\cdots x_n^{J_n}$. If $\mu\colon k[[G]]^{\hat\otimes 2}\to k[[G]]$ is the multiplication of formal functions, we have that

$$
\Delta(\delta_I) = \sum_{J,K}\langle\Delta(\delta_I), x^J\otimes x^K\rangle\,\delta_J\otimes\delta_K = \sum_{J,K}\langle\delta_I, \mu(x^J\otimes x^K)\rangle\,\delta_J\otimes\delta_K = \sum_{J,K}\langle\delta_I, x^{J+K}\rangle\,\delta_J\otimes\delta_K = \sum_{J+K=I}\delta_J\otimes\delta_K
$$

so that $\delta_I$ forms a sequence of divided powers for $\mathrm{Dist}(G)$.
