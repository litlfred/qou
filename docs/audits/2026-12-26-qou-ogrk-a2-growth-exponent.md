# qou-ogrk: how fast the A2 covariance grows (preregistered probe)

**Date:** 2026-12-26. **Bean:** qou-ogrk (A2 leg of the covariance-kernel epic qou-x631).
**Probe:** [`computations/probes/covariance_kernel_a2_growth_exponent_probe.py`](../../computations/probes/covariance_kernel_a2_growth_exponent_probe.py),
preregistered in commit `92972b770c` before it was first run.
**Result:** H1 PASS, H2 FAIL. The mechanism tested is refuted at scope (a).

## Quantity

$\nu_v = \mathrm{Cov}_{\mathrm{Planch}}(N_v, \omega_3)$, where $N_v$ counts the boxes of hook length $v$
and $\omega_3 = \sum_\square c(\square)^2 - \binom n2$. By the hook-length formula,
$\mathrm{Cov}_{\mathrm{Planch}}(\ln f^\lambda, \omega_3) = -A(n)$ with $A(n) = \sum_v \nu_v \ln v$.
The A2 leg is the claim $A(n) \ge 0$ for all $n$.

The computation is exact. $\nu_v$ is computed in $\mathbb Q$. Each $\ln v$ is enclosed between
rational bounds taken from the atanh series, with a proven bound on the tail.
The enclosure of $A(40)$ has width $7\cdot 10^{-5}$.

## Mechanism tested, and the preregistered hypotheses

