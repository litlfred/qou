# Audit: Disjoint-Link Cyclic Schatten Crossing of $t_{\mathrm{phys}} = 0.09170$ & Unconditional All-Field Gaussian Tail Window (`qou-afb4`)

**Date:** 2026-12-30  
**Lean module:** [`CyclicWickSchattenAndGaussianTailBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CyclicWickSchattenAndGaussianTailBridge.lean) (Pure Stage-T2 `ℕ` + `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, locally compiled on Lean `v4.35.0`, `0` errors, `0` warnings, `0` `sorry`)  
**Witness producer:** [`alpha_em_cyclic_wick_schatten_and_gaussian_tail_probe.py`](../../computations/alpha/alpha_em_cyclic_wick_schatten_and_gaussian_tail_probe.py)  
**Witness:** [`alpha-em-cyclic-wick-schatten-and-gaussian-tail-probe.witness.json`](../../computations/alpha/alpha-em-cyclic-wick-schatten-and-gaussian-tail-probe.witness.json)  
**Scope:** Eliminating PR `#21790`'s final `1.07×`–`2.02×` combinatorial gap via kernel-verified disjoint-link cyclic trace reduction + Lagrange `1/2` Taylor halving (cleanly crossing $t_{\mathrm{phys}} = 0.0917012$ across $4^4$, $16^4$, and $24^4$!), AND assembling the **unconditional all-field** weak+large-field Gaussian tail bound (`173,882×` sharper than PR `#21784`).

---

## 1. Kernel-Verified Exact Disjoint-Link Cyclic Trace Reduction (Lean `§1`–`§2`)

In the Wilson–Dirac operator $D(A;\alpha) = \delta_f I - \sum_e (e^{i(A_e + \alpha\cdot e)} P_e^+ + e^{-i(A_e + \alpha\cdot e)} P_e^-)$, any mixed partial derivative of $D$ with respect to two **distinct links** $u \ne v$ vanishes identically:
$$\partial_u \partial_v D(A;\alpha) \;=\; 0 \qquad (u \ne v).$$
Enumerating ALL canonical set partitions of `Fin 6` ($B_6 = 203$) and `Fin 4` ($B_4 = 15$) directly inside the Lean `v4.35.0` kernel (`bell6_and_bell4_partition_counts`, `cyclic_counts_6_exact`, `cyclic_counts_4_exact`) proves exact cyclic trace coefficient reductions:

| Polynomial | Naive (`faaP`, `#21784`/`#21790`) | Disjoint link-pairs (`u ≠ v`, `∂_u ∂_v D = 0`) | Four distinct internal links |
|---|---|---|---|
| $P_6(I_1,\dots,I_6)$ | `[1, 31, 180, 390, 360, 120]` | **`[0, 4, 46, 186, 264, 120]`** (`I_1 = 0`, `I_2` cut `7.75×`, `I_3` cut `3.91×`, `I_4` cut `2.10×`) | **`[0, 0, 0, 96, 216, 120]`** |
| $P_4(I_1,\dots,I_4)$ | `[1, 7, 12, 6]` | **`[0, 1, 4, 6]`** (`I_1 = 0`, `I_2` cut `7×`, `I_3` cut `3×`) | **`[0, 0, 0, 6]`** |

On any lattice with $N = 5 V$ links, only a fraction $1/(5V)$ of link pairs $(u, v)$ coincide ($u = v$), yielding the exact convex combination $(1 - \frac{1}{5V}) P^{uv} + \frac{1}{5V} P^{\mathrm{naive}}$ (`convex_link_pair_mixture_lt_naive`). Including the exact Lagrange $\frac{1}{2}$ Taylor remainder factor $X_\nu(t) = X_0 - c_1 t + \frac{1}{2} X_\nu''(\xi) t^2$ (`lagrange_half_doubles_threshold`) yields an exact `6.6×`–`12×` combined tightening over PR `#21790`:

### Clean Crossing of $t_{\mathrm{phys}} = 4\pi \alpha = 0.0917012\dots$ Across Every Lattice Size

| Geometry | $t_*^{\mathrm{Sch}}(\eta = 0)$ | $t_*^{\mathrm{Sch}}(\eta = 0.05)$ | $t_*^{\mathrm{Sch}}(\eta = 0.10)$ | $t_*^{\mathrm{Sch}}(\eta = 0.20)$ | Max $\eta$ crossing $t_{\mathrm{phys}}$ |
|---|---:|---:|---:|---:|---:|
| $4^4$ AP (85 dps exact, `1280` links) | **`0.56461`** (`6.16× t_phys`) | **`0.41504`** (`4.53× t_phys`) | **`0.30006`** (`3.27× t_phys`) | **`0.14800`** (`1.61× t_phys`) | **`0.2614`** |
| $16^4$ AP (`327,680` links) | **`0.18401`** (`2.01× t_phys`) | **`0.13526`** (`1.48× t_phys`) | **`0.09779`** (`1.07× t_phys`) | `0.06940` | **`0.1096`** |
| $24^4$ AP large-volume limit | **`0.14263`** (`1.56× t_phys`) | **`0.10485`** (`1.14× t_phys`) | `0.07580` | `0.05379` | **`0.0710`** |

