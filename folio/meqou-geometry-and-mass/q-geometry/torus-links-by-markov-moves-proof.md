Let $\omega_m = \sigma_{m-1} \cdots \sigma_2\, \sigma_1$. For $r \le m$ let $\omega_r$ also be the element $\sigma_{r-1} \cdots \sigma_1$ of $B_m$. Let $r \le s$; the other case follows by symmetry.

**Three facts.**

(a) For $1 \le i < m - 1$ we have $\gamma_m\, \sigma_i = \sigma_{i+1}\, \gamma_m$ in $B_m$. Indeed, $\sigma_i$ commutes with $\sigma_{i+2}, \dots, \sigma_{m-1}$, then $\sigma_i \sigma_{i+1} \sigma_i = \sigma_{i+1} \sigma_i \sigma_{i+1}$, and $\sigma_{i+1}$ commutes with $\sigma_1, \dots, \sigma_{i-1}$.

(b) The element $\gamma_m^{\,m}$ is the full twist. It is central in $B_m$.

(c) The half twist $h \in B_m$ satisfies $h\, \sigma_i = \sigma_{m-i}\, h$. So $h^{-1} \gamma_m h = \omega_m$.

From (b) and (c) we get $\omega_m^{\,m} = h^{-1} \gamma_m^{\,m} h = \gamma_m^{\,m}$.

**A power on one more strand.** Let $1 \le r \le m$. Then in $B_{m+1}$
$$
  \gamma_{m+1}^{\,r} = \gamma_m^{\,r}\; \sigma_m\, \sigma_{m-1} \cdots \sigma_{m-r+1} . \tag{1}
$$
For $r = 1$ this is $\gamma_{m+1} = \gamma_m\, \sigma_m$. If it holds for some $r < m$, then we multiply by $\gamma_{m+1}$ on the right. By (a), in $B_{m+1}$, $\sigma_m \cdots \sigma_{m-r+1}\, \gamma_{m+1} = \gamma_{m+1}\, \sigma_{m-1} \cdots \sigma_{m-r} = \gamma_m\, \sigma_m\, \sigma_{m-1} \cdots \sigma_{m-r}$. This is (1) for $r + 1$.

**One strand less.** Let $1 \le r \le m$ and $j \ge 0$. We show that
$$
  \omega_r^{\,j}\, \gamma_{m+1}^{\,r} \in B_{m+1} \qquad \text{and} \qquad \omega_r^{\,j+1}\, \gamma_m^{\,r} \in B_m \tag{2}
$$
are connected by one stabilisation with the sign $+$ and by conjugations. Let $v = \sigma_{m-1} \cdots \sigma_{m-r+1}$, a product of $r - 1$ generators of $B_m$. By (1) the first braid is $\omega_r^{\,j}\, \gamma_m^{\,r}\, \sigma_m\, v$. It is conjugate to $v\, \omega_r^{\,j}\, \gamma_m^{\,r}\, \sigma_m$, and there $\sigma_m$ occurs only once. An inverse stabilisation removes it, and $v\, \omega_r^{\,j}\, \gamma_m^{\,r} \in B_m$ is conjugate to $\omega_r^{\,j}\, \gamma_m^{\,r}\, v$.

Let $a = m - r$. By (a), used $a$ times, $\gamma_m^{\,a}\, \sigma_i = \sigma_{i+a}\, \gamma_m^{\,a}$ for $1 \le i \le r - 1$. So $v = \gamma_m^{\,a}\, \omega_r\, \gamma_m^{-a}$. With (b) we get
$$
  \gamma_m^{\,r}\, v = \gamma_m^{\,m}\, \omega_r\, \gamma_m^{-a} = \omega_r\, \gamma_m^{\,m - a} = \omega_r\, \gamma_m^{\,r} .
$$
This is (2).

**The end.** We start with $\gamma_s^{\,r} \in B_s$ and use (2) for $m = s - 1, \dots, r$. After $s - r$ steps we have $\omega_r^{\,s-r}\, \gamma_r^{\,r} \in B_r$. This is $\omega_r^{\,s-r}\, \omega_r^{\,r} = \omega_r^{\,s} = h^{-1} \gamma_r^{\,s}\, h$ with the half twist $h$ of $B_r$. It is conjugate to $\gamma_r^{\,s}$.

**The constant.** A conjugation does not change $\mathrm{tr}$. At each of the $s - r$ steps the trace before the step is $\kappa$ times the trace after it. $\square$
