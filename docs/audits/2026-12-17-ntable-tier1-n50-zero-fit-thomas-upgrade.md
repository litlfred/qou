# N-Table Tier 1B Audit: Retiring `N50` ($D_N = 11/500$) in Favour of Zero-Fit `N43(b)+(d)` Raw Thomas $D_{\mathrm{Thomas}}(q_0) = (q_0 - 1)/(4 q_0^2)$

- **Date:** 2026-12-17
- **Issue:** `#15347`
- **Producer:** `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py` (`95`-dps working precision, `85`-dps output, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64 literals, `fitted_parameters = 0`, `selected = "none"`)
- **Witness:** `computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json`
- **Backing Ring-First Lean Theorem:** `QOU.StandardModel.NilssonThomasChamberAndIsotropicTotality.n50_thomas_in_seven_magic_chamber` (`folio/quantum-observable-universe/lean/QOU/StandardModel/NilssonThomasChamberAndIsotropicTotality.lean`)

---

## 1. Mathematical Upgrade & Elimination of the Rounded Literature Fit

Previously, the production Lipkin–Nogami single-particle Nilsson spectrum `(1, C_K(q_0), D_N)` carried a rounded rational constant
$$
D_N^{\mathrm{legacy}} = \frac{11}{500} = 0.02200000000000000000\dots
$$
registered as named choice `N50` (a rounded literature fit matching the first-order $\mathfrak{u}_q(3)\supset\mathfrak{so}_q(3)$ modified-oscillator deformation $\tau = 0.021948$ of Raychev et al. 1998).

Combining `N43` clause `(b)` (raw radial normalisation $q_0^{-2}(q_0 - 1)$) with clause `(d)` (Thomas orbit–orbit reduction factor $1/4$) yields the parameter-free closed-form expression
$$
D_{\mathrm{Thomas}}(q_0) = \frac{q_0 - 1}{4\,q_0^2}.
$$
At the active proton-pinned deformation parameter ($q_0 = 1.10997858275138080759\dots$, solved under $\mathrm{Cal}_q$ from $m_p / m_e$),
$$
\begin{aligned}
C_K(q_0) &= \frac{\rho(q_0)\,(q_0 - 1)}{2} = 0.06710737577110122308\dots, \\
D_{\mathrm{Thomas}}(q_0) &= \frac{q_0 - 1}{4\,q_0^2} = 0.02231613239749585851\dots \quad (+1.43697\% \text{ above } 11/500).
\end{aligned}
$$

