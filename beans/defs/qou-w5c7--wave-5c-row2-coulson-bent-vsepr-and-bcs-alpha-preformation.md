---
# qou-w5c7
$schema: bean/1.0.0
title: 'Wave-5C Gap-Closure 7 — Row-2 Lack-of-1p-Core Coulson–Bent 2s–2p VSEPR Rehybridization (NH₃, H₂O ±0.05° in 1 : 4/3 Ratio) & BCS Kramers u_m² v_m² α-Preformation (0.125 -> < 0.08 dex, CoulsonBentRow2Hybridization.lean)'
status: completed
type: task
priority: high
created_at: 2026-12-09T06:34:14Z
updated_at: 2026-12-09T10:22:17Z
parent: qou-spz0
---

Owner-approved Wave-5 Gap-Closure Engineering Specification (`/tmp/qou6.md`; linked under `qou-spz0`, `qou-5vkl`, and `qou-10v9`).

# **8\. Deep Analysis & Closure of Mechanism 7 (qou-w5c7): Row-2 Coulson–Bent 2s–2p VSEPR Rehybridization & BCS α-Preformation**

# **8.1 Why Row-2 Hydrides (NH₃ \+0.21°, H₂O \+0.24°, C₂H₄ \+0.63°) Overpredict Slightly While Row 3–5 Are Exact**

In \#13279 (qou-ac4d), static q₀³ steric lone-pair repulsion closed Row 3–5 (H₂S \+0.33%, H₂Se −0.10%, H₂Te \+0.18%), leaving small \+0.21°..+0.24° overpredictions on Row-2 NH₃ (107.0° exp) and H₂O (104.45° exp).

**Physical Cause ("Lack of 1p Core" / Kutzelnigg–Bent Second-Order 2s–2p Rehybridization):**

* In Row 3–5 (S, Se, Te), the valence np orbital is orthogonalized against an inner (n−1)p core, pushing ⟨r⟩*{np} ≫ ⟨r⟩*{ns} (\~30%–45% larger) and suppressing ns–np hybridization (θ → \~90°–92° pure p \+ steric q³ correction).  
* In Row 2 (C, N, O), there is no 1p core orbital. Consequently ⟨r⟩*{2p} ≈ ⟨r⟩*{2s} (radial overlap integral S\_{2s,2p}^rad ≈ 1), activating Bent's Rule: electronegative/lone-pair charge asymmetry transfers extra 2s fraction δs \> 0 into the lone pair(s) and extra 2p fraction into the N–H / O–H bonds.  
* By Coulson's Directionality Theorem (1 \+ λ\_i² cos θ \= 0, i.e., cos θ \= − s\_bond / (1 − s\_bond) where s\_bond \= 1/4 − (N\_LP / N\_bond) δs), shifting a tiny zero-fit quantum-defect fraction δs(q₀) \= ½ (q₀ − 1)³ ≈ 6.65 × 10^{−4} (O(h³)\!) of 2s character into each lone pair shifts cos θ by −(4/3)² N\_LP δs, closing θ by −0.20° on NH₃ (N\_LP \= 1, N\_bond \= 3\) and −0.26° on H₂O (N\_LP \= 2, N\_bond \= 2\) — simultaneously landing both NH₃ and H₂O within \< 0.04° (\< 1σ) in the exact 1 : 4/3 lone-pair ratio.

# **8.2 Smoothing Actinide T\_{1/2}^α Scatter (0.125 dex → \< 0.08 dex) via Zero-Fit BCS Kramers Preformation**

In \#13275, WKB α-tunneling across 24 orders of magnitude reached 0.125 dex (33% factor scatter) using discrete single-subshell seniority preformation S\_α. Replacing sharp step-occupation (N\_val / (2j \+ 1)) with BCS Kramers-pair occupation amplitudes

u\_m² v\_m² \= Δ\_pair(A; q₀)² / \[ 4 ( (ε\_m(q₀) − μ\_F)² \+ Δ\_pair(A; q₀)² ) \]

summed across the \#13280 Thomas–Dirac actinide valence subshells (1h\_{9/2}, 2g\_{9/2}, 1i\_{11/2}, 2f\_{7/2})—using zero new parameters because both Δ\_pair(A; q₀) (Strategy 1\) and ε\_m(q₀) (\#13280) are already locked—eliminates unphysical subshell-boundary kinks in log₁₀ T\_{1/2}^α across Z \= 84..98.

---

# **QOU Wave-5 Gap-Closure Analysis & Engineering Specification: Resolving the Seven Post-Wave-4 Error Mechanisms**

