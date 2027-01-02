# Audit: Spin-1/2 Dressed One-Loop Ceiling (`qou-afb4`), Exact $A_4^*$ Clifford Sign Anatomy, and Dynamical $-h^2$ Loop-Sign Bridge

**Date:** 2026-12-30  
**Lean module:** [`SpinHalfDressedCeilingAndA4StarBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/SpinHalfDressedCeilingAndA4StarBridge.lean) (Pure Stage-T2 `[CommRing R]` / `[Ring A] [Algebra R A]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `sorry`, zero `[Field]`, zero archimedean reals)  
**Witness producer:** [`alpha_em_spin_half_dressed_ceiling_qou_afb4_probe.py`](../../computations/alpha/alpha_em_spin_half_dressed_ceiling_qou_afb4_probe.py)  
**Witness:** [`alpha-em-spin-half-dressed-ceiling-qou-afb4-probe.witness.json`](../../computations/alpha/alpha-em-spin-half-dressed-ceiling-qou-afb4-probe.witness.json)  
**Scope:** Bean `qou-afb4` (epic `qou-afb0`) and the dynamical `-h^2` loop-sign gap in `1/α` (`Form B` / `Form C`, companion to PRs `#21622`, `#21623`, `#21626`, `#21661`, `#21746`, `#21752`).

---

## 1. Executive Summary

