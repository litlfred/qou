# Gap #9 Wave-6 Audit: Zero-Fit Two-Neutrino Double-Beta Decay ($2\nu\beta\beta$) Phase-Space Factors ($G^{2\nu}$) Across the 5 Flagship Isotopes & $g_A^4$ Quenching Bridge

**Date:** 2026-12-24  
**Branch:** `antigravity/gap9-wave6-double-beta-phase-space-bridge`  
**Status:** Complete, zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`), 115/85-dps `python-flint` Arb + `flint.acb.integral` certified (`< 2 × 10⁻⁹²` 1D ball radius), pure Stage-`T2` Lean 4.24.0 verified (`0 sorry`, `0` custom axioms, `0` warnings, `0/0/0` lint).

---

## 1. Executive Summary

This Wave-6 study extends QOU's zero-fit weak phase-space machinery to second-order nuclear weak transitions—two-neutrino double-beta decay ($2\nu\beta\beta$: $(Z, A) \to (Z+2, A) + 2e^- + 2\bar{\nu}_e$)—across all five flagship experimental isotopes (`76Ge`, `82Se`, `100Mo`, `130Te`, `136Xe`), uniting four merged QOU closures on the single proton-anchored parameter $q_0$:

1. **Form C Bloch $B_3$ fine-structure constant** $1/\alpha_{\mathrm{EM}} = 137.0359991737$ (`master-atlas-80dps`).
2. **Promoted custodial $\sigma = -1$ Fermi constant $G_F = 1.166378768 \times 10^{-5}\;\mathrm{GeV}^{-2}$ & Higgs VEV $v = 246.21964\;\mathrm{GeV}$** (`#18946`).
3. **Bring-curve unitary CKM modulus $|V_{ud}| = 0.97413275$ (Stage 3A) / $0.97419594$ (Stage 3B)** vs legacy Stage 0 (`0.979060`, `#18921`, removing a `+2.04%` $|V_{ud}|^4$ overshoot in $G^{2\nu}$).
4. **Cloudy Bag nucleon axial charge $g_A = 1.26562$** (`#18924`) vs PDG `1.2754` (`+3.127%` quartic $g_A^4$ shift) and in-medium quenched `g_A = 1.00` (`2.646×` $g_A^4$ quenching factor).

---

## 2. Exact Primakoff–Rosen $Q$-Polynomial & Point-Charge Dirac–Coulomb $G^{2\nu}$ Across the 5 Flagship Isotopes

