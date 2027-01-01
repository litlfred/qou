Fix $q > 0$ and a period $L > 0$, and write $z = e^{2\pi i s/L}$ for $s \in \mathbb{R}$. For $k \in \mathbb{Z}$ put

```tex
\[
  [k]_q \;=\; \sum_{j=0}^{|k|-1} q^{\,|k|-1-2j},
\]
```

so $[0]_q = 0$, $[k]_q = [-k]_q$, and $[k]_q = (q^k - q^{-k})/(q - q^{-1})$ for $k \ge 1$ and $q \ne 1$.

The **:defterm[$q$-Fourier model]{#q-fourier-model}** is the following data.

1. The Hilbert space $\mathcal{H} = \ell^2(\mathbb{Z})$ of coefficient sequences $\hat v = (\hat v_k)_{k \in \mathbb{Z}}$ with $\sum_k |\hat v_k|^2 < \infty$, realised as $L$-periodic functions $v(s) = \sum_k \hat v_k z^k$.
2. The $q$-Laplacian $\Delta_q$, the diagonal operator $(\Delta_q \hat v)_k = [k]_q^2\,\hat v_k$ on the domain $\{\hat v : \sum_k [k]_q^4 |\hat v_k|^2 < \infty\}$.
3. The $q$-Sobolev space $H^1_q = \{\hat v : \lVert v \rVert_{H^1_q}^2 = \sum_k (1 + [k]_q^2)\,|\hat v_k|^2 < \infty\}$.

The eigenvalue $[k]_q^2$ on the mode $z^k$ is the one computed from the $q$-derivative $D_q(z^k) = [k]_q z^{k-1}$ in the [Kelvin dispersion derivation](#prop:kelvin-dispersion-derivation).
