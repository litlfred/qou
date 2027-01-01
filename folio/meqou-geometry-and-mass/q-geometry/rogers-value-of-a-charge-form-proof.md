*(a)* On the plane without $[1, \infty)$ the derivative of $\mathrm{Li}_2(e^w)$ in $w$ is $-\log(1 - e^w)$. The number $w_a$ has the derivative $\ell_{ak}$ in $u_k$. The derivative of the quadratic term in $u_k$ is $\frac12\sum_j(B_{kj} + B_{jk})u_j$, which is $\sum_jB_{kj}u_j$ because $B$ is symmetric. Together
$$
  \frac{\partial V}{\partial u_k} = \sum_jB_{kj}u_j - \sum_as_a\ell_{ak}\bigl(\log(1 - z_a) + c_a\bigr) .
$$
So all partial derivatives are zero exactly when the equations hold. This is the second use of the symmetry. Without it the quadratic term would give the symmetric part of $B$ only.

*(b)* We have $e^{w_a} = z_a$ and $e^{f_a} = \pm(1 - z_a)$, so $w_a$ and $f_a$ are logarithms of $z_a$ and $1 - z_a$ up to sign. By (a) they satisfy the equations of the charge form, in the additive group $\mathbb C$. The calculation in [the previous proof](#prf:charge-form-gives-a-bloch-class) uses only an additive group, so it applies with the logarithms in place of the units: $\sum_as_a\,w_a\wedge f_a = 0$ in $\bigwedge^2_{\mathbb Z}\mathbb C$. This is the condition for the extended Bloch group.

Since $e^{w_a} = z_a$ exactly, and not only up to sign, the Rogers dilogarithm of one term is
$$
  \mathrm{Li}_2(z_a) + w_a\log(1 - z_a) - \frac{w_af_a}2 - \frac{\pi^2}6
  = \mathrm{Li}_2(z_a) - c_aw_a + \frac{w_af_a}2 - \frac{\pi^2}6 \pmod{\pi^2},
$$
since $\log(1 - z_a) = f_a - c_a$. For the sum of the products $w_af_a$ we collect by lines and use the equations again:
$$
  \sum_as_a\,w_af_a = \sum_ku_k\sum_as_a\ell_{ak}f_a = \sum_{k,j}B_{kj}\,u_ku_j .
$$
Half of this is the quadratic term of $V$. So the sum over all tiles is $V(u)$. $\square$
