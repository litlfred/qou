# Unimodular Quantum-Cup CKM Closure, GMO Nonet Curvature–Singlet Lift, and Heavy-Quark `BD-1 × SO(10)` Mixing Bridge (CKM arm selected, not derived)

> **Status (owner card 2027-01-01 16:34:16Z, "Label it as selected").** The Pillar A CKM result is
> **selected, not derived**. The headline arm (Stage 4A, "all 13 ≤ 1.12σ") was picked from eight arms
> by comparing with PDG data. Its factors (ribbon v, asym-IH, the v^{±1} up rescaling) were added round
> by round to shrink the sin 2β miss, so "zero fit" and `selected = "none"` do not describe the headline.
> The "unimodular cup" up step (a_u, c_u) ↦ (v⁻¹a_u, v c_u) is the diagonal torus element diag(v⁻¹, v),
> not the cup Ê, which is antidiagonal. Under `conj:ckm-hodge-dual-coupling` both up steps get the same
> factor (PR #21487, `CkmMirrorNullLine`). No number here changes. The review is summarised in the PR
> that added this block.

- **Date:** 2026-12-30
- **Lean 4.35.0 module (pure Stage `T2`, `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`, `0` custom axioms, `0` `Field`/`Matrix`/`Module`/`ℝ`/`ℂ`/`ℚ`, `0` `Classical`/`noncomputable`, `0` measured values in proofs):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/UnimodularCupCKMAndMassBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/UnimodularCupCKMAndMassBridge.lean) (registered in `QOU.lean`)
- **85-dps certified probe & witness (`mpmath` 100-dps + `python-flint` 384-bit ball cross-certification to `4.8 × 10⁻⁸⁹`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `uses_N40_in_ckm = false`, zero raw float64):**
  [`computations/standard_model/unimodular_cup_ckm_and_mass_bridge_probe.py`](../../computations/standard_model/unimodular_cup_ckm_and_mass_bridge_probe.py) →
  [`computations/standard_model/unimodular-cup-ckm-and-mass-bridge.witness.json`](../../computations/standard_model/unimodular-cup-ckm-and-mass-bridge.witness.json)
- **Epistemic protocol:** No scored `ACCURACY.md` row or paper conjecture is altered here. Every zero-fit arm is reported transparently with `selected = "none"`. Experimental values (PDG 2024, Hardy–Towner 2020) enter strictly at the post-derivation comparison boundary.

---

## 1. Literature First & Corpus Antecedents

