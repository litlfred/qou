# Audit: `F36` Two-Copy Woronowicz Haar Selection of $q^{-1}/([9]_q [10]_q)$, $V_{1/2}$ Doublet Unification with Form B, and Form-C Residual Scale

**Date:** 2026-12-30  
**Lean module:** [`F36TwoCopyWoronowiczHaarSelection.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F36TwoCopyWoronowiczHaarSelection.lean) (Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, locally compiled with Lean `v4.35.0`, `0` errors, `0` warnings, `0` `sorry`)  
**Witness producer:** [`alpha_em_f36_two_copy_woronowicz_haar_probe.py`](../../computations/alpha/alpha_em_f36_two_copy_woronowicz_haar_probe.py)  
**Witness:** [`alpha-em-f36-two-copy-woronowicz-haar-probe.witness.json`](../../computations/alpha/alpha-em-f36-two-copy-woronowicz-haar-probe.witness.json)  
**Scope:** Closing the orientation-selection gap in `F36` (`docs/audits/2026-12-26-haar-form-of-alpha.md`, `QOU/QuantumGroup/HaarConsecutiveDegrees.lean`, PR `#21752`), auditing the Form-C `1/α` `-0.0241 ppb` (`-0.157σ`) residual against natural higher-order scales, and verifying the small-$t$ charge-conjugation bridge for `qou-afb4`.

---

## 1. Executive Summary

PR `#21752` proved via `ZMod 37/41/31` obstructions that **no** $\le 8$-strand Markov trace and **no** single-copy $SU_q(2)$ Haar integral can produce `F36` ($\alpha_{\mathrm{bare}} = q^{-1}/([9]_q [10]_q)$), forcing a **two-copy product Haar observable** on $\mathcal{O}_q(SU(2))^{\otimes 2}$. However, `docs/audits/2026-12-26-haar-form-of-alpha.md` noted that the four extreme factor orders gave $\{q^{-17}, q^{-1}, q^{+1}, q^{+17}\}$, leaving the selection of $q^{-1}$ as a manual choice.

This audit closes the representation-theoretic selection of $q^{-1}$ on $\mathcal{O}_q(SU(2))^{\otimes 2}$ and quantifies the Form-C residual and small-$t$ `qou-afb4` bridge:

1. **Exact Two-Copy Woronowicz Haar Weight-Space Selection of $q^{-1}/([9]_q [10]_q)$ (Lean §1–§2):**
   - For the genus-$4$ torus-knot carrier pair $T(2,9)$ ($c_1 = 9$, spin $s_1 = 4$, **integer/bosonic**) and $T(3,5)$ ($c_2 = 10$, spin $s_2 = 9/2$, **half-integer/fermionic**), every Woronowicz matrix-element pair $(m_1, m_2)$ in $V_4 \otimes V_{9/2}$ has two-copy Haar integral
     $$(h \otimes h)\!\big(|t_{m_1}^{(4)}|^2 \otimes |t_{m_2}^{(9/2)}|^2\big) = \frac{q^{-(m_1 + m_2)}}{[9]_q [10]_q}$$
     in doubled-weight convention $m_1 \in \{-8, -6, \dots, +8\}$, $m_2 \in \{-9, -7, \dots, +9\}$ (`two_copy_woronowicz_haar_weight_law`).
   - **Odd-Parity / No-Singlet Obstruction (`consecutive_degrees_total_weight_odd`):** Because $m_1 \equiv 8 \pmod 2$ and $m_2 \equiv 9 \pmod 2$, the total doubled weight $W = m_1 + m_2$ is **always odd** ($W \in \{-17, -15, \dots, +17\}$, **$W \ne 0$ always**). Thus $V_4 \otimes V_{9/2}$ has **no** trivial singlet $V_0$ ($q^0 = 1$ cannot appear) and a **unique** minimal-spin fundamental doublet **$V_{1/2}$** ($|W| = 1$).
   - **Elimination of $q^{\pm 17}$ & Subspace Universality (`fundamental_doublet_haar_universal`, `doublet_subspace_average_eq_qinv`):** The parallel extreme orientations $q^{\pm 17}$ sit at maximal stretched spin $|W| = 17$ ($V_{17/2}$), whereas **all 9 weight pairs** of the $M = +\frac{1}{2}$ subspace ($W = +1$, including the extreme anti-aligned pair $\delta^8 \alpha^8 \otimes \alpha^9 \delta^9$) yield the **exact same genus-independent value** $q^{-1}/([9]_q [10]_q)$ — so the uniform average over the entire $M = +\frac{1}{2}$ subspace equals $q^{-1}/([9]_q [10]_q)$ identically!
   - **Unique Contractive Orientation Selection (`four_extreme_orientations_strict_order`, `unique_maximal_contractive_odd_weight`):** For $q > 1$, $0 < q^{-17} < q^{-1} < 1 < q < q^{17}$, and $q^{-(2k+1)} < q^{-1} < 1$ for every $k \ge 1$. Thus **`q^{-1}` is uniquely selected** both as the unique contractive state of the minimal-spin doublet $V_{1/2}$ ($|W| = 1$, $H < ([9]_q [10]_q)^{-1}$) and as the unique strict maximum across all 9 contractive strata of $V_4 \otimes V_{9/2}$.

2. **Exact $V_{1/2}$ Doublet Bar-Even / Bar-Odd Unification with Form B (Lean §3):**
   Let $H_+ = q^{-1}/([9]_q [10]_q)$ ($M = +\frac{1}{2}$) and $H_- = q/([9]_q [10]_q)$ ($M = -\frac{1}{2}$), with $D = [9]_q [10]_q$. Proved in pure `[CommRing R]` (`doublet_bar_even_odd_form_b_link`):
   - **Bar-even sum:** $D(H_+ + H_-) = q + q^{-1} = [2]_q$ (exact numerator of Form B's one-loop $H_q = [2]_q/(8\pi)$),
   - **Bar-odd difference:** $D(H_- - H_+) = q - q^{-1} = h$ (exact bar-odd loop parameter of Form B $(1 - h^2 \alpha)$),
   - **Modular product:** $D^2 H_+ H_- = 1$,
   - **Casimir identity:** $D^2 \big((H_+ + H_-)^2 - (H_- - H_+)^2\big) = 4$ ($[2]_q^2 - h^2 = 4$),
   - **Squared doublet splitting:** $D^2 (H_- - H_+)^2 = h^2$.

3. **85-dps Form-C Residual & Natural Next-Order Scale Audit:**
   At `q_proton` (`q = 1.10997858275138081...`):
   - **Form B:** `137.035999126951` (`-0.365226 ppb`, `-2.3833σ`)
   - **Form C:** `137.035999173696` vs CODATA-2022 `137.035999177 ± 0.000000021` → residual **`-3.30424 × 10⁻⁹` (`-0.024112 ppb`, `-0.15734σ`)**, **`6.36×` inside** current experimental 1σ uncertainty (`0.15324 ppb`).
   - Natural next-order scale comparison:
     - $H_q h^4 \alpha^3 = 5.939 \times 10^{-11}$ (`0.000433 ppb`, `55.6×` smaller than `|diff_C|`),
     - $c_2 h^2 \alpha^3 = 1.491 \times 10^{-11}$ (`0.000109 ppb`, `222×` smaller than `|diff_C|`),
     - $(\alpha/\pi)^3 = 1.253 \times 10^{-8}$ (`0.09146 ppb`, **`3.79×` larger** than `|diff_C|`, i.e., `|diff_C| ≈ 0.264 (α/π)^3`).
   - **Conclusion:** Form C already agrees with CODATA-2022 at `-0.157σ` (`6.36×` inside 1σ) with residual at `0.26 (α/π)^3`; no 4-loop parameter addition is warranted.

4. **Small-$t$ Charge-Conjugation Quadratic Reweighting for `qou-afb4` (Lean §4):**
   Under charge conjugation $A \mapsto -A$ of Wilson fermions on $A_4^*$, both $W(A) - W(0) = O(A^2) = O(t)$ and $(-W''(A)) - X = O(A^2) = O(t)$ are even in $A$, so their reweighting covariance $X_\nu(t) - \widehat{X}(t) = O(t^2)$ vanishes at $O(t)$ (`charge_conjugation_reweighting_quadratic`). This matches PR `#21626`'s $A_4^*$ Monte Carlo at $t = 0.0918$, where $|X_\nu - \widehat{X}|/X = 2 \times 10^{-4}$ is $94\times$ smaller than $1 - X_\nu/X = 1.88 \times 10^{-2}$ (ratio to $t^2$ is `0.024`). Consequently (`small_t_dressed_ceiling_from_positive_slope`), positive two-loop damping slope $B_{\mathrm{slope}} > 0$ — driven by our certified 100%-positive $L \le 7$ loops and $L \le 23$ free-field trace sector — forces $P < X$ strictly for all sufficiently small $t$.

### Remaining Open Clauses of `F36`

This audit closes the orientation/factor-order gap (`q^{-1}` vs `q, q^{±17}`) cleanly from $V_4 \otimes V_{9/2}$ representation theory, while two physical-identification clauses from `docs/audits/2026-12-26-haar-form-of-alpha.md` remain explicitly open:
1. why a force carrier's $SU_q(2)$ representation dimension equals its crossing number $c \in \{9, 10\}$ rather than its strand count, and
2. why the two-copy Haar product equals the bare Coulomb coupling $\alpha_{\mathrm{bare}}$ between two charges.

---

## Literature

- S. L. Woronowicz, *Twisted $SU(2)$ group. An example of a non-commutative differential calculus*, Publ. RIMS **23**, 117–181 (1987) — Haar state and Schur orthogonality relations on $\mathcal{O}_q(SU(2))$.
- A. Klimyk and K. Schmüdgen, *Quantum Groups and Their Representations*, Springer (1997) — matrix-element Haar weights $h(|t_{m,k}^{(s)}|^2) = q^{-2m}/[2s+1]_q$ and Clebsch–Gordan decomposition of $V_{s_1} \otimes V_{s_2}$.
- H. T. Koelink and J. Verding, *On the quantum $SU(2)$ group and its Haar functional*, [arXiv:math/9412225](https://arxiv.org/abs/math/9412225) (1994).
- S. Bloch, *Higher Regulators, Algebraic $K$-Theory, and Zeta Functions of Elliptic Curves*, CRM Monograph Series **11**, AMS (2000) — Bloch–Wigner / weight-3 polylogarithm defect $\Delta_{B_3}(q) = \zeta(3) - \mathrm{Li}_3(q^{-2})$.
- J. Schwinger, *On Quantum-Electrodynamics and the Magnetic Moment of the Electron*, Phys. Rev. **73**, 416–417 (1948).
- QOU internal lineage: `docs/audits/2026-12-26-haar-form-of-alpha.md` (Issue `#18833`, `QOU/QuantumGroup/HaarConsecutiveDegrees.lean`), `docs/audits/2026-12-27-implicit-rules-ledger.md`, `folio/meqou-empirics/observations/alpha-em-two-loop-bloch-schwinger.md`, and companion PRs `#21626`, `#21746`, `#21752`, `#21757`, and `#21766`.
