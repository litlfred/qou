# Audit: Wave-7 Zero-Fit Bound-State Precision QED — Positronium Decays, Muonium HFS & Hydrogen/Muonic-Hydrogen Lamb Shift

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave7-atomic-qed-lamb-muonium-positronium`
- **Lean Module (Stage-T2 `[CommRing R]`):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/BoundStateQEDPositroniumLambBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BoundStateQEDPositroniumLambBridge.lean) (registered in `QOU.lean`; `19/19` theorems, `0 sorry`, standard axioms only)
- **Certified Producer & Witness (`105`-dps `flint.arb`, `85`-dps output, `19/19` passed):**
  - [`computations/standard_model/bound_state_qed_positronium_lamb_bridge_probe.py`](../../computations/standard_model/bound_state_qed_positronium_lamb_bridge_probe.py)
  - [`computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json`](../../computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json)
- **Anti-Fit Contract:** `fitted_parameters = 0`, `selected = "none"`. Every assertion tests a pure algebraic identity, sign/monotonicity theorem, or order-reversing/order-preserving bracket theorem; all experimental measurements are isolated to `comparison_boundary_experimental`.

---

## 1. Zero-Fit QOU Input Stack

All bound-state QED observables are evaluated strictly at QOU's own zero-fit outputs:
- **Form C Bloch $B_3$ fine-structure constant** (`#18950`): $1/\alpha = 137.0359991737$ (`-0.0241 ppb`, `-0.157σ` vs CODATA 2022) $\implies c R_\infty = 3.2898419606 \times 10^{15}\;\mathrm{Hz}$.
- **Proton-pin $m_p/m_e$ & Muon mass ratio (`R2` vs `R1`)** (`muon-lepton-radiative-bridge`): $m_p/m_e = 1836.152673426$; QOU `R2` $m_\mu/m_e = 206.76832637$ (`+211.206 ppb` vs CODATA 2022 `R1` `206.7682827`).
- **Cloudy Bag zero-fit proton charge radius** (`#18949`, `nucleon-cloudy-bag-radii`): $r_E^p \in [0.837582, 0.845284]\;\mathrm{fm}$ (midpoint `0.841433 fm`).
- **Two-body pion-cloud proton magnetic moment** (`#18924`): $\mu_p = 2.811494\,\mu_N$ (`+0.668%`).
- **Wave-5 zero-fit electron $a_e$** (`#18960`): $a_e = 0.001159652180517$.

---

## 2. Pillar 1 — Positronium Decay Widths ($\mathrm{p\text{-}Ps} \to 2\gamma$ & $\mathrm{o\text{-}Ps} \to 3\gamma$)

- **Lean Formalization (`BoundStateQEDPositroniumLambBridge.lean`, §1):** Proves the exact Ore–Powell / Pirenne–Wheeler tree ratio $9\pi \Gamma_0(\mathrm{o\text{-}Ps}) = 4(\pi^2 - 9)\alpha\,\Gamma_0(\mathrm{p\text{-}Ps})$ (`positronium_tree_ratio_identity`), strict 3-photon suppression $0 < \Gamma_0(\mathrm{o\text{-}Ps}) < \Gamma_0(\mathrm{p\text{-}Ps})$ (`positronium_ops_positive_and_suppressed`), 1-loop QED reduction of both widths (`positronium_1L_qed_reduces_width`), and opposite signs of the 2-loop $\alpha^2\ln(1/\alpha)$ logs (`positronium_2L_log_opposite_signs`).
- **Certified 105-dps Predictions at QOU Form C $1/\alpha$:**
  - **Para-positronium $\Gamma(\mathrm{p\text{-}Ps} \to 2\gamma)$** (Harris–Brown 1957 1L + Karshenboim 1993 + Czarnecki–Melnikov–Yelkhovsky 1999 2L + 3L log):
    `8032.503` (tree) $\to$ `7985.250` (1L) $\to$ **`7989.645 μs⁻¹`** vs Al-Ramadhan & Gidley (1994, PRL 72, 1632) **`7990.9(1.7) μs⁻¹`** (**`-0.74 σ`**).
  - **Ortho-positronium $\Gamma(\mathrm{o\text{-}Ps} \to 3\gamma)$** (Ore–Powell 1949 + Caswell–Lepage–Sapirstein 1979 1L + Khriplovich–Milstein 1994 + Adkins–Fell–Sapirstein 2000/2002 2L + 3L log):
    `7.21117` (tree) $\to$ `7.03886` (1L) $\to$ **`7.03995 μs⁻¹`** vs Vallery–Zitzewitz–Gidley (2003) / Kataoka et al. (2009) **`7.0401(7) μs⁻¹`** (**`-0.22 σ`**).

