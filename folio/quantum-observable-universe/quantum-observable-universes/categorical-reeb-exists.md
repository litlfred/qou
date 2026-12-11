**Conjecture.** For any :refterm[quantum observable universe]{#quantum-observable-universe} there exists a :refterm[categorical Reeb derivation]{#categorical-reeb-derivation} $(\xi, \varTheta_A)$ on $A$ satisfying the vertical-generator constraint $\mathrm{wt}_{\neq 0} \circ d = \iota_\xi d\varTheta_A$ and the normalization constraint $\varTheta_A(\xi) = \mathrm{id}_{\mathbf{1}}$. Uniqueness of the pair is a separate conjecture.

```tex
\begin{equation}\label{eq:reeb-exists-diagram}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  A \ar[r, "\xi"] \ar[d, "d"']
  & A \ar[d, "\varTheta_A"] \\
  \Omega^1(A) \ar[r, "\iota_\xi"']
  & A
\end{tikzcd}
\end{equation}
```

The expected construction takes $\xi$ to be the infinitesimal generator of the one-parameter subgroup $T \subset G$ and $\varTheta_A$ to be its Maurer–Cartan dual, normalised by $\varTheta_A(\xi) = \mathrm{id}_{\mathbf{1}}$. On the Bring coordinate ring the pair can be written down explicitly, with $\xi = e_3$ and $\varTheta_A = \omega_3$. The general case is open: an existence proof has to construct $\xi$ from the $T$-action itself, which requires infinitesimal generators of torus actions on categorical objects.