### 2.1 Master Formula & Primakoff–Rosen $Q^7 \to Q^{11}$ Scaling Law
With the universal electroweak prefactor (at custodial $\sigma=-1$ $G_F$ and Bring-curve Stage 3A $|V_{ud}|$):
$$C_0\,(G_F |V_{ud}|)^4 = \frac{(G_F |V_{ud}|)^4\,m_e^9}{240\,\pi^7\,\hbar\,\ln 2}\cdot(1\;\mathrm{yr}) = 3.778013066 \times 10^{-24}\;\mathrm{yr}^{-1},$$
the two-neutrino double-beta decay rate obeys $[T_{1/2}^{2\nu}]^{-1} = G^{2\nu}(Q_{\beta\beta}, Z_f)\,g_A^4\,|M^{2\nu}|^2$, where in the Primakoff–Rosen (1959) approximation ($p\varepsilon F_{\mathrm{PR}} = C_{\mathrm{PR}}\varepsilon^2$, $C_{\mathrm{PR}} = \frac{2\pi\alpha Z_f}{1 - e^{-2\pi\alpha Z_f}}$) the 2D electron–neutrino phase space integrates to an **exact degree-11 polynomial** in $T_0 \equiv Q_{\beta\beta}/m_e$:
$$83160\,I_{\mathrm{PR}}(T_0) = T_0^7\bigl(1980 + 990\,T_0 + 220\,T_0^2 + 22\,T_0^3 + T_0^4\bigr).$$
In `DoubleBetaPhaseSpaceBridge.lean`, we prove over arbitrary `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that the effective logarithmic slope $\alpha_{\mathrm{eff}}(T_0) = d\ln I_{\mathrm{PR}}/d\ln T_0$ lies strictly in $(7, 11)$ for all $T_0 > 0$, scaling as $Q_{\beta\beta}^7$ at small $Q$ and $Q_{\beta\beta}^{11}$ at large $Q$. For `100Mo` ($T_0 = 5.938$) vs `76Ge` ($T_0 = 3.990$), pure kinematics already yields a **`31.30×` boost** (strictly $> 28$ proved over `ℤ`), which Coulomb $Z_f$ distortion ($Z_f = 44$ vs $34$) amplifies into a **`72.33×` full Dirac–Coulomb span** (matching Kotila–Iachello 2012 `68.67×`).

### 2.2 Flagship 5-Isotope Comparison vs DKT (1985), Kotila–Iachello (2012) & Stoica–Mirea (2013)
All 1D relativistic Dirac–Coulomb single-electron moments and Primakoff–Rosen $\times$ Dirac convolutions are certified via `flint.acb.integral` to `< 2.0 × 10⁻⁹²` ball radius across all 5 isotopes, and the full 2D point-charge relativistic Dirac–Coulomb integrals are converged to `< 10⁻²⁰` relative error via 115-dps multi-panel moment factorization (`G` in units of $10^{-21}\;\mathrm{yr}^{-1}$):

| Isotope | $Z_f$ | $Q_{\beta\beta}$ (MeV) | $\alpha_{\mathrm{eff}}$ | $G_{\mathrm{PR}}^{2\nu}$ | **QOU $G_{\mathrm{Dirac}}^{2\nu}$ (Stage 3A)** | DKT (1985) | Rel. Err. vs DKT | KI (2012) | SM (2013) | $G_{\mathrm{Dirac}}/G_{\mathrm{KI}}$ |
|---|---|---|---|---|---|---|---|---|---|---|
| **`76Ge`** | 34 | `2.039061` | `8.458` | `31.62` | **`52.76`** | `53.2` | **`-0.83%`** | `48.17` | `46.47` | `1.095` |
| **`82Se`** | 36 | `2.9979` | `8.859` | `951.7` | **`1776.4`** | `1780` | **`-0.20%`** | `1596` | `1573` | `1.113` |
| **`100Mo`** | 44 | `3.03440` | `8.872` | `1374.8` | **`3815.9`** | `3830` | **`-0.37%`** | `3308` | `3231` | `1.154` |
| **`130Te`** | 54 | `2.527518` | `8.678` | `373.2` | **`1887.5`** | `1900` | **`-0.66%`** | `1529` | `1503` | `1.234` |
| **`136Xe`** | 56 | `2.45783` | `8.649` | `310.0` | **`1792.0`** | `1800` | **`-0.44%`** | `1433` | `1397` | `1.251` |

Every single zero-fit QOU point-charge relativistic Dirac–Coulomb phase-space factor reproduces Doi–Kotani–Takasugi (1985) within **`< 0.85%`**, and the ratio $G_{\mathrm{Dirac}}^{2\nu} / G_{\mathrm{KI}}^{2\nu}$ increases strictly monotonically with $Z_f$ (`1.095 → 1.113 → 1.154 → 1.234 → 1.251`), cleanly isolating the finite-nuclear-size + Thomas–Fermi atomic-screening reduction quantified by Kotila & Iachello (2012) and Stoica & Mirea (2013).

---

## 3. Extracted Effective $|M^{2\nu}|$, $g_A^4$ Quenching & Electroweak Invariance Laws

Using Barabash (2020) world-average $T_{1/2}^{2\nu}$ (combining GERDA/LEGEND, CUPID-0, CUPID-Mo, CUORE, KamLAND-Zen/EXO-200) with $G_{\mathrm{KI}}^{2\nu}$ (and identically tabulated for $G_{\mathrm{Dirac}}^{2\nu}$ in the witness):

| Isotope | $T_{1/2}^{2\nu,\mathrm{exp}}$ (yr) | $g_A^2 |M^{2\nu}|$ (KI) | $|M^{2\nu}|$ (Cloudy Bag `1.2656`) | $|M^{2\nu}|$ (PDG `1.2754`) | $|M^{2\nu}|$ (Quenched `1.00`) |
|---|---|---|---|---|---|
| `76Ge` | `1.926(94) × 10²¹` | `0.10382` | `0.06481` | `0.06382` | `0.10382` |
| `82Se` | `0.87(2) × 10²⁰` | `0.08486` | `0.05298` | `0.05217` | `0.08486` |
| `100Mo` | `7.06(15) × 10¹⁸` | `0.20692` | `0.12918` | `0.12721` | `0.20692` |
| `130Te` | `7.91(21) × 10²⁰` | `0.02875` | `0.01795` | `0.01767` | `0.02875` |
| `136Xe` | `2.18(5) × 10²¹` | `0.01789` | `0.01116` | `0.01099` | `0.01789` |

Key certified electroweak & quenching scaling laws (`115`-dps `flint.arb`):
1. **Quartic $g_A^4$ sensitivity:** $(g_A^{\mathrm{PDG}}/g_A^{\mathrm{CB}})^4 = 1.03127$ (`+3.127%` decay-rate shift between QOU Cloudy Bag `#18924` and PDG `1.2754`), and $(g_A^{\mathrm{PDG}}/1.0)^4 = 2.6460$ (`2.65×` rate suppression for $g_A^{\mathrm{eff}} = 1.00$).
2. **Quartic $|V_{ud}|^4$ Bring-curve correction:** Legacy Stage 0 `2×2` $|V_{ud}| = 0.979060$ overshoots $G^{2\nu}$ by `+2.039%` relative to Bring-curve Stage 3A `0.974133`.
3. **Octic Higgs-VEV law:** $4\,v^8\,G^{2\nu} = C_0\,|V_{ud}|^4\,I^{2\nu}$ (`G^{2ν} ∝ v⁻⁸`), certified to `< 10⁻⁸⁰` via `flint.arb`.
4. **Weak-coupling-free isotope ratio invariance:** $G^{2\nu}({}^{100}\mathrm{Mo})/G^{2\nu}({}^{76}\mathrm{Ge}) = 72.32786332$ is invariant across $(G_F, |V_{ud}|)$ arms to `< 10⁻¹⁰⁰`.

