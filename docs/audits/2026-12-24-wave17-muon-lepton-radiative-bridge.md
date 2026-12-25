# Wave 17 Audit: Gap #5 Muon–Proton–Alpha Three-Pin Obstruction & Koide Radiative Bridge

- **Date:** 2026-12-24
- **Scope:** Gap #5 — Charged-Lepton Mass Precision (`m_μ/m_e` `+211.206 ppb` / `+9.49σ` ratio / `+9.70σ` MeV tension in `conj:muon-lepton-relation`, plus `m_τ/m_e` Koide `Q = 2/3` / `Q_piv(q)` radiative bridge).
- **Lean module (Stage `T2`, `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `36` public theorems, `0 sorry`, `0` custom axioms):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLeptonRadiativeBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLeptonRadiativeBridge.lean)
- **85-dps certified probe & witness (`mpmath` 95-dps + `python-flint` 330-bit ball cross-check, `q0Anchor = "proton"`):**
  [`computations/standard_model/muon_lepton_radiative_bridge_probe.py`](../../computations/standard_model/muon_lepton_radiative_bridge_probe.py) → `computations/standard_model/muon-lepton-radiative-bridge.witness.json`
- **Epistemic protocol:** `free_parameters = 0`, `selected = "none"`, zero measured values in Lean proofs, zero float64 arithmetic, zero Neumann–Zagier `4_1(p, q)` Dehn-filling cusp cutoff (previously falsified at `0/12` within `1σ`).

---

## 1. Executive Verdict

1. **Structural Refutation of Both Proton-Side (`Route II`) and Shared-Carrier (`Route I`) Closures Against Form-C `1/α`:**
   - At the proton-pinned universal substrate parameter `q_0 = 1.1099785827513808...` (`k = 12`), QOU's three-observable system `(m_p/m_e, m_μ/m_e, 1/α)` has exact elasticities:
     - $E_\mu(q_0) = -\dfrac{2}{q_0 - 1} = -18.1853589123 < 0$ (proved in Lean: `muon_elasticity_cleared`, `muon_elasticity_neg`),
     - $E_{F_{\mathrm{Bor}}}(q_0) = -2.6752936937 < 0$ (cleared polynomial `[3]_q!/q³ = 1 + 2p + 2p² + p³`, `borromean_qfact_deriv_neg`),
     - $E_\alpha(q_0) = +6.8333902887 > 0$ (tree Bring–Schwinger super-unit monotonicity $E_T > 1 > 0$ proved for all $q > 1$: `alpha_tree_deriv_gt_self`).
   - **Route II (Proton-offset counterterms $12 \mapsto 12 - \delta k$, including Type-B `3 δk = -tr_{M,4}(P_1) · 8G`):**
     Eliminating $\delta q/q_0$ forces the exact cross-response $-2\,\delta_\alpha = (q - 1)\,E_\alpha\,\delta_\mu$ (`route_II_cross_response`). For $q > 1$ and $E_\alpha > 0$, every downward muon shift ($\delta_\mu < 0$) strictly forces $\delta_\alpha > 0$ (`route_II_proton_offset_forces_alpha_pos`). Closing the muon gap via Type-B (`m_μ = -0.984 ppb / -0.044σ`) **shatters Form-C `1/α` (which sits at `-0.0241 ppb / -0.157σ` at the `k = 12` proton pin) by `+79.709 ppb` (`+520.14σ`)** (`+79.339 ppb / +517.73σ` at the exact muon pin). This upgrades the earlier `2026-12-14` look-elsewhere critique of Type-B into a sharp **520σ structural refutation** against QOU's own Form-C `1/α`.
   - **Route I (Shared carrier dressings $M_\mu \mapsto M_\mu(1+\delta_c)$ entering both $m_\mu$ and $m_p = 2 M_\mu F_{\mathrm{Bor}} - 12$ at fixed $k = 12$):**
     Two-pin carrier elimination $2 r_\mu F_{\mathrm{Bor}}(q) = r_p + 12$ removes $\delta_c$ identically and forces $E_F\,\delta_\alpha = -E_\alpha\,\delta_\mu$ (`route_I_shared_carrier_cross_response`). Because $E_\mu < E_F < 0 < E_\alpha$, every shared-carrier modification forces $\delta_\alpha < 0$ with strictly larger magnitude than Route II (`route_I_amplification_exceeds_route_II`): numerically **$\delta q/q_0 = -78.947\;\mathrm{ppb}$ and Form-C $1/\alpha = -539.498\;\mathrm{ppb}$ (`-3520.51σ`)**, a $6.80\times$ worse catastrophe.
   - **Route III (Unique Algebraically Admissible Channel):**
     Preserving Form-C `1/α` ($\delta_\alpha = 0$ with $E_\alpha > 0$) uniquely locks $\delta q = 0$ and $\delta k = 0$ (`route_III_unique_decoupled_muon_channel`), isolating the entire $-211.206\;\mathrm{ppb}$ residual exclusively to a **decoupled muon-sector shift** $r_\mu = (\mathrm{Vol}(4_1)/\hbar_q^2)(1 + \delta_{\mathrm{rad}})$ that does not re-enter the Borromean proton core.

2. **Honest Zero-Fit Radiative Scale Obstruction on Route III (`selected = "none"`):**
   - No zero-fit Standard Model QED, electroweak, or QOU Form-C radiative term hits $-211.206\;\mathrm{ppb}$ cleanly.
   - Specifically, the target $|\delta_\mu| = 211.206\;\mathrm{ppb}$ falls strictly inside the two-tier QED loop gap $(\alpha/\pi)^3 = 12.533\;\mathrm{ppb} < 211.206\;\mathrm{ppb} < 5395.490\;\mathrm{ppb} = (\alpha/\pi)^2$ (`no_unit_qed_power_in_two_loop_three_loop_gap`), while power-suppressed 2-loop QED vacuum-polarization shifts (Broadhurst–Gray–Schilcher 1991 linear electron-loop $+32.19\;\mathrm{ppb}$, heavy $\tau$-loop decoupling $+10.03\;\mathrm{ppb}$), 1-loop electroweak ($+1.166\;\mathrm{ppb}$), and Form-C $c_2 \alpha^3$ ($+0.341\;\mathrm{ppb}$) are all $6.6\times$ to $619\times$ too small (and positive), whereas 1-loop QED pole-vs-$\overline{\mathrm{MS}}$ ($-18.58\times 10^6\;\mathrm{ppb}$) and 2-loop electron-loop log ($-14{,}383\;\mathrm{ppb}$) are $68\times$ to $87{,}955\times$ too large.
   - Three mixed 2D monomials ($h_0^2(\alpha/\pi)^2 = 235.8\;\mathrm{ppb}$, $\hbar_q^4(\alpha/\pi) = 223.9\;\mathrm{ppb}$, $h_0^6(\alpha/\pi) = 193.9\;\mathrm{ppb}$) sit near $200\;\mathrm{ppb}$, but are recorded explicitly as **UNSELECTED / NOT DERIVED** because a $\sim 30$-point 2D monomial lattice spanning $10^{-1}$–$10^{-10}$ has density $\sim 3$ points per decade.
   - **Gap #5 verdict:** The `+211.206 ppb` muon tension stays **open** (honest Conditional status preserved), now sharply localized to a decoupled Route-III muon-sector mechanism at fixed $q_0$.

3. **Koide `Q = 2/3` / `Q_piv(q_0)` / 1-Loop QED Pole-Mass Radiative Bridge for `m_τ/m_e`:**
   - Proton-pinned `R2a` gives $m_\tau/m_e = 3477.44230642$ ($+61.056\;\mathrm{ppm}$ / $+0.923\sigma$ CODATA 2022; $+22.156\;\mathrm{ppm}$ / $+0.437\sigma$ PDG 2024), versus measured-$m_\mu$ `R1` $= 3477.44163628$ ($-192.71\;\mathrm{ppb}$ shift).
   - Exact cleared joint sensitivity (`koide_two_thirds_joint_sensitivity`) decomposes the tau residual via $\partial\ln(m_\tau/m_e)/\partial\ln(m_\mu/m_e) = +0.912419$ versus $\partial\ln(m_\tau/m_e)/\partial Q = +9.968435$ ($\partial\ln(m_\tau/m_e)/\partial\ln Q = +6.645624$), proving that **99.1% (PDG 2024) / 99.7% (CODATA 2022)** of the tau residual sits in $Q_{\mathrm{exp}} - 2/3$, not in the $211.2\;\mathrm{ppb}$ muon gap.
   - Exact zero-sum weight identity $\sum_i (s_i^2 - Q S s_i) = 0$ (`koide_first_order_scale_invariance`) proves exact renormalization-scale independence of the 1-loop QED pole-vs-$\overline{\mathrm{MS}}$ Koide shift (Li–Ma 2006; Xing–Zhang 2006; Sumino 2009): $\Delta Q_{\mathrm{1-loop}} = +1149.72\;\mathrm{ppm}$ ($+1.146\%$ on $m_\tau/m_e$, $+225\sigma$ PDG-24), certifying that QOU's untwisted post-$\tau$ $Q = 2/3$ is strictly a **physical pole-mass invariant**.
   - Exact $h^2$-only pivotal identity $Q_{\mathrm{piv}}(q) = (h^2 + 4)/(3(h^2 + 2)) = 2/3 - h^2/(3(h^2 + 2))$ (`koide_pivotal_h_sq_identity`, `koide_pivotal_strictly_below_two_thirds`) proves an $O(h^2)$ deficit of $-7128.59\;\mathrm{ppm}$ ($m_\tau/m_e = 3239.200$, $-6.849\%$ vs PDG 2024, $-1403\sigma$ excluded).

---

## 2. Three-Pin `(m_p, m_μ, 1/α)` Quantitative Comparison (85 dps, `mpmath` + `python-flint`)

| Pin / Route | $\delta q / q_0$ (ppb) | $m_\mu / m_e$ error (ppb) | $m_\mu / m_e$ pull ($\sigma$) | Form-C $1/\alpha$ error (ppb) | Form-C $1/\alpha$ pull ($\sigma$) | Status |
|---|---:|---:|---:|---:|---:|---|
| **Baseline Proton Pin ($k = 12$)** | `0.000` | `+211.206` | `+9.494` | `-0.0241` | `-0.157` | Active baseline |
| **Form-C $1/\alpha$ Pin** | `+0.00353` | `+211.142` | `+9.491` | `0.0000` | `0.000` | Agrees with $k=12$ at `0.16σ` |
| **Route IIa — Exact Muon Pin ($12 - \delta k$, $\delta k = 4.478 \times 10^{-4}$)** | `+11.614` | `0.000` | `0.000` | **`+79.339`** | **`+517.73`** | **Refuted by Form-C $1/\alpha$** |
| **Route IIb — Type-B Pole Counterterm ($\delta k = 4.499 \times 10^{-4}$)** | `+11.668` | `-0.984` | `-0.044` | **`+79.709`** | **`+520.14`** | **Refuted by Form-C $1/\alpha$** |
| **Route I — Shared Carrier Dressing ($\delta_c = -1646.9\;\mathrm{ppb}$, fixed $k = 12$)** | `-78.947` | `0.000` (dressed) | `0.000` | **`-539.498`** | **`-3520.51`** | **Refuted by Form-C $1/\alpha$** |
| **Route III — Decoupled Muon-Sector Shift ($\delta_{\mathrm{rad}} = -211.206\;\mathrm{ppb}$)** | **`0.000`** | `0.000` (if derived) | `0.000` | **`-0.0241`** | **`-0.157`** | **Unique admissible channel** |

Linear cross-response theorems match the exact 95-dps nonlinear solves to `2.46 × 10⁻⁷` relative (Route II) and `4.78 × 10⁻⁷` relative (Route I). Independent 330-bit `python-flint` ball arithmetic agrees with `mpmath` across all 11 certified quantities to **`2.79 × 10⁻⁸⁷`**.

---

## 3. Multi-Arm Zero-Fit Radiative Scale Audit on Route III (`selected = "none"`)

Target relative shift on $m_\mu/m_e$ at locked $q_0$: **$-211.206\;\mathrm{ppb}$**.

| Arm | Exact Zero-Fit Formula | Shift (ppb) | $|\text{arm} / \text{target}|$ | Classification |
|---|---|---:|---:|---|
| 1-loop QED pole vs $\overline{\mathrm{MS}}$ ratio | $-\frac{3\alpha}{2\pi}\ln(m_\mu/m_e)$ | `-18,576,513` | `87,955×` | Obstructed (confirms QOU = pole masses) |
| 2-loop QED $e$-loop log scale | $-\frac{1}{2}(\alpha/\pi)^2\ln(m_\mu/m_e)$ | `-14,383.3` | `68.10×` | Obstructed (too large) |
| 2-loop QED bare $(\alpha/\pi)^2$ | $(\alpha/\pi)^2$ | `+5,395.49` | `25.55×` | Upper tier of two-tier QED gap |
| 2-loop QED BGS 1991 linear $e$-loop | $(\alpha/\pi)^2(\pi^2/8)(m_e/m_\mu)$ | `+32.193` | `0.152×` | Too small (`6.6×`) & opposite sign |
| 2-loop QED heavy $\tau$ decoupling | $(\alpha/\pi)^2(m_\mu/m_\tau)^2(\frac{1}{12}\ln\frac{m_\tau^2}{m_\mu^2}+\frac{1}{18})$ | `+10.034` | `0.048×` | Too small (`21×`) & opposite sign |
| 3-loop QED bare $(\alpha/\pi)^3$ | $(\alpha/\pi)^3$ | `+12.533` | `0.059×` | Lower tier of two-tier QED gap |
| 1-loop Electroweak self-energy | $G_F m_\mu^2 / (8\pi^2\sqrt{2})$ | `+1.166` | `0.0055×` | Too small (`181×`) |
| QOU Form-C 2-loop defect | $c_2 \alpha^3$ | `+0.341` | `0.0016×` | Too small (`619×`) |
| *Diagnostic only:* $h_0^2 (\alpha/\pi)^2$ | $h_0^2 (\alpha/\pi)^2$ | `+235.82` | `1.117×` | **UNSELECTED** (2D lattice look-elsewhere) |
| *Diagnostic only:* $\hbar_q^4 (\alpha/\pi)$ | $\hbar_q^4 (\alpha/\pi)$ | `+223.87` | `1.060×` | **UNSELECTED** (2D lattice look-elsewhere) |
| *Diagnostic only:* $h_0^6 (\alpha/\pi)$ | $h_0^6 (\alpha/\pi)$ | `+193.93` | `0.918×` | **UNSELECTED** (2D lattice look-elsewhere) |

---

## 4. Koide `Q = 2/3` / `Q_piv(q_0)` / 1-Loop QED Radiative Bridge (`m_τ/m_e`)

| Quantity | Value (85-dps certified) | Comparison / Significance |
|---|---:|---|
| $m_\tau/m_e$ (`R2a`, proton-pinned QOU $m_\mu$) | `3477.44230642` | `+61.056 ppm` (`+0.923σ` CODATA 2022); `+22.156 ppm` (`+0.437σ` PDG 2024) |
| $m_\tau/m_e$ (`R1`, CODATA $m_\mu$ / post-Route-III) | `3477.44163628` | `-192.71 ppb` shift from `R2a` (`+0.434σ` PDG 2024) |
| $\partial\ln(m_\tau/m_e)/\partial\ln(m_\mu/m_e)$ | `+0.91241949` | Muon gap shifts $m_\tau$ by only `0.193 ppm` (`< 0.9%` of PDG residual) |
| $\partial\ln(m_\tau/m_e)/\partial Q$ ($\partial\ln/\partial\ln Q$) | `+9.968435` (`+6.645624`) | $Q_{\mathrm{exp}} - 2/3$ (`-2.20 ppm` PDG / `-6.11 ppm` CODATA) drives `> 99%` of residual |
| 1-loop QED $\overline{\mathrm{MS}}$ minus pole $\Delta Q_{\mathrm{1-loop}}$ | `+1149.72 ppm` | Scale-independent ($\sum w_i = 0$); shifts $m_\tau/m_e$ by **`+1.146%`** (`+225σ` PDG-24) |
| Pivotal $Q_{\mathrm{piv}}(q_0) = (h_0^2+4)/(3(h_0^2+2))$ | `0.65953808` | `-7128.59 ppm` from `2/3`; gives $m_\tau/m_e = 3239.200$ (**`-6.849%`**, `-1403σ`) |

---

## 5. Formalization Summary (`MuonLeptonRadiativeBridge.lean`)

- **Stage classification:** Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Module`, `0` `open Classical`, `0` `noncomputable`, `0` half-powers, `0` `sorry`, `0` custom axioms).
- **36 public theorems** (plus `16` `@[simp]` lemmas on `Jet R`), verified via `#print axioms` (`⊆ {propext, Classical.choice, Quot.sound}`), bundled in `wave17_muon_lepton_radiative_bridge_package` with concrete `ℤ` non-vacuity witnesses (`nonvacuity_int_witnesses`).

