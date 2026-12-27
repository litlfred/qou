# qou-g0n2: the A2 covariance at large n from the Bessel kernel (preregistered diagnostic probe)

**Date:** 2026-12-26. **Bean:** qou-g0n2 (A1b leg of the covariance-kernel epic; feeds qou-ogrk).
**Probe:** [`computations/probes/covariance_kernel_a2_bessel_cauchy_probe.py`](../../computations/probes/covariance_kernel_a2_bessel_cauchy_probe.py).
**Status:** preregistered in `de9a2e8561` before the first run. **Result:** H0, H1, H2 PASS; H3 undecided. See [Result](#result).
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

## Result

Run of the probe at `76cd54c561`, 320-bit ball arithmetic, about 70 minutes.

| test | outcome |
|---|---|
| H1 validation, $n = 12, 24, 36, 48$ | **PASS**: kernel and exact values agree to $4\cdot10^{-46}$, $9\cdot10^{-47}$, $1\cdot10^{-45}$, $2\cdot10^{-46}$ relative |
| H0 truncation, $n = 128$ | **PASS**: $m^*$ + 30 and $M \times 5/4$ change $A(128)$ by $4\cdot10^{-46}$ relative |
| H2 sign | **PASS**: $A(n) > 0$ at every computed $n$ |
| H3 scale law | **undecided** under the preregistered rule |

| n | A(n) | $r_1 = A/n^{3/2}$ | $r_2 = A/(n^{3/2}\sqrt{\ln n})$ |
|---|---|---|---|
| 48 | 46.175678904 (exact) | 0.138853 | 0.070571 |
| 64 | 73.125637712 | 0.142824 | 0.070034 |
| 96 | 138.16176545 | 0.146886 | 0.068753 |
| 128 | 216.50136042 | 0.149502 | 0.067871 |
| 192 | 405.78929891 | 0.152528 | 0.066521 |
| 256 | 632.32354095 | 0.154376 | 0.065557 |
| 384 | 1177.8903848 | 0.156534 | 0.064169 |
| 512 | 1828.2939610 | 0.157812 | 0.063184 |

**H3, against the preregistered rule.** The log law fails its first condition: $r_2(512) = 0.8953\,r_2(48)$,
outside the $\pm 5\%$ band (it leaves the band at $n = 192$). The pure $n^{3/2}$ law fails its first
condition: $r_1(512)/r_1(256) - 1 = 2.2\%$, not below $1\%$. So the verdict is *undecided*.
The qou-ogrk observation that $c(n) = r_2(n) \approx 0.0706$ is stable on $41 \le n \le 48$ does not
persist: $r_2$ falls steadily from $n = 48$ to $n = 512$. The $\sqrt{\ln n}$ fit is refuted at scope (a)
as a description of $A(n)$ beyond $n = 48$; the caution recorded in qou-ogrk (PR #19933) was right.

**Post-hoc observation (not preregistered, not evidence).** The increments of $r_1$ per doubling of
$n$ are $0.00668$ ($64 \to 128$), $0.00487$ ($128 \to 256$), $0.00343$ ($256 \to 512$); successive ratios
$0.729$ and $0.705$, close to $1/\sqrt 2$. That is the pattern of $r_1(n) = r_\infty - c\,n^{-1/2}$.
Solving on the pairs $(128, 256)$ and $(256, 512)$ gives the same values to three digits,
$r_\infty \approx 0.166$ and $c \approx 0.188$, that is $A(n) \approx 0.166\,n^{3/2} - 0.19\,n$. This is a fit to the
data it was read from; it becomes evidence only through a new preregistered test, for example
the prediction $r_1(1024) \approx 0.1602$ (within $\pm 0.0005$).

**Deviations from the preregistration, disclosed.**

1. The first run (same day, before any result was recorded) printed H1 **FAIL** at $n = 12$ and
   $n = 24$ (relative errors $7\cdot10^{-5}$ and $7\cdot10^{-11}$) and was stopped. Two defects, both in the
   quadrature, neither in the hypotheses or thresholds: (a) the node $\theta = -n$ was built as
   $n(\cos\pi + i\sin\pi)$ in ball arithmetic, whose imaginary ball straddles the branch cut of
   $\sqrt\theta$, so that node carried a radius of about $10^{14}$; it is now built exactly as $-n$.
   (b) The preregistration estimated the aliasing weight as $e^{-M^2/(2n)}$ and set $M \approx 13.6\sqrt n$;
   that estimate holds only for $M \ll n$ and undercounts $M$ at small $n$. The probe now takes the
   smallest even $M$ with $n^M n!/(n+M)! < 10^{-50}$, decided in exact integers. The H0 test uses
   $M \times 5/4$ on that rule, in place of "$M$ by 25 %" on the old one.
2. Both fixes were committed (with the probe) before the second run, which is the one reported.

## What this does and does not settle

- Positivity of $A(n)$ (the A2 claim) now has numerical support to $n = 512$, with the arithmetic
  tracked and the truncations checked; it is not a proof and the bean stays open.
- The constant needed for an asymptotic proof is not $0.0706$ in front of $n^{3/2}\sqrt{\ln n}$. The data
  favour $A(n) \sim r_\infty n^{3/2}$ with $r_\infty$ near $0.166$, which is the regime a Gaussian
  (Kerov CLT) computation of $\mathrm{Cov}(\ln f, \omega_3)$ would address. Deriving $r_\infty$ is the next step.

## Reproduce

```
cd ~/space_cats/qou && git fetch && git switch claude/project-thread-pdf72c && git pull && \
  python3 -u computations/probes/covariance_kernel_a2_bessel_cauchy_probe.py
```
Needs `python-flint` (0.9). Full run about 70 minutes on this container.

## Follow-up preregistration: n = 1024 (committed before the run)

The post-hoc form $r_1(n) = r_\infty - c\,n^{-1/2}$ with $r_\infty \approx 0.166$, $c \approx 0.188$ was read
from the table above. It is tested here on a value it was not fitted to.

- **H4.** $r_1(1024) = A(1024)/1024^{3/2}$ lies in $[0.1597, 0.1607]$ (prediction $0.1602 \pm 0.0005$).
- **H5.** $A(1024) > 0$.

Same probe, same 320-bit precision, same window rule $m^* = \lceil e\sqrt n\,\rceil + 60$ and the exact alias
rule ($M = 524$). Run with `--single 1024`. No threshold is changed after the run. If H4 fails, the
$n^{-1/2}$ form is refuted at scope (a) as a description of $r_1$.

### Result of the follow-up

Run at `--single 1024`, 24 minutes: $A(1024) = 5250.9192158$, $r_1(1024) = 0.160245$, $r_2(1024) = 0.060866$.

- **H4 PASS.** $r_1(1024) = 0.160245$, inside $[0.1597, 0.1607]$, and $4.5\cdot10^{-5}$ from the prediction $0.1602$.
- **H5 PASS.** $A(1024) > 0$.

The form $A(n) \approx r_\infty n^{3/2} - c\,n$ with $r_\infty \approx 0.166$, $c \approx 0.188$ predicted an
unseen value to about four digits. It is now a tested description of $A(n)$ on $64 \le n \le 1024$,
not a derived one. $r_2$ keeps falling (0.0609), which confirms that the $\sqrt{\ln n}$ form fails.

**Next step: derive $r_\infty$.** The leading term $r_\infty n^{3/2}$ is Gaussian scale, so it should come from
the joint CLT of $\ln f^\lambda$ and $\omega_3$. Literature to read first:
- Bogachev–Su, *Gaussian fluctuations of Young diagrams under the Plancherel measure* (math/0607635);
- Kerov's CLT for $\omega_3$;
- Ivanov–Olshanski (math/0304010).

None of these gives $\mathrm{Cov}(\ln f, \omega_3)$ directly, as far as the qou-ogrk literature search found.

## Why the scale is n^{3/2}: bookkeeping (argument, not a proof)

Earlier notes on bean qou-ogrk read the measured n^{3/2} growth as a puzzle:
the first variation of the Vershik–Kerov hook functional vanishes at the
limit shape, which seemed to predict a smaller covariance. The puzzle comes
from a miscount of the size of ω₃, not from the hook functional.

1. **Var(ω₃) = |C₃| = n(n−1)(n−2)/3, exactly.** ω₃ = Σ c² − C(n,2) is the
   central character of the 3-cycle class sum (Jucys–Murphy), so character
   orthogonality gives E[ω₃] = 0 and Var(ω₃) = |C₃|. (Already recorded as
   M₂ = |C₃| on bean qou-ogrk; checked here at n = 10, 20, 30: 240, 2280, 8120.)
   So ω₃ fluctuates at n^{3/2}, which is Kerov's third Chebyshev mode
   ([Ivanov–Olshanski, math/0304010, eq. (0.3)](../../library/arxiv-math-0304010v1/sections/page-003.md),
   ξ₃/√3 after scaling).
2. **Write the constant on the correlation scale.** Put
   κ₃(n) := −Cov(ln f, ω₃)/√Var(ω₃) = A(n)/√|C₃|. The measured r∞ ≈ 0.166
   corresponds to κ₃(∞) = r∞·√3 ≈ 0.288. From the table above:

   | n | κ₃(n) = A/√\|C₃\| |
   |---|---|
   | 64 | 0.25332 |
   | 128 | 0.26202 |
   | 256 | 0.26896 |
   | 512 | 0.27414 |
   | 1024 | 0.27796 |

   So the claim A ~ r∞ n^{3/2} is the same as: ln f has an O(1) covariance
   with the unit-variance third Kerov mode. Nothing has to grow.
3. **Where an O(1) covariance can come from.** Write
   ln f = ½ ln n! − n·θ(ω) − √n·G(ω) + …, with ω the scaled profile.
   Profile fluctuations are δ ~ n^{−1/2}. The order-n term θ is stationary
   at the limit shape (Vershik–Kerov), so its contribution to the covariance
   with a single mode is even in δ to first order and drops out; this is the
   cancellation the earlier notes had in mind. The order-√n term G is not
   stationary in general, and its first variation along mode 3 gives
   √n·(n^{−1/2}) = O(1). So the vanishing first variation removes the order-n²
   candidate and leaves exactly n^{3/2}, matching the measurement.
4. **What is still missing.** κ₃(∞) is the derivative of the order-√n part
   of ln f along the third Kerov mode (plus any same-order contribution from
   third-order terms of θ summed up to the lattice scale). The order-√n part
   comes from the boxes near the rim, where hooks are O(1) and the
   continuum integral is not accurate. Bufetov ([arXiv:1001.4275](https://arxiv.org/abs/1001.4275))
   proves the value of this term at the limit shape (the Plancherel entropy),
   not its gradient. No held or found source gives the gradient, so the
   constant is not derived here.

What this settles: the n^{3/2} law has a mechanism, and the "first variation
vanishes" objection is answered (scope (a): it removes one order, not the
covariance). What it does not settle: the value 0.288, and A2 (A(n) ≥ 0 for
all n) stays open (rule 13a).
