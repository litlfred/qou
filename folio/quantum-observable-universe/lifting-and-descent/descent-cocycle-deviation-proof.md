The recursion of the [cocycle deviation remark](#rem:descent-cocycle-deviation) holds whenever passing from level $n$ to level $n+1$ multiplies each transition function by the $2$-morphism data, $g_{ij}^{(n+1)} = a_{ij}^{(n)} \cdot g_{ij}^{(n)}$, with all factors in the abelian sheaf $\mathcal{O}_M^{\times}$, and the deviation is defined by $g_{ijk}^{(n)} := g_{ij}^{(n)} g_{jk}^{(n)} (g_{ik}^{(n)})^{-1}$. Then, on $U_i \cap U_j \cap U_k$,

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

where the last step only regroups factors, which is allowed because $\mathcal{O}_M^{\times}$ is commutative. The same computation goes through when the $g_{ij}^{(n)}$ take values in a nonabelian group and only the $a_{ij}^{(n)}$ are central. The prefactor $a_{ij}^{(n)} a_{jk}^{(n)} (a_{ik}^{(n)})^{-1}$ is the Čech coboundary of the $1$-cochain $a^{(n)}$, so the recursion changes the deviation by a coboundary and leaves its cohomology class unchanged; this is how the recursion is used in the [descent condition](#prop:descent-condition).

The Lean declaration `QOU.LiftingDescent.descent_cocycle_deviation` returns the field `twisted_condition` of the structure `TwistedTwoCocycle`, which records a relation of a different shape, $\mathrm{coboundary}(p) = a(p)\, \mathrm{dev}(p)\, a(p)^{-1}$ without Čech indices; it assumes rather than derives its content.