In `QOU.StandardModel.NilssonThomasChamberAndIsotropicTotality.n50_thomas_in_seven_magic_chamber`, $(1, C_K(q_0), D_{\mathrm{Thomas}}(q_0))$ is proved over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`) to lie strictly inside both:
1. the Mayer–Jensen intruder cone (`InMayerJensenIntruderCone`), and
2. the zero-false-positive seven-closure spherical magic chamber (`InZeroFPSevenMagicGapChamber`, $D \in (0.02014, 0.02556)$ at $C_K(q_0)$).

---

## 2. Verified `7/7` Spherical Magic Shell Closures at $D_{\mathrm{Thomas}}(q_0)$

Direct 95-dps evaluation across all 30 spherical subshells (`CHAMBER_ORDERED_SUBSHELLS_30`, 98 Kramers doublets up to cumulative occupancy `196`) confirms strict monotonicity of subshell centroids (`seven_magic_chamber_order_verified = true`) and strictly positive magic closure gaps $\Delta \epsilon_{M_c} / (\hbar\omega_0)$ across all `7/7` spherical magic numbers:

| Magic Closure $M_c$ | Dimensionless Gap $\Delta \epsilon_{M_c} / (\hbar\omega_0)$ at $D_{\mathrm{Thomas}}(q_0)$ | Status |
|---:|---:|---|
| `2` | `0.932892624228898777` | Verified (`> 0`) |
| `8` | `0.709254364518099249` | Verified (`> 0`) |
| `20` | `0.552723480578400945` | Verified (`> 0`) |
| `28` | `0.357376075517161031` | Verified (`> 0`) |
| `50` | `0.446640605107144465` | Verified (`> 0`) |
| `82` | `0.535905134697127899` | Verified (`> 0`) |
| `126` | `0.351878289000938218` | Verified (`> 0`) |

---

## 3. Exact Before ($D_N = 11/500$) vs After ($D_{\mathrm{Thomas}}(q_0)$) Nuclear Scorecard Metrics

Evaluated on the active production combined arm `arm_4_combined_ln_shared_hf_pauli_y1` (and companion Davies–Nix Coulomb arm `arm_5_combined_ln_shared_hf_pauli_dn` for WKB):

| Observable / Cohort | Before (`11/500 = 0.022000`) | After (`D_Thomas(q_0) = 0.02231613...`) | Shift (After − Before) |
|---|---:|---:|---:|
| **`2,548` Nuclear binding median $\|\Delta B\|/B$** | `0.557099%` (`0.557%`) | `0.557105%` (`0.557%`) | `+0.000006%` |
| **`2,548` Nuclear binding mean $\|\Delta B\|/B$** | `1.136054%` (`1.136%`) | `1.136060%` (`1.136%`) | `+0.000007%` |
| **`2,548` Nuclear rest-mass median $\|\Delta M\|/M$** | `0.00574203%` (`0.0057%`) | `0.00574187%` (`0.0057%`) | `-0.00000017%` (improved) |
| **`2,548` Nuclear rest-mass mean $\|\Delta M\|/M$** | `0.00815535%` (`0.0082%`) | `0.00815542%` (`0.0082%`) | `+0.00000007%` |
| **`1,009` Canonical $Q_{\beta^-}$ median $\|\Delta Q\|/Q$** | `9.585965%` (`9.59%`) | `9.585672%` (`9.59%`) | `-0.000293%` (improved) |
| **`1,009` Canonical $Q_{\beta^-}$ median $\|\Delta Q\|$ (keV)** | `438.509 keV` (`439 keV`) | `438.019 keV` (`438 keV`) | `-0.490 keV` (improved) |
| **`1,009` Canonical $Q_{\beta^-}$ mean $\|\Delta Q\|$ (keV)** | `597.004 keV` | `596.792 keV` | `-0.212 keV` (improved) |
| **`1,013` Unified $Q_{\beta^-}$ exothermic count** | `1006 / 1013` | `1006 / 1013` | `0` |
| **`1,013` Unified $Q_{\beta^-}$ median $\|\Delta Q\|/Q$** | `9.616363%` | `9.631353%` | `+0.014990%` |
| **`1,013` Unified $Q_{\beta^-}$ median $\|\Delta Q\|$ (keV)** | `439.095 keV` | `438.582 keV` | `-0.513 keV` (improved) |
| **`1,051` Derived $Q_\alpha$ median $\|\Delta Q_\alpha\|/Q_\alpha$** | `17.912046%` (`17.91%`) | `17.930778%` (`17.93%`) | `+0.018731%` |
| **Heavy ($A \ge 150$) $Q_\alpha$ median $\|\Delta Q_\alpha\|/Q_\alpha$** | `15.567208%` | `15.531309%` | `-0.035899%` (improved) |
| **Mid-heavy ($150 \le A \le 209$) $Q_\alpha$ median** | `23.014474%` | `23.014418%` | `-0.000056%` (improved) |
| **${}^{208}\mathrm{Pb}$ neutral $Q_\alpha$ (AME `+0.517 MeV`)** | `+0.259783 MeV` | `+0.259783 MeV` | `0.000000 MeV` (invariant at doubly-magic closure) |
| **`6`-emitter WKB half-life median $\|\Delta\log_{10} T_{1/2}\|$ (`Y1` `arm_4`)** | `1.352752 dex` (`1.353 dex`) | `1.347639 dex` (`1.348 dex`) | `-0.005113 dex` (improved) |
| **`6`-emitter WKB half-life mean $\|\Delta\log_{10} T_{1/2}\|$ (`Y1` `arm_4`)** | `1.251841 dex` | `1.251373 dex` | `-0.000468 dex` (improved) |
| **`6`-emitter WKB half-life median $\|\Delta\log_{10} T_{1/2}\|$ (`DN` `arm_5`)** | `0.8997 dex` | `0.893897 dex` (`0.894 dex`) | `-0.0058 dex` (improved) |

---

## 4. Scope & Remaining Named Constants in the Production Nuclear Arm

- **Retired:** `N50` ($D_N = 11/500$) is completely eliminated from the production Lipkin–Nogami solver and replaced by the zero-fit `N43(b)+(d)` raw Thomas formula $D_{\mathrm{Thomas}}(q_0) = (q_0 - 1)/(4 q_0^2)$.
- **Remaining explicit dependencies:** `arm_4` remains **Conditional** on `conj:lipkin-nogami-shared-core-qbeta-qalpha`, `N43(b)+(d)` (spin–orbit radial-normalisation and Thomas reduction premises), and selected constants `N51`–`N54` (`N53` cap already dropped). No fitted continuous or rounded rational $l^2$ parameter remains.