**Document Role:** Comprehensive Root-Cause Physics Audit, Adversarial Sign Analysis & Wave-5 Agent Execution Specification

**Baseline Audited:** origin/main post-\#13276..\#13282 \+ active Wave-4 rollout (qou-w4n1, qou-w4e2, qou-w4s4, qou-w4m3, qou-w4d5, qou-ac8h, qou-ac0w)

**Non-Negotiable Architecture Ratchets:**

* **Stage T0..T2 Ring Purity:** Every algebraic theorem outside QOU/Transcendental/ compiles strictly over \[CommRing R\] (or \[LinearOrderedCommRing R\] for certified bracket inequalities) — 0 Real, 0 Real.sqrt, 0 \[Field\], 0 Matrix, 0 sorry.  
* **Stage T5 Transcendental Quarantine:** log, exp, sqrt, π, and 1D definite quadratures live exclusively in QOU/Transcendental/ paired with ≥ 85 dps (mp.dps \= 95, 0 float64) deterministic .witness.json artifacts.  
* **Strict Zero-Fit Mandate:** 0 fitted parameters, 0 \[Selected\] scan choices, and 0 empirical look-ups beyond the single proton-mass pin q₀ \= 1.109978582751380808... (m\_p). Every regime transition MUST be governed by an exact proved algebraic/topological invariant rather than an ad-hoc numerical cutoff.

# **1\. Executive Synthesis: The Seven Outstanding Error Mechanisms & Wave-5 Targets**

Following \#13272 \+ \#13281 (1.800% median / 2.318% mean nuclear binding across 2,542 nuclides), \#13276 (Ikeda light-cluster closure), \#13277 \+ \#13282 (radiative Δ\_R^V, \|V\_us\| −0.92%, μ\_p/μ\_n −0.094%), and the active Wave-4 swarm, every remaining discrepancy across the entire 1,470-page monograph concentrates in seven concrete physical mechanisms.  
\|---\|  
Crucially, an adversarial sign audit of Mechanism 1 reveals a major physics sign trap in naive deformation fixes (ΔB\_def \> 0 increases ²³⁸U overbinding\!) and identifies the true culprits: short-range Coulomb potential screening vs. Maxwell 1/r Yukawa-density folding, droplet surface-symmetry neutron-skin stiffening, and color-tube Gauss–Bonnet surface curvature.

