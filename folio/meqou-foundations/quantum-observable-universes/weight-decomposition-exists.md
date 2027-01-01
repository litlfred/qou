Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe}, and let $\Omega^k(A) = \bigoplus_{\lambda \in \mathbb{Z}} \Omega^k(A)_\lambda$ be the grading by weights of its maximal torus, as in the :refterm[weight decomposition]{#weight-decomposition}, with each summand a module over a ring $R$. Let $\mathrm{wt}_0$ be the projection onto the weight-zero summand and $\mathrm{wt}_{\neq 0} = \mathrm{id} - \mathrm{wt}_0$. Then $\mathrm{wt}_0$ and $\mathrm{wt}_{\neq 0}$ are complementary idempotents:

$$
  \mathrm{wt}_0 + \mathrm{wt}_{\neq 0} = \mathrm{id}, \qquad
  \mathrm{wt}_0^2 = \mathrm{wt}_0, \qquad
  \mathrm{wt}_{\neq 0}^2 = \mathrm{wt}_{\neq 0}, \qquad
  \mathrm{wt}_0\, \mathrm{wt}_{\neq 0} = 0 .
$$

**Remark.** The following is not part of the proved statement. That the action of the maximal torus extends to $\Omega^k(A)$ and grades it by $\mathbb{Z}$ is taken from the [weight decomposition](#def:weight-decomposition); the statement proves the projector identities for that grading, not the extension of the action. For a compact torus acting on a complex vector space, $\mathrm{wt}_0$ is also the averaging operator $\int_T \rho(t)\, dt$ over Haar measure.
