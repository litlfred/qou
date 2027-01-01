> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:prop:graded-quantum-torus-adjacent-level-lifts](#meqou-geometry-and-mass:prop:graded-quantum-torus-adjacent-level-lifts); here we record its Standard Model reading.

The pentagon identity of the quantum dilogarithm (:refterm[quantum Bloch group]{#meqou-geometry-and-mass:quantum-bloch-group})

$$
  \Phi_q(v)\,\Phi_q(u) \;=\; \Phi_q(u)\,\Phi_q(-vu)\,\Phi_q(v)
$$

requires the quantum-torus relation $uv = q\,vu$ on its arguments ([the Faddeev–Kashaev pentagon in the quantum plane](#prop:faddeev-kashaev-pentagon-quantum-plane)). Within one jet level the traced volumes are scalars and commute ([pair commutation at the traced-volume level](#lem:vhat-pair-commutation-trace)). This proposition says which lifts to adjacent levels carry the factor $q$.

Let $R$ be a commutative ring, let $A_{n+1}$ be graded by the degree in the one-forms, with $P$, $\hat\tau_n$ and the [jet-grading lifts](#def:jet-degree-operator) as defined there, and let $\lambda, \mu \in R$.

1. **Lifting through the descent gives no $q$.** The lifts $\lambda P$ and $\mu\cdot 1$ satisfy $(\lambda P)(\mu\cdot 1) = q\,(\mu\cdot 1)(\lambda P)$ if and only if $(1-q)\lambda\mu\,P = 0$, and then $(1-q)\lambda\mu = 0$ in $A_{n+1}$. Both products equal their own descent projection, so neither has a transient part.
2. **The jet grading gives the $q$.** For every one-form $\omega$, the operators $\widehat U = \lambda\, q^{\deg}$ and $\widehat V = \mu\, m_\omega$ satisfy
$$
  \widehat U\,\widehat V \;=\; q\,\widehat V\,\widehat U
$$
exactly, and both products are transient: $\hat\tau_n(\widehat U\widehat V) = \hat\tau_n(\widehat V\widehat U) = 0$.

Both parts hold for any $\mathbb{N}$-graded algebra over $R$. Part 2 holds for every one-form $\omega$, so the relation does not single out a one-form; choosing $\omega$ is a datum of the lift. Applying the pentagon identity to $u = \widehat U$, $v = \widehat V$ needs a completion of $A_{n+1}$ in which $\Phi_q$ converges, for example the completion in the jet degree; this proposition does not claim it.
