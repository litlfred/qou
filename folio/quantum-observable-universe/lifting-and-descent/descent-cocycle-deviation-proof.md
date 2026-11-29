The conclusion is the hypothesis, quantified over all levels $n$ and all triples $(i, j, k)$ for which it is assumed, so it holds. $\square$

The hypothesis is satisfied in particular when the transition functions are related by $g_{ij}^{(n+1)} = a_{ij}^{(n)} \cdot g_{ij}^{(n)}$ with all factors in the abelian sheaf $\mathcal{O}_M^{\times}$ and $g_{ijk}^{(n)} := g_{ij}^{(n)} g_{jk}^{(n)} (g_{ik}^{(n)})^{-1}$. Then, on $U_i \cap U_j \cap U_k$,

```tex
\begin{align*}
  g_{ijk}^{(n+1)}
  &= g_{ij}^{(n+1)} \cdot g_{jk}^{(n+1)} \cdot (g_{ik}^{(n+1)})^{-1} \\
  &= (a_{ij}^{(n)} \cdot g_{ij}^{(n)}) \cdot (a_{jk}^{(n)} \cdot g_{jk}^{(n)})
     \cdot (a_{ik}^{(n)} \cdot g_{ik}^{(n)})^{-1} \\
  &= a_{ij}^{(n)} \cdot a_{jk}^{(n)} \cdot (a_{ik}^{(n)})^{-1}
     \cdot g_{ijk}^{(n)},
\end{align*}
```

where the last step uses only commutativity of $\mathcal{O}_M^{\times}$.