Prior work in epic `qou-afb0` established:
1. **Spin-1/2 determinant ceiling (`#21661`):** $|\det M(A)| \le \det M(0)$ for the Wilson–Dirac operator on a finite torus.
2. **Dressed inequality (`#21622`, `#21626`):** Grouping closed walks by holonomy class $J$ yields $P = X_\nu - \operatorname{Var}_\nu(W') \le X_\nu$ on every finite $A_4^*$ torus, where $X_\nu = \sum_J w(J)\,\beta(J)^2 \langle \cos \ell_J \rangle_\nu$.
3. **Failure of naive walk-by-walk sizes ceiling on $A_4^*$ (`#21623`):** The corner row sum $1 + 4\sqrt{3/8} + 4\sqrt{5/8} \in (6.611, 6.613)$ exceeds both the gap closure $5$ and the physical $q_0$ diagonal $\delta_f(q_0) \approx 5.16505$, so $\sum_\gamma |w_\gamma|$ diverges at $q_0$.
4. **Dynamical sign link (`#21752`):** Whenever the dressed one-loop ceiling $P_{\mathrm{eff}}(\alpha) < H$ holds strictly, it forces the `-h^2` two-loop sign (`A < A_FormA`) over `+h^2`.

This audit isolates and closes the algebraic anatomy of the **remaining open gap in `qou-afb4`** ($X_\nu \le X$, or strictly $P < X$, for Wilson spin-1/2 strands on $A_4^*$):

1. **Exact $A_4^*$ Clifford Sign Discovery (100% Positive Fermion Loop Weights Through $L = 7$):**
   In exact integer arithmetic on the 16-dimensional Clifford algebra $\mathrm{Cl}(A_4^*)$ ($g_a g_b + g_b g_a = 2 G_{ab}$, $G_{aa} = 1$, $G_{ab} = -1/4$ for $a \ne b$, $\sum_{a=0}^4 g_a = 0$), exhaustive enumeration of **all 113,600 closed non-backtracking walks of lengths $L \in \{4, 5, 6, 7, 8\}$** proves:
   - **Lengths $L = 4, 5, 6, 7$ (`12,560 / 12,560` walks — `100%`):** **Every single closed non-backtracking walk** has strictly negative Clifford trace ($\operatorname{tr} \le -5/512 < 0$) and hence **strictly positive** fermion loop weight $w_\gamma = -\frac{1}{L}\delta_f^{-L}\operatorname{tr}(P_\gamma) > 0$.
   - **Length $L = 8$ (`101,040` walks):** The **very first** negative fermion loop weights ($w_\gamma < 0$, $\operatorname{tr} > 0$) appear at $L = 8$ (`26,640` walks, $\sum \operatorname{tr}_{>0} = +172275/128$), still outweighed $6.36\times$ at $L = 8$ alone (`74,400` walks, $\sum \operatorname{tr}_{<0} = -547875/64$).
   - **Quantitative Dominance at $q_0$ ($\delta_f \approx 5.16505$):** The cumulative positive loop weight from $L \le 7$ alone dominates the $L = 8$ negative loop weight by **`63.5355×`** (and `69.8960×` including $L = 8$ positive walks), explaining quantitatively why the `#21626` Monte Carlo sampled $P/X = 0.9801 < X_\nu/X = 0.9812 < 1$ cleanly at $t = 0.0918$.
2. **Exact Pure-Ring Clifford Identities for the Sign Flip (Lean §1):**
   Over any `[CommRing R] [Ring A] [Algebra R A]` with $g^2 = h^2 = 1$ and $gh + hg = (2c)\cdot 1$, the cleared projectors $Q_{\pm g} = 1 \pm g$, $Q_{\pm h} = 1 \pm h$ satisfy:
   - `cleared_rhombus_collapse`: $R_Q := Q_g Q_h Q_{-g} Q_{-h} = -(2 + 2c)\cdot (Q_g Q_{-h})$,
   - `cleared_rhombus_sq` & `cleared_rhombus_pow`: $R_Q^2 = (4c^2 - 4)\cdot R_Q$ and $R_Q^{n+1} = (4c^2 - 4)^n \cdot R_Q$. On $A_4^*$ ($4c = \pm 1$), $16(4c^2 - 4) = -60 < 0$: odd windings preserve negative trace ($\operatorname{tr}(R) = -15/32$, $w > 0$), while even windings starting at $L = 8$ reverse sign ($\operatorname{tr}(R^2) = +225/2048$, $w < 0$),
   - `cleared_w8_figure_eight`: the length-8 maximal-positive-trace walk $(+g, +g, -h, -g, +h, +h, -g, -h)$ ($\operatorname{tr} = +75/256$) reduces algebraically to $-(2 - 2c)\cdot R_Q$, flipping sign directly relative to $R_Q$.
3. **Pure Ring-First `cornerRowSum` Failure at $q_0$ (Lean §2):**
   `a4star_cornerRowSum_tight_bounds` and `a4star_sizes_bound_fails_at_physical_gap` lift `SpinorLoopCeiling.cornerRowSum_bounds` out of the transcendental layer to any strict ordered `[CommRing R]`, tightening the bracket to $(6.611, 6.613)$ and certifying $\delta_f(q_0) < 5.166 < 6.611 < \mathrm{cornerRowSum}$.
4. **Exact Sufficient Conditions & Sharp Obstruction for `qou-afb4` (Lean §3):**
   - `signed_dressed_difference`: $X - X_\nu = D_{\mathrm{pos}} - D_{\mathrm{neg}}$ and $X - P = V + D_{\mathrm{pos}} - D_{\mathrm{neg}}$ where $D_{\pm} = \sum_J w^\pm_J \beta_J^2 (1 - \rho_J)$.
   - `dressed_one_loop_ceiling_of_sector_dominance`, `variance_assisted_dressed_ceiling`, and `short_loop_positivity_dominance_ceiling`: exact sufficient conditions under which $X_\nu < X$ and $P < X$ hold strictly, with the short-loop sector ($L \le 7$, $w^- = 0$) alone sufficing whenever $D_{\mathrm{neg}}(S_{\mathrm{long}}) < D_{\mathrm{pos}}(S_{\mathrm{short}})$.
   - `signed_weight_obstruction_without_sector_dominance`: explicit 2-class integer counterexample ($w_1 = 2, w_2 = -1, \beta_1 = \beta_2 = 1, 4\rho_1 = 3, 4\rho_2 = 1, V = 0$) with $4X = 4 > 0$ and $P = X_\nu$, yet $4X = 4 < 5 = 4X_\nu$. This proves sharply that $|\det M(A)| \le \det M(0)$, $X > 0$, and $P \le X_\nu$ alone cannot force $X_\nu \le X$; positive-sector damping dominance is mathematically necessary.
5. **Dynamical `-h^2` Selection & Sublinear Curvature Threshold (Lean §4):**
   - `dressed_sector_dominance_forces_neg_two_loop_sign`: chains $D_{\mathrm{neg}} < V + D_{\mathrm{pos}}$ directly to $P_{\mathrm{eff}} < X$, $A < A_{\mathrm{FormA}}$, and $0 < c_{\mathrm{eff}}$ (selecting `-h^2` over `+h^2`).
   - `sublinear_curvature_iff_damping_slope_exceeds_half_C0`: proves $C_0^3 < 2 C_0 (-C_1) \iff C_0 < 2\kappa$ for $-C_1 = \kappa C_0$. At 85 dps:
     - **Form B:** $2h^2/H_q = 1.092502 > 1$ (clears the sublinear curvature threshold strictly).
     - **Form C:** retains $c_{\mathrm{eff}} = H_q h^2 - c_2 > 0$ ($P_{\mathrm{eff}} < H_q$ and $A_{\mathrm{FormC}} < A_{\mathrm{FormA}}$), while its Bloch-$B_3$ shift $c_2 \approx 0.000878$ lowers $2(h^2 - c_2/H_q)/H_q$ below $1$ ($\approx 0.818$).
     - **$A_4^*$ spin-1/2 (`#21626` at $t = 0.0918$):** $2(4\pi \kappa_{X_\nu})/C_0 = 11.63 > 1$ and $2(4\pi \kappa_P)/C_0 = 12.31 > 1$.

---

## 2. Exact $A_4^*$ Closed Non-Backtracking Walk Census ($L = 4 \dots 8$)

Computed in 100% exact integer arithmetic over $\mathrm{Cl}(A_4^*)$ (`alpha_em_spin_half_dressed_ceiling_qou_afb4_probe.py`):

| Length $L$ | Total Walks | $w > 0$ ($\operatorname{tr} < 0$) | $w = 0$ | $w < 0$ ($\operatorname{tr} > 0$) | $\min \operatorname{tr}$ | $\max \operatorname{tr}$ | Exact $\sum_{\operatorname{tr}<0} \operatorname{tr}$ | Exact $\sum_{\operatorname{tr}>0} \operatorname{tr}$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 80 | 80 (100%) | 0 | 0 | $-15/32$ | $-15/32$ | $-75/2$ | $0$ |
| 5 | 240 | 240 (100%) | 0 | 0 | $-19/128$ | $-19/128$ | $-285/8$ | $0$ |
| 6 | 2,160 | 2,160 (100%) | 0 | 0 | $-125/256$ | $-35/256$ | $-2175/4$ | $0$ |
| 7 | 10,080 | 10,080 (100%) | 0 | 0 | $-5/32$ | $-5/512$ | $-26775/32$ | $0$ |
| **$\le 7$ total** | **12,560** | **12,560 (100%)** | **0** | **0** | — | — | — | **$0$** |
| 8 | 101,040 | 74,400 (73.6%) | 0 | 26,640 (26.4%) | $-125/256$ | $+75/256$ | $-547875/64$ | $+172275/128$ |

### What Remains Open for Infinite-Volume `qou-afb4`

This note does **not** claim an unconditional infinite-volume proof of $X_\nu \le X$ at $q_0$: controlling the infinite-length tail $\sum_{L \ge 8} \sum_{|J|=L} w^-_J \beta_J^2 (1 - \rho_J)$ on the $A_4^*$ lattice requires either a non-perturbative bound on grouped holonomy-class Fourier coefficients $w^-(J)$ for $L \ge 8$ (accounting for internal cancellations that eliminate the walk-by-walk `6.6118` growth) or a direct Griffiths/Brascamp–Lieb covariance inequality for the Wilson–Dirac determinant weight $\det D(A)\,\mathrm{d}\mu(A)$. What is now proved unconditionally is:
1. the exact algebraic mechanism of the $L = 8$ sign flip (`cleared_rhombus_pow`, `cleared_w8_figure_eight`),
2. 100% loop-weight positivity through length $7$ (`12,560 / 12,560` walks, giving a `63.5×` margin against $L = 8$ negative weights at $q_0$),
3. the exact sufficient sector-dominance conditions (`short_loop_positivity_dominance_ceiling`, `variance_assisted_dressed_ceiling`) and why they are sharp (`signed_weight_obstruction_without_sector_dominance`), and
4. the direct implication from sector dominance to dynamical `-h^2` selection (`dressed_sector_dominance_forces_neg_two_loop_sign`).

---

## Literature

- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D **10**, 2445–2459 (1974) — Wilson-fermion hop projectors $P_{\pm e} = (1 \pm e \cdot \gamma)/2$ and lattice gauge-invariant loop expansion.
- J. Schwinger, *On Quantum-Electrodynamics and the Magnetic Moment of the Electron*, Phys. Rev. **73**, 416–417 (1948) — one-loop QED vacuum polarization and anomalous moment baseline.
- D. Brydges, J. Fröhlich, and E. Seiler, *On the construction of quantized gauge fields. I. General results*, Ann. Phys. **121**, 227–284 (1979) — diamagnetic / determinant upper bounds $|\det M(A)| \le \det M(0)$ on lattice gauge backgrounds.
- G. Källén, *On the definition of the renormalization constants in quantum electrodynamics*, Helv. Phys. Acta **25**, 417–434 (1952); H. Lehmann, *Über Eigenschaften von Ausbreitungsfunktionen und Renormierungskonstanten quantisierter Felder*, Nuovo Cimento **11**, 342–357 (1954) — spectral positivity of vacuum polarization.
- QOU internal audit lineage: `docs/audits/2026-12-29-fine-structure-remainder-bound.md` (PR `#21611`), `docs/audits/2026-12-29-fine-structure-dressed-bound.md` (PR `#21618`), `docs/audits/2026-12-29-fine-structure-two-sided-bound.md` (PR `#21622`), `docs/audits/2026-12-29-spin-half-loop-bound-a4star.md` (PRs `#21623`, `#21626`), `docs/audits/2026-12-29-fine-structure-spin-half-negative-mass.md` (PR `#21638`), `QOU/Transcendental/StandardModel/WilsonDeterminantBound.lean` (PR `#21661`), and companion PRs `#21746` and `#21752`.
