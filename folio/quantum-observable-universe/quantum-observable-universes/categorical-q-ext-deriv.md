Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe}. The **:defterm[$q$-deformed exterior derivative]{#categorical-q-ext-deriv}** $d_q \colon \Omega^k(A) \to \Omega^{k+1}(A)$ is

$$
  d_q =  q^{-1}d + (1 - q^{-1})\pi_V \circ d,
$$

where $d \colon \Omega^k(A) \to \Omega^{k+1}(A)$ is the differential of the non-commutative de Rham complex and $\pi_V$ is a *vertical projection*: an idempotent, degree-preserving endomorphism of $\Omega^\bullet(A)$, with horizontal complement $\pi_H = \mathrm{id} - \pi_V$. Equivalently $d_q = T_q \circ d$ with the twist $T_q = q^{-1}\pi_H + \pi_V$. The formula itself uses no property of $\pi_V$; idempotence is what makes $d_q$ rescale the horizontal part and keep the vertical part ([existence](#prop:categorical-q-ext-deriv-exists)). The contact projection of a Reeb derivation is the instance described in the [remark on the components of $d_q$](#rem:categorical-q-ext-deriv-remark). The *$q$-adjoint* $\delta_q \colon \Omega^{k+1}(A) \to \Omega^k(A)$ is the formal adjoint of $d_q$ with respect to the dagger structure.
