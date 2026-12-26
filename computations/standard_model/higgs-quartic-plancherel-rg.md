# Higgs Quartic $\lambda$ & Mass $m_H$ from $U_{q_0}(\mathfrak{su}_2)$ / $H_3(q_0)$ Plancherel & 2-Loop Criticality (`qou-w6s3`)

- **Probe:** `computations/standard_model/higgs_quartic_plancherel_rg_probe.py` (`WORK_DPS = 105`, `OUT_DPS = 85`, `0` float64, `0` root-finding, `selected = none`)
- **Witness:** `computations/standard_model/higgs-quartic-plancherel-rg.witness.json` (`7/7` assertions passed)
- **Stage-`T2` Lean 4 Companion:** `folio/quantum-observable-universe/lean/QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean` (`[CommRing R]`, `0 sorry`, `0 [Field]`, `0 Matrix`, `0 ℝ/ℂ`)
- **Proton-Pinned Derived Inputs:** $[3]_{q_0} = 3.04370620853252$, $h_A(q_0) = 0.20906029879563$, $v_{\mathrm{weak}}(q_0) = 246.2196435986\;\mathrm{GeV}$, $\alpha_s(M_Z; q_0) = 0.11518751$

## Arm A — Closed-Form $U_{q_0}(\mathfrak{su}_2)$ / $H_3(q_0)$ Plancherel Ratio & Radiative Pole Dressing (`selected = none`)

| Sub-arm (`selected = none`) | Quartic $\lambda(q_0)$ | $m_H(q_0)$ (GeV) | Rel. Error vs PDG $125.20(11)$ GeV | Pull ($\sigma$) |
|---|---:|---:|---:|---:|
| **Tree / on-shell spin-1 Plancherel** $([3]_{q_0}/6)\,v_{\mathrm{weak}}(q_0)$ | `0.12866871` | **`124.903376`** | `-0.23691%` | `-2.696σ` |
| **1-loop Sirlin–Zucchini pole shift** at $\mu_0 = M_t$ | `0.12866871` | `125.591378` | `0.312602%` | — |
| **Tree / 1-loop midpoint** at $\mu_0 = M_t$ | — | **`125.247377`** | `0.037841%` | `0.4307σ` |
| **2-loop Degrassi shift** at $\mu_0 = \overline{m}_t(M_t)$ | `0.12866871` | `125.392844` | `0.154029%` | — |
| **Single-sheet $H_3(q_0)$ mean** $([3]_{q_0}+3)/12$ + 2L Degrassi ($\mu_0 = M_t$) | `0.12682772` | **`125.125404`** | `-0.05958%` | `-0.678σ` |

## Arm B — 2-Loop SM Downward Coleman–Weinberg Flow from $\lambda(M_R(q_0)) = h_A(q_0)^2 / 24$ (`selected = none`)

| Pre-existing QOU Threshold $M_R(q_0)$ | $M_R(q_0)$ (GeV) | $\lambda_{\overline{\mathrm{MS}}}(M_t)$ | $m_H^{\mathrm{pole}}$ (2L Match, GeV) | Rel. Error vs PDG | Pull ($\sigma$) |
|---|---:|---:|---:|---:|---:|
| `MR_TypeB_Markov_sq` | `2.68454e+9` | `0.12541449` | `124.432458` | `-0.61305%` | `-6.977σ` |
| `MR_Sweedler_k12_seesaw` | `3.73488e+9` | `0.12589954` | `124.670730` | `-0.42273%` | `-4.811σ` |
| `MR_Sweedler_k14_7hop` | `6.93593e+10` | `0.12941243` | `126.382764` | `0.944699%` | `10.752σ` |
| `MR_Sweedler_k15_color_bring` | `2.98895e+11` | `0.13074104` | `127.024155` | `1.456992%` | `16.583σ` |
| `MR_Sweedler_k18` | `2.39199e+13` | `0.13352019` | `128.355248` | `2.520166%` | `28.684σ` |
| `MR_Sweedler_k20_lcm45` | `4.44209e+14` | `0.13463720` | `128.886300` | `2.944329%` | `33.511σ` |
