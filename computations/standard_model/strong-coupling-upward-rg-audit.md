# Strong Coupling $\alpha_s(M_Z)$ Upward Two-Loop Confinement-Flow Audit (`qou-w6s2`)

- **Probe:** `computations/standard_model/strong_coupling_upward_rg_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `0` float64, `0` root-finding, `selected = none`)
- **Witness:** `computations/standard_model/strong-coupling-upward-rg-audit.witness.json` (`7/7` assertions passed)
- **Lean 4 Companions:**
  - Stage `T2` (`[CommRing R]`, `0 sorry`, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ`): `folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCouplingBetaCascade.lean` (`strong_coupling_beta_cascade_master`, `cks_two_loop_upward_matching_diff`)
  - Stage `T5` (`1` public `theorem`, per-theorem debt `= 0`): `folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/QCDTwoLoopExactIntegralReal.lean` (`qcdTwoLoopExactPotential_hasDerivAt`)

## Zero-Fit IR Anchors & Upward $N_f = 3 \to 4 \to 5$ Predictions (`q0Anchor = "proton"`)

| Arm (`selected = none`) | IR Scale $\Lambda^{(3)}(q_0)$ (MeV) | Pull vs FLAG $332 \pm 17$ MeV | $\alpha_s^{(4)}(m_\tau(q_0))$ (2L / 4L) | $\alpha_s^{(5)}(M_Z(q_0))$ (2L BBDM) | $\alpha_s^{(5)}(M_Z(q_0))$ (2L PDG+LW) | $\alpha_s^{(5)}(M_Z(q_0))$ (4L CKS) | 2L/4L Midpoint at $M_Z(q_0)$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| **Bare cell** $\mu_{\mathrm{cell}}(q_0) = m_p / [3]_{q_0}$ | `308.2663` | `-1.40σ` | `0.2968` / `0.3134` | `0.11502` | `0.11582` (`-2.43σ`) | `0.11719` (`-0.90σ`) | `0.11650` |
| **Type-B reflection dressed** $((q_0^2 + 2)/[3]_{q_0}^2)\,m_p$ | `327.3420` | **`-0.27σ`** | `0.3075` / **`0.3250`** | `0.11628` | **`0.11730`** (`-0.78σ`) | **`0.11859`** (`+0.66σ`) | **`0.11795`** (`-0.06σ`) |

- **Closed-form Lambert-$W_{-1}$ inversion residual:** $\max |\Phi_{N_f}(u) - C| = 5.62 \times 10^{-96}$.
- **Asymptotic-freedom IR→UV error compression:** `6.99x` ($N_f = 5$ one-loop slope $(2\beta_0^{(5)}\alpha_s(M_Z))^{-1}$), `5.52x` (full three-threshold two-loop Fréchet derivative), `4.83x` (bare-to-dressed finite chord).
- **Pure-$q_0$ zero-quark-input threshold sensitivity:** replacing standard CKS $(\overline{m}_c, \overline{m}_b)$ matching points by $(m_\tau(q_0), [3]_{q_0} m_\tau(q_0))$ shifts $\alpha_s(M_Z(q_0))$ by `< 5e-4`, confirming the Stage-`T2` $2/23$ heavy-quark threshold suppression identity.