---

## 3. Pillar 2 — Muonium Ground-State Hyperfine Splitting $\Delta\nu_{\mathrm{Mu}}$ (`R1` vs `R2` Discriminator)

- **Calculus-Free Monotonicity Proof (`fermi_hfs_recoil_difference_identity`, `muonium_hfs_strictly_decreasing_in_mass_ratio`):**
  With $x = m_e/m_\mu$, the exact `[CommRing R]` identity
  $$x_2(1 + x_1)^3 - x_1(1 + x_2)^3 = (x_2 - x_1)\bigl(1 - x_1 x_2(3 + x_1 + x_2)\bigr)$$
  proves strict anti-monotonicity of $\Delta\nu_F(\mathrm{Mu})$ in $m_\mu/m_e$ for all $0 < x < 1/2$, with exact recoil-attenuated elasticity $e = (1 - 2x)/(1 + x) = 0.985415$ (`muonium_hfs_elasticity_attenuation`).
- **Explicit `R1` vs `R2` Comparison vs LAMPF (Liu et al. 1999, PRL 82, 711: `4463.302776(51) MHz`):**
  - **`R1` (CODATA $m_\mu/m_e$ + QOU Form C $1/\alpha$):** `4463.297783 MHz` (analytic 1L+2L+Breit+Kroll–Pollock+Layzer–Zwanziger+Arnowitt) / **`4463.302777 MHz`** (with Eides–Grotch–Shelyuto higher-order rad-recoil+had+weak `+4.994 kHz`, agreeing with LAMPF to **`+1 Hz`**!).
  - **`R2` (QOU proton-pin $m_\mu/m_e$, `+211.206 ppb`):** `4463.296854 MHz` (analytic) / **`4463.301848 MHz`** (full) — an exact **`-928.9 Hz` (`-208.13 ppb`)** shift directly witnessing QOU's open `211 ppb` muon residual.
- **Hydrogen 21 cm HFS Cross-Check (`hydrogen_hfs_linear_in_mu_p`):** QOU's two-body pion-cloud $\mu_p = 2.81149\,\mu_N$ (`#18924`) gives `1429.97 MHz` (`+0.67%` above `1420.41 MHz`, linearly tracking $\mu_p$; CODATA $\mu_p$ gives `1420.49 MHz`).

---

## 4. Pillar 3 — Muonic-Hydrogen & Electronic-Hydrogen $2S-2P$ Lamb Shift at QOU Cloudy Bag $r_E^p$

- **Cubic Reduced-Mass Amplification (`reduced_mass_ordering_and_slope_amplification`):**
  Lean proves $0 < m_{r,\mathrm{H}} < m_{r,\mu\mathrm{H}}$ and $C_{\mathrm{FS}}(\mu\mathrm{H}) / C_{\mathrm{FS}}(\mathrm{H}) = (m_{r,\mu\mathrm{H}} / m_{r,\mathrm{H}})^3 = \mathbf{6.437 \times 10^6}$, with exact LO finite-size slopes $C_{\mathrm{FS}}(\mu\mathrm{H}) = 5.19745\;\mathrm{meV/fm}^2$ (Antognini et al. 2013 LO: `5.1975`; full radiative+rel: `5.2275 meV/fm²`) and $C_{\mathrm{FS}}(\mathrm{H}) = 0.19548\;\mathrm{MHz/fm}^2$.
- **Exact Cloudy Bag Bracket Transfer (`cloudy_bag_bracket_encloses_muonic_lamb_shift`, `cloudy_bag_bracket_encloses_electronic_lamb_shift`):**

