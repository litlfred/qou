# qou-g0n2: the A2 covariance at large n from the Bessel kernel (preregistered diagnostic probe)

**Date:** 2026-12-26. **Bean:** qou-g0n2 (A1b leg of the covariance-kernel epic; feeds qou-ogrk).
**Probe:** [`computations/probes/covariance_kernel_a2_bessel_cauchy_probe.py`](../../computations/probes/covariance_kernel_a2_bessel_cauchy_probe.py).
**Status:** preregistration. This section was committed before the probe was first run.
**Exactness:** non-exact diagnostic, admitted by the owner on 2026-12-26 (card "Allow a non-exact
Bessel-kernel diagnostic probe for bean qou-g0n2?", answer "Allow it as a diagnostic", 14:18:35Z).
The Bessel values are computed in ball arithmetic (python-flint `acb`), so every arithmetic
error is tracked; the window and quadrature truncations are not bounded rigorously and are
checked by the H0 test below. The probe feeds no predicted value, paper text or proof.

## Question

qou-ogrk found $A(n) = \sum_v \nu_v \ln v > 0$ for $n \le 48$, with
$c(n) = A(n)/(n^{3/2}\sqrt{\ln n}) \approx 0.0706$ on $41 \le n \le 48$ while $A(n)/n^{3/2}$ is still rising.
Here $\nu_v = \mathrm{Cov}_{\mathrm{Planch}_n}(N_v, \omega_3)$, $N_v$ counts boxes of hook length $v$, and
$\omega_3 = \sum_\square c(\square)^2 - \binom n2$. Exact enumeration stops near $n = 48$, so it cannot
tell $n^{3/2}\sqrt{\ln n}$ from a slow approach to $n^{3/2}$. This probe computes $A(n)$ for $n$ up to 512.

## Literature

- Borodin, Okounkov, Olshanski, *Asymptotics of Plancherel measures for symmetric groups*
  (math/9905032, held at `library/arxiv-math-9905032v2`). Under the poissonized measure
  $M_\theta$, the set $\{\lambda_i - i\}$ is determinantal with the discrete Bessel kernel
  $\mathsf J(x,y) = \sum_{s \ge 1} J_{x+s} J_{y+s}$, $J_m = J_m(2\sqrt\theta)$ (their Theorem 2 and §2.1).
  Their eq. (1.10) recovers fixed-$n$ quantities exactly from the poissonized ones by the contour
  integral $b_n = \frac{n!}{2\pi i}\oint B(z) e^z z^{-n-1}\,dz$, with the circle $|z| = n$ as the
  natural contour.
- The corpus already holds the 4-point Wick formula and an exact Cauchy depoissonization of
  $\nu_v(n)$ for $n \le 10$ on the small circle $|\theta| = 1/2$
  ([2026-11-28 audit](2026-11-28-covariance-kernel-A1b-bessel-depoissonization.md),
  `computations/deltalambda/boo_bessel_dpp_depoissonization_probe.py`). The small circle loses
  all precision as $n$ grows; this probe uses the radius-$n$ circle of BOO (1.10) instead, and a
  3-point formula (below) in place of the 4-point one.

## Method

Write $P = \sum_\square c(\square)^2$ and $\ln H = \sum_\square \ln h(\square) = \sum_v N_v \ln v$. At fixed $n$,
$\binom n2$ is constant, so $A(n) = \mathrm{Cov}_n(\ln H, P) = E_n[\ln H \cdot P] - \binom n2 E_n[\ln H]$
(the Plancherel mean of $P$ is $\binom n2$). Both moments are recovered from their poissonized
transforms $F(\theta) = e^{-\theta}\sum_k \theta^k b_k / k!$ by $b_n = n!\,[\theta^n]\,e^\theta F(\theta)$, computed
by the trapezoid rule on $|\theta| = n$ with $M$ nodes (aliasing error about $e^{-M^2/(2n)}$).

- $\ln H$ is a particle–hole pair sum: a box of hook $v$ is a particle at $a$ and a hole at $a - v$.
- $P = \sum_x g(x)$ over particles (minus the vacuum value) with $g(x) = x(x+1)(2x+1)/6$.
- So $\mathrm{Cov}_\theta(\ln H, P) = \sum_{a > b} \ln(a-b)\,\mathrm{Cov}(\rho_a \bar\rho_b, P)$, a 3-point
  determinantal sum, which reduces to the matrix $S = \mathsf J\,\mathrm{diag}(g)\,\mathsf J$ plus
  diagonal corrections.
- The kernel is truncated to positions $|x| \le m^*$, $m^* = \lceil e\sqrt n\,\rceil + 60$.

## Preregistered hypotheses

- **H0 (truncation).** At $n = 128$, raising $m^*$ by 30 and $M$ by 25 % changes $A(n)$ by less than
  $10^{-20}$ relative.
- **H1 (validation).** At $n \in \{12, 24, 36, 48\}$ the kernel value of $A(n)$ agrees with the exact
  value $\sum_v \nu_v \ln v$ ($\nu_v$ exact rationals from the qou-ogrk code, $\ln v$ in ball
  arithmetic) to $10^{-20}$ relative. If H1 fails, H2 and H3 are not reported as evidence.
- **H2 (sign).** $A(n) > 0$ at every $n \in \{64, 96, 128, 192, 256, 384, 512\}$.
- **H3 (scale law).** Let $r_1(n) = A(n)/n^{3/2}$ and $r_2(n) = A(n)/(n^{3/2}\sqrt{\ln n})$.
  - *Log law supported* if $r_2(n)$ stays within $\pm 5\%$ of $r_2(48)$ for every computed $n$, and
    $r_1(512)/r_1(48) \ge 1.10$.
  - *Pure $n^{3/2}$ law supported* if $r_1(512)/r_1(256) - 1 < 1\%$ and $r_2(512) < 0.95\, r_2(48)$.
  - Otherwise *undecided*; the table is reported as is.

No threshold is tuned after the run. If the largest $n$ does not finish within 3 hours, it is
dropped and reported as not computed.