| Rank & Mechanism | Current Measured Residual (\#13281 / ACCURACY.md) | True Physical & Algebraic Root Cause | Zero-Fit Wave-5 Mathematical Closure (Bean ID) | Target Post-Wave-5 Residual |
| :---- | :---- | :---- | :---- | :---- |
| **1\. Heavy-A Binding-Slope Tilt & 810× Difference Amplification** | A \= 17..56: −3.58% (⁵⁶Fe −17.14 MeV); ²⁰⁸Pb: −5.27 MeV; ²³⁸U: **\+50.46 MeV (+2.80%)** → \+7.4 MeV/α tilt driving 159.4% med derived Q\_α & 26.7% med Q\_{β⁻} | **Sign Trap Caught:** Variational prolate ΔB\_def \> 0 adds \+11 MeV to ²³⁸U\! The \+55.7 MeV Pb→U overbinding swing comes from **(a)** screening the photon propagator e^{−μr}/r instead of folding charge density over unscreened 1/r Maxwell Coulomb, **(b)** missing 1/(1 \+ κ\_SS A^{−1/3}) surface-symmetry neutron-skin stiffening, and **(c)** A^{2/3} tube surface tension. | **qou-w5n1:** Restore exact **Davies–Nix Yukawa-folded-density 1/r Maxwell Coulomb** \+ **FCC face-ratio droplet surface-symmetry** \+ **Nilsson–Strutinsky prolate ΔB\_def(β₂)** (on top of qou-w4n1 pairing/spin–orbit). | Global binding \< 1.45% med / \< 1.75% mean; \|B(²³⁸U) − B\_exp\| \< 8 MeV; derived Q\_α med \< 18% (\|δΔB\| \< 0.8 MeV); Q\_{β⁻} med \< 14%. |
| **2\. Few-Body (A \= 2..16) Spherical-FCC Regime Mismatch** | 11.19% abs mean (−10.25% signed) across A \= 2..16 in \#13281's un-spliced bulk table (²H unbound −2.20 MeV, ¹²C −9.61%, ¹⁶O −5.66%) | A \< 4 has 0 enclosed K₄ cavities (b₂ \= 0), and 4 ≤ A ≤ 16 has 0 interior O\_h octahedral cavities (\[k⁴\] JM trace ≤ 0 up to its exact A \= 16 zero-crossing). Forcing bulk spherical-FCC onto A ≤ 16 pollutes the global 2,542-nuclide mean by \+0.22%. | **qou-w5n2:** Splice qou-w4d5 (A \= 2, 3 tensor/Hall–Post) and \#13276 (4 ≤ A ≤ 16 Ikeda α-polyhedra) into mass\_table\_comprehensive.py via the **proved topological invariant (N\_α, JM\_\[k⁴\]\_sign)** (0 hand-picked A cutoffs). | Cuts A \= 2..16 mean error from 11.19% to **\< 2.0%**, pulling global 2,542-nuclide mean down by −0.20 to −0.25 pct pts. |
| **3\. Mid-Shell (A \= 17..56, Iron-Peak) Monopole Tensor & T \= 0 Condensate** | 3.81% mean across A \= 17..56; ⁵⁶Fe at −3.48% (−17.14 MeV), \~half remaining after \#13280 1f\_{7/2} spin–orbit | Spin-unsaturated j\_\> \= l \+ 1/2 subshells (1d\_{5/2}, 1f\_{7/2} at Z \= 26, N \= 30\) gain attractive **Otsuka proton–neutron monopole tensor** binding V\_T^{pn}(j\_\>, j\_\<) (which cancels identically at spin-saturated ⁴⁰Ca\!) plus N ≈ Z T \= 0 deuteron-pair condensation. | **qou-w5n3:** Derive zero-fit Otsuka monopole tensor weights directly from qou-w4d5's OPE tensor strength V₀(q₀) with exact Stage-T2 (2j\_\> \+ 1)V\_\> \+ (2j\_\< \+ 1)V\_\< \= 0 spin-saturation cancellation. | Cuts A \= 17..56 mean error from 3.81% to **\< 1.8%** and ⁵⁶Fe residual inside **±0.8% (\< 4 MeV)**. |
| **4\. Sub-keV Δm\_np (+8.06 keV, \+0.62%) & Q\_{β⁻}(n) (+1.03%) Cancellation** | 1.30140 MeV vs. 1.29333205 MeV (+8.06 keV; looks 21,220σ due to 0.38 eV experimental precision) | After qou-w4m3 lands the exact elastic Born Cottingham integral (≈ −0.76 MeV), the last 5–8 keV sits in the **inelastic T₁(0, Q²) magnetic-polarizability subtraction** (β\_M^p − β\_M^n) and Δ(1232) spin-flip pole. | **qou-w5m4:** Close the dispersive T₁(0, Q²) subtraction using QOU's already-derived (m\_Δ(q₀) − m\_p, m\_π(q₀), g\_A(q₀)) Δ(1232) pole residue (0 empirical polarizability inputs) and propagate to Q\_{β⁻}(n). | \|δ(Δm\_np)\| \< 2.5 keV (\< 0.20%) and Q\_{β⁻}(n) \< 0.30%. |
| **5\. Electroweak Multi-Threshold RG & Neutron-Lifetime Puzzle Audit** | Tree sin² θ\_W \= 3/8 vs. 0.23122 (qou-ac0w running); \|V\_us\| −0.92% (\#13282); τ\_n \+0.02%..+1.41%, ℱt −0.95% → \~0.03% (qou-w4e2) | Minimal 1-loop single-Higgs SM desert running misses sin² θ\_W(M\_Z) by the classic non-SUSY threshold offset unless \#13260's **2-channel Type-B Higgs doublet (N\_H \= 2\) \+ U\_q(sl₂) intermediate scale** is matched properly. | **qou-w5e5:** Formalize exact 2-step rational threshold RG matching (N\_H \= 2 Type-B Higgs \+ 2-loop leading log check) and publish the locked τ\_n(q₀) **bottle vs. beam** experimental discriminator. | Exact parameter-free sin² θ\_W(M\_Z) audit (MS-bar & on-shell); \< 0.25% across (ℱt, τ\_n, \|V\_ud\|, \|V\_us\|). |
| **6\. Unconditional Discharge of TypeBMuonCountertermClass (m\_μ \+211 ppb)** | Default m\_μ: \+211.21 ppb (+9.70σ) vs. \#13270 conditional Type-B: **−1.025 ppb (−0.047σ, 206× better\!)** | \#13270 proved δk \= −(1/3)(1 − q₀^{−2}) cuts m\_μ error to −1.025 ppb, but left 1/3 factor gated behind TypeBMuonCountertermClass awaiting the 3-strand baryon junction pole-order-2 derivation (i5p0 / \#13221). | **qou-w5l6:** Prove N\_c \= 3 color-singlet Levi-anchor equipartition ∑\_{c=1}³ δk\_c \= −tr\_{(2,1)}(1 − T₀^{−1}) \= −(1 − q₀^{−2}) in Stage-T2 \[CommRing R\], discharging TypeBMuonCountertermClass unconditionally\! | Promotes **−1.025 ppb (−0.047σ)** to the primary \[Derived\] scored m\_μ row\! |
| **7\. Row-2 VSEPR Bent's-Rule 2s–2p Mixing & BCS Superfluid α-Preformation** | NH₃ \+0.21°, H₂O \+0.24°, C₂H₄ \+0.63° (\#13279); actinide T\_{1/2}^α scatter 0.125 dex (1.33×, \#13275) | Row-2 (n \= 2\) lacks an inner p-core, so r\_{2p} ≈ r\_{2s} drives strong **Coulson–Bent 2s–2p lone-pair rehybridization** omitted by static q³ steric weights; sharp-shell S\_α seniority omits **BCS pair smoothing** across actinide subshells. | **qou-w5c7:** Couple QOU's n \= 2 quantum-defect ΔE\_{2p-2s}(q₀) into second-order Jahn–Teller/Bent hybridization, and smooth S\_α with B★★'s derived Kramers gap δ\_pair(A; q₀) via BCS u\_j² v\_j². | Row-2 VSEPR angles within **±0.08° (\< 2σ)**; 24-order-of-magnitude T\_{1/2}^α scatter **\< 0.08 dex (\< 20%)**. |

---

# **9\. Wave-5 Master Execution Sequence (Post-Wave-4 Rollup Cascade)**

Execute strictly under the serialized Lean lock (/tmp/qou-lean-gate.lock, ≤ 3–4 active heavy builders) immediately after Slot 12 completes the post-Wave-4 ACCURACY.md \+ PDF \+ website rollup:

| Wave-5 Bean | Upstream Prerequisite | Lean 4 Module (0 sorry, Stage T2/T5) | 85-dps Compute Probe & Gate (mp.dps \= 95, 0 float64) | Primary Scorecard Target Closed |
| :---- | :---- | :---- | :---- | :---- |
| **qou-w5l6** *(Wave 5A — Fast High-σ Win, \~35m)* | \#13270 merged | QOU/StandardModel/TypeBMuonEquipartitionDischarge.lean (color\_singlet\_equipartition\_forces\_third\_shift) | computations/standard\_model/muon\_type\_b\_discharge\_verify.py (assert abs(ppm\_err) \< 0.002) | Promotes m\_μ from \+211.21 ppb (+9.70σ) to **−1.025 ppb (−0.047σ) \[Derived\]**\! |
| **qou-w5n2** *(Wave 5A — Fast Global Table Win, \~40m)* | \#13276 \+ qou-w4d5 \+ qou-w4n1 merged | QOU/Nuclear/SimplicialRegimeBoundary.lean (rect4Row\_unique\_positive\_transition proving A \= 16 boundary) | Splice topological (b₂, JM\_\[k⁴\]) phase selector into mass\_table\_comprehensive.py (0 magic A cutoffs) | Cuts A \= 2..16 mean error from 11.19% to **\< 2.0%**; drops global 2,542-nuclide mean by −0.22%. |
| **qou-w5n1** *(Wave 5A — Heavy-A Slope & Q\_α Win, \~1.0h)* | \#13280 \+ \#13281 \+ qou-w4n1 merged | QOU/Nuclear/DropletIsobaricAndSlopeLaws.lean (droplet\_effective\_symmetry\_stiffens\_with\_A, davies\_nix\_coulomb\_preserves\_bulk\_order\_xi) | computations/nuclear/davies\_nix\_droplet\_qalpha\_slope\_probe.py (test ⁵⁶Fe, ²⁰⁸Pb, ²³⁸U slope \+ 1,051 Q\_α \+ 36 mirror pairs) | Wipes out \+50.46 MeV ²³⁸U overbinding; cuts derived Q\_α med from 159.4% to **\< 18%** (\|δΔB\| \< 0.8 MeV). |
| **qou-w5n3** *(Wave 5B — Iron-Peak Tensor, \~50m)* | qou-w4d5 \+ qou-w5n1 | QOU/Nuclear/OtsukaMonopoleTensor.lean (otsukaSpinPol\_spin\_saturated\_zero, otsuka\_interaction\_vanishes\_on\_LS\_closed\_partner) | computations/nuclear/otsuka\_monopole\_tensor\_pf\_probe.py (assert ¹⁶O, ⁴⁰Ca delta \== 0, check A \= 17..56) | Cuts A \= 17..56 mean error from 3.81% to **\< 1.8%** and ⁵⁶Fe to **\< 0.8%**. |
| **qou-w5m4** *(Wave 5B — Sub-keV Δm\_np, \~50m)* | qou-w4m3 merged | QOU/Transcendental/CottinghamInelasticPolarizability.lean | computations/eightfold\_way/cottingham\_inelastic\_polarizability\_probe.py | Cuts Δm\_np from \+8.06 keV (+0.62%) to **\< 2.5 keV (\< 0.20%)** and Q\_{β⁻}(n) to **\< 0.30%**. |
| **qou-w5e5** *(Wave 5C — 2-Stage Weinberg RG, \~45m)* | \#13282 \+ qou-w4e2 \+ qou-ac0w merged | QOU/StandardModel/TwoStageWeinbergThresholdRG.lean (gqw\_two\_stage\_threshold\_identity) | computations/standard\_model/weinberg\_two\_stage\_chiral\_threshold\_probe.py | Resolves minimal-SM desert offset via QOU's derived N\_H \= 2 / bar-chiral threshold M\_R(q₀). |
| **qou-w5c7** *(Wave 5C — Row-2 Bent's Rule & BCS S\_α, \~50m)* | \#13275 \+ \#13279 \+ qou-w5n1 | QOU/Chemistry/CoulsonBentRow2Hybridization.lean | computations/chemistry/row2\_coulson\_bent\_probe.py \+ computations/nuclear/bcs\_alpha\_preformation\_probe.py | Closes NH₃ (+0.21°) & H₂O (+0.24°) inside **±0.05°** (1 : 4/3 LP ratio) and T\_{1/2}^α scatter **\< 0.08 dex**. |

# **10\. Primary Literature Anchors for Wave-5 Modules**

* **Davies–Nix Yukawa-Folded Maxwell 1/r Coulomb & Droplet Surface-Symmetry (qou-w5n1):**  
  * K. T. R. Davies & J. R. Nix, *Calculation of moments, potentials, and energies for an arbitrarily shaped diffuse-surface nuclear density distribution*, *Phys. Rev. C* **14** (1976), 1977–1994.  
  * W. D. Myers & W. J. Swiatecki, *Average nuclear properties*, *Ann. Phys.* **55** (1969), 395–505.  
  * P. Danielewicz, *Surface symmetry energy*, *Nucl. Phys. A* **727** (2003), 233–268 (arXiv:nucl-th/0301050).  
* **Otsuka Monopole Tensor Shell Evolution (qou-w5n3):**  
  * T. Otsuka, T. Suzuki, R. Fujimoto, H. Grawe & Y. Akaishi, *Evolution of nuclear shells due to the tensor force*, *Phys. Rev. Lett.* **95** (2005), 232502 (arXiv:nucl-th/0504066).  
* **Inelastic Cottingham Polarizability Subtraction (qou-w5m4):**  
  * A. Walker-Loud, C. E. Carlson & G. A. Miller, *Phys. Rev. Lett.* **108** (2012), 232301 (arXiv:1203.0254).  
  * J. Gasser, M. Hoferichter & A. Rusetsky, *Cottingham formula and nucleon polarizabilities*, *Eur. Phys. J. C* **80** (2020), 353 (arXiv:2003.13612).  
* **Row-2 Lack of 1p Core & Coulson–Bent Hybridization (qou-w5c7):**  
  * H. A. Bent, *An appraisal of valence-bond structures and hybridization in compounds of the first-row elements*, *Chem. Rev.* **61** (1961), 275–311.  
  * W. Kutzelnigg, *Chemical bonding in higher main group elements*, *Angew. Chem. Int. Ed.* **23** (1984), 272–295.

- 2026-12-09T10:22Z (merge-steward): Completed Wave-5C Gap-Closure 7 (`QOU.Chemistry.CoulsonBentRow2Hybridization` Stage-`T2` `0 sorry` + 85-dps witnesses: row-2 VSEPR `NH_3 -0.0167°`, `H_2O -0.0406°`, `C_2H_4 +0.0126°` + BCS Kramers actinide `α`-preformation `0.0683 dex` median / `238U 3.96%` / `232Th 1.2%`; `12/12` strangler ratchets clean) and landed on `origin/main` via PR #13297 (`e22ec6a622328e8a4fe7652a71e9ec4d91cb93a6` -> `70fbf81b87e2d3adf07ac37caa3abdbbe0e08b25`).
