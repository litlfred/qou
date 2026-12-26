# Wave-20 Audit: Chiral Current-Algebra Low-Energy Scattering — Weinberg–Tomozawa $\pi N$, Weinberg $\pi\pi$, and Exact Adler Zero / Cheng–Dashen $\sigma_{\pi N}$ Bridge

- **Date:** 2026-12-24
- **Branch:** `antigravity/gap8-wave20-weinberg-tomozawa-pin-and-pipi-scattering-lengths`
- **Lean Module:** [`QOU.StandardModel.WeinbergTomozawaPiNAndPiPiScatteringBridge`](file:///home/antigravity/wt/w8/folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergTomozawaPiNAndPiPiScatteringBridge.lean) (registered in `QOU.lean`)
- **Probe & Witness:**
  - [`weinberg_tomozawa_pin_and_pipi_scattering_probe.py`](file:///home/antigravity/wt/w8/computations/standard_model/weinberg_tomozawa_pin_and_pipi_scattering_probe.py)
  - [`weinberg-tomozawa-pin-and-pipi-scattering-bridge.witness.json`](file:///home/antigravity/wt/w8/computations/standard_model/weinberg-tomozawa-pin-and-pipi-scattering-bridge.witness.json)
- **Anti-Fit & Precision Contract:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `engine = "flint.arb"`, `FLINT_DPS = 105`, `OUT_DPS = 85`, independent `mpmath` cross-check (`< 10⁻¹⁰⁰`), zero IEEE-754 `float64`, zero numerical quadrature, max certified Arb ball radius `< 10⁻¹⁰⁰`.

---

## 1. Upstream Zero-Fit QOU Inputs Consumed

| Input | QOU Source | Value |
| :--- | :--- | :--- |
| $q_0$ (proton pin), $\hbar_{q_0} = 1 - 1/q_0$ | `q_at(105)` | `1.1099640...`, `0.0990699...` |
| $M_p, M_N, m_\pi^{\mathrm{Cal}_3}$ | Wave 19 (`#18955`) | `938.272`, `938.910`, `139.570 MeV` |
| $g_A^{\mathrm{Bor}}$ | Wave 1 (`#18924`) | `1.265621` |
| $f_\pi^{\hbar} = \hbar_{q_0} M_p$, $f_\pi^{\mathrm{GT}} = g_A^{\mathrm{Bor}} M_p / (4\pi)$ | `#18963` / `#19079` | `92.966`, `94.498 MeV` |
| $\sigma_{\pi N}(R_{\mathrm{Bor}}), \sigma_{\pi N}(R_4)$ | Wave 4 (`#18958`) | `47.472`, `44.833 MeV` |

---

## 2. Exact Stage-T2 Algebraic Certification (Lean 4.24.0 + SymPy)

All six theorems in `WeinbergTomozawaPiNAndPiPiScatteringBridge.lean` compile over pure `[CommRing R]` / `[IsStrictOrderedRing R]` with zero `ℝ`/`ℂ`/`ℚ`/`[Field]`/`Matrix`/`Classical`, `[propext, Classical.choice, Quot.sound]` only, `0/0` sorry, and `0/0/0` lint findings:

1. **`weinberg_tomozawa_pin_isospin_decomposition_and_minus_two_lock`**: Proves $a_{1/2} = a_0^+ + 2 a_0^-$ and $a_{3/2} = a_0^+ - a_0^-$; on the LO Weinberg–Tomozawa locus $a_0^+ = 0$ ($a_0^- > 0$), proves attractive $a_{1/2} = 2 a_0^- > 0$, repulsive $a_{3/2} = -a_0^- < 0$, and the exact **`-2 : 1` lock** $a_{1/2} + 2 a_{3/2} = 0$.
2. **`weinberg_1966_pipi_7_to_minus_2_and_olsson_9_over_7_lock`**: Proves $2 a_0^0 + 7 a_0^2 = 0$, strict signs $a_0^2 < 0 < a_0^0$, the exact **`9/7` Olsson combination** $a_0^0 - a_0^2 = \frac{9 m_\pi^2}{32\pi f_\pi^2} = \frac{9}{7} a_0^0$, and the CGL combination $2 a_0^0 - 5 a_0^2 = \frac{3 m_\pi^2}{4\pi f_\pi^2}$.
3. **`universal_chiral_current_algebra_pin_pipi_bridge`**: Proves the exact cross-sector current-algebra lock unifying all six $\pi N$ and $\pi\pi$ scattering lengths to one scale:
   $$(M_N + m_\pi)\,a_0^- = -2 M_N\,a_0^2 = \frac{4}{7} M_N\,a_0^0 = \frac{4}{9} M_N (a_0^0 - a_0^2)$$
4. **`adler_consistency_chiral_limit_vanishing`**: Proves $a_0^- = a_0^0 = a_0^2 = 0$ identically whenever $m_\pi = 0$ (Goldstone-boson Adler zero theorem).
5. **`physical_charged_pin_isospin_triangle_and_cex_identity`**: Proves $a(\pi^- p) - a(\pi^+ p) = 2 a_0^-$ (independent of $a_0^+$), $a(\pi^- p) + a(\pi^+ p) = 2 a_0^+$, and the exact charge-exchange triangle identity $2(a(\pi^- p) - a(\pi^+ p))^2 = 4 a_{\mathrm{cex}}^2$.
6. **`cheng_dashen_gmo_and_gl_chiral_log_asymmetry_bridge`**: Proves the exact LO Cheng–Dashen / GMO scalar-curvature identity $4\,\Delta_\sigma^{\mathrm{LO}} = 3\,m_\pi f_{\mathrm{GMO}}^2 > 0$ AND the exact **`-3 : 1` opposite-sign Gasser–Leutwyler 1-loop chiral-log asymmetry** ($c_{00} = +\frac{9}{2}$ vs $c_{02} = -\frac{3}{2}$).

---

## 3. Zero-Fit Quantitative Results (105/85-dps `flint.arb` + `mpmath`)

### 3.1 Weinberg–Tomozawa $\pi N$ Scattering Lengths & GMO Coupling (`m_π⁻¹` units)

| Observable | Zero-Fit $f_\pi^{\hbar}$ (`92.97 MeV`) | Zero-Fit $f_\pi^{\mathrm{GT}}$ (`94.50 MeV`) | PSI / Baru et al. (2011) | Comparison |
| :--- | :---: | :---: | :---: | :---: |
| $a_0^+$ | `0` (exact LO) | `0` (exact LO) | `-0.0009 ± 0.0014` | **`-0.64σ` from `0`** |
| $a_0^-$ | `+0.07808` | `+0.07556` | `+0.0853 ± 0.0009` | `-8.47%` (known $O(p^3)$ $\Delta$ shift) |
| $a_{1/2}$ | `+0.15615` | `+0.15113` | `+0.1695 ± 0.0022` | `-7.88%` |
| $a_{3/2}$ | `-0.07808` | `-0.07556` | `-0.0863 ± 0.0018` | `-9.53%` |
| **$a_{1/2} / a_{3/2}$** | **`-2.000`** | **`-2.000`** | **`-1.964`** | **`+1.83%`** |
| GMO $f^2 = \frac{g_A^2 m_\pi^2}{16\pi f_\pi^2}$ | `0.07183` | `0.06952` | `0.0761 ± 0.0005` | `-5.62%` ($\Delta_{\mathrm{GT}}^2$) |

### 3.2 Weinberg 1966 LO & Zero-Fit 1-Loop Gasser–Leutwyler $\pi\pi$ Scattering Lengths

| Observable | Weinberg LO ($f_\pi^{\hbar}$) | 1-Loop GL ($\Lambda_\chi = 4\pi f_\pi^{\hbar}$) | 1-Loop GL ($\Lambda = m_\rho$) | NA48/2 & E865 |
| :--- | :---: | :---: | :---: | :---: |
| **$a_0^0$** | `0.15694` | **`0.20538`** (**`+30.9%` boost**, `-6.56%`) | `0.19711` | `0.2198 ± 0.0046` |
| **$a_0^2$** | **`-0.04484`** (**`-0.31σ`!**) | `-0.04044` (`-9.8%` shift) | `-0.04123` | `-0.0445 ± 0.0011` |
| **$a_0^0 - a_0^2$** | `0.20178` | **`0.24582`** (`-6.99%`) | `0.23834` | `0.2643 ± 0.0048` |

The exact **`+9/2` vs `-3/2` (`-3 : 1`) chiral-log asymmetry** cleanly explains why $a_0^0$ receives a massive `+30.9%` 1-loop enhancement (capturing `77%` of the gap from `0.157` to NA48/2 `0.220` with zero fitted LECs, leaving only the known 2-loop Colangelo–Gasser–Leutwyler shift `+0.014`), whereas $a_0^2$ already hits NA48/2 at **`-0.31σ`** at tree level!

### 3.3 Cheng–Dashen $\sigma_{\pi N}$ Scalar-Curvature Bridge

Using the exact identity $\Delta_\sigma^{\mathrm{LO}} = \frac{3}{4} m_\pi f_{\mathrm{GMO}}^2 = \mathbf{+7.519\;\mathrm{MeV}}$ (`0` residual), Wave-4's zero-fit $\sigma_{\pi N}(0) = 47.47\;\mathrm{MeV}$ ($R_{\mathrm{Bor}}$) / `44.83 MeV` ($R_4$) connects directly to the Cheng–Dashen point $\Sigma_{\mathrm{CD}}^{\mathrm{LO}} = 54.99\;\mathrm{MeV}$ (and `~60.9 MeV` with full 1-loop scalar form factor curvature $\Delta_\sigma - \Delta_R \approx 13.4\;\mathrm{MeV}$).

---

## 4. Literature Context

1. **Adler (1965)**, *Phys. Rev.* **137**, B1022 — Consistency conditions on strong interactions (chiral-limit vanishing of Goldstone-boson scattering amplitudes).
2. **Weinberg (1966)**, *Phys. Rev. Lett.* **17**, 616 — Current-algebra prediction of $\pi\pi$ (`a_0^0 : a_0^2 = -7 : 2`) and $\pi N$ (`a_{1/2} : a_{3/2} = -2 : 1`, $a_0^+ = 0$) scattering lengths.
3. **Tomozawa (1966)**, *Nuovo Cimento A* **46**, 707 — Independent current-algebra derivation of $\pi N$ $s$-wave scattering lengths.
4. **Cheng & Dashen (1971)**, *Phys. Rev. Lett.* **26**, 594; **Gasser, Leutwyler & Sainio (1991)**, *Phys. Lett. B* **253**, 252 — Low-energy theorem relating $\bar{D}^+(0, 2m_\pi^2)$ to $\sigma_{\pi N}$ and $\Delta_\sigma^{\mathrm{LO}} = \frac{3 g_A^2 m_\pi^3}{64\pi f_\pi^2}$.
5. **Gasser & Leutwyler (1983)**, *Phys. Lett. B* **125**, 325; **Colangelo, Gasser & Leutwyler (2001)**, *Nucl. Phys. B* **603**, 125 — 1-loop and 2-loop ChPT $\pi\pi$ scattering lengths.
6. **Baru, Hanhart, Hoferichter, Kubis, Nogga & Phillips (2011)**, *Nucl. Phys. A* **872**, 69 — Precision PSI pionic-hydrogen/deuterium extraction ($a_{1/2}, a_{3/2}, a_0^\pm, f^2$).
7. **NA48/2 Collaboration (Batley et al., 2010)**, *Eur. Phys. J. C* **70**, 635 — Precision $K_{e4}$ measurement of $a_0^0$ and $a_0^2$.
