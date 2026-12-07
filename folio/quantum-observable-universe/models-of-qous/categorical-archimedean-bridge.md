Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with :refterm[weight decomposition]{#weight-decomposition} $\pi_H, \pi_V$ and categorical $q$-exterior derivative $d_q$, and let $\tau$ realise it on a contact manifold $(M, \varTheta)$ with Reeb vector field $\xi$ through the [spatial realisation](#def:spatial-realization-functor). Assume that the realisation carries the weight decomposition to the contact splitting $\Omega^k(M) = \Omega^k_H(M) \oplus \varTheta \wedge \Omega^{k-1}_H(M)$, where $\Omega^k_H(M) = \{\alpha : \iota_\xi\alpha = 0\}$; that is, $\tau \circ \pi_V = (\varTheta \wedge \iota_\xi) \circ \tau$.
Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with :refterm[contact projections]{#contact-projection} $\pi_V = \varTheta_A \wedge \iota_\xi$, $\pi_H = \mathrm{id} - \pi_V$ and categorical $q$-exterior derivative $d_q$, and let $\tau$ realise it on a contact manifold $(M, \varTheta)$ with Reeb vector field $\xi$ through the [spatial realisation](#def:spatial-realization-functor). Assume that the realisation carries the categorical contact form $\varTheta_A$ to $\varTheta$ and the Reeb derivation to the Reeb vector field, compatibly with wedge product, contraction and the differential. It follows that $\tau \circ \pi_V = (\varTheta \wedge \iota_\xi) \circ \tau$, so the realisation carries the contact projections to the contact splitting $\Omega^k(M) = \Omega^k_H(M) \oplus \varTheta \wedge \Omega^{k-1}_H(M)$, where $\Omega^k_H(M) = \{\alpha : \iota_\xi\alpha = 0\}$.

Then, under the fibre functor $\tau$, the categorical vertical derivative $\pi_V \circ d$ corresponds to the geometric operation of differentiating, contracting with the Reeb vector field $\xi$ and wedging with the contact form $\varTheta$. This correspondence forms a commuting square:

```tex
\begin{equation}\label{eq:categorical-archimedean-bridge-diagram}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  \Omega^k(A) \ar[r, "\pi_V \circ d"] \ar[d, "\tau"']
  & \Omega^{k+1}(A) \ar[d, "\tau"] \\
  \Omega^k(M) \ar[r, "\varTheta \wedge \iota_\xi d"']
  & \Omega^{k+1}(M)
\end{tikzcd}
\qquad\text{(categorical--geometric bridge)}
\end{equation}
```

This states that $\tau(\pi_V \circ d) = \varTheta \wedge \iota_\xi \circ d = \varTheta \wedge (\mathcal{L}_\xi - d\,\iota_\xi)$, where $\varTheta$ is the contact form and $\mathcal{L}_\xi$ is the Lie derivative along the Reeb vector field. On the horizontal forms $\Omega^k_H(M)$ the bottom arrow is $\varTheta \wedge \mathcal{L}_\xi$, and there $\tau(d_q) = q^{-1} d + (1 - q^{-1})\varTheta \wedge \mathcal{L}_\xi$ is the archimedean $q$-exterior derivative.
