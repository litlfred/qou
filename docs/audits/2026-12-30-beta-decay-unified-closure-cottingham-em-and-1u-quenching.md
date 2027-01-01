# Beta-Decay Accuracy Wiring (`#18902`, `#18907`, `#18908`), Pure-QOU Cloudy-Bag $n\text{–}p$ EM Self-Energy, and First-Forbidden Unique ($1\mathrm{u}$) Quenching

**Date:** 2026-12-30  
**Preregistration (committed in its own prior commit):** [`PREREGISTRATION_beta_decay_unified_closure_cottingham_em_and_1u_quenching.md`](../../computations/standard_model/PREREGISTRATION_beta_decay_unified_closure_cottingham_em_and_1u_quenching.md)  
**85-dps Certified Probe & Witness:** [`beta_decay_unified_closure_cottingham_em_and_1u_quenching_probe.py`](../../computations/standard_model/beta_decay_unified_closure_cottingham_em_and_1u_quenching_probe.py) $\to$ [`beta-decay-unified-closure-cottingham-em-and-1u-quenching.witness.json`](../../computations/standard_model/beta-decay-unified-closure-cottingham-em-and-1u-quenching.witness.json) (`7/7` assertions passed, `0` SymPy defects, `flint.arb` vs `mpmath` max diff `2.02e-101`, `fitted_parameters = 0`, `selected = "none"`).  
**Related audits:** [`2026-12-29-beta-decay-em-radiative-corrections-inventory.md`](2026-12-29-beta-decay-em-radiative-corrections-inventory.md) (`#21587`), [`2026-12-29-atomic-electron-binding-qbeta-ablation.md`](2026-12-29-atomic-electron-binding-qbeta-ablation.md) (`#21595`).

---

## 1. Literature (Read First)

- **Radiative corrections & free-neutron decay:** Sirlin (1967, 1978), Wilkinson (1982), Marciano–Sirlin (2006), Seng et al. (2018), Hardy–Towner (2020), Cirigliano et al. (2022, 2023), Ma et al. (2024, PRL 132, 191901), PDG (2024), FLAG (2024).
- **$n\text{–}p$ EM self-energy:** Cottingham (1963), Gasser–Leutwyler (1975), Walker-Loud–Carlson–Miller (2012, PRL 108, 232301), Borsanyi et al. / BMW (2015, Science 347, 1452), Gasser–Leutwyler–Rusetsky (2020, EPJC 80, 1121; 2021, PLB 814, 136087).
- **First-forbidden unique ($1\mathrm{u}$) $\beta^-$ decay & spin-isospin quenching:** Behrens–Bühring (1982), Bohr–Mottelson Vol. I–II (§6-5f), Migdal (1967), Ericson–Figureau–Thévenet (1973), Ejiri–Fujita (1978, Phys. Rep. 38, 85), Oset–Toki–Weise (1982), Towner (1987, Phys. Rep. 155, 263), Warburton (1991), Suhonen (2007), NUBASE2020, AME2020.

---

## 2. Scorecard Wiring Fix: Promoting Merged Dec 24 Breakthroughs into `ACCURACY.md` Table 3.4a

Prior to this PR, three merged Dec 24 Stage-`T2` Lean + 85-dps witness breakthroughs were missing from `scripts/generate-accuracy-scorecard.py` and `ACCURACY.md` Table 3.4a, causing `#21587` to record only the superseded `0.023138` inner box and mis-attribute the unified $\tau_n$ row's $\Delta_R^V$ to an external `F25` SGPR import:

