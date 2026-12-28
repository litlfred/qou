*Let $K$, $p$, $t$, $E_n$ and $H_n$ be as in [the previous proposition](#prop:q-hankel-kernel-orthogonality). Let $c : \mathbb{Z} \to K$ be different from zero at only finitely many places, and put*
$$
  \hat c_n(k) = \sum_{s \in \mathbb{Z}} H_n(k, s)\,c(s) \qquad (k \in \mathbb{Z},\ n \ge 0).
$$
*Let $m \in \mathbb{Z}$. For every $\varepsilon > 0$ in $K$ there is $M_0$ such that for every $M \ge M_0$ there is $n_0$ such that for every $n \ge n_0$*
$$
  \Bigl|\sum_{k=-M}^{M-1} H_n(m, k)\,\hat c_n(k) - E_n^2\,c(m)\Bigr| \le \varepsilon
  \qquad\text{and}\qquad
  \Bigl|\sum_{k=-M}^{M-1} \hat c_n(k)^2 - E_n^2\sum_{s \in \mathbb{Z}} c(s)^2\Bigr| \le \varepsilon .
$$

For $K = \mathbb{R}$, let $\hat c(k)$ be the limit of $\hat c_n(k)$ divided by $(Q;Q)_\infty$. Then the proposition says that applying the transform twice, the second time as a convergent series, gives back every finite sequence, and that $\sum_k \hat c(k)^2 = \sum_s c(s)^2$. Finite sequences are dense in $\ell^2(\mathbb{Z})$, so the transform extends to a unitary and self-inverse operator there. For every $c \in \ell^2(\mathbb{Z})$ the series that defines it converges at each $k$. The classical Hankel transform $g(\lambda) = \int_0^\infty f(x)\,J_\nu(\lambda x)\,x\,dx$ is self-inverse in the same way, $f(x) = \int_0^\infty g(\lambda)\,J_\nu(\lambda x)\,\lambda\,d\lambda$ [@koornwinderswarttouw1992].
