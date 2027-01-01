The idea is that a positive inner product turns $\Delta_q\alpha = 0$ into two first-order equations, and these leave no room for motion along $\xi$.

*The eigenvalue is not negative.* Pair $\Delta_q\alpha = \lambda\alpha$ with $\alpha$ and move each operator to the other side. This gives $\lambda\langle\alpha,\alpha\rangle = \langle\delta_q\alpha,\delta_q\alpha\rangle + \langle d_q\alpha,d_q\alpha\rangle$. The right side is not negative and $\langle\alpha,\alpha\rangle$ is positive, so $\lambda \ge 0$.

*A $q$-harmonic form is closed and coclosed.* If $\lambda = 0$, both squares in the last equation vanish, so $d_q\alpha = 0$ and $\delta_q\alpha = 0$.

*The deformation can be undone.* By definition $d_q = Td$ with $T = q^{-1} + (1 - q^{-1})\pi_V$. This operator is $q^{-1}$ on horizontal forms and $1$ on vertical forms. Both numbers are positive and $\pi_V$ is self-adjoint, so $\langle T\beta,\beta\rangle = 0$ only for $\beta = 0$. Hence $T$ has no kernel, and $d_q\alpha = Td\alpha = 0$ gives $d\alpha = 0$.

*The Reeb flow fixes the form.* Since $d\alpha = 0$, Cartan's formula leaves $\mathcal{L}_\xi\alpha = d\iota_\xi\alpha$, so $T\mathcal{L}_\xi\alpha = d_q\iota_\xi\alpha$. Now use that $\delta_q$ is adjoint to $d_q$ and commutes with $\mathcal{L}_\xi$:

$$
  \langle T\mathcal{L}_\xi\alpha, \mathcal{L}_\xi\alpha\rangle
  = \langle d_q\iota_\xi\alpha, \mathcal{L}_\xi\alpha\rangle
  = \langle \iota_\xi\alpha, \mathcal{L}_\xi\delta_q\alpha\rangle = 0 .
$$

By the positivity of $T$, $\mathcal{L}_\xi\alpha = 0$. On weight $n$ the operator $\mathcal{L}_\xi$ is multiplication by $n$, so only the part of weight zero survives, and $\alpha$ is a boson.

*A fermion.* A form with a part of non-zero weight is therefore not $q$-harmonic, so $\lambda \neq 0$, and with $\lambda \ge 0$ this gives $\lambda > 0$. At $q = 1$ the argument is the classical one that a flow by isometries fixes every harmonic form. $\square$
