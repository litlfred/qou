# Non-Circular First-Principles Audit of Reopened `N20` (2026-12-25)

**Scope:** First-principles algebraic and countermodel audit of **reopened Named Choice `N20`** (reopened by Owner Ruling PR `#19344` following `docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md`).
- **Lean 4 certificate:** `QOU.StandardModel.N20NonCircularLevelAlgebraBridge` (`folio/quantum-observable-universe/lean/QOU/StandardModel/N20NonCircularLevelAlgebraBridge.lean`; pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 [Field]/ℝ/ℂ/ℚ/Matrix/Classical`, `0` global instances).
- **Dual 400-bit FLINT + 115-dps `mpmath` + exact `SymPy` witness:** `computations/standard_model/n20_noncircular_level_algebra_probe.py` & `computations/standard_model/n20-noncircular-level-algebra.witness.json` (`fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`, ZERO measurement-based pass/fail gates).

---

## Executive Verdict (`fake_retirements = 0`)

**Owner Ruling PR `#19344` reopening `N20` is 100% mathematically vindicated.**
None of the three clauses flagged by the 2026-12-25 fit audit can be derived non-circularly from QOU's base axioms, `N18` slot-level extensivity, generic-$q > 1$ semisimplicity, or `N36` (`-q⁻¹` matter-pair exclusion on $V \otimes V$) alone:

| Clause of Reopened `N20` | Non-Circular Verdict | Exact Proved Obstruction / Countermodel |
|---|---|---|
| **Clause A:** One-generator homogeneous quadratic level algebra $R[\psi]/(I\psi^2)$ | **Independent structural premise** *(NOT derivable from strand braiding alone)* | (A1) A single idempotent/TL projector $e^2 = e$ collapses $\prod_{m<M}(1 + t_m e) = 1 + (\prod(1 + t_m) - 1)e$ to an affine 1-mode functional (`single_idempotent_multi_level_collapse`). (A2) Spin-1 / BMW braiding obeys the **cubic** minimal polynomial $(S-q)(S+q^{-1})(S-q^{-2}) = 0$, whose associated graded algebra is non-quadratic Gentile $r = 2$ ($R[\psi]/(\psi^3)$, character $1 + y + y^2 \ge 1$, globally total!). |
| **Clause B:** Extension of `N36` (DHR / Hecke `-q⁻¹` exclusion) to slot levels | **Requires explicit rank-1 polarisation + extension premise** | (B1) Framing level $m$ is a central grading on the rank-$d$ strand fibre (`d = 2` for $V$, `3` for $W$, `5` for $\mathbf{5}$), so canonical unpolarised `N36` yields $\Lambda(R^d_m)$ with character $(1 + x K_m)^d \neq 1 + x K_m$ for all $d \ge 2$ (`n36_unpolarised_rank_d_exterior_character`; globally total!). Only **rank-1 polarised** `N36` (`d = 1`) kills $v_m \otimes v_m$ (`n36_polarised_rank1_kills_double_occupation`) and recovers $1 + x K_m$. |
| **Clause C:** Totality (Fugacity Totality on $[0, \infty)$ & Core Totality on $(1, \infty)$) | **Independent structural premise** *(NOT implied by generic $q > 1$ semisimplicity)* | (C1) On the **entire physical fidelity domain $x \in [0, 1]$** at ANY $q > 1$, the bosonic Verma Fock space $\mathrm{Sym}(M(-\rho))$ is strictly positive, convergent, `N18`-extensive, and `P_f`-bar-invariant, with uniform floor $1 - x K_m \ge 1 - q^{-1} = \hbar_q > 0$ (`boson_pole_free_on_physical_fidelity_domain`). (C2) Even though $H_3(q)$ is 100% semisimple (`[2]_q > 2, [3]_q > 3`) across all $q > 1$, the Borromean Markov numerator $t(q, q^{-1}) = -(u^3 - 3u - 1)$ ($u = h^2 + 1$) vanishes at the exact algebraic root $u_* = 2\cos(\pi/9) \implies q_* = 1.57334424119898\dots \in (157/100, 158/100)$, destroying `CoreTotal` for the inverse orientation $\hat{R} = e/\omega^2$. |

---

## Exact Non-Circular Decomposition & 3-Clause Mutual Independence

In `QOU.StandardModel.N20NonCircularLevelAlgebraBridge` (`n20_complete_three_clause_independence`), we formalize the 5-model slot-statistics test universe `SlotModel = {exterior, boson, gentile2, spinDoubled, trivialEmpty}` paired with `ChartOrient = {fidelity, inverse}` and prove constructively:

1. **Exact Non-Circular Closure Routes (both force `(exterior, fidelity)` uniquely):**
   - **Route 1 (Original Pre-Retirement `N20`):**
     `(Homogeneous 1-gen quadratic level algebra)` $\wedge$ `(Global fugacity totality on [0, ∞))` $\wedge$ `(Core totality on (1, ∞))` $\Longleftrightarrow$ `(exterior, fidelity)`.
   - **Route 2 (Polarised `N36` Extension):**
     `(Rank-1 polarisation of framing levels)` $\wedge$ `(`N36` extended to slot modes)` $\wedge$ `(Core totality on (1, ∞))` $\Longleftrightarrow$ `(exterior, fidelity)`.

2. **Strict Mutual Independence of All Three Route-1 Clauses** (every 2-of-3 subset admits a verified passing countermodel):
   - **Drop Clause A (quadratic):** BOTH `gentile2` ($1 + y + y^2$, cubic BMW) AND `spinDoubled` ($(1 + y)^2$, unpolarised `N36` on $V$) pass global fugacity totality AND core totality.
   - **Drop Clause C1 (global totality, retaining full physical $[0, 1]$ totality!):** `boson` ($1/(1 - y)$) passes 1-gen homogeneous quadratic, physical $[0, 1]$ totality (`0 < 1 - q^{-1} \le 1 - x K_m`), `N18` level-shift extensivity, `P_f` bar-invariance, AND core totality.
   - **Drop Clause C2 (core totality):** `(exterior, inverse)` passes 1-gen homogeneous quadratic AND global fugacity totality, failing only at the Borromean core zero $q_* = 1.57334424\dots$

---

## Exact Closed-Form Algebraic & 115-dps Numerical Verification

- **Exact closed-form Borromean zero (zero root-finders!):**
  $$t(q, q^{-1}) = 3 - h^4 [3]_q = -\bigl(u^3 - 3u - 1\bigr), \qquad u = h^2 + 1 = q^2 - 1 + q^{-2}.$$
  Since $2\cos(3\theta) = (2\cos\theta)^3 - 3(2\cos\theta) = 1$ at $\theta = \pi/9$, the unique positive root is
  $$u_* = 2\cos(\pi/9) = 1.879385241571816\dots, \qquad q_* = \frac{\sqrt{u_* - 1} + \sqrt{u_* + 3}}{2} = 1.573344241198984\dots$$
  - Cleared integer bracket proved in Lean 4: $t(157/100) > 0$ and $t(158/100) < 0$.
  - FLINT ball residual at $q_*$: $|t(q_*)| \le 9.69 \times 10^{-119}$; semisimplicity persists at $q_*$ (`[2]_{q_*} = 2.20893 > 2`, `[3]_{q_*} = 3.87939 > 3`).
- **Convergent physical-domain slot products at ambient $q_0 = 1.10997858275\dots$, $x = 1$ ($1400$ levels, `max |FLINT - mpmath| < 1e-100`):**
  - Bosonic uniform lower bound on $[0, 1]$: $\hbar_{q_0} = 1 - q_0^{-1} = 0.09908171604\dots > 0$.
  - Bosonic slot denominator $\prod (1 - K_m) = 5.312454239\dots \times 10^{-4} > 0$ and value $\prod (1 - K_m)^{-1} = 1882.369156\dots > 1$ are strictly finite and convergent on all of $[0, 1]$.
  - Strict separation of global-total countermodels at $x = 1$: `P_ext (51.25989774...) < P_Gentile2 (189.8649977...) < P_N36_rank2 (2627.577116...)`.
  - At the $m = 0$ bosonic pole wall $x = q_0 > 1$: bosonic factor $= 0$, exterior $= 2$, Gentile $r = 2$ $= 3$, unpolarised rank-2 `N36` $= 4$.

---

## Recommendation to Register Maintainer

Keep **`N20`** counted as an **active independent structural choice** (`fake_retirements = 0`), explicitly documented by its two equivalent non-circular formulations (`N20SlotLevelAlgebraPremise`): either **(Route 1)** one-generator homogeneous quadratic level algebra + global $[0, \infty)$ fugacity totality + $(1, \infty)$ core totality, OR **(Route 2)** rank-1 polarisation of framing levels + `N36` extended to slot modes + $(1, \infty)$ core totality.