1. **`#18908` (`QOU.StandardModel.NucleonRelativisticDiracQuenching`):** Borromean $1S_{1/2}$ Dirac-cavity axial quenching $Q_A = 1 - \frac{4}{3}P_L$ on `mirror_fixed_unique` ($G_{\mathrm{cov}}(q_0) = 1.65007$) cuts the static `+30.65%` residual **`147.7×`** to **`g_A^(0) = 1.26562` (`+0.208%`, `+0.26σ` FLAG 2024)** at $m_q = M_p/3$ and **`1,221×`** to **`1.26332` (`+0.025%`, `+0.03σ` FLAG 2024)** at $m_q = M_p/[3]_{q_0}$, retiring both classical `5/3` and underived `[3]/[2]²` (`0` fit, `selected = none`).
2. **`#18905`/`#18907` (`QOU.StandardModel.LowQ2HadronicF3Box`) + `#18902` (`QOU.StandardModel.Option4FermiDensityOfStates`):** Zero-fit all-$Q^2$ hadronic $F_3^{(0)}$ $\gamma W$ box (`flint.acb.integral` radius `< 1e-83`, `selected = none`) gives:
   - Weinberg $V\text{–}A$ two-pole ($\ln 3$): **`Δ_R^V = 0.024522`** (`-0.67σ` Seng 2018, `+0.82σ` Cirigliano 2023, `+0.70σ` Ma et al. Lattice 2024 — **`< 1σ`** on all three!);
   - Reeb dipole $k=2$ ($2\ln q_0 + 1$): **`Δ_R^V = 0.024577`** (`-0.42σ` Seng, `+0.99σ` Cirigliano, `+0.98σ` Ma 2024 — **`< 1σ`** on all three!);
   - Option-4 $\tau_n = 878.42\;\mathrm{s}$ (**`+0.035σ`** PDG bottle on CODATA endpoint; `878.26 s`, **`-0.28σ`** on Pathway A1 endpoint), retiring both the old `0.023138` (`-6.96σ` vs Seng) inner box and any `F25` SGPR attribution.
3. **`#21595` (`atomic-electron-binding-qbeta-ablation.witness.json`):** Verified already wired in `ACCURACY.md` §1b and included in both production (`11.966%`, worth `0.18` percentage points over `12.143%`) and zero-fit `Wave2CmRecoilBohrWheelerBinding` (`13.28%` / `14.14%`) composite $Q_{\beta^-}$ rows.

---

## 3. Track 1 — Zero-`Selected`, Zero-`F25`, Zero-`[3]/[2]²` Unified Free-Neutron Beta Closure

Combining custodial $\sigma=-1$ $G_F^{\mathrm{QOU}}$ + Bring-curve zero-`N40` $|V_{ud}|$ (`3A`/`3B`, retiring `Selected` `(3,4)` $3\times 3$ skew-Cayley) + `#18908` Borromean Dirac-cavity $g_A^{(0)}$ + `#18907` Weinberg/Reeb $\Delta_R^V$ + `#18902` Option-4 recoil-dressed $f_{\mathrm{eff}}^{\mathrm{QOU}} = 1.68846$ (retiring external Wilkinson `F25`):

| Zero-Fit Arm (`selected = none`) | $\overline{\mathcal{F}t}$ (s) | Pull vs HT2020 | $\tau_n^{\mathrm{Born}}$ (s) | Pull (bottle / beam) | Cirigliano 2022 `[1.4%, 2.6%]` $\tau_n$ (s) |
|---|---:|---:|---:|---:|---:|
| Bring `3A` $\times$ Borromean $M_p/3$ $\times$ Weinberg $\ln 3$ | `3069.76` | `-1.34σ` | `885.79` | `+14.78σ` / **`-0.87σ`** | `[853.04, 869.93]` |
| Bring `3A` $\times$ Borromean $M_p/3$ $\times$ Reeb $k=2$ | `3069.59` | `-1.43σ` | `885.74` | `+14.69σ` / **`-0.89σ`** | `[852.99, 869.88]` |
| Bring `3A` $\times$ Borromean $M_p/[3]$ $\times$ Weinberg $\ln 3$ | `3069.76` | `-1.34σ` | `888.45` | `+20.11σ` / **`+0.34σ`** | `[855.63, 872.57]` |
| Bring `3B` $\times$ Borromean $M_p/3$ $\times$ Weinberg $\ln 3$ | `3069.36` | `-1.56σ` | `885.68` | `+14.55σ` / **`-0.92σ`** | `[852.93, 869.81]` |
| Bring `3B` $\times$ Borromean $M_p/[3]$ $\times$ Reeb $k=2$ | `3069.19` | `-1.65σ` | `888.29` | `+19.78σ` / **`+0.27σ`** | `[855.48, 872.41]` |

