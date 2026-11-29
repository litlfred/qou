# Covariance-Kernel Pincer Leg `[A3]` (`qou-4wl1`): Mixed-Cumulant Scaling, Gaussian Linear-Quadratic Padé Mechanism, and Machine-Checked `KernelPincerLegs` Certification

**Date:** 2026-11-28 · **Branch:** `claude/drain-4wl1-a3-leg2-sniady-cumulant-bound-20261128` · **Refs:** `qou-4wl1` (rescoped child of `qou-m6dn` / `qou-x631`) · **Discipline:** Zero fitting, zero `sorry`, zero custom axioms, zero `float64`, `115/85`-dps exact Plancherel combinatorics.

---

## 1. Executive Summary (Self-Contained Cold-Reader Handoff)

For an integer $n \ge 3$ and Young diagram $\lambda \vdash n$ with standard Young tableau hook-length dimension $f^\lambda = n! / \prod_{\square \in \lambda} h(\square)$, Plancherel weight $w_2(\lambda) = (f^\lambda)^2 / n!$, and centred three-cycle content-spread observable $\omega_3(\lambda) = \sum_{\square \in \lambda} c(\square)^2 - \binom{n}{2}$, the dimension-tilted interpolation function (`YoungDiagramKernelPincer.tiltedMean`) is
$$
  g_n(\theta) := \mathbb{E}_{2+\theta}[\omega_3]
  = \frac{\sum_{\lambda \vdash n} (f^\lambda)^{2+\theta}\,\omega_3(\lambda)}{\sum_{\lambda \vdash n} (f^\lambda)^{2+\theta}},
  \qquad \theta \in [0, 1],
$$
with $g_n(0) = 0$ identically (`SecondMomentKernelVanishes.tiltedMean_zero`), $g_n(1) = \mathrm{cov}(n)/\sum_{\lambda \vdash n}(f^\lambda)^3$, linear main term $g_n'(0) = \mathrm{Cov}_{\mathrm{Planch}}(\ln f^\lambda, \omega_3)$ (`Leg [A2]`, bean `qou-ogrk`), and Taylor remainder $R_n := g_n(1) - g_n'(0)$.

Bean `qou-4wl1` tracks **Leg `[A3]`** of the two-leg pincer (`YoungDiagramKernelPincer.KernelPincerLegs`):
$$
  |R_n| = \bigl|g_n(1) - g_n'(0)\bigr| < \bigl|g_n'(0)\bigr| = -g_n'(0).
$$

