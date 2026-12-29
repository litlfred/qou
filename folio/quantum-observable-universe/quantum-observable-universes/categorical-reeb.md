Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with :refterm[maximal torus]{#maximal-torus} $T$ and :refterm[weight decomposition]{#weight-decomposition} $\mathrm{wt}_0, \mathrm{wt}_{\neq 0}$. The **:defterm[categorical Reeb generator]{#categorical-reeb}** is the endomorphism $\xi \colon A \to A$ generating the $T$-action. It acts as the infinitesimal generator of $T \subset G$ via the right coaction, as the left-invariant vector field does in the [$\mathrm{SU}(2)$ example](#ex:reeb-su2). It satisfies three conditions. First, it generates the non-zero-weight forms: $\mathrm{wt}_{\neq 0} \circ d = \iota_\xi d\varTheta_A$, where $\varTheta_A \in \Omega^1(A)$ is the canonical $1$-form dual to $\xi$. Second, it is normalized: $\varTheta_A(\xi) = \mathrm{id}_{\emptystrand}$. Third, horizontal forms are precisely the kernel of contraction: $\Omega^k_H(A) = \ker(\iota_\xi)$.

The Reeb data define the **:defterm[contact projections]{#contact-projection}**

$$
  \pi_V = \varTheta_A \wedge \iota_\xi, \qquad \pi_H = \mathrm{id} - \pi_V,
$$

so that every form splits as $\alpha = \pi_H\alpha + \varTheta_A \wedge \iota_\xi\alpha$. Where $\iota_\xi$ is a graded derivation with $\iota_\xi^2 = 0$ and $\varTheta_A \wedge \varTheta_A = 0$, as in the classical contact model, the normalisation makes $\pi_V$ idempotent with image $\varTheta_A \wedge \Omega^{k-1}_H(A)$, and $\pi_H$ lands in $\Omega^k_H(A)$. Throughout the paper $\pi_V$ and $\pi_H$ denote these contact projections. They differ from the [weight projections](#def:weight-decomposition): $\pi_V$ does not commute with $d$ in general.

```tex
\begin{equation}\label{eq:reeb-decomposition-diagram}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  \Omega^k(A) \ar[r, "\pi_H"] \ar[d, "\pi_V"']
  & \Omega^k_H(A) \ar[d, hook] \\
  \varTheta_A \wedge \Omega^{k-1}_H(A) \ar[r, hook]
  & \Omega^k(A)
\end{tikzcd}
\end{equation}
```