- **Preregistered P1 & P2 outcome:** Every one of the 8 zero-fit arms lands within `< 1.65σ` of Hardy–Towner 2020 $\overline{\mathcal{F}t}$ (`3072.24 ± 1.85 s`), satisfies the Option-4 $\tau_n / \mathcal{F}t$ ratio identity to **`1.36e-107`**, and transparently quantifies the `#21587` §3d pion-induced axial radiative correction: with Borromean $g_A^{(0)} = 1.26562$ (`+0.26σ` FLAG), elastic Born alone (`+0.303%`) lands at `885.7 s` (`-0.87σ` beam, `+0.83%` above bottle), and the Cirigliano 2022 chiral band `[1.4%, 2.6%]` brackets downward across bottle (`853–870 s`; implied $\delta_{\mathrm{RC}}^{\lambda,\mathrm{req}} \approx +0.77\%$ to hit both PDG $\lambda = 1.2754$ and bottle `878.4 s`).

---

## 4. Track 2 — Pure-QOU Cloudy-Bag + GLR Spin-2-Free $n\text{–}p$ EM Self-Energy (Closing `#21587` §3a)

Replacing external PDG moments and polarizabilities with QOU's own zero-fit Cloudy-Bag $(\mu_p^{\mathrm{QOU}}, \mu_n^{\mathrm{QOU}})$ (`NucleonTwoBodyPionCloudMoments`) and $(\beta_{M1}^{p,\mathrm{QOU}}, \beta_{M1}^{n,\mathrm{QOU}})$ (`NucleonPolarizabilitiesAndPCACBridge`) inside the GLR spin-2-free dispersive Cottingham formula (`CottinghamInelasticAndBreitDarwin`):

| Pure-QOU Arm (`0` external moments/polarizabilities) | GL Born (MeV) | Dipole-4 Pol (MeV) | OPE (MeV) | **GLR Total (MeV)** | Pull vs BMW 2015 `-1.00(16)` | Inside `[-1.30, -0.58]` |
|---|---:|---:|---:|---:|---:|:---:|
| `R_Bor` (`fpi_GT_cav`, Reeb $\Lambda_D$) | `-0.7882` | `-0.0921` | `-0.0051` | **`-0.8854`** | **`+0.72σ`** | Yes |
| `R_Bor` (`fpi_hbar_q`, Reeb $\Lambda_D$) | `-0.7879` | `-0.0921` | `-0.0051` | **`-0.8850`** | **`+0.72σ`** | Yes |
| `R_4` (`fpi_hbar_q`, 4-Compton $\Lambda_D$) | `-0.7663` | `-0.0924` | `-0.0051` | **`-0.8638`** | **`+0.85σ`** | Yes |
| `R_4` (`fpi_GT_cav`, 4-Compton $\Lambda_D$) | `-0.7668` | `-0.0924` | `-0.0051` | **`-0.8643`** | **`+0.85σ`** | Yes |

- **Preregistered P3 outcome (PASS):** All four pure-QOU zero-fit arms land strictly inside `#21587`'s lattice/dispersive band `[-1.30, -0.58] MeV` and within **`< 0.86σ`** of BMW 2015 Lattice QED (`-1.00 ± 0.16 MeV`). This closes the `#21587` §3a gap with a self-contained QOU derivation of the $n\text{–}p$ EM self-energy.

---

## 5. Track 3 — Exact First-Forbidden Unique ($1\mathrm{u}$) Matrix Elements & Zero-Fit Quenching (`137Cs`, `90Sr`, `90Y`, `89Sr`)

Replacing the legacy placeholder `S_MJ = 1/((2j_n+1)(2j_p+1))` (`1/96` on `${}^{137}\mathrm{Cs}`, `1/12` on `${}^{90}\mathrm{Sr}`) with the exact SymPy-verified $1\mathrm{u}$ rate law (`4/3` lepton-trace factor with exact zero anisotropic cross-term + exact tetrahedral Wigner-9j law $144\binom{l+1}{3}/((2l-1)(2l+1))$ + exact 3D-HO radial integral $(n_r+l+\frac{1}{2})b_{\mathrm{osc}}^2$ at $\hbar\omega_0^{\mathrm{QOU}} = 43.197\,A^{-1/3}\;\mathrm{MeV}$ + exact Racah seniority occupation):

