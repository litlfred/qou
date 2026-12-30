# Audit: Coupled `(V_spinor, W_quark)` Exact Sequence & Pure $U_q(\mathfrak{sl}_2)$ Derivation of Axial Quenching (`qou-d0g1` / `F41`)

- **Date:** 2026-12-30
- **Workitem:** `qou-d0g1` (`F41`) — Derive $g_A$ lower-component quenching $Q_A = 1 - \frac{4}{3}P_L$ and algebraic lower fraction $P_L$ without importing the 3+1D spherical MIT/Borromean cavity boundary condition.
- **Preregistration (committed before probe creation/execution):** [`PREREGISTRATION_axial_quenching_koszul_exact_sequence_d0g1.md`](../../computations/standard_model/PREREGISTRATION_axial_quenching_koszul_exact_sequence_d0g1.md)
- **Lean `v4.35.0` module (pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` global instances, `lean-best-practices-lint` `0/0/0`):** [`AxialQuenchingKoszulExactSequenceBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/AxialQuenchingKoszulExactSequenceBridge.lean)
- **85-dps dual-engine (`python-flint` + `mpmath`) + exact `SymPy` witness:**
  - [`axial_quenching_koszul_exact_sequence_d0g1_probe.py`](../../computations/standard_model/axial_quenching_koszul_exact_sequence_d0g1_probe.py)
  - [`axial-quenching-koszul-exact-sequence-d0g1.witness.json`](../../computations/standard_model/axial-quenching-koszul-exact-sequence-d0g1.witness.json) (`8/8` assertions passed, `commitSha == scriptCommitSha == 74b31015a0b...`, max `flint` vs `mpmath` `4.02 × 10⁻¹¹⁰`, `0` raw floats, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).

---

## Literature

1. **Kassel (1995)**, *Quantum Groups*, Springer GTM 155, §§VI–VII & **Lusztig (1993)**, *Introduction to Quantum Groups*: $U_q(\mathfrak{sl}_2)$ Clebsch–Gordan decomposition $V_{1/2} \otimes V_1 \cong V_{3/2} \oplus V_{1/2}$, quantum dimensions $[n]_q = (q^n - q^{-n})/(q - q^{-1})$, and coproduct-conjugation symmetry $q \leftrightarrow q^{-1}$.
2. **Chodos, Jaffe, Johnson & Thorn (MIT Bag, 1974)**, Phys. Rev. D **10**, 2599 & **Thomas, Théberge & Miller (Cloudy Bag, 1981)**, Phys. Rev. D **24**, 216: classical 3+1D $1S_{1/2}$ Dirac cavity axial quenching $Q_A = 1 - \frac{4}{3}P_L$ where the factor $-\frac{1}{3}$ originates from the spin-orbit coupling of $L = 1$ with $S = \frac{1}{2}$ to $J = \frac{1}{2}$.
3. **Aoki et al. (FLAG 2024)** (`arXiv:2411.04268`) & **Navas et al. (PDG 2024)**, Phys. Rev. D **110**, 030001: lattice QCD bare nucleon axial charge $g_A^{\mathrm{QCD}} = 1.2630(100)$ and neutron-beta $\lambda = |g_A/g_V| = 1.2754(13)$.
4. **QOU Internal Bridges:** `QOU.StandardModel.NucleonCovariantAxial` (`mirror_fixed_unique` and covariant axial operator $Z = \mathrm{diag}(q^{-1}, -q)$), `QOU.StandardModel.NucleonRelativisticDiracQuenching` (`3 Q_A + 4 P_L = 3`), `QOU.MassTheory.ProtonTwelveKoszulAugmentationBridge` (`PR #21783`, coupled $(V, W)$ Koszul exact-sequence methodology and zero-global-instance premise pattern), and `QOU.StandardModel.BetaTwoSectorMassAndFirstForbiddenUniqueBridge` (`PR #21777`, `qou-d0g1` single-winding $N$ obstruction).

---

## 1. Pure $U_q(\mathfrak{sl}_2)$ Derivation of the $q$-Deformed Axial Quenching Law (Zero 3D Harmonics)

On the canonical $U_q(\mathfrak{sl}_2)$ short exact sequence
$$0 \longrightarrow X_{\mathrm{lower}} \longrightarrow V_{1/2} \otimes V_1 \longrightarrow V_{3/2} \longrightarrow 0,$$
the weight-$m = +\tfrac{1}{2}$ kernel vector $X_{\mathrm{lower}} = \ker(\Delta E)$ has exact squared Clebsch–Gordan weights $w_\uparrow = q^2$ and $w_\downarrow = 1 + q^{-2}$ summing to $[3]_q$ (`lower_kernel_cg_norm_sum`). Evaluating the covariant axial operator $Z = \mathrm{diag}(q^{-1}, -q)$ of `NucleonCovariantAxial` ($\mathrm{tr}_q(Z) = 0$) gives
$$\frac{\langle Z \rangle_{X_{\mathrm{lower}}}}{Z(\uparrow)} = \frac{q^2 q^{-1} + (1 + q^{-2})(-q)}{[3]_q q^{-1}} = -\frac{1}{[3]_q}$$
for **both** standard and opposite coproducts (`lower_kernel_covariant_axial_flip_std`, `lower_kernel_covariant_axial_flip_opp`; residual `9.83 × 10⁻¹¹¹` at $q_0$), recovering the exact classical Dirac spin-orbit flip $-1/3$ at $q = 1$ with **zero 3D spherical harmonics**.

