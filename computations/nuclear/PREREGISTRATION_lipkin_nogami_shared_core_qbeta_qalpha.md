# Preregistration: Parameter-Free Lipkin–Nogami Particle-Number Projection, Shared-Core Isobaric Hellmann–Feynman Shape Relaxation, and Pauli Particle-Core Blocking Across Unified `Q_{β⁻}` & `Q_α` (`w9a1`)

- **Date (UTC):** `2026-12-09`
- **Branch:** `claude/w9a1-lipkin-nogami-shared-core-qbeta-qalpha-20261209`
- **Backing Stage-`T2` Lean Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/LipkinNogamiIsobaricAndAlphaDifference.lean`
- **Probe Script (authored after this preregistration commit):** `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`
- **Output Witness:** `computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json`
- **Calibration & Anti-Fit Policy (`STRICT`):**
  `NO FITTING, EXCEPT CAL-1/2/3` — `fitted_parameters = 0`, `selected = "none"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1`.
  Every continuous parameter is determined strictly by `CAL-1` ($m_e$), `CAL-2` (proton-pinned $q_0 = 1.1099785827513808\dots$), and `CAL-3` ($m_{\pi^\pm}$). All iterative Lipkin–Nogami updates use fixed-count deterministic algebraic iterations (`0` root-finder/quadrature/grid tokens in `scripts/nonexact-compute-audit.py`). No empirical nuclear binding, $Q_{\beta^-}$, $Q_\alpha$, or half-life enters any prediction, and no ablation arm is selected post hoc (`selected = "none"`).

---

## 1. Empirical Error Ceilings Targeted (`w8a1 + w8a5 + w8a6` Baseline)

Across the unified `2,548`-nuclide (`A = 2..270`) topological atlas (`w8a5`), QOU's two largest remaining nuclear differential accuracy ceilings are:
1. **Composite nuclear $Q_{\beta^-}$ (`1,013` unified `A ≥ 2` / `1,009` canonical transitions):** `9.705%..9.745%` median relative error (`~435 keV` median $|\Delta Q|$, `595.6..622.6 keV` mean $|\Delta Q|$, with `ee → oo` at `11.75%` and odd-$A$ at `10.27%`).
   - *Structural diagnosis:* (a) Standard constant-density pairing assigns zero odd-$A$ pairing step (`eo ↔ oe` identically `0`) and overestimates `ee ↔ oo` pairing jumps across spherical magic closures ($Z \in \{28, 50, 82\}$, $N \in \{28, 50, 82, 126\}$) and deformed subshell gaps ($Z \in \{40, 64\}$, $N \in \{56, 98, 104, 152\}$), while unprojected BCS collapses discontinuously to $\Delta_{\mathrm{BCS}} = 0$; (b) the `w8a1` isobaric step carried the pre-virial negative sign on $\Delta C_L^{\mathrm{BW}} \bar\beta_L^2$ and omitted both the quadratic shape-relaxation work $+\bar C_L^{\mathrm{BW}} \bar\beta_L \Delta\beta_L$ and the $2 \times 2$ parity-doublet $B_{\mathrm{oct}}$ step.
2. **Self-consistent derived $Q_\alpha$ (`1,051` emitters with $Q_\alpha > 0.5\;\mathrm{MeV}$ + `6` trans-lead/actinide Fröman+BCS WKB half-lives):** `18.77%` (`Y1`) / `22.74%..23.31%` (`DN`) median $Q_\alpha$ error (`0.7892 dex` 6-emitter WKB with `w8a6` Hartree–TFSD $\Delta B_e$, dominated by ${}^{210}\mathrm{Po}$ at $+3.61\;\mathrm{dex}$ and `544` rare-earth / neutron-deficient `Pt–Hg–Pb–Po` emitters in $150 \le A < 210$ at `-0.83..-1.35 MeV`).
   - *Structural diagnosis:* (a) Multiplicative valence openness $4 f_p(1 - f_p)\cdot 4 f_n(1 - f_n)$ artificially collapses $\beta_2 \to 0$ across semi-magic/near-magic $Z \in [78, 84]$ (`Pt–Hg–Pb–Po`) even when mid-shell $N \approx 104$ carries $\sim 20$ open valence neutrons with large Lipkin–Nogami number variance $(\Delta N_n)^2 = 4 \sum_k \Omega_k u_{n,k}^2 v_{n,k}^2 > 0$; (b) across closed spherical cores $M_c \in \{50, 82, 126\}$ (${}^{210,212}\mathrm{Po}$ above $Z = 82$, $N = 84$ rare earths above $N = 82$), exterior seniority-zero valence pairs experience Pauli particle-core exchange blocking against the filled core.

---

## 2. Three Zero-Fit Structural Upgrades & Stage-`T2` Mathematical Laws

### Upgrade 1 — Parameter-Free Lipkin–Nogami Particle-Number Projection (`λ_2` Closed-Form Nogami Operator)
- **Zero-fit Mayer–Jensen + Nilsson single-particle Kramers spectrum:** Built on `CHAMBER_ORDERED_SUBSHELLS_30` at the Bohr–Mottelson uniform-sphere virial oscillator scale
  $$\hbar\omega_0^{\mathrm{BM}}(A) = \frac{5}{4}\,\frac{(\hbar c)^2}{m_p c^2\,r_{0,\mathrm{FCC}}^2}\left(\frac{3}{2}\right)^{1/3} A^{-1/3}$$
  and the Lean-proved `InZeroFPSevenMagicGapChamber` couplings (`QOU.Nuclear.FramingSpinOrbitBeltScaleBridge.protonPin_spinOrbit_couplings_placement`)
  $$C_K(A) = \rho_{q_1}(q_0)\,\frac{q_0 - 1}{2}\,\hbar\omega_0^{\mathrm{BM}}(A), \qquad D_N(A) = \frac{11}{500}\,\hbar\omega_0^{\mathrm{BM}}(A),$$
  with trace-zero Nilsson quadrupole doublet splitting $\delta\epsilon_{k,r}(\beta_2) = \frac{1}{3}\hbar\omega_0^{\mathrm{BM}}(A)\beta_2 \frac{3(2r+1)^2 - 4\Omega_k^2}{4\Omega_k^2 - 1}$ ($r = 0, \dots, \Omega_k - 1$).
- **Zero-fit monopole pairing coupling $G_\tau(A; q_0)$:** Fixed analytically on a symmetric Fermi window of $2 M_w$ ($M_w = 10$) Kramers doublets of mean spacing $\bar d_\tau(A)$ so that the uniform-ladder BCS gap equals QOU's tetrahedral Kramers scale $\bar\Delta(A; q_0) = \frac{3}{2} w_{\mathrm{tet}}(q_0) / \sqrt{A}$:
  $$\frac{1}{G_\tau(A; q_0)} = \sum_{m=1}^{M_w} \frac{1}{\sqrt{\bigl((m - \tfrac{1}{2})\bar d_\tau(A)\bigr)^2 + \bar\Delta(A; q_0)^2}}.$$
- **Closed-form Pradhan–Nogami–Law $\lambda_2$ & fixed-iteration algebraic solver:** With shifted levels $\tilde\epsilon_k = \epsilon_k + (4\lambda_2 - G_\tau) v_k^2$, particle-number variance $(\Delta N_\tau)^2 = 4 S_2 = 4 \sum_k \Omega_k u_k^2 v_k^2 > 0$, and moments $S_1 = \sum \Omega_k u_k^3 v_k$, $S_3 = \sum \Omega_k u_k v_k^3$, $S_4 = \sum \Omega_k u_k^4 v_k^4$:
  $$\lambda_{2,\tau} = \frac{G_\tau}{4}\,\frac{S_1 S_3 - S_4}{S_2^2 - S_4} \in \left[0, \frac{G_\tau}{4}\right], \qquad E_{\mathrm{LN},\tau} = E_{\mathrm{BCS},\tau} - \lambda_{2,\tau}(\Delta N_\tau)^2.$$
  Solved via `14` deterministic Picard outer updates and `36` deterministic dyadic chemical-potential steps (`0` non-exact rootfinder tokens). Yields species-resolved Lipkin–Nogami pairing gaps $(\Delta_p^{\mathrm{LN}}, \Delta_n^{\mathrm{LN}})$ (activating odd-$A$ $\pm(\Delta_n^{\mathrm{LN}} - \Delta_p^{\mathrm{LN}})/2$ and magic-quenched even-$A$ pairing) plus additive LN pair-variance core openness $k_{\mathrm{eff}}^{\mathrm{LN}}(Z, N)$ replacing multiplicative $f_p(1-f_p)f_n(1-f_n)$ (preserving $k_{\mathrm{eff}}^{\mathrm{LN}} = 0$ at doubly-magic closures).

### Upgrade 2 — Direct Shared-Core Isobaric Hellmann–Feynman Difference Operator + Exact Quadratic Shape-Relaxation + Hartree–TFSD `ΔB_e(Z)`
- Evaluates isobaric $(Z, N) \to (Z + 1, N - 1)$ differences at shared mass number $A$ and midpoint deformation $\bar\beta_L = (\beta_{L,i} + \beta_{L,f})/2$ ($L \in \{2, 4\}$), cancelling $E_{\mathrm{smooth}}(A, \bar\beta_2)$ identically in `[CommRing R]` and replacing the legacy negative stiffness difference by the exact Stage-`T2` equilibrium virial midpoint + shape-relaxation law:
  $$4(C_f \beta_f^2 - C_i \beta_i^2) = (C_f - C_i)(\beta_i + \beta_f)^2 + 2(C_i + C_f)(\beta_i + \beta_f)(\beta_f - \beta_i) + (C_f - C_i)(\beta_f - \beta_i)^2,$$
  together with the $2 \times 2$ parity-doublet $B_{\mathrm{oct}}$ step, midpoint Strutinsky damping derivative, species-resolved LN + signed Landé–Nordheim GM pairing step, and `w8a6` zero-fit Hartree–TFSD neutral-atomic electron rearrangement $B_e^{\mathrm{TFSD}}(Z) = E_h(q_0)(c_{\mathrm{TF}} Z^{7/3} - \tfrac{1}{2} Z^2 + c_{\mathrm{DS}} Z^{5/3})$ on **both** $Q_{\beta^-}$ and $Q_\alpha$.

### Upgrade 3 — Pauli Four-Nucleon Particle-Core Blocking & Seniority-Zero Two-Pair Addition Across Magic Shells on `Q_α`
- Inside the discrete four-nucleon $(Z, N) \to (Z - 2, N - 2) + \alpha$ peel, includes:
  1. Microscopic Lipkin–Nogami two-pair correlation energy difference $\Delta B_{\mathrm{corr}}^{\mathrm{LN}}$ across spherical and subshell closures (`2 ΔE_pair - G_corr`), and
  2. Spherical Pauli particle-core exchange blocking $\delta E_{\mathrm{Pauli},4\mathrm{N}}(Z, N) = \sum_{\tau \in \{p, n\}} \mathbf{1}_{m_\tau - M_{c,\tau} = 2,\; M_{c,\tau} \ge 50}\,G_\tau(A; q_0)\,\Omega_{F,\tau}\,\exp(-\theta_2^2)$ for the first exterior seniority-zero valence pair seated directly above a heavy magic core $M_c \in \{50, 82, 126\}$ (vanishing identically at doubly-magic ${}^{208}\mathrm{Pb}$ where $m_\tau - M_{c,\tau} = 0$, lifting ${}^{210,212}\mathrm{Po}$ and $N = 84$ rare-earth emitters, and damping exponentially in deformed actinides ${}^{222}\mathrm{Rn}, {}^{226}\mathrm{Ra}, {}^{238}\mathrm{U}$).

---

## 3. Pre-Registered Six-Arm Zero-Fit Ablation Matrix (`selected = "none"`, `fitted_parameters = 0`)

| Arm ID | Pairing & Core Polarization | Isobaric `Q_{β⁻}` Operator & Atomic `ΔB_e` | `Q_α` Peel & Pauli Core Blocking | Coulomb Kernel |
|---|---|---|---|---|
| `arm_0_w8a5_w8a6_tfsd_baseline_y1` | Constant-density `pair_four_parity` + multiplicative `fp*fn` | `w8a5` step + `w8a6` Hartree–TFSD `ΔB_e` (both `Q_β` & `Q_α`) | `w8a5` unified peel, no LN/Pauli blocking | Single-Yukawa `Y1` |
| `arm_1_lipkin_nogami_number_projection_y1` | **Upgrade 1:** Microscopic LN `(Δ_p^LN, Δ_n^LN, λ_2)` + additive LN pair-variance core openness | `w8a5` step + species-resolved LN pairing + TFSD `ΔB_e` | `w8a5` peel with LN-polarized `β_2^LN` | Single-Yukawa `Y1` |
| `arm_2_shared_core_hf_shape_relaxation_y1` | Constant-density `pair_four_parity` + multiplicative `fp*fn` | **Upgrade 2:** Exact shared-core HF + virial quadratic shape-relaxation + `ΔB_oct` + TFSD `ΔB_e` | `w8a5` unified peel + TFSD `ΔB_e` | Single-Yukawa `Y1` |
| `arm_3_pauli_4n_core_blocking_seniority_y1` | Constant-density `pair_four_parity` + multiplicative `fp*fn` | `w8a5` step + TFSD `ΔB_e` | **Upgrade 3:** Seniority-zero two-pair addition + Pauli exterior pair-core blocking | Single-Yukawa `Y1` |
| `arm_4_combined_ln_shared_hf_pauli_y1` | **Upgrade 1** (microscopic LN + LN pair-variance polarization) | **Upgrade 2** (shared-core HF + shape-relaxation + `ΔB_oct` + species LN + TFSD `ΔB_e`) | **Upgrade 3** (LN correlation peel + Pauli particle-core blocking + TFSD `ΔB_e`) | Single-Yukawa `Y1` |
| `arm_5_combined_ln_shared_hf_pauli_dn` | **Upgrade 1** (microscopic LN + LN pair-variance polarization) | **Upgrade 2** (shared-core HF + shape-relaxation + `ΔB_oct` + species LN + TFSD `ΔB_e`) | **Upgrade 3** (LN correlation peel + Pauli particle-core blocking + TFSD `ΔB_e`) | Double-Yukawa `DN` |

## Label (owner card 2026-12-11: "Label \"Reading (virial)\" now + bean for a route (Recommended)")

The symmetry term every arm uses is `2 a_kin^FCC / (1 + κ_ss A^{−1/3}) · D(D+2)/A = a_kin^FCC / (1 + κ_ss A^{−1/3}) · [D² + D(D+4)]/A`, with `D = |N − Z|`. Its status:

- the **`D²` half is derived**. It is the Fermi-gas kinetic symmetry energy `a_kin D²/A` with `a_kin = ε_F/3 = 11.6732 MeV` at `r₀^FCC` (`docs/audits/2026-12-10-second-cumulant-double-row.md`, #13387). Pauli filling gives exactly this shape, with no `|D|`-linear term (`QOU/Nuclear/PauliKineticSymmetryShape.lean`, #13413);
- the **`D(D+4)` (= `4T(T+2)`) half is a Reading (virial): its shape and coefficient are not derived.**

This is a label only. Nothing in the arms, their arithmetic or their results changes.

---

## Label note, 2026-12-11 (added after the run; changes no arm, value or prediction)

Owner card 2026-12-11, verbatim: *"A: relabel arm_4 row honestly (Recommended)"*. The pairing scale of Upgrade 1, $\bar\Delta(A; q_0) = \tfrac{3}{2} w_{\mathrm{tet}}(q_0)/\sqrt{A}$, is labelled: **shape: theorem** on one shell (quasi-spin seniority, $\Delta = G\Omega/2$ at every filling; `prop:quasi-spin-pairing-gap`, Lean `QOU.Nuclear.QuasiSpinSeniorityStaggering`); **strength $G$: a labelled reading, not derived** (the empirical $1/\sqrt{A}$ form with the model $w_{\mathrm{tet}}$ scale). The word "derived" used for this gap above means the $w_{\mathrm{tet}}$ scale only. Analysis: `docs/audits/2026-12-11-derived-pairing-gap.md`. Owner card 2026-12-11, verbatim: *"Option A: shape theorem, G a labelled reading (Recommended)"*: contact counting gives a gap $\propto 1/A$ with no $\Omega$, so $G \cdot A$ is not derivable that way, and $G$ stays a labelled reading.
