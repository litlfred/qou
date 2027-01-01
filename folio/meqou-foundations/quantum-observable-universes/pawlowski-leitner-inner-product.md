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
  \varnothing \ar[r, "\mathrm{coev}_{V_j}"]
  & V_j \otimes V_j^{\vee}
    \ar[r, "(\phi^{\dagger} \circ \psi) \otimes \mathrm{id}"]
  & V_j \otimes V_j^{\vee}
    \ar[r, "\widetilde{\mathrm{ev}}_{V_j}"]
  & \varnothing
\end{tikzcd}
\end{equation}
```

Then:

1. $\langle \cdot, \cdot \rangle_{\mathrm{PL}}$ is conjugate-symmetric, $\overline{\langle \phi, \psi \rangle_{\mathrm{PL}}} = \langle \psi, \phi \rangle_{\mathrm{PL}}$, and positive-definite: $\langle \phi, \phi \rangle_{\mathrm{PL}} \geq 0$, with equality only for $\phi = 0$. This holds on all linear maps $V_j \to V_{1/2}^{\otimes n}$, hence on $\mathrm{Hom}_{\mathrm{SU}(2)}(V_j, V_{1/2}^{\otimes n})$.
2. If $\{T_{\lambda}\}$ is a family of isometries $V_j \to V_{1/2}^{\otimes n}$ with mutually orthogonal images, that is $T_{\lambda}^{\dagger} T_{\mu} = \delta_{\lambda\mu}\,\mathrm{id}_{V_j}$, then $\langle T_{\lambda}, T_{\mu} \rangle_{\mathrm{PL}} = \delta_{\lambda\mu}\,(2j+1)$.

Both parts hold verbatim with $\mathbb{C}$ replaced by any commutative star-ordered ring without zero divisors, the maps being linear operators with $2j+1$ input slots and $\dagger$ the Hermitian adjoint.

**Remark.** The following is not part of the proved statement. The Gelfand--Tsetlin intertwiners $T_{\lambda}$, indexed by the same standard Young tableaux as the [PawLei count](#prop:pawlowski-leitner-basis), form such a family. Here $T_{\lambda}$ is the composite of isometric inclusions $V_{s_m} \hookrightarrow V_{s_{m-1}} \otimes V_{1/2}$ along the spin path $0 = s_0, s_1, \ldots, s_n = j$ recorded by $\lambda$; at the first step where two paths differ, the remaining factor of $T_{\mu}^{\dagger} T_{\lambda}$ is an intertwiner between non-isomorphic irreducibles, which vanishes by Schur's lemma (cf. the Gelfand–Tsetlin construction of \cite{okounkov-vershik1996}). Since the number of tableaux is $\dim \mathrm{Hom}_{\mathrm{SU}(2)}(V_j, V_{1/2}^{\otimes n})$ by the Clebsch--Gordan rule \cite{kassel1995}, item 2 then makes $\{T_{\lambda}\}$ a complete orthogonal family of the intertwiner space with all squared norms $2j+1$.