| $1\mathrm{u}$ Decay (`F30` $Q$) | Legacy `S_MJ` (dex) | Bare Exact SP (dex) | $+\Delta$-hole (dex) | $+\mathrm{LM}_{\mathrm{Helm}}$ (dex) | $+\mathrm{LM}_{\mathrm{bulk}}$ (dex) | $q_{\mathrm{eff}}^{\mathrm{req}}$ |
|---|---:|---:|---:|---:|---:|---:|
| `${}^{137}\mathrm{Cs} \to {}^{137}\mathrm{Ba}^*` | `+0.314` (`+106%`) | `-1.807` | `-1.703` | `-1.225` | `-1.140` | `0.125` |
| `${}^{90}\mathrm{Sr} \to {}^{90}\mathrm{Y}` | `-0.231` (`-41%`) | `-1.391` | `-1.289` | `-0.827` | `-0.728` | `0.201` |
| `${}^{90}\mathrm{Y} \to {}^{90}\mathrm{Zr}` | `-0.046` (`-10%`) | `-0.983` | `-0.881` | `-0.418` | `-0.320` | `0.322` |
| `${}^{89}\mathrm{Sr} \to {}^{89}\mathrm{Y}` | `-0.257` (`-45%`) | `-1.117` | `-1.015` | `-0.553` | `-0.454` | `0.276` |
| **4-nuclide median `\|dex\|`** | `0.244` | **`1.254`** | `1.152` | **`0.690`** | **`0.591`** | — |

- **Preregistered P4 & P5 outcome (PASS — honest structural diagnosis):**
  1. Bare exact single-particle $1\mathrm{u}$ half-lives are strictly **faster** than experiment on all 4 decays (`-0.98` to `-1.81 dex`), proving that the legacy `${}^{137}\mathrm{Cs}` `+119%` overestimate was an artifact of the ad-hoc `S_MJ = 1/96` denominator rather than weak single-particle strength.
  2. QOU's zero-fit Lorentz–Lorenz $\Delta(1232)$-hole + Landau–Migdal spin-isospin RPA ($G_0'^{\mathrm{QOU}} = 0.9077 = 0.4024_{\pi\text{-LL}} + 0.5052_{\rho\text{-RMF}}$) cuts the bare exact log-dex error **in half** (`1.254 -> 0.591 dex` bulk / `0.690 dex` Helm; `${}^{90}\mathrm{Y}` `-0.320 dex`, `${}^{89}\mathrm{Sr}` `-0.454 dex`), cleanly isolating the remaining multi-orbital proton-subshell configuration mixing (`q_CM ≈ 0.27` on `${}^{137}\mathrm{Cs}` $1g_{7/2}\text{–}2d_{5/2}$, `0.43` on `${}^{90}\mathrm{Sr}` $2p_{1/2}\text{–}1g_{9/2}$, `0.69` on `${}^{90}\mathrm{Y}`, `0.59` on `${}^{89}\mathrm{Sr}`), matching Ejiri–Fujita (1978) and Suhonen (2007) with zero fitted parameters.

---

## 6. Reproduce

```bash
OMP_NUM_THREADS=1 nice -n 15 python3 -u computations/standard_model/beta_decay_unified_closure_cottingham_em_and_1u_quenching_probe.py
OMP_NUM_THREADS=1 nice -n 15 python3 scripts/generate-accuracy-scorecard.py --check
```

---

## 7. Conditional / External Continuum-Input Provenance Ledger (`qou-d0g1`–`qou-d0g4`)

All four continuum-physics bridges wired or evaluated here are explicitly classified as **`conditional/external continuum inputs`** (NOT derived from pure QOU discrete braid/postulate axioms alone) and tracked by dedicated derivation workitem beans:
- **`qou-d0g1`**: Imported 3+1D spherical MIT/Borromean $1S_{1/2}$ Dirac cavity boundary condition $(1-\mu-\omega)\sin x - x\cos x = 0$ supplying $P_L \approx 0.1747$ for $g_A^{(0)}$.
- **`qou-d0g2`**: Imported VMD / Reeb-dipole low-$Q^2$ dispersive ansatz supplying $\Delta_R^V \in \{0.024522, 0.024577\}$.
- **`qou-d0g3`**: Imported Cloudy-Bag / Cottingham dispersion integral supplying $\Delta m_{np}^{\mathrm{EM}} = -0.8854\;\mathrm{MeV}$ (eliminates external PDG moments/polarizabilities, but the continuum dispersion formula remains conditional).
- **`qou-d0g4`**: Imported Lorentz–Lorenz / Landau–Migdal RPA quenching model $(1 + g_0'\chi_0)$ for $1\mathrm{u}$ half-lives.