Consequently, for **any** coupled short exact sequence $0 \to X_{\mathrm{lower}} \to V \otimes X \to X_{\mathrm{upper}} \to 0$ with additive $K_0$ weights $P_U + P_L = 1$, Lean proves (`exact_sequence_q_axial_quenching_law`, `exact_sequence_q_scalar_sum_rule`, `exact_sequence_q_axial_strict_bounds`):
$$[3]_q\,Q_A^{(q)} + [2]_q^2\,P_L = [3]_q, \qquad [2]_q^2(1 - g_S) = 2 [3]_q (1 - Q_A^{(q)}), \qquad g_S < Q_A^{(q)} < 1.$$

---

## 2. Five Pure-Postulate Coupled `(V, W)` $K_0$ Candidate Weights for $P_L$ (`selected = "none"`, ZERO 3D Cavity BC)

All five canonical homological $K_0$ arms eliminate the imported 3+1D spherical MIT bag boundary condition, obey the Lean-proved strict ordering $P_L^{\mathrm{K2}} < P_L^{\mathrm{K1}} < P_L^{\mathrm{K3}} < P_L^{\mathrm{K5}}$ (with `K3 < K5` proved unconditionally for all $1 \le q$ via the 13-term all-positive-coefficient polynomial in $u = q - 1$), collapse the static covariant `+30.65%` axial gap by **`13.4×` to `99.0×`**, and bracket both FLAG 2024 (`1.2630 ± 0.0100`) and PDG (`1.2754 ± 0.0013`):

| Pure-Postulate $K_0$ Arm (`0` 3D cavity BC) | Formula for $P_L$ | $P_L(q_0)$ | $Q_A^{(q)}(q_0)$ | $g_A^{(q)}(q_0)$ | Rel. vs FLAG | Pull vs FLAG | Collapse vs Static | Bare $g_S = 1 - 2 P_L$ |
| :--- | :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **K2** (`qdim_V × L=1 kernel`) | $1 / ([2]_q [3]_q)$ | `0.16338` | `0.78294` | `1.29190` | `+2.29%` | `+2.89σ` | `13.4×` | `0.67323` |
| **K1** (`mirror_fixed 1/2 × L=1 kernel`) | $1 / (2 [3]_q)$ | `0.16427` | `0.78176` | `1.28995` | `+2.13%` | `+2.69σ` | `14.4×` | `0.67145` |
| **K3** (`coupled (V,W) augmentation`) | $[2]_q / ([2]_q + [3]_q^2)$ | **`0.17835`** | **`0.76305`** | **`1.25909`** | **`-0.31%`** | **`-0.39σ`** | **`99.0×`** | `0.64330` |
| **K4** (`Koszul p-graded augmentation`) | $q_0^{-1} / (1 + [2]_q^2)$ | **`0.17862`** | **`0.76269`** | **`1.25849`** | **`-0.36%`** | **`-0.45σ`** | **`85.9×`** | `0.64276` |
| **K5** (`N-spectral up weight [3]/[2]^2`) | $[3]_q / [2]_q^4$ | `0.18614` | `0.75270` | `1.24201` | `-1.66%` | `-2.10σ` | `18.4×` | `0.62772` |

---

## 3. Honest Homological Boundary (`fake_retirements = 0`)

- **What is now genuinely derived from pure QOU postulates:** The axial spin-orbit quenching law $[3]_q Q_A^{(q)} + [2]_q^2 P_L = [3]_q$ (and its classical limit $3 Q_A + 4 P_L = 3$ and scalar sum rule) is derived strictly from $U_q(\mathfrak{sl}_2)$ Clebsch–Gordan algebra and exact-sequence additivity in $K_0$, requiring **zero** 3D spherical harmonics or continuum bag boundary conditions.
- **What remains honestly open under `qou-d0g1` (`F41`):** Selecting *which* homological $K_0$ weight $P_L$ (`K1`–`K5`) is dynamically realized by the 3-strand nucleon substrate is isolated inside the zero-global-instance Lean structure `AxialKoszulExactSequencePremise` (`fake_retirements = 0`, `selected = "none"`), keeping `qou-d0g1` / `F41` open until substrate dynamics uniquely selects `P_L`.