Because $|g_1 - d| < -d \iff 2d < g_1 < 0$ (`MixedCumulantTiltBounds.abs_sub_lt_neg_iff`), proving Leg `[A3]` for all $n \ge 3$ implies **both** Leg `[A2]` ($g_n'(0) < 0$) **and** the full open covariance-kernel conjecture ($\mathrm{cov}(n) < 0$ for all $n \ge 3$, open for $n \ge 21$). Accordingly, the unconditional **all-$n$** inequality remains open alongside `qou-x631` and `qou-ogrk`. This tranche resolves the open structural questions on `qou-4wl1`'s rescoped route and lands four machine-checked and `85`-dps deliverables:

1. **Why Mixed Plancherel Cumulants Do Not Decay by $n^{-1}$ per Copy of $\ln f^\lambda$:**
   Differentiating the bivariate cumulant generating function $K_n(\theta, \eta) = \ln \mathbb{E}_2[\exp(\theta \ln f^\lambda + \eta \omega_3)]$ at $\eta = 0$ identifies $g_n^{(m)}(\theta) = \kappa_{m+1}^{(2+\theta)}(\ln f^\lambda, \dots, \ln f^\lambda, \omega_3)$. Earlier notes hypothesised that Śniady genus scaling might suppress higher mixed cumulants by $O(n^{-1})$ per copy of $\ln f^\lambda$. High-precision evaluation through $n = 35$ (`14,883` partitions) refutes $n^{-1}$ decay and identifies the exact mechanism: in the Kerov Gaussian mode basis, $\ln f^\lambda - \mathbb{E}_2[\ln f^\lambda]$ carries **both** a linear projection $\alpha_n \xi_3$ onto the normalised three-cycle mode $\xi_3 = \omega_3 / \sigma_n$ ($\sigma_n = \sqrt{n(n-1)(n-2)/3} \sim n^{3/2}/\sqrt{3}$) **and** an $\Theta(1)$-variance quadratic $\chi^2$ term $-\frac{\gamma_n}{2}(\xi_3^2 - 1)$ from the second variation of the Vershik–Kerov hook integral around its equilibrium shape. Chaining $m - 1$ quadratic factors between $\alpha_n \xi_3$ and $\sigma_n \xi_3$ yields the parameter-free **Gaussian linear-quadratic Padé model**
   $$
     g_n^{\mathrm{GQF}}(\theta) = \frac{g_n'(0)\,\theta}{1 + \gamma_n\,\theta},
     \qquad \gamma_n := \frac{g_n''(0)}{2\,|g_n'(0)|} = \frac{\kappa_3(\ln f^\lambda, \ln f^\lambda, \omega_3)}{2\,|\mathrm{Cov}_2(\ln f^\lambda, \omega_3)|} > 0.
   $$
   Every Taylor coefficient $a_m = g_n^{(m)}(0)/m! \approx g_n'(0)(-\gamma_n)^{m-1}$ is therefore $\Theta(n^{3/2})$ for all $m \ge 1$ (no genus decay in $m$), alternates in sign as $(-1)^m$, and produces an $\Theta(1)$ relative remainder
   $$
     \frac{|R_n|}{|g_n'(0)|} \approx \frac{\gamma_n}{1 + \gamma_n} \in (0.10, 0.46) < 1.
   $$
   At $n = 25$ (`1,958` partitions), the zero-parameter Padé formula gives $\gamma_{25}/(1 + \gamma_{25}) = 0.313001$ against the exact value $|R_{25}|/|g_{25}'(0)| = 0.313780$ (absolute discrepancy $7.8 \times 10^{-4}$).

2. **Exact Arbitrary-Tilt Mixed-Cumulant Calculus & Mean-Value Remainder Reduction in Lean 4 (`0 sorry`):**
   - `HeckeTemperleyLieb/MixedCumulantTiltBounds.lean` (`[CommRing R]` / `[Field K]` / `[LinearOrderedField K]`, zero `QOU.*` or transcendental imports) proves the division-free centred cumulant identities `cleared_centered_cumulant2_eq` and `cleared_centered_cumulant3_eq`, the Gaussian Padé geometric partial-sum identity `gqf_pade_cleared_identity`, unconditional Padé remainder domination `gqf_pade_remainder_domination` (`|R| < |g'(0)|` for every $\gamma > 0$), and the explicit integer counterexample `sign_alternating_abs_dominated_not_hankel_psd` (`(a_1,\dots,a_5) = (-100, 10, -4, 3, -1)`, $2 \times 2$ Hankel minor $+2000 > 0$, $3 \times 3$ Hankel quadratic form $-96 < 0$).
   - `QOU/Transcendental/BraidsAndKnots/YoungDiagramPincerRemainderBounds.lean` proves `hasDerivAt_tiltedMean` ($g_k'(\theta) = \mathrm{tiltedCov}\ k\ \theta$) and `hasDerivAt_tiltedCov` ($g_k''(\theta) = \mathrm{tiltedCumulant3}\ k\ \theta = \kappa_3^{(2+\theta)}(\ln f, \ln f, \omega_3)$) for all $\theta \in \mathbb{R}$, together with the sharp quadratic Mean-Value sandwich `(1/2) m ≤ g_k(1) - covLnF k ≤ (1/2) M` (`tiltedMean_remainder_in_Icc`), reducing `KernelPincerLegs k` to `|κ_3^{(2+θ)}(ln f, ln f, ω_3)| ≤ -2 covLnF k` on $\theta \in [0, 1]$ (`kernelPincerLegs_of_cumulant3_abs_bound`).

3. **Convexity-Antitonicity Endpoint Sandwich Across $4 \le n \le 25$ (`85` dps):**
   Across all $n = 3 \dots 25$, $\kappa_3^{(2+\theta)}(\ln f^\lambda, \ln f^\lambda, \omega_3) > 0$ on $\theta \in [0, 1]$, and for every $4 \le n \le 25$ its maximum on $[0, 1]$ is attained at the Plancherel endpoint $\theta = 0$, certifying
   $$
     0 < R_n < \frac{1}{2}\,\kappa_3^{(\mathrm{Planch})}(\ln f^\lambda, \ln f^\lambda, \omega_3) < \bigl|g_n'(0)\bigr| \qquad (4 \le n \le 25).
   $$

4. **First Unconditional `KernelPincerLegs k` Certification in Lean (`3 \le k \le 14`, `0 sorry`):**
   Using `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`, and `Real.log_two_gt_d9`, `YoungDiagramPincerRemainderBounds` constructs a decidable integer certificate `pincerCertHolds 8 k` over exact `sytDim` and `omega3` enumerations, proving `covLnF_neg_of_le_fourteen`, `leg_A3_strict_of_le_fourteen`, and `kernelPincerLegs_of_le_fourteen` for all $3 \le k \le 14$ with zero `sorry` and zero custom axioms.

---

## 2. Selected `85`-dps Benchmark Values (`a3-leg2-mixed-cumulant-remainder.witness.json`)

| $n$ | $|\{\lambda \vdash n\}|$ | $g_n'(0) = \mathrm{Cov}_2(\ln f, \omega_3)$ | $\frac{1}{2} g_n''(0) = \frac{1}{2}\kappa_3$ | $R_n = g_n(1) - g_n'(0)$ | $|R_n| / |g_n'(0)|$ | Padé $\gamma_n / (1 + \gamma_n)$ | Lean `Q=8` cert |
|---:|---:|---:|---:|---:|---:|---:|:---:|
| 3 | 3 | $-0.462098120373$ | $+0.053383668213$ | $+0.062098120373$ | $0.1343829755$ | $0.1035607259$ | `true` |
| 4 | 5 | $-0.462098120373$ | $+0.273982668783$ | $+0.212098120373$ | $0.4589893597$ | $0.3722182032$ | `true` |
| 6 | 11 | $-1.476486562636$ | $+0.291802206490$ | $+0.185523305437$ | $0.1256518753$ | $0.1650195441$ | `true` |
| 10 | 42 | $-3.479451270534$ | $+1.209363659250$ | $+0.731494873746$ | $0.2102328261$ | $0.2579252279$ | `true` |
| 14 | 135 | $-5.956448427526$ | $+2.878249889527$ | $+2.047508993620$ | $0.3437466166$ | $0.3257892671$ | `true` |
| 18 | 385 | $-9.303712767597$ | $+4.222322511008$ | $+2.981161348644$ | $0.3204270621$ | $0.3121626126$ | — |
| 22 | 1002 | $-13.067211888404$ | $+5.732287029791$ | $+3.698158901135$ | $0.2830105559$ | $0.3049170116$ | — |
| 25 | 1958 | $-16.092665537733$ | $+7.331905465757$ | $+5.049562058823$ | $0.3137803397$ | $0.3130006293$ | — |

---

## 3. Honest Remaining Frontier for All-$n$ (`n \ge 15`)

By `kernelPincerLegs_of_cumulant3_abs_bound`, closing `KernelPincerLegs k` for general $k \ge 15$ reduces analytically to two quantitative Plancherel bounds:
1. **Leg `[A2]` (`qou-ogrk`):** $\mathrm{Cov}_2(\ln f^\lambda, \omega_3) \le -c_1 n^{3/2} < 0$ (`c_1 \approx 0.134`), and
2. **Leg `[A3]` (`qou-4wl1`):** $\sup_{\theta \in [0, 1]} |\kappa_3^{(2+\theta)}(\ln f^\lambda, \ln f^\lambda, \omega_3)| < 2\,|\mathrm{Cov}_2(\ln f^\lambda, \omega_3)|$ (empirically $\le 1.19\,|\mathrm{Cov}_2(\ln f^\lambda, \omega_3)|$ across $4 \le n \le 35$, a $> 40\%$ margin), via quantitative Berry–Esseen control of the Vershik–Kerov hook-integral quadratic fluctuation under tilt $\theta \in [0, 1]$ or fixed-$n$ determinantal point process steepest descent (`qou-g0n2`).

Bean `qou-4wl1` therefore remains `todo` (Rule 13a open analytic bound for $n \ge 15$) with its mixed-cumulant scaling law, Padé mechanism, Mean-Value reduction, and $3 \le k \le 14$ Lean `KernelPincerLegs` base now formally established.
