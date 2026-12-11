Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with :refterm[maximal torus]{#maximal-torus} $T$. The $T$-action extends to the non-commutative de Rham forms $\Omega^k(A)$, inducing a $\mathbb{Z}$-grading by weights. Let $\mathrm{wt}_0$ and $\mathrm{wt}_{\neq 0}$ denote the projections onto the weight-zero and non-zero-weight summands, respectively. This gives the **:defterm[weight decomposition]{#weight-decomposition}**, where every form $\alpha$ splits uniquely:

```tex
\begin{equation}\label{eq:weight-decomposition-cd}
\begin{tikzcd}[row sep=2em, column sep=3em]
  & \Omega^k(A) \ar[dl, "\mathrm{wt}_0"'] \ar[dr, "\mathrm{wt}_{\neq 0}"] & \\
  \Omega^k(A)_0 \ar[rr, hook, "\oplus"']
  & & \Omega^k(A)_{\neq 0}
\end{tikzcd}
\qquad \alpha = \alpha_0 + \alpha_{\neq 0}.
\end{equation}
```

The weight-zero component $\alpha_0 = \mathrm{wt}_0(\alpha)$ is invariant under $T$. The component $\alpha_{\neq 0} = \mathrm{wt}_{\neq 0}(\alpha)$ carries non-zero weight. A form is *$T$-invariant* if and only if $\alpha_{\neq 0} = 0$. The weight projections are distinct from the contact projections $\pi_H$ and $\pi_V = \varTheta_A \wedge \iota_\xi$ of the [categorical Reeb derivation](#def:categorical-reeb).
