Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) equipped with a Frobenius--Hopf [invariant integral](#def:quantum-universe) $\int_A \colon A \to \emptystrand$. The **:defterm[spatial realization]{#spatial-realization-functor}** of $A$ is the space

$$
  M = \mathrm{Spec}(A) = \{ p \colon \emptystrand \to A \mid
  p \text{ is a categorical point} \},
$$

equipped with the following structures in $\mathbf{C}$:

1. for each point $p$, the **augmentation ideal** $\mathfrak{m}_p = \ker(p^* \colon A \to \emptystrand)$;
2. the **contact form** $\varTheta_A \in \Omega^1(A)$, induced by the Frobenius form $\int_A \colon A \to \emptystrand$ via pullback along the universal derivation $d \colon A \to \Omega^1(A)$;
3. the **Reeb derivation** $\xi$, the generator of the :refterm[maximal torus]{#maximal-torus} action.