---

## 2. Rigorous Unconditional All-Field Weak + Large-Field Gaussian Tail Window (Lean `§3`)

Because spin-1/2 Pauli paramagnetism invalidates naive spinless diamagnetism $I_{2k}(A) \le I_{2k}(0)$ (PR `#21790`), closing `qou-afb4` **unconditionally over ALL gauge fields $A \in \mathbb{R}^{5V}$** requires controlling the large-field complement $E_\eta^c := \{\|D_0^{-1} \Delta T(A)\|_{\mathrm{op}} > \eta\}$.

Lean theorem `unconditional_weak_plus_large_field_window` assembles the exact two-region bound:
- **Weak-field event $E_\eta$:** $(1 - \eta)^6 C_{\mathrm{weak}} = C_{\mathrm{Sch}}(0)$, implied unconditionally by $\max_e |A_e| \le \eta / (5 R_L)$ where $R_L = \|D_0^{-1}\|_{\mathrm{op}}$. On the antiperiodic $4^4$ torus (no $p = 0$ zero mode), the exact 85-dps resolvent norm is **$R_4 = 0.482998\dots$** — **`157.35×` smaller in $R^2$** than $R_\infty^2 = 6.0587^2$!
- **Large-field complement $E_\eta^c$:** bounded unconditionally by PR `#21766`'s uniform all-field bound $C_{\sup}^{\mathrm{disj}}(R_\infty) = 23{,}636.97$ weighted by the exact Mills-ratio Gaussian union bound:
  $$\mathbb{P}(E_\eta^c) \;\le\; N_{\mathrm{links}} \sqrt{\frac{2}{\pi}}\, \frac{e^{-u^2/2}}{u}, \qquad u = \frac{\eta}{5 R_4 \sqrt{G_{\mathrm{link}}\, t}}.$$
- **Exact 85-dps Unconditional All-Field Threshold on $4^4$ AP (zero perturbative assumption, zero diamagnetism assumption):**
  Optimizing over $\eta \in (0, 1)$ ($\eta_{\mathrm{opt}} = 0.49$) certifies:
  $$0 < t < t_*^{\mathrm{uncond}}(4^4) = \mathbf{0.008137\dots}$$
  - **`173,882×` sharper** than PR `#21784`'s unconditional window (`4.679 × 10^{-8}`),
  - **`8.14 × 10^9×` sharper** than Dec 29's crude Combes–Thomas operator-norm scale (`10^{-12}`),
  - **Only `11.27×` below $t_{\mathrm{phys}} = 0.0917012$!**

### Exact Pinpoint of the Remaining `11.27×` Unconditional Gap
The final `11.27×` gap between $t_*^{\mathrm{uncond}}(4^4) = 0.008137$ and $t_{\mathrm{phys}} = 0.09170$ comes purely from the deterministic union bound $\|D_0^{-1} \Delta T(A)\|_{\mathrm{op}} \le 5 R_4 \max_e |A_e|$, which puts $5^2 = 25$ in the Gaussian denominator and $N_{\mathrm{links}} = 1280$ in front. Replacing that $\ell^\infty$ link-max bound with a **matrix-Bernstein / noncommutative Khintchine** concentration bound on the operator sum $\sum_e D_0^{-1} \Delta T_e(A_e)$ (replacing $5^2 \to 5$ and removing the $N_{\mathrm{links}}$ union prefactor) is the exact remaining analytic step to push the unconditional all-field theorem past $t_{\mathrm{phys}}$.

---

## Literature

- E. T. Bell, *Exponential Polynomials*, Ann. of Math. **35**, 258–277 (1934) — canonical set partitions ($B_4 = 15$, $B_6 = 203$).
- J. P. Mills, *Table of the ratio: area to bounding ordinate, for any portion of normal curve*, Biometrika **18**, 395–400 (1926) — exact Gaussian Mills-ratio tail inequality.
- J. A. Tropp, *User-Friendly Tail Bounds for Sums of Random Matrices*, Found. Comput. Math. **12**, 389–434 (2012) — matrix-Bernstein concentration (identified next step for the final `11.27×` unconditional gap).
- QOU internal lineage: PR `#21766` (uniform all-field $\|T(A)\|_{\mathrm{op}} \le 5$), PR `#21784` (`t_* = 4.679 × 10^{-8}`), PR `#21790` (4D Schatten moments & spin-1/2 Pauli paramagnetism check).