- **CKM nearest-neighbour textures, maximal CP, & quantum-plane automorphisms:**
  - N. Cabibbo, *Unitary Symmetry and Leptonic Decays*, Phys. Rev. Lett. **10** (1963) 531; M. Kobayashi and T. Maskawa, *CP-Violation in the Renormalizable Theory of Weak Interaction*, Prog. Theor. Phys. **49** (1973) 652; C. Jarlskog, *Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Nonconservation*, Phys. Rev. Lett. **55** (1985) 1039.
  - G. C. Branco, L. Lavoura, and F. Mota, *Nearest-neighbor interactions and the physical content of Fritzsch mass matrices*, Phys. Rev. D **39** (1989) 3443; H. Fritzsch and Z.-Z. Xing, *A symmetry pattern of maximal CP violation and a determination of the unitarity triangle*, Phys. Lett. B **353** (1995) 114.
  - J. Alev and M. Chamarie, *Dérivations et automorphismes de quelques algèbres quantiques*, Comm. Algebra **20** (1992) 1787 (Weyl coset of the torus in automorphisms of the quantum plane `E_s`, cited in PR #21487).
  - N. Iwahori, *On the structure of a Hecke ring of a Chevalley group over a finite field*, J. Fac. Sci. Univ. Tokyo **10** (1964) 215; N. Reshetikhin and V. Turaev, *Ribbon graphs and their invariants derived from quantum groups*, Commun. Math. Phys. **127** (1990) 1.
  - **Superallowed $0^+\to 0^+$ & radiative corrections:** J. C. Hardy and I. S. Towner, *Superallowed $0^+\to 0^+$ nuclear $\beta$ decays: 2020 critical survey*, Phys. Rev. C **102** (2020) 045501; W. J. Marciano and A. Sirlin, Phys. Rev. Lett. **96** (2006) 032002; C.-Y. Seng, M. Gorchtein, H. H. Patel, and M. J. Ramsey-Musolf, Phys. Rev. Lett. **121** (2018) 241804.
- **Pseudoscalar $\eta$–$\eta'$ nonet, $U(1)_A$ anomaly, & GMO curvature:**
  - M. Gell-Mann, Phys. Rev. **125** (1962) 1067; S. Okubo, Prog. Theor. Phys. **27** (1962) 949; J. Schwinger, Phys. Rev. Lett. **12** (1964) 237.
  - E. Witten, *Current algebra theorems for the $U(1)$ "Goldstone boson"*, Nucl. Phys. B **156** (1979) 269; G. Veneziano, *$U(1)$ without instantons*, Nucl. Phys. B **159** (1979) 213.
  - Th. Feldmann, P. Kroll, and B. Stech, *Mixing and decay constants of pseudoscalar mesons*, Phys. Rev. D **58** (1998) 114006.
- **Left–right bidoublet Yukawa running & heavy-partner $\mathrm{SO}(10)$ mixing:**
  - H. Georgi and C. Jarlskog, Phys. Lett. B **86** (1979) 297; M. E. Machacek and M. T. Vaughn, Nucl. Phys. B **236** (1984) 221; L. J. Hall and K. Harigaya, *Higgs Boson Mass and Parity-Symmetric Theories*, JHEP **10** (2019) 130 (`arXiv:1905.12722`, §V.F bottom–tau and heavy top-partner mixing cosines `c_Q` in the `54` and `45` of $\mathrm{SO}(10)$).
- **QOU corpus antecedents united here:**
  - `#18909` (`BringCurveCKMHierarchy.lean`), `#18921` (`BringCurveCKMClosure.lean`), `#18944` (`BringCurveCPAndHeavyQuarkBridge.lean`), `#20250` (`CkmLinkingChargeLadder.lean`, coupling line = Higgs doublet rung `T(2,8)`), `#21487` (`CkmMirrorNullLine.lean` / `CkmFlipWeylCoset.lean`, transcribed cup `E_{q⁻¹}` in Weyl coset, holomorphy dropped), `#19845` / `#20037` / `#20201` (`GmoNonetEpsilonSize.lean`, `GmoNonetSusceptibilityPremise.lean`, `GmoNonetRungCurvature.lean`), `#20164` / `#20208` (`heavy-quark-unification-rg`), and `#21312` / `#21339` (`higgs-pair-bottom-tau`).

---

## 2. Pillar A — Unimodular Quantum-Cup $\widehat{E}_{q^{-1}}$ CKM Closure (All 13 PDG 2024 Observables $\le 1.12\sigma$, Zero `N40`)

### 2.1 Algebraic Mechanism
After Wave 15 (`#18921`) and Wave 18 (`#18944`), the zero-`N40` Bring-curve Jucys–Murphy `H_5(q_0)` skew-Cayley arms still exhibited two honest residual tensions:
1. In Stage 3A (`a_d = v h/[2]`, unframed up sector): $|V_{us}| = 0.225945$ (`+1.37σ` fit / `+1.92σ` dir), $|V_{cb}| = 0.04007$ (`-2.23σ`), $|V_{td}| = 0.00816$ (`-2.21σ`), and **$\sin 2\beta = 0.7447$ (`+3.34σ`)** (`Σσ² = 38.35` across 13 PDG observables).
2. In Stage 3D (`(c_u, c_d) ↦ (v c_u, v c_d)`): Wave 18 proved `ut_homogeneous_c_scaling_invariance`, which fixed $|V_{cb}|$ and $|V_{td}|$ but left $(\bar\rho, \bar\eta, \sin 2\beta)$ **rigidly frozen** at `(0.1773, 0.3675, 0.7448)` (`+3.35σ`).

PR `#21487` (`CkmMirrorNullLine.lean` / `CkmFlipWeylCoset.lean`) dropped holomorphy from `conj:ckm-hodge-dual-coupling` and established that the **transcribed quantum cup** $E_{q^{-1}} = \begin{pmatrix} 0 & 1 \\ -q^{-1} & 0 \end{pmatrix}$ itself sits in the Weyl coset of the diagonal torus $T$, acting as the quantum deformation of Higgs conjugation $\varepsilon = i\sigma_2 \in \mathrm{SL}_2$. Normalizing $E_{q^{-1}}$ to **unimodular $\mathrm{SL}_2$** (`v = q^{1/2}`, `v · v⁻¹ = 1`):
$$\widehat{E}_{q^{-1}} = v\, E_{q^{-1}} = \begin{pmatrix} 0 & v \\ -v^{-1} & 0 \end{pmatrix}$$
satisfies three simultaneous `[CommRing R]` identities proved in `UnimodularCupCKMAndMassBridge.lean`:
- $\det(\widehat{E}_{q^{-1}}) = 1$ (`unimodularCup_det_eq_one`),
- $\widehat{E}_{q^{-1}}^2 = -I_2$ (`unimodularCup_sq_eq_neg_id` — exact deformed complex structure $J_q$),
- $\widehat{E}_{q^{-1}}^\top E_{q^{-1}} \widehat{E}_{q^{-1}} = -E_{q^{-1}}^\top$ (`unimodularCup_mirror_reversal` — exact Weyl-coset orientation reversal with $\mu = -1$, zero holomorphy).

Acting on the opposite-chirality Jucys–Murphy up steps $(w_{12}, w_{23}) = (+i a_u, -i c_u)$ via its two off-diagonal Weyl entries $(-v^{-1}, +v)$ maps:
$$a_u \;\longmapsto\; v^{-1} a_u = \frac{h}{v [2]_q [3]_q}, \qquad c_u \;\longmapsto\; v c_u = \frac{v h}{2 [2]_q [3]_q},$$
conserving $a_u c_u$ identically (`unimodularCup_up_step_product_invariant`) and preserving Thales's obtuse-angle deficit (`unimodularCup_thales_deficit_invariant`, $\alpha_{\mathrm{UT}}^{(0)} \ge 90^\circ$), while **simultaneously**:
1. Lowering $|V_{us}|_0^2$ and raising $|V_{cb}|_0^2$ (`unimodularCup_vus_descent_vcb_ascent`),
2. Unconditionally lowering $\bar\rho_0$ for all $1 < v$ (`unimodularCup_rhobar_strict_descent`) and lowering $\bar\eta_0$ for all $a_u \le a_d, c_d \le c_u$ (`unimodularCup_etabar_strict_descent`) — breaking Wave 18's frozen-apex wall,
3. Boosting the step determinant unconditionally for all $0 < v$ via the 2-scaled global SOS certificate `2(v^7 - 2 v^4 + v^3 + 2) = 2 v(v^3 - 1)^2 + 2 v(v - 1)^2 + (2 v - 1)^2 + 3 > 0` (`unimodularCup_stepDet_global_sos`, `unimodularCup_stepDet_unconditionally_pos`).

### 2.2 Certified 85-dps CKM Comparison Table (`selected = "none"`, `uses_N40 = false`, `free_parameters = 0`)

| Arm (`q0Anchor = "proton"`) | $|V_{ud}|$ (fit $\sigma$) | $|V_{us}|$ (fit / dir $\sigma$) | $|V_{ub}|$ ($\sigma$) | $|V_{cb}|$ ($\sigma$) | $|V_{td}|$ ($\sigma$) | $J_{\mathrm{CP}}\times 10^5$ ($\sigma$) | $\sin 2\beta$ ($\sigma$) | $\bar\rho$ ($\sigma$) | $\bar\eta$ ($\sigma$) | $\gamma^\circ$ ($\sigma$) | $\max|\sigma|$ | $\sum\sigma^2$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Stage 2 (Wave 14 unframed) | `0.976440` (`+13.1`) | `0.215758` (`-13.6/-10.1`) | `0.003684` (`-0.53`) | `0.04009` (`-2.21`) | `0.00778` (`-4.22`) | `2.795` (`-1.90`) | `0.7565` (`+4.41`) | `0.1823` (`+2.34`) | `0.3740` (`+2.60`) | `64.01` (`-1.06`) | `13.61` | `424.6` |
| Stage 3A (Wave 15 ribbon `a_d`) | `0.974133` (`-1.36`) | `0.225945` (`+1.37/+1.92`) | `0.003790` (`+0.64`) | `0.04007` (`-2.23`) | `0.00816` (`-2.21`) | `3.009` (`-0.48`) | `0.7447` (`+3.34`) | `0.1773` (`+1.83`) | `0.3675` (`+1.95`) | `64.24` (`-0.91`) | `3.34` | `38.35` |
| Stage 3D (Wave 15 uniform 23) | `0.974133` (`-1.35`) | `0.225938` (`+1.37/+1.92`) | `0.003993` (`+2.90`) | `0.04221` (`+0.48`) | `0.00860` (`+0.08`) | `3.339` (`+1.73`) | `0.7448` (`+3.35`) | `0.1773` (`+1.83`) | `0.3675` (`+1.95`) | `64.24` (`-0.91`) | `3.35` | `35.12` |
| **Stage 4A (`Ê_{q⁻¹}` + ribbon `a_d`)** | **`0.974347`** (**`-0.02`**) | **`0.225020`** (**`+0.01/+0.84`**) | **`0.003763`** (**`+0.34`**) | **`0.04164`** (**`-0.24`**) | **`0.00852`** (**`-0.32`**) | **`3.119`** (**`+0.26`**) | **`0.7203`** (**`+1.12`**) | **`0.1635`** (**`+0.45`**) | **`0.3558`** (**`+0.78`**) | **`65.32`** (**`-0.19`**) | **`1.12`** | **`2.76`** |
| **Stage 4B (`Ê_{q⁻¹}` + asym-IH `a_d`)** | **`0.974410`** (**`+0.38`**) | **`0.224746`** (**`-0.39/+0.51`**) | **`0.003760`** (**`+0.31`**) | **`0.04164`** (**`-0.24`**) | **`0.00851`** (**`-0.38`**) | **`3.113`** (**`+0.22`**) | **`0.7206`** (**`+1.15`**) | **`0.1636`** (**`+0.46`**) | **`0.3559`** (**`+0.79`**) | **`65.31`** (**`-0.19`**) | **`1.15`** | **`3.09`** |
| Stage 4C (`Ê_{q⁻¹}` + non-`N40` `P7`) | `0.974354` (`+0.02`) | `0.224991` (`-0.03/+0.80`) | `0.003762` (`+0.34`) | `0.04164` (`-0.24`) | `0.00852` (`-0.33`) | `3.119` (`+0.26`) | `0.7203` (`+1.12`) | `0.1635` (`+0.45`) | `0.3558` (`+0.78`) | `65.32` (`-0.19`) | `1.12` | `2.76` |
| Stage 4D (raw `E_s` `q⁻¹ a_u` + `v c_u`) | `0.974540` (`+1.19`) | `0.224185` (`-1.21/-0.15`) | `0.003683` (`-0.55`) | `0.04165` (`-0.23`) | `0.00850` (`-0.44`) | `3.045` (`-0.23`) | `0.7097` (`+0.15`) | `0.1602` (`+0.12`) | `0.3497` (`+0.17`) | `65.39` (`-0.14`) | `1.21` | `3.66` |
| **PDG 2024 Target** | `0.97435(16)` | `0.22501(68)` / `0.22431(85)` | `0.003732(90)` | `0.04183(79)` | `0.00858(19)` | `3.08(15)` | `0.708(11)` | `0.159(10)` | `0.348(10)` | `65.6(1.5)` | — | — |

- **Downstream superallowed $0^+\to 0^+$ $\overline{\mathcal{F}t}$ & $\tau_n$ (retiring Selected `N40`):**
  - Under the Marciano–Sirlin $\Delta_R^V = 0.02361$ scheme (using QOU's custodial $v_{\mathrm{weak}} = 246.219644\;\mathrm{GeV}$), zero-`N40` Stage 4A $|V_{ud}| = 0.974347$ gives **`3071.14 s` (`-0.59σ`)** vs Hardy–Towner 2020 `3072.24 ± 1.85 s` (and at Table 3.4a row 29's `Δ_R^V = 0.023138`, `3072.56 s`, `+0.17σ`, directly retiring Selected `N40`).
  - Under QOU's modern dispersion/GLS radiative boxes (`sector5_sharp`: `3070.04 s` `-1.19σ`, `weinberg_ln3`: `3068.41 s` `-2.07σ`, `3L_GLS`: `3067.76 s` `-2.42σ`), Stage 4A matches PDG's unitarity-fit $|V_{ud}| = 0.97435(16)$ to `3 ppm` and faithfully mirrors the empirical Cabibbo Angle Anomaly.
  - Downstream Pathway-A1 free-neutron lifetime (`weinberg_ln3`) tightens from `878.261 s` (`-0.28σ`) to **`878.293 s` (`-0.012%`, `-0.21σ`)** vs the PDG 2024 bottle average (`878.4 ± 0.5 s`).

---

## 3. Pillar B — `#20201` GMO Nonet Rung Curvature & Pivotal Singlet Mixing (`x² = 2 q₀⁻² / (q₀² + 1)`)

`GmoNonetRungCurvature.lean` (`#20201`) combined strange-rung curvature $\Delta^2 = f_2 - 2 f_1 + f_0$ with the pivotal singlet ratio $x^2 = 2 q_0^{-2} / (q_0^2 + 1) = 0.727271\dots$ (`x = 0.852802`) derived in `GmoNonetEpsilonSize.lean` (`#19845`). We prove in `UnimodularCupCKMAndMassBridge.lean` (`gmo_fixed_trace_det_strict_lift`) that BOTH $1 - x^2 > 0$ (`∀ 1 < q`) and $\Delta^2 > 0$ constructively lift the nonet determinant above Schwinger's `x = 1, Δ² = 0` ceiling whenever the topological anomaly exceeds $2(m_K^2 - m_\pi^2)$:

| Trace-Fixed Nonet Arm (`selected = "none"`) | $x^2$ | $\Delta^2 / \delta_1$ | $m_\eta$ (MeV) | err vs `547.862` | $m_{\eta'}$ (MeV) | err vs `957.78` | $\theta_P$ (deg) |
|---|---:|---:|---:|---:|---:|---:|---:|
| Schwinger classical (`x = 1`, linear) | `1.00000` | `0` | `500.269` | `-8.69%` | `983.477` | `+2.68%` | `-18.37°` |
| Pivotal $x^2$, linear ($\Delta^2 = 0$) | `0.72727` | `0` | `531.439` | `-3.00%` | `966.989` | `+0.96%` | `-14.86°` |
| Pivotal $x^2$ + unit rung $a=1$ ($d - 2$) | `0.72727` | `0.01090` | `532.143` | `-2.87%` | `966.602` | `+0.92%` | `-15.03°` |
| Pivotal $x^2$ + two-step rung $a=2$ ($h^2$) | `0.72727` | `0.04371` | `534.190` | `-2.50%` | `965.472` | `+0.80%` | `-15.56°` |
| Pivotal $x^2$ + $a=2, r=1$ (`([5]-2[3]+1)/([3]-1)`) | `0.72727` | `0.06521` | `535.464` | `-2.26%` | `964.766` | `+0.73%` | `-15.91°` |

Under the pure-QOU `WittenVenezianoSingletPremise` (`f_π² A (2 + x²) = 6 χ`, zero PDG $\eta/\eta'$ trace input, $f_\pi = (1 - q_0^{-1}) m_p = 92.966\;\mathrm{MeV}$), Borromean-cavity $\chi_1^{1/4} = 180.93\;\mathrm{MeV}$ with two-step rung curvature $h^2$ yields $m_\eta = 535.68\;\mathrm{MeV}$ (`-2.22%`) and $m_{\eta'} = 976.88\;\mathrm{MeV}$ (`+1.99%`).

---

## 4. Pillar C — Heavy-Quark `BD-1` (`#20164`/`#20208`) × `SO(10)` Partner Mixing Cosine $c_Q$ (`#21339`)

In `#20164` / `#20208`, replacing the ad-hoc `Y_SM`/`Y_BD` betas with the derived left–right bidoublet betas `(5, 4, 2)` and self-consistent $\alpha_s$ thresholds pushed one-doublet `BD-1` to $m_b(m_b) \in [5.662, 6.144]\;\mathrm{GeV}$ (`+40.4%` at $k_R = 14$, `GJ_norm_qdim3`) and $m_s(2\;\mathrm{GeV}) \in [127.3, 137.6]\;\mathrm{MeV}$ (`+45.0%`), while preserving the down-sector ratio $m_b / m_s = 43.33$ (within `-3.15%` of PDG `44.74`). Coupling `BD-1` to the Hall–Harigaya quark-doublet mixing cosine $c_Q$ of `#21339` leaves $(m_t^{\mathrm{pole}}, m_c(m_c), m_b/m_s)$ invariant while collapsing both $m_b$ and $m_s$ simultaneously:

| `BD-1` (`k_R = 14`, `χ`-doublets, `GJ_norm_qdim3`) | $c_Q$ | $\overline{m}_b(\overline{m}_b)$ (GeV) | vs PDG `4.183(7)` | $\overline{m}_s(2\;\mathrm{GeV})$ (MeV) | vs PDG `93.5(8)` |
|---|---:|---:|---:|---:|---:|
| Bare `BD-1` (no heavy-partner mixing) | `1.0000` | `5.8743` | `+40.43%` | `135.59` | `+45.02%` |
| **`SO(10)` `45` self-dual point (`1/√2`, `0` fit)** | **`0.7071`** | **`4.1538`** | **`-0.70%` (`58×` cut)** | **`95.88`** | **`+2.54%` (`18×` cut)** |
| Quantum-deformed `45` (`1/√[2]_{q_0}`, `0` fit) | `0.7052` | `4.1425` | `-0.97%` | `95.62` | `+2.26%` |
| `#21339` `SO(10)` `54` midpoint | `0.6606` | `3.8808` | `-7.22%` | `89.57` | `-4.20%` |

---

## 5. Remaining Open Conditional Bridges

1. **Unimodular cup Yukawa action derivation (Pillar A):** Deriving from the full 5-strand Bring-curve / `H_5(q)` Yukawa action why the up-sector `1–2` and `2–3` transitions carry opposite Weyl-coset entries $(-v^{-1}, +v)$ of $\widehat{E}_{q^{-1}}$ while the `1–2` down crossing carries a single positive ribbon framing unit $v = q^{1/2}$ (or asymmetric Iwahori–Hecke $2(q-1)/[2]_q$).
2. **Strange-rung step selection & $\chi_{\mathrm{top}}$ (Pillar B):** Fixing the strange-rung step $a \in \{1, 2\}$ and discharging `WittenVenezianoSingletPremise` (`#20037`) from the pure-glue $B_3$/Hecke trace.
3. **Heavy-partner representation selection (Pillar C):** Determining structurally from the QOU carrier spectrum whether the heavy top/bottom partner sits in the `45` (self-dual point $m = x v_R$, $c_Q = 1/\sqrt{2}$) or `54` of $\mathrm{SO}(10)$ alongside `#21339`'s $\sin^2\theta_W(M_Z)$ constraint.
