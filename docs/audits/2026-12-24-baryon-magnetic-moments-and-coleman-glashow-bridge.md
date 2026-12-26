# Gap #8 Wave-15 Audit: Full Baryon Octet & Decuplet Magnetic Moments, Exact Coleman–Glashow Sum Rules & Strange-Quark Mass Ratio $m_u / m_s$ Closure

**Date:** 2026-12-24  
**Branch:** `antigravity/gap8-wave15-octet-decuplet-magnetic-moments-and-coleman-glashow`  
**Stage-T2 Lean Companion:** [`folio/quantum-observable-universe/lean/QOU/StandardModel/BaryonMagneticMomentsAndColemanGlashowBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BaryonMagneticMomentsAndColemanGlashowBridge.lean) (registered in `QOU.lean`, `0 sorry`, `0` custom axioms, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0/0/0` lint)  
**Certified 105/85-dps Probe & Witness:** [`computations/standard_model/baryon_magnetic_moments_and_coleman_glashow_bridge_probe.py`](../../computations/standard_model/baryon_magnetic_moments_and_coleman_glashow_bridge_probe.py) → [`computations/standard_model/baryon-magnetic-moments-and-coleman-glashow-bridge.witness.json`](../../computations/standard_model/baryon-magnetic-moments-and-coleman-glashow-bridge.witness.json)  
**Calibration & Anti-Fit Scope:** `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `engine = "flint.arb"`, `FLINT_DPS = 105`, `OUT_DPS = 85`, `0` float64, `0` numerical integration.

---

## 1. Executive Summary

Wave 15 extends Wave 1's zero-fit Cloudy Bag nucleon magnetic moments (`#18924`) across the entire baryon octet ($\mu_p, \mu_n, \mu_\Lambda, \mu_{\Sigma^+}, \mu_{\Sigma^-}, \mu_{\Xi^0}, \mu_{\Xi^-}$, plus unmeasured $\mu_{\Sigma^0}$ and transition moment $\mu_{\Lambda\Sigma^0}$) and decuplet ($\mu_{\Omega^-}$, plus $\mu_{\Delta^{++}}, \mu_{\Delta^-}$) using QOU's own zero-fit constituent quark mass scales (`#18955` Wave 19 & `#18924` Borromean $M_p/[3]_{q_0}$):

| Baryon Moment ($\mu_N$) | Wave-1 CBM + Borromean $x$ (`0.6352`) | Wave-1 CBM + Wave-19 $x$ (`0.6700`) | Pure Wave-19 Bag (`m_u=359.5, m_s=536.6`) | PDG 2024 |
|---|---:|---:|---:|---:|
| **$\mu_p$** | **`+2.8115`** (`+0.67%`) | **`+2.8115`** (`+0.67%`) | `+2.6099` (`-6.55%`) | `+2.7928473` |
| **$\mu_n$** | **`-1.9280`** (`+0.78%`) | **`-1.9280`** (`+0.78%`) | `-1.7399` (`-9.05%`) | `-1.9130427` |
| **$\mu_\Lambda$** | **`-0.6225`** (**`+1.56%`**) | `-0.6567` (`+7.13%`) | `-0.5829` (`-4.91%`) | `-0.613(4)` |
| **$\mu_{\Sigma^+}$** | `+2.6923` (`+9.53%`) | `+2.7037` (`+10.0%`) | **`+2.5142`** (**`+2.29%`**) | `+2.458(10)` |
| **$\mu_{\Sigma^-}$** | `-1.0993` (`-5.23%`) | `-1.0879` (`-6.22%`) | `-0.9656` (`-16.8%`) | `-1.160(25)` |
| **$\mu_{\Xi^0}$** | `-1.4512` (`+16.1%`) | `-1.4968` (`+19.7%`) | `-1.3572` (`+8.57%`) | `-1.250(14)` |
| **$\mu_{\Xi^-}$** | `-0.5034` (`-22.6%`) | `-0.5489` (`-15.6%`) | `-0.4872` (`-25.1%`) | `-0.6507(25)` |
| **$\mu_{\Omega^-}$** | `-1.8676` (`-7.54%`) | **`-1.9701`** (**`-2.47%` / `+1.00σ`**) | `-1.7487` (`-13.4%`) | `-2.02(5)` |
| **$\mu_{\Lambda\Sigma^0}$** | **`-1.6418`** (**`+1.98%` / `-0.40σ`**) | **`-1.6418`** (**`+1.98%` / `-0.40σ`**) | `-1.5068` (`-6.41%`) | `-1.61(8)` |
| **9-Baryon Mean $|\mathrm{rel\ err}|$** | **`7.34%`** | **`7.18%`** | `10.34%` | Static QM floor `~7%` |