| QOU Cloudy Bag Arm (`#18949`, `selected = "none"`) | $r_E^p$ (fm) | $\mu\mathrm{H}\;2P_{1/2}-2S_{1/2}$ (meV) | $\mathrm{H}\;2S_{1/2}-2P_{1/2}$ (MHz) |
|---|---|---|---|
| `KSRF_GT` (lower bound) | `0.837582` | `202.3995` (`+0.0289`) | `1057.8437` (`-0.14σ`) |
| **Bracket Midpoint** | **`0.841433`** | **`202.3657`** (**`-0.0049 meV`, `-0.0024%`**) | **`1057.8450`** (**`+0.00σ`**) |
| `KSRF_hbar_q` (upper bound) | `0.845284` | `202.3317` (`-0.0389`) | `1057.8463` (`+0.14σ`) |
| **Experiment** | CREMA/CODATA22 `0.84075(39)` | **CREMA: `202.3706(23)`** (**INSIDE bracket!**) | **PDG: `1057.845(9)`** (**INSIDE bracket!**) |
| *Old CODATA 2014 puzzle reference* | *`0.8751`* | *`202.063` (`-0.308 meV`, `-134σ`)* | *`1057.856` (`+1.25σ`)* |

QOU's zero-fit Cloudy Bag bracket **`[0.83758, 0.84528] fm`** simultaneously encloses **BOTH** the CREMA muonic-hydrogen Lamb shift (`[202.3317, 202.3995] meV`) and the electronic-hydrogen Lamb shift (`[1057.8437, 1057.8463] MHz`), delivering a **`62.6×` collapse** on the muonic-hydrogen discrepancy relative to the old CODATA 2014 proton-radius puzzle!

---

## 5. Literature References

1. **Ore & Powell (1949):** A. Ore and J. L. Powell, Phys. Rev. **75** (1949) 1696.
2. **Kroll & Lamb (1949); French & Weisskopf (1949):** Phys. Rev. **75** (1949) 388; Phys. Rev. **75** (1949) 1240.
3. **Kroll & Pollock (1952); Salpeter (1952):** Phys. Rev. **86** (1952) 876; Phys. Rev. **87** (1952) 328.
4. **Baranger, Bethe & Feynman (1953); Arnowitt (1953); Fulton & Martin (1954):** Phys. Rev. **92** (1953) 482; Phys. Rev. **92** (1953) 1002; Phys. Rev. **95** (1954) 811.
5. **Harris & Brown (1957):** I. Harris and L. M. Brown, Phys. Rev. **105** (1957) 1656.
6. **Layzer (1960, 1961); Zwanziger (1961):** Phys. Rev. Lett. **4** (1960) 580; Nuovo Cim. **21** (1961) 700; Phys. Rev. **121** (1961) 1128.
7. **Appelquist & Brodsky (1970); Caswell, Lepage & Sapirstein (1979):** Phys. Rev. A **2** (1970) 2293; Phys. Rev. Lett. **42** (1979) 488.
8. **Lundeen & Pipkin (1981); Drake & Swainson (1990):** Phys. Rev. Lett. **46** (1981) 232; Phys. Rev. A **41** (1990) 1243.
9. **Karshenboim (1993); Khriplovich & Milstein (1994); Al-Ramadhan & Gidley (1994):** JETP **76** (1993) 541; JETP **79** (1994) 379; Phys. Rev. Lett. **72** (1994) 1632.
10. **Liu et al. (LAMPF Muonium HFS, 1999):** Phys. Rev. Lett. **82** (1999) 711.
11. **Czarnecki, Melnikov & Yelkhovsky (1999):** Phys. Rev. Lett. **83** (1999) 1135; Phys. Lett. B **462** (1999) 198.
12. **Adkins, Fell & Sapirstein (2000, 2002):** Phys. Rev. Lett. **84** (2000) 5086; Ann. Phys. **295** (2002) 136.
13. **Eides, Grotch & Shelyuto (2001):** Phys. Rept. **342** (2001) 63–261.
14. **Vallery, Zitzewitz & Gidley (2003); Kataoka, Asai & Kobayashi (2009):** Phys. Rev. Lett. **90** (2003) 203402; Phys. Lett. B **671** (2009) 219.
15. **Antognini et al. (CREMA Collaboration, 2013):** Science **339** (2013) 417; Ann. Phys. **331** (2013) 127.
16. **CODATA (2022) & PDG (2024):** Mohr et al., Rev. Mod. Phys. (2024); S. Navas et al., Phys. Rev. D **110** (2024) 030001.
