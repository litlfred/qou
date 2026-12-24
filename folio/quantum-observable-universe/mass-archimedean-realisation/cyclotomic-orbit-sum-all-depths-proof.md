The idea is to sum the polylogarithm over all $N$-th roots of unity at
once: the character sum $\sum_k \zeta_N^{km}$ keeps only the terms with
$N \mid m$, which rebuilds a rescaled copy of $\zeta(n)$. The Clausen
function is the real or the imaginary part of $\mathrm{Li}_n$ on the unit
circle, and the result is read off by taking the matching part.

**Step 1 (multiplication formula).** For $n \ge 2$ the series
$\mathrm{Li}_n(x) = \sum_{m \ge 1} x^m/m^n$ converges absolutely on
$|x| = 1$, so sums may be exchanged. With $\zeta_N = e^{2\pi i/N}$,

$$
  \sum_{k = 0}^{N - 1} \mathrm{Li}_n(\zeta_N^k)
  = \sum_{m \ge 1} \frac{1}{m^n} \sum_{k=0}^{N-1} \zeta_N^{km}
  = \sum_{j \ge 1} \frac{N}{(Nj)^n}
  = N^{1-n}\,\zeta(n),
$$

because the inner sum is $N$ when $N \mid m$ and $0$ otherwise (it is a
geometric series in the root of unity $\zeta_N^m$). Removing the $k = 0$
term $\mathrm{Li}_n(1) = \zeta(n)$ gives

$$
  \sum_{k = 1}^{N - 1} \mathrm{Li}_n(\zeta_N^k)
  \;=\;
  \bigl(N^{1 - n} - 1\bigr)\, \zeta(n),
$$

and the right-hand side is a real number.

**Step 2 (real and imaginary parts).** On the unit circle,
$\mathrm{Li}_n(e^{i\theta}) = \sum_m \cos(m\theta)/m^n + i\sum_m \sin(m\theta)/m^n$.
The Clausen function $\mathrm{Cl}_n(\theta)$ is the cosine series for odd
$n$ and the sine series for even $n$, so it is
$\mathrm{Re}\,\mathrm{Li}_n(e^{i\theta})$ or
$\mathrm{Im}\,\mathrm{Li}_n(e^{i\theta})$ respectively.

- *$n$ odd:* taking real parts of Step 1 gives
  $\sum_k \mathrm{Cl}_n(2\pi k/N) = (N^{1 - n} - 1)\, \zeta(n)$.
- *$n$ even:* taking imaginary parts gives $0$, since the right-hand side
  of Step 1 is real. This is also visible directly: the sine series is odd
  in $\theta$, and the angles $2\pi k/N$ and $2\pi(N-k)/N$ cancel in pairs.

Sample values are listed in [Table 1](#tbl:cyclotomic-orbit-sum-all-depths-table1-data). $\square$
