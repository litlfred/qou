**Lemma (derived given [named choice N46](#conj:fibre-polynomial-growth), through the equivalent [`conj:fibre-rank-naturality`](#conj:fibre-rank-naturality)).** The forcing of $\mathrm{rank}(V) = 2$ below uses the classical count of the antisymmetric channel.

Let $(\mathbf{C}, \otimes, \mathbf{1})$ be an $R$-linear :refterm[rigid monoidal category]{#rigid-monoidal-category}, with $2$ invertible in $R$, and let $V$ be a simple object that is symplectically self-dual: there exists an isomorphism $\phi \colon V \xrightarrow{\sim} V^{\vee}$ satisfying $\phi^{\vee} = -\phi$. The alternating condition makes the pairing $\mathrm{ev}_V \circ (\mathrm{id} \otimes \phi)$ factor through $\Lambda^2 V$, producing an epimorphism $\epsilon \colon \Lambda^2 V \to \mathbf{1}$. If moreover $\epsilon$ is an isomorphism, $\Lambda^2 V \cong \mathbf{1}$, then $\mathrm{rank}(\Lambda^2 V) = 1$, and, for a fibre whose braiding deforms the symmetry flatly (so that $\mathrm{rank}(\Lambda^2 V) = \binom{\mathrm{rank}(V)}{2}$ as at $q = 1$), this forces $\mathrm{rank}(V) = 2$; at $q \neq 1$ without flatness only the categorical dimension $q + q^{-1}$ is fixed. The alternating condition alone does not fix the rank: symplectically self-dual simple objects of every even rank exist. The volume form factorization is:

```tex
\begin{equation}\label{eq:volume-form-factorisation}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  V \otimes V
    \ar[r, "\mathrm{id} \otimes \phi"]
    \ar[d, "\pi"', two heads]
  & V \otimes V^{\vee}
    \ar[d, "\mathrm{ev}_V"]
  \\
  \Lambda^2 V
    \ar[r, "\epsilon"', dashed]
  & \mathbf{1}
\end{tikzcd}
\end{equation}
```

This construction intrinsically satisfies the volume form requirement of the QOU axioms.
