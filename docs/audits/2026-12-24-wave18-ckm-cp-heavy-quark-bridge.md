# Wave 18 Audit: Bring-Curve CKM CP-Violation / Unitarity Triangle & Heavy-Quark Pole/Running Bridge

- **Date:** 2026-12-24
- **Scope:** Completing the flavour-physics quartet atop merged `#18910` (`YukawaGenerationSplittingBridge`), `#18913` (`Yukawa` 85-dps witness), and `#18921` (`BringCurveCKMClosure`) — Bring-curve CKM CP-violation & Unitarity Triangle (`J_CP`, `ρ̄`, `η̄`, `sin 2β`, `γ`, `α_UT`, `|V_cb|`, `|V_td/V_ts|`) plus Heavy-Quark QCD Pole/Running & Threshold-Matching Bridge (`m_t`, `m_b`, `m_c`, `m_s`, `F15`/`F11`/`F12` narrowings).
- **Lean module (Stage `T2`, `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `transcendental-boundary` hits):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCPAndHeavyQuarkBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCPAndHeavyQuarkBridge.lean)
- **85-dps certified probe & witness (`python-flint` 330-bit ball arithmetic + `mpmath` 95-dps cross-check, `q0Anchor = "proton"`):**
  [`computations/standard_model/bring_curve_cp_and_heavy_quark_bridge_probe.py`](../../computations/standard_model/bring_curve_cp_and_heavy_quark_bridge_probe.py) → `computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json`
- **Epistemic protocol:** `free_parameters = 0`, `selected = "none"`, zero `N40`, zero measured values in Lean proofs, zero float64 arithmetic.

---

## 1. Executive Summary

### Part A — Bring-Curve CKM CP-Violation & Unitarity Triangle
1. **Exact Thales Disk Theorem (`thales_disk_deficit_identity`, `thales_disk_obtuse_alpha_and_etabar_bound`):**
   On the Hodge-dual $\pi/2$ nearest-neighbor skew-Cayley `SU(3)` manifold ($w_{12} = i a_u$, $w_{23} = -i c_u$, $z_{12} = a_d$, $z_{23} = c_d$), the leading-order Unitarity Triangle apex $(\bar\rho_0, \bar\eta_0)$ obeys the exact identity
   $$\left(\bar\rho_0 - \frac{1}{2}\right)^2 + \bar\eta_0^2 = \frac{1}{4} - \frac{(a_d c_d - a_u c_u)^2}{4 (a_d^2 + a_u^2)(c_d^2 + c_u^2)} \le \frac{1}{4}.$$
   By Thales's theorem, the apex angle satisfies **$\alpha_{\mathrm{UT}}^{(0)} \ge 90^\circ$ universally** (equality iff $a_d c_d = a_u c_u$), with $|\bar\eta_0| \le \tfrac{1}{2}$. In Wave 15A/3D, $\alpha_{\mathrm{UT}} = 91.69^\circ$ (`-0.32σ` vs PDG 2024 global fit $92.2 \pm 1.6^\circ$).
2. **Step-Determinant ↔ Half-Plane Equivalence (`rhobar_half_plane_iff_step_det`):**
   Proves $\bar\rho_0 < \tfrac{1}{2} \iff |V_{ub}|_0 < |V_{td}|_0 \iff a_d c_u > a_u c_d$, directly unifying the Wave-14 Jucys–Murphy `H_5(q)` step-determinant dichotomy with the left half-plane of the Unitarity Triangle.
3. **Homogeneous `(c_u, c_d)` Scaling Invariance (`ut_homogeneous_c_scaling_invariance`):**
   Scaling $(c_u, c_d) \mapsto (\lambda c_u, \lambda c_d)$ (Stage 3A → Stage 3D with uniform 23-step ribbon framing $\lambda = \sqrt{q_0}$) leaves $(\bar\rho_0, \bar\eta_0, \sin 2\beta_0, \tan\gamma_0, |V_{td}/V_{ts}|_0, |V_{ub}/V_{cb}|_0)$ **identically invariant** while scaling $|V_{cb}|, |V_{td}|, |V_{ts}| \propto \lambda$ and $J_{\mathrm{CP}} \propto \lambda^2$. Thus Stage 3A and Stage 3D share **`|V_td/V_ts| = 0.20703` (`+0.01σ` vs PDG `0.207(3)`)** and **`γ = 64.24°` (`-0.50σ`)**, while Stage 3D simultaneously brings **`|V_cb| = 0.04221` (`+0.48σ`)**, **`|V_td| = 0.00860` (`+0.08σ`)**, and **`|V_ts| = 0.04152` (`+0.53σ`)** well inside $1\sigma$.
4. **Honest Tension Report on $\sin 2\beta$:**
   Both Stage 3A (`0.74475`, `+3.34σ`) and Stage 3D (`0.74482`, `+3.35σ`) sit $+3.3\sigma$ above PDG 2024 $\sin 2\beta = 0.708(11)$, tracing directly to the `+1.83σ` / `+1.95σ` combined apex offset $(\bar\rho, \bar\eta) = (0.1773, 0.3675)$ vs PDG $(0.159(10), 0.348(10))$. This residual is reported transparently with zero tuning.
5. **Generic CP-Phase Locking & Maximal Jarlskog Theorem (`jarlskog_generic_phase_maximal_at_pi_half`, `generic_phase_cabibbo_cb_tradeoff`):**
   For generic phase $e^{i\phi} = c + i s$ ($c^2 + s^2 = 1$), $J_{\mathrm{CP}}^{(0)}(c, s) = 8 s (a_d c_u + a_u c_d)(a_d c_d + a_u c_u)$ is **uniquely maximized at Hodge-dual $\phi = \pi/2$ ($c = 0, s = 1$)**, while any $c \ne 0$ drives opposite-sign shifts on $|V_{us}|$ and $|V_{cb}|$ excluding $\phi \in \{0, \pi/3, 2\pi/5, 3\pi/5\}$ at $29\sigma$–$111\sigma$.

### Part B — Heavy-Quark QCD Pole/Running & `F11`/`F15`/`F12` Bridge
1. **QCD 2-Loop Pole-to-$\overline{\mathrm{MS}}$ & Renormalon Hierarchy (`qcd_pole_exceeds_msbar_two_loop`, `qcd_pole_perturbative_degradation`):**
   Using self-consistent QOU $\alpha_s(M_Z(q_0)) = 0.11770212$ (`0` PDG inputs), exact 2-loop Gray–Broadhurst–Grafe–Schilcher (1990) conversion gives **$m_t^{\mathrm{pole}} = 172.5135\;\mathrm{GeV}$ (`-0.195σ` vs PDG `172.57(29)`)**, while proving strict monotonic perturbative degradation from top to bottom to charm: `2L/1L` ratios `0.2128 (t) < 0.4955 (b) < 0.9111 (c)` (why PDG quotes pole mass for $t$ and $\overline{\mathrm{MS}}$ masses for $b, c, s$).
2. **2-Loop Flavor-Threshold Decoupling & Ratio Invariance (`qcd_two_loop_threshold_decoupling_pos`, `qcd_same_scale_ratio_invariance`):**
   Formalizes the Chetyrkin–Kniehl–Steinhauser (1998) cleared decoupling law $432 m_{\mathrm{lo}} = m_{\mathrm{hi}}(432 + 89 a^2)$ and exact cancellation of universal QCD running/threshold factors in same-scale quark ratios.
3. **`F11` & `F15` Exact $h^2$-Narrowings & Zero-RG Obstruction (`f11_qint3_h_sq_enhancement`, `f15_yukawa_h_sq_factorization`, `naive_zero_rg_b_tau_obstruction`):**
   - Exact $h^2$-identity $[3]_q^2 - 9 = h^2(h^2 + 6) = 0.26415$ (`+2.935%` exact lift on $c_{10}$), moving $m_c(m_c)$ from classical `1.2489 GeV (-5.23σ)` cleanly to **`1.2757 GeV (+0.589σ)`** vs PDG `1.2730(46) GeV`!
   - Pati–Salam threshold bracket $k \in \{6, 7, 8\}$ (`selected = "none"`): $m_b(m_b) \in [3.947, 4.097, 4.238]\;\mathrm{GeV}$ straddling PDG `4.183(7) GeV`, and $m_s(2\;\mathrm{GeV}) \in [91.47, 95.84, 99.99]\;\mathrm{MeV}$ straddling PDG `93.5(8) MeV` (`m_b/m_τ = 2.305 > 2`, certifying the naive zero-RG `m_b = m_τ` obstruction).
   - `F15` Higgs-Yukawa sandwich $Y_8(q_0) = (h_0^2+3) h_0 (h_0^2+2)(h_0^4+4 h_0^2+2) = 2.62575 > 0$, unified with `F11` via $g^2 - \bar g^2 = [2]_q [3]_q Y_8(q_0)$ to `< 10⁻⁸⁸`.

---

## 2. CKM Unitarity Triangle Multi-Arm Table (85 dps, `python-flint` + `mpmath`, `selected = "none"`)

| Arm | $|V_{cb}|$ ($\sigma$) | $|V_{td}|$ ($\sigma$) | $|V_{ts}|$ ($\sigma$) | $|V_{td}/V_{ts}|$ ($\sigma$) | $J_{\mathrm{CP}} \times 10^5$ ($\sigma$) | $\bar\rho$ ($\sigma$) | $\bar\eta$ ($\sigma$) | $\sin 2\beta$ ($\sigma$) | $\gamma^\circ$ ($\sigma$) | $\alpha^\circ$ ($\sigma$) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Wave 14 unframed | `0.04009` (`-2.21`) | `0.00778` (`-4.22`) | `0.03950` (`-2.09`) | `0.1970` (`-3.14`) | `2.795` (`-2.50`) | `0.1823` (`+2.34`) | `0.3740` (`+2.60`) | `0.7565` (`+4.41`) | `64.01` (`-0.59`) | `91.41` (`-0.49`) |
| **Stage 3A (`ribbon a_d`)** | `0.04007` (`-2.23`) | `0.00816` (`-2.21`) | `0.03941` (`-2.21`) | **`0.20703`** (`+0.01`) | **`3.009`** (`-0.86`) | `0.1773` (`+1.83`) | `0.3675` (`+1.95`) | `0.7447` (`+3.34`) | **`64.24`** (`-0.50`) | **`91.69`** (`-0.32`) |
| Stage 3B (`asym Iwahori`) | `0.04007` (`-2.23`) | `0.00815` (`-2.27`) | `0.03941` (`-2.20`) | **`0.20676`** (`-0.07`) | **`3.003`** (`-0.90`) | `0.1775` (`+1.85`) | `0.3676` (`+1.96`) | `0.7451` (`+3.37`) | **`64.23`** (`-0.51`) | **`91.68`** (`-0.32`) |
| Stage 3C (`ribbon down`) | `0.04068` (`-1.46`) | `0.00821` (`-1.93`) | `0.04003` (`-1.40`) | **`0.20516`** (`-0.57`) | **`3.144`** (`+0.18`) | `0.1880` (`+2.90`) | `0.3726` (`+2.46`) | `0.7581` (`+4.55`) | **`63.22`** (`-0.88`) | **`92.13`** (`-0.04`) |
| **Stage 3D (`ribbon d+c_u`)** | **`0.04221`** (`+0.48`) | **`0.00860`** (`+0.08`) | **`0.04152`** (`+0.53`) | **`0.20704`** (`+0.01`) | `3.339` (`+1.68`) | `0.1773` (`+1.83`) | `0.3675` (`+1.95`) | `0.7448` (`+3.35`) | **`64.24`** (`-0.50`) | **`91.69`** (`-0.32`) |
| Stage 3F (`P7 chiral`) | `0.04007` (`-2.23`) | `0.00816` (`-2.22`) | `0.03941` (`-2.21`) | **`0.20700`** (`+0.00`) | **`3.008`** (`-0.86`) | `0.1773` (`+1.83`) | `0.3675` (`+1.95`) | `0.7448` (`+3.34`) | **`64.24`** (`-0.50`) | **`91.69`** (`-0.32`) |

---

## 3. Generic CP-Phase Locking Table on Stage 3A (`selected = "none"`)

| Phase $\phi$ | $|V_{us}|$ | $|V_{cb}|$ | $|V_{td}/V_{ts}|$ | $J_{\mathrm{CP}} \times 10^5$ | $\sin 2\beta$ | $\gamma^\circ$ | Verdict |
|---|---:|---:|---:|---:|---:|---:|---|
| $\phi = 0$ (CP-conserving) | `0.1494` | `0.0556` | `0.1564` | `0.000` | `0.000` | `180.0` | Excluded (`-111σ` on $|V_{us}|$, `J=0`) |
| $\phi = \pi/3$ ($Z_3$) | `0.1915` | `0.0484` | `0.1788` | `2.631` | `0.629` | `66.70` | Excluded (`-49σ` on $|V_{us}|$, `+8.3σ` on $|V_{cb}|$) |
| $\phi = 2\pi/5$ ($Z_5$) | `0.2053` | `0.0454` | `0.1885` | `2.880` | `0.683` | `64.45` | Excluded (`-29σ` on $|V_{us}|$, `+4.5σ` on $|V_{cb}|$) |
| **$\phi = \pi/2$ (Hodge-dual)** | **`0.2259`** | **`0.0401`** | **`0.2070`** | **`3.009` (MAX)** | `0.745` | **`64.24`** | **Unique maximal-$J_{\mathrm{CP}}$ & orthogonal-step lock** |
| $\phi = 3\pi/5$ (obtuse $Z_5$) | `0.2448` | `0.0340` | `0.2326` | `2.840` | `0.791` | `68.15` | Excluded (`+29σ` on $|V_{us}|$, `-9.9σ` on $|V_{cb}|$) |

---

## 4. Literature & Corpus References

1. C. Jarlskog, *Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Nonconservation*, Phys. Rev. Lett. **55** (1985) 1039.
2. L. Wolfenstein, *Parametrization of the Kobayashi–Maskawa Matrix*, Phys. Rev. Lett. **51** (1983) 1945.
3. N. Gray, D. J. Broadhurst, W. Grafe, and K. Schilcher, *Three-loop relation of quark $\overline{\mathrm{MS}}$ and pole masses*, Z. Phys. C **48** (1990) 673–680.
4. K. G. Chetyrkin, B. A. Kniehl, and M. Steinhauser, *Decoupling relations to $O(\alpha_s^3)$ and their connection to low-energy theorems*, Nucl. Phys. B **510** (1998) 61–87.
5. K. Melnikov and T. van Ritbergen, *The three-loop relation between the $\overline{\mathrm{MS}}$ and the pole quark masses*, Phys. Lett. B **482** (2000) 99–108.
6. H. Georgi and C. Jarlskog, *A new lepton–quark mass relation in a unified theory*, Phys. Lett. B **86** (1979) 297–300.
7. B. Pendleton and G. G. Ross, *Mass and mixing angle predictions from infra-red fixed points*, Phys. Lett. B **98** (1981) 291–294.
8. Particle Data Group (S. Navas et al.), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001 (CKM Quark-Mixing Matrix & Quark Masses reviews).
9. QOU antecedents: `#18910` (`YukawaGenerationSplittingBridge.lean`), `#18913` (`yukawa-generation-splitting-bridge.witness.json`), `#18921` (`BringCurveCKMClosure.lean`, `bring-curve-ckm-closure.witness.json`), and `HeavyQuarkGeorgiJarlskogClebsch.lean` / `heavy-quark-unification-rg.witness.json`.
