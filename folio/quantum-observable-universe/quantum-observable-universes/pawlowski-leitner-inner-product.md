The adjoint trace induces an inner product on the intertwiner spaces. For $\phi, \psi \in \mathrm{Hom}_{\mathrm{SU}(2)}(V_j, V_{1/2}^{\otimes n})$, the composite $\phi^{\dagger} \circ \psi$ is an endomorphism of $V_j$, where $\phi^{\dagger}$ is the adjoint for the $\mathrm{SU}(2)$-invariant Hermitian product on $V_{1/2}^{\otimes n}$. Define:

$$
  \langle \phi, \psi \rangle_{\mathrm{PL}}
  = 
  \mathrm{tr}_{V_j}\!\bigl(\phi^{\dagger} \circ \psi\bigr)
  = 
  \widetilde{\mathrm{ev}}_{V_j} \circ \bigl((\phi^{\dagger} \circ \psi) \otimes \mathrm{id}_{V_j^{\vee}}\bigr) \circ \mathrm{coev}_{V_j}.
$$

```tex
\begin{equation}\label{eq:pawlei-inner-product-diagram}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  \mathbf{1} \ar[r, "\mathrm{coev}_{V_j}"]
  & V_j \otimes V_j^{\vee}
    \ar[r, "(\phi^{\dagger} \circ \psi) \otimes \mathrm{id}"]
  & V_j \otimes V_j^{\vee}
    \ar[r, "\widetilde{\mathrm{ev}}_{V_j}"]
  & \mathbf{1}
\end{tikzcd}
\end{equation}
```

Then:

1. $\langle \cdot, \cdot \rangle_{\mathrm{PL}}$ is a positive-definite Hermitian form on $\mathrm{Hom}_{\mathrm{SU}(2)}(V_j, V_{1/2}^{\otimes n})$.
2. The Gelfand--Tsetlin basis $\{T_{\lambda}\}$, indexed by the same standard Young tableaux as the [PawLei basis](#prop:pawlowski-leitner-basis), is orthogonal: $\langle T_{\lambda}, T_{\mu} \rangle_{\mathrm{PL}} = \delta_{\lambda\mu}\, (2j+1)$. Here $T_{\lambda}$ is the composite of isometric inclusions $V_{s_m} \hookrightarrow V_{s_{m-1}} \otimes V_{1/2}$ along the spin path $0 = s_0, s_1, \ldots, s_n = j$ recorded by $\lambda$.
