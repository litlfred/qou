*Let $R$ be a commutative ring and $q \in R$ a unit. For a shape $\lambda = (a, b)$ with $a \ge b \ge 0$ let $J(\lambda) = \sum_{x \in \lambda} q^{2c(x)}$, where $c(x)$ is the content of the box $x$. For $m \ge 0$ put $C_m = q^{m+1} + q^{-(m+1)}$ and $[m]_q = q^{m-1} + q^{m-3} + \dots + q^{1-m}$, so that $(q - q^{-1})[m]_q = q^m - q^{-m}$.*

*(a) Let $L(m)$ be the free $R$-module with basis $v_0, \dots, v_m$, on which*
$$
  Kv_i = q^{m-2i}v_i, \qquad Fv_i = [m-i]_q\,v_{i+1}, \qquad Ev_i = [i]_q\,v_{i-1}
$$
*(with $v_{-1} = v_{m+1} = 0$). Then $(q - q^{-1})^2FE + qK + q^{-1}K^{-1}$ acts on $L(m)$ by the scalar $C_m$.*

*(b) $(q^2 - 1)\,J(\lambda) + 1 + q^{-2} = q^{a+b-1}\,C_{a-b}$.*

*(c) If $R$ is an integral domain and $q$ is not a root of unity, then $J(\lambda) \ne J(\mu)$ for any two different shapes $\lambda, \mu$ with at most two rows and the same number of boxes.*

The number $J(\lambda)$ is the scalar by which the sum of the multiplicative Jucys–Murphy elements acts on the Hecke block of $\lambda$. In [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality) this block is paired with the module $L(a-b)$ of $U_q(\mathfrak{sl}_2)$ [@jimbo1986]. If $q^2 - 1$ is invertible, then by (b) each of the two scalars determines the other, through a factor and a shift that depend only on $q$ and on the number of strands $n = a + b$. So if $R$ is an integral domain in which $q^2 - 1$ is invertible and $q$ is not a root of unity, the two central operators on $(R^2)^{\otimes n}$, one from the braids and one from isospin, carry the same information, and by (c) each of them separates the isospins. The proposition proves the relation between the scalars; the duality has [its own proof](#meqou-foundations:prop:quantum-schur-weyl-duality), for $q$ not a root of unity. [The full twist](#prop:full-twist-two-row-isospin) is another central element with this property: at fixed $n$ its scalars vary as $q^{2T(T+1)}$, where $2T = a - b$.
