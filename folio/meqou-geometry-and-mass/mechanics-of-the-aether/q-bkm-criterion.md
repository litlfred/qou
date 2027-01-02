Let $E$ be a finite-dimensional real inner product space of velocities, $D$ a linear map from $E$ to a normed space (the vorticity map), $\beta(\omega, v) \in E$ a bounded bilinear map, and $L$ a linear operator on $E$ with $\langle Lx, x\rangle \ge 0$. Let $\nu \ge 0$ and $T > 0$, and let $v$ solve
$$
  v' = \beta(Dv, v) - \nu L v
$$
on $[0, T)$. Then $v$ extends to a solution on $[0, T']$ for some $T' > T$ if and only if
$$
  \int_0^T \lVert D v(t) \rVert\, dt < \infty .
$$

This is the finite-rank form of the Beale--Kato--Majda criterion for the [$q$-Navier--Stokes system](#def:q-navier-stokes), with $Dv$ in the place of the $q$-vorticity $d_q v$.

**Remark (not part of the statement).** For the full system with $q > 1$ the criterion follows from the [well-posedness conjecture](#conj:q-ns-wellposedness): solutions are then global and smooth, so both sides hold for every $T$. It is not a separate open question.