---

## 6. Literature & Corpus References

1. **QED Pole-to-$\overline{\mathrm{MS}}$ Mass Relations & 2-Loop Fermion Vacuum Polarization:**
   - N. Gray, D. J. Broadhurst, W. Grafe, and K. Schilcher, *Three-loop relation of quark $\overline{\mathrm{MS}}$ and pole masses*, Z. Phys. C **48** (1990) 673–680.
   - D. J. Broadhurst, N. Gray, and K. Schilcher, *Gauge-invariant on-shell $Z_2$ in QED, QCD and the effective field theory of a static quark*, Z. Phys. C **52** (1991) 111–122.
   - K. Melnikov and T. van Ritbergen, *The three-loop relation between the $\overline{\mathrm{MS}}$ and the pole quark masses*, Phys. Lett. B **482** (2000) 99–108.
   - S. Bekavac, A. Grozin, D. Seidel, and M. Steinhauser, *Light quark mass effects in the on-shell renormalization constants*, JHEP **10** (2007) 006.
2. **Koide Charged-Lepton Mass Formula & QED Radiative Running:**
   - Y. Koide, *Fermion-boson two-body model of quarks and leptons and Cabibbo mixing*, Lett. Nuovo Cim. **34** (1982) 201; *A fermion-boson composite model of quarks and leptons*, Phys. Lett. B **120** (1983) 161; *New view of quark and lepton mass hierarchy*, Phys. Rev. D **28** (1983) 252.
   - N. Li and B.-Q. Ma, *Estimate of neutrino masses from Koide's relation*, Phys. Lett. B **637** (2006) 250–254 (and QED running of Koide's quotient).
   - Z.-z. Xing and H. Zhang, *On the Koide-like relations for the running masses of charged leptons, neutrinos and quarks*, Phys. Lett. B **635** (2006) 107–111.
   - Y. Sumino, *Family gauge symmetry as an origin of Koide's mass formula and charged lepton spectrum*, JHEP **05** (2009) 075; Phys. Lett. B **671** (2009) 477–480.
   - A. Kartavtsev, *A remark on the Koide relation for quarks*, arXiv:1111.0480 (2011).
3. **Experimental Benchmarks (Comparison Layer Only):**
   - E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, *CODATA Recommended Values of the Fundamental Physical Constants: 2022* (NIST, 2024).
   - Particle Data Group (S. Navas et al.), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001.
4. **Prior QOU Gap #5 Audits (Non-Duplicated Antecedents):**
   - `docs/audits/2026-11-20-lepton-self-energy-front.md` (`MuonKashaevReading.lean`)
   - `docs/audits/2026-12-01-tau-tie-breaker-and-koide-bridge.md` (`OpenStrandTraceUniqueness.lean`)
   - `docs/audits/2026-12-14-type-b-pole-split-muon-clause.md` (`TypeBHiggsPoleSplit.lean`)
   - `docs/audits/2026-12-15-muon-premise-instance.md` (`MuonBlochRelation.lean`, `MuonConeBlochMass.lean`)
   - `docs/audits/2026-12-18-muon-conditional-six-step.md` (`MuonConditional/*`)
   - `docs/audits/2026-12-23-muon-series-collapse.md` (`MuonSeriesCollapse.lean`)
