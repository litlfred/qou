Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with :refterm[maximal torus]{#maximal-torus} $T$ and :refterm[weight decomposition]{#weight-decomposition} $\mathrm{wt}_0, \mathrm{wt}_{\neq 0}$. The **:defterm[categorical Reeb generator]{#categorical-reeb}** is the endomorphism $\xi \colon A \to A$ generating the $T$-action. It acts as the infinitesimal generator of $T \subset G$ via the right coaction, matching the left-invariant Reeb vector field on $\mathrm{SU}(2)$. It is paired with a left-invariant $1$-form $\varTheta_A$, also invariant under the torus, such that three properties hold:

1. contraction with it recovers the torus derivation from the differential: $\iota_\xi(da) = \xi(a)$ for $a \in A$, and $\varTheta_A \in \Omega^1(A)$ is a $1$-form dual to $\xi$;
2. it is normalised: $\varTheta_A(\xi) = \mathrm{id}_{\emptystrand}$;
3. horizontal forms are precisely the kernel of contraction: $\Omega^k_H(A) = \ker(\iota_\xi)$.

A left-invariant form satisfying property 2 [exists](#prop:categorical-reeb-exists) over a field when the torus acts non-trivially; invariance under the torus is a further condition. On $\mathrm{SU}(2)$ the two invariances and property 2 single out $\varTheta_A = \omega_3$ ([uniqueness](#prop:categorical-reeb-unique)).

The Reeb data define the **:defterm[contact projections]{#contact-projection}**

$$
  \pi_V = \varTheta_A \wedge \iota_\xi, \qquad \pi_H = \mathrm{id} - \pi_V,
$$

giving the canonical splitting $\alpha = \pi_H\alpha + \varTheta_A \wedge \iota_\xi\alpha$ of every form. Whenever $\iota_\xi$ is a graded derivation satisfying $\iota_\xi^2 = 0$ and $\varTheta_A \wedge \varTheta_A = 0$ (as in the classical contact model), normalisation makes $\pi_V$ idempotent with image $\varTheta_A \wedge \Omega^{k-1}_H(A)$, while $\pi_H$ projects onto $\Omega^k_H(A)$. Throughout the monograph, $\pi_V$ and $\pi_H$ denote these contact projections; they differ from the [weight projections](#def:weight-decomposition), since $\pi_V$ does not commute with $d$ in general.

The diagram shows the two parts of a form. Its two paths are $\pi_H$ and $\pi_V$; they are not equal, and they sum to the identity.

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
