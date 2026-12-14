# Wave-6B `qou-w6s6` Audit: Weinberg-Locked Type-I Seesaw & Radical-Free Bring-$A_4$ PMNS Mixing

- **Companion Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BringA4SeesawPMNS.lean` (`0 sorry`, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ`)
- **Proton Pin (`WORK_DPS = 95`, `OUT_DPS = 85`, `0` float64):** `q_0 = 1.10997858275138080759...`
- **Wave-5 Weinberg-Locked $B - L$ Scale (`selected = none`):** `M_R^(k=14)(q_0) = 69359320597.6577 GeV` (`sin^2 theta_W(M_Z) = 0.23114229`)

## 1. Weinberg-Locked Type-I Seesaw Spectrum (`selected = none`)

| Arm | $M_R$ (GeV) | $m_{D,3}$ (GeV) | $\sqrt{\Delta m_{31}^2}$ (eV) | $\Delta m_{31}^2$ ($\mathrm{eV}^2$) | $\Delta m_{21}^2 / \Delta m_{31}^2$ | $\sum m_\nu$ (eV) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `S1` ($k_R=14$, $\sqrt{q_0} m_\tau$, $4h_0^2$) | `69359320597.` | `1.87213533` | `0.05053236` (`0.8029%`) | `0.002553520` (`1.6124%`) | `0.0305637` (`2.5455%`) | `0.0593666` (`< 0.12`) |
| `S2` ($k_R=14$, bare $m_\tau$, $4h_0^2$) | `69359320597.` | `1.77696936` | `0.04552553` (`-9.184%`) | `0.002072574` (`-17.52%`) | `0.0305637` | `0.0534845` (`< 0.12`) |
| `S4` ($k_R=12$ control, bare $m_\tau$) | `3734884380.6` | `1.77696936` | `0.84543986` | `0.714768562` | `0.0305637` | `0.9932437` (excluded) |

## 2. Radical-Free Bring-$A_4$ + Charged-Lepton PMNS Mixing $U_e^\dagger U_{\mathrm{TBM}}$ (`selected = none`)

| Charged-Lepton Arm | $\sin\theta_{12}^e$ | $\sin^2\theta_{13}$ | $\theta_{13}$ (deg) | $\sin^2\theta_{12}$ ($\mathrm{TM}_2$ / $\mathbb{Z}_5$) | $\theta_{23}$ (lo / hi deg) | $J_{\mathrm{CP}}^{\mathrm{PMNS}}$ ($\delta=270^\circ$) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `C1` $\sqrt{m_e/m_\mu}$ | `0.0695437` | `0.0024181` | `2.81864` | `0.334141` / `0.319814` | `44.930` / `45.069` | `-0.011562` |
| `C2` $\sqrt{3 m_e/m_\mu}$ | `0.1204532` | `0.0072544` | `4.88599` | `0.335769` / `0.310955` | `44.790` / `45.209` | `-0.019929` |
| `C3` $3\sqrt{m_e/m_\mu}$ | `0.2086311` | `0.0217634` | `8.48349` (`-0.357s`) | `0.340749` / `0.297779` | `44.362` / `45.637` | `-0.034006` |
| `C4` $h_0 = q_0 - q_0^{-1}$ | `0.2090602` | `0.0218531` | `8.50107` (`-0.222s`) | `0.340780` / `0.297722` | `44.359` / `45.640` | `-0.034073` |
| `C5` $q_0^{-1}|V_{us}^*|$ | `0.2026349` | `0.0205304` | `8.23795` | `0.340320` / `0.298584` | `44.399` / `45.600` | `-0.033071` |