- **Strange-to-Light Quark Mass Ratio $m_u / m_s$ Closure:** QOU's zero-fit arms (`0.6352` Borromean, `0.6385` classical, `0.6700` Wave-19 Bag) **strictly bracket BOTH PDG magnetic-moment extractions** ($2\mu_\Lambda / \mu_n = \mathbf{0.6409}$ and $-3\mu_\Lambda / \mu_p = \mathbf{0.6585}$)!
- **Exact Isovector Transition Prediction:** $|\mu_{\Lambda\Sigma^0}| = \frac{\sqrt{3}}{5}(\mu_p - \mu_n) = \mathbf{1.630\;\mu_N}$ vs PDG `1.61 ± 0.08 μ_N` (**`+0.25σ`**)!
- **Positive Octet Trace Signature of $m_s > m_u$:** PDG $\mu_p + \mu_n + \mu_{\Sigma^+} + \mu_{\Sigma^-} + \mu_{\Xi^0} + \mu_{\Xi^-} = \mathbf{+0.2771\;\mu_N > 0}$, matching the exact Stage-T2 trace defect $2(\mu_u + \mu_d + \mu_s) = \frac{2}{3} M_p (m_u^{-1} - m_s^{-1}) > 0$!

---

## 2. Stage-T2 Lean 4 Formalization (`0 sorry`, `0` Custom Axioms)

Module [`QOU.StandardModel.BaryonMagneticMomentsAndColemanGlashowBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BaryonMagneticMomentsAndColemanGlashowBridge.lean) proves five pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems:

1. `coleman_glashow_and_octet_sum_rules_general`: For arbitrary constituent moments `(u, d, s)` in ANY `[CommRing R]`, proves the exact Coleman–Glashow / Franklin sum rule $(\mu_{\Sigma^+} - \mu_{\Sigma^-}) + (\mu_{\Xi^-} - \mu_{\Xi^0}) = \mu_p - \mu_n$, exact `1/5` & `1/4` isospin compression, exact octet trace defect $2(u + d + s)$, exact $\mu_{\Sigma^+} + \mu_{\Sigma^-} + \mu_{\Xi^0} + \mu_{\Xi^-} = \mu_p + \mu_n + 2\mu_\Lambda$, $\mu_{\Omega^-} = 3\mu_\Lambda$, $\mu_{\Sigma^0} = \frac{1}{2}(\mu_{\Sigma^+} + \mu_{\Sigma^-})$, and exact nucleon inversion $5 u = 4 \mu_p + \mu_n$, $5 d = 4 \mu_n + \mu_p$.
2. `su3_limit_coleman_glashow_u_spin_equalities`: Exact $U$-spin equalities ($\mu_{\Sigma^+} = \mu_p$, $\mu_{\Xi^0} = \mu_n$, $\mu_{\Xi^-} = \mu_{\Sigma^-}$, $2\mu_\Lambda = \mu_n$, $2\mu_p = -3\mu_n$) and vanishing trace in the $SU(3)$ limit $s = d$, $u = -2d$.
3. `lambda_sigma0_transition_moment_squared_identity`: Exact squared isovector identity $25 \mu_{\Lambda\Sigma^0}^2 = 3 (\mu_p - \mu_n)^2$.
4. `strange_mass_ratio_extraction_identities`: Exact cleared extractions $-3 \mu_\Lambda = x \mu_p$ and $2 \mu_\Lambda = x \mu_n$ for $x = m_u / m_s$.
5. `baryon_magnetic_moment_full_ordering_and_omega_threshold`: Proves positive octet trace $6(k - r) > 0$ for all $0 < r < k$, plus ALL THREE exact algebraic mass-ratio thresholds:
   - $m_u / m_s > 1/4 \iff \mu_{\Xi^-} < 0$,
   - $m_u / m_s > 2/5 \iff \mu_{\Xi^0} < \mu_{\Sigma^-}$ (and $\mu_{\Omega^-} < \mu_{\Xi^0}$),
   - $m_u / m_s > 2/3 \iff \mu_{\Omega^-} < \mu_n$ (establishing the complete strict 8-baryon chain $\mu_p > \mu_{\Sigma^+} > 0 > \mu_{\Xi^-} > \mu_\Lambda > \mu_{\Sigma^-} > \mu_{\Xi^0} > \mu_n > \mu_{\Omega^-}$ on Wave-19's `x = 0.6700 > 2/3`, while transparently noting the well-known experimental $\Lambda$–$\Xi^-$ pion/kaon-cloud inversion `-0.613 > -0.6507`).

---

## 3. Literature References

1. **S. Coleman & S. L. Glashow (1961).** *Electrodynamic properties of baryons in the unitary symmetry scheme*, Phys. Rev. Lett. **6**, 423.
2. **M. A. B. Bég, B. W. Lee & A. Pais (1964).** *SU(6) and electromagnetic interactions*, Phys. Rev. Lett. **13**, 514.
3. **A. De Rújula, H. Georgi & S. L. Glashow (1975).** *Hadron masses in a gauge theory*, Phys. Rev. D **12**, 147.
4. **J. Franklin (1975, 1984).** Phys. Rev. D **12**, 2077; Phys. Rev. D **29**, 2648 (quark-model baryon magnetic moment sum rules).
5. **S. Théberge & A. W. Thomas (1982).** *Magnetic moments of the nucleon octet calculated in the cloudy bag model*, Phys. Rev. D **25**, 284; Nucl. Phys. A **393**, 252 (1983).
6. **J. Lach (1995).** *Baryon magnetic moments*, Nucl. Phys. B (Proc. Suppl.) **50**, 216 (1996).
7. **S. Navas et al. (Particle Data Group, 2024).** *Review of Particle Physics*, Phys. Rev. D **110**, 030001.