To leading order $\ln f^\lambda$ is the Vershik–Kerov hook functional of the diagram, and the limit
shape is its constrained maximiser. So the first variation of the functional vanishes there. That
suggests the fluctuations of $\ln f$ are quadratic in the profile fluctuation, while $\omega_3$ is linear
in it (Kerov's CLT, scale $n^{3/2}$). If so, the Gaussian-order covariance cancels, and a linear
$1/\sqrt n$ discrete correction would make $A(n)$ grow like $n$.

- **H1.** $A(n) > 0$ for every $n = 3,\dots,40$.
- **H2.** The local exponent $e(n) = \ln(A(n)/A(n-5))/\ln(n/(n-5))$ at $n = 40$ lies in $[0.75, 1.25]$.

## Result

| n | A(n) | A(n)/n | e(n) |
|---|---|---|---|
| 10 | 3.4794513 | 0.348 | 2.061 |
| 20 | 10.968134 | 0.548 | 1.633 |
| 30 | 21.717755 | 0.724 | 1.644 |
| 35 | 27.727744 | 0.792 | 1.585 |
| 40 | 34.606880 – 34.606946 | 0.865 | **[1.65967, 1.65969]** |

The full table for $n = 3..40$ is printed by the probe. It ran in 8 min 48 s.

- **H1 PASS.** $A(n) > 0$ for every $n \le 40$. This agrees with the existing corpus check.
- **H2 FAIL.** The exponent $e(40) = 1.6597$ lies outside $[0.75, 1.25]$. From $n = 20$ to $40$, $e(n)$
  oscillates between $1.56$ and $1.70$, and it does not fall.

## What it means

**Scope (a).** The mechanism stated above does not hold. The Gaussian-order covariance of
$\ln f$ and $\omega_3$ does not cancel. $A(n)$ grows at least as fast as the
$\omega_3$ fluctuation scale $n^{3/2}$, not like $n$. So $\ln f$ has a component that is linear in the
profile fluctuation and correlated with $\omega_3$ at the leading order. The first-variation argument
misses it, probably because the profile fluctuations live at the $\sqrt{\log n}$ bulk scale
(Bogachev–Su, arXiv math/0607635), where the smooth hook functional is not the right model.

This is not a refutation of A2. A2 holds for all $n \le 40$, and nothing here bears on larger $n$.

**An observation, not preregistered.** The local exponent of $n^{3/2}\sqrt{\log n}$ is
$1.5 + 1/(2\ln n)$. That is $1.636$ at $n = 40$, which is inside the observed band $1.56$–$1.70$. This was
noticed after the run. It is a candidate scale, not a finding, and it would need its own preregistered
test, for example at a larger $n$ or on the second difference.

**For a proof.** A positive leading-order term is good news for a proof of A2 at large $n$. If
$\mathrm{Cov}(\ln f, \omega_3)$ has a Gaussian-order limit
$-c\, n^{3/2} g(n)$ with $c > 0$ computable from Kerov's CLT, then A2 for large $n$ reduces to
computing $c$ and bounding the error, with exact enumeration covering small $n$. That is the
"effective Route 1" in
[`2026-07-24-covariance-kernel-literature-assessment.md`](2026-07-24-covariance-kernel-literature-assessment.md),
and this result says its main term does not vanish.

## Literature checked first

- Bufetov, *On the Vershik–Kerov conjecture concerning the Shannon–McMillan–Breiman theorem for the
  Plancherel family*, GAFA 2012, arXiv 1001.4275. This proves the law of large numbers for
  $\ln f^\lambda$, not its covariance with a character ratio.
- Bogachev–Su, *Central limit theorem for random partitions under the Plancherel measure*,
  arXiv math/0607635. This gives the bulk profile CLT at scale $\sqrt{\log n}$.
- Ivanov–Olshanski, Kerov's CLT, arXiv math/0304010 (held: `library/0304010v1`). This gives the covariance
  structure of $\omega_3$, inside the algebra of polynomial functions, which does not contain $\ln f$.

No paper found states the asymptotic covariance of $\ln f^\lambda$ with $\omega_3$. The two arXiv
entries above are not held in `library/`. Under the light-ingest ruling of 2026-12-04, only a citation
is needed unless a derivation relies on a specific result.

## Status

The bean qou-ogrk stays open. A2 is an open conjecture (rule 13a).

## Follow-up: scale law on new n = 41..48 (preregistered)

**Probe:** [`computations/probes/covariance_kernel_a2_scale_law_probe.py`](../../computations/probes/covariance_kernel_a2_scale_law_probe.py),
preregistered in commit `0b8ab11695` before any run at $n \ge 41$.

After the first run it was noticed that $c(n) = A(n)/(n^{3/2}\sqrt{\ln n})$ was nearly flat on
$n = 20..40$. That observation was then tested on data that had not yet been computed:

- **H3.** $c(n) \in [0.0700, 0.0725]$ for every $n = 41..48$.
- **H4.** $d(n) = A(n)/n^{3/2}$ is still rising: $d(48) > d(40)$.

| n | A(n) | c(n) | d(n) |
|---|---|---|---|
| 40 | 34.60688 | 0.07122 | 0.13680 |
| 41 | 36.02197 | 0.07121 | 0.13721 |
| 44 | 40.17747 | 0.07077 | 0.13766 |
| 46 | 43.06954 | 0.07056 | 0.13805 |
| 48 | 46.17541 | 0.07058 | 0.13885 |

The $c$ and $d$ columns are shown to five digits for display only. The band test is decided in exact arithmetic.

- **H3 PASS.** Every $c(n)$ is inside the band, decided exactly by squaring.
- **H4 PASS.** $d(48) > d(40)$, so the plain $n^{3/2}$ law has not yet set in.

**Reading.** On new data, $A(n) = -\mathrm{Cov}_{\mathrm{Planch}}(\ln f, \omega_3)$ follows
$c\, n^{3/2}\sqrt{\ln n}$ with $c \approx 0.0706$ to within about 1 %.
From $n = 41$ to $46$, $c(n)$ drifts down slowly, then levels off at $n = 46$–$48$. The band was
3.5 % wide, so this does not separate $\sqrt{\ln n}$ from nearby powers such as $(\ln n)^{0.45}$.
It does say that $\ln f$ and $\omega_3$ keep a correlation that does not vanish. If
$\mathrm{Var}(\ln f) \sim \kappa \ln n$, the correlation coefficient tends to
$c\sqrt 3/\sqrt\kappa$.

**What a proof would need next.** Compute the coefficient of the third Kerov–Chebyshev mode
(the $\omega_3$ direction) in the linear part of $\ln f^\lambda$. That is not in the literature found,
because $\ln f$ lies outside the algebra of polynomial functions on Young diagrams. If that coefficient
is non-zero with the right sign and the remainder is controlled, A2 for large $n$ follows. A2 stays
open (rule 13a).

**Caution on the $\sqrt{\ln n}$ fit (heuristic, not derived).** Suppose $\ln f$ were, to leading order,
a linear functional $\sum_k a_k \xi_k$ of Kerov's independent Gaussian modes, and $\omega_3 \approx
n^{3/2}\xi_3/\sqrt3$. Then $\mathrm{Cov}(\ln f, \omega_3) \approx n^{3/2} a_3/\sqrt 3$. That is
$n^{3/2}$ times a constant, with no $\sqrt{\ln n}$ factor, even though $\mathrm{Var}(\ln f)$ can grow like
$\ln n$ through the high modes. In that model, the $\sqrt{\ln n}$ shape on $n \le 48$ would just be
$d(n)$ approaching its limit slowly. So the data fit two different readings: a slow approach of $d(n)$
to a constant, or a mechanism beyond the Gaussian-linear model. They have different consequences for
a proof. Separating them needs larger $n$, or a derivation of $a_3$. Neither the first-variation picture
(refuted above) nor the literature found gives $a_3$.

Literature searched for this step: Kerov, *Gaussian limit for the Plancherel measure*; Ivanov–Olshanski
(math/0304010); Śniady (math/0501112); Dołęga–Śniady (1704.02352). None treats $\ln f^\lambda$ as a
fluctuating statistic.