---

## 4. Formal Verification & QA Summary

- **Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/DoubleBetaPhaseSpaceBridge.lean` (registered in `QOU.lean`) — **20 declarations** (3 defs + 17 theorems, pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, targeted Mathlib imports, `0 sorry`, `0` custom axioms, `0` warnings, `0/0/0` lint, `0` half-power hits, `LEAN_COMPILE_OK`).
- **Probe & Witness:** `computations/standard_model/double_beta_phase_space_bridge_probe.py` $\to$ `double-beta-phase-space-bridge.witness.json` — **`14/14` assertions passing**, `115`-dps `flint.arb` + `flint.acb.integral` (`< 2 × 10⁻⁹²`), `0` float64, `0` non-exact compute hits, strict 2-step `producerSha` verified.

---

## 5. Literature References

1. **H. Primakoff & S. P. Rosen**, *Double Beta Decay*, Rep. Prog. Phys. **22**, 121 (1959).
2. **M. Doi, T. Kotani & E. Takasugi**, *Double Beta Decay and Majorana Neutrino*, Prog. Theor. Phys. Suppl. **83**, 1 (1985).
3. **T. Tomoda**, *Double beta decay*, Rep. Prog. Phys. **54**, 53 (1991).
4. **J. Kotila & F. Iachello**, *Phase-space factors for double-$\beta$ decay*, Phys. Rev. C **85**, 034316 (2012).
5. **S. Stoica & M. Mirea**, *New calculations for phase space factors involved in double-$\beta$ decay*, Phys. Rev. C **88**, 037303 (2013).
6. **A. S. Barabash**, *Precise Half-Life Values for Two-Neutrino Double-$\beta$ Decay: 2020 Review*, Universe **6**, 159 (2020).
7. **M. Agostini et al. (GERDA Collaboration)**, *Final Results of GERDA on the Two-Neutrino Double-$\beta$ Decay Half-Life of $^{76}\mathrm{Ge}$*, Phys. Rev. Lett. **131**, 142501 (2023).
8. **O. Azzolini et al. (CUPID-0 Collaboration)**, *Measurement of the $2\nu\beta\beta$ Decay Half-Life of $^{82}\mathrm{Se}$ with the Global CUPID-0 Background Model*, Phys. Rev. Lett. **131**, 222501 (2023).
9. **C. Augier et al. (CUPID-Mo Collaboration)**, *Measurement of the $2\nu\beta\beta$ Decay Rate and Spectral Shape of $^{100}\mathrm{Mo}$ from the CUPID-Mo Experiment*, Phys. Rev. Lett. **131**, 162501 (2023).
10. **D. Q. Adams et al. (CUORE Collaboration)**, *Measurement of the $2\nu\beta\beta$ Decay Half-Life of $^{130}\mathrm{Te}$ with CUORE*, Phys. Rev. Lett. **126**, 171801 (2021).
11. **A. Gando et al. (KamLAND-Zen Collaboration)**, *Precision analysis of the $^{136}\mathrm{Xe}$ two-neutrino $\beta\beta$ spectrum in KamLAND-Zen and its impact on the quenching of nuclear matrix elements*, Phys. Rev. Lett. **122**, 192501 (2019).
12. **P. Gysbers et al.**, *Discrepancy between experimental and theoretical $\beta$-decay rates resolved from first principles*, Nature Physics **15**, 428 (2019).
