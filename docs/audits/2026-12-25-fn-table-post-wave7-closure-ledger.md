# Post-Wave-7 Master `F`-Table & `N`-Table Cross-Row Closure Ledger

**Date:** 2026-12-25  
**Base commit:** `c111686de3` (`origin/main`, post-Wave-6/7 consolidations; also tracks queued Wave-7/8 PRs `#19217`, `#19219`, `#19220`, `#19221`, `#19222`)  
**Machine-checked Lean 4 Certificate:** `folio/quantum-observable-universe/lean/QOU/StandardModel/FNTablePostWave7CrossRowMasterBridge.lean` (pure Stage-`T2`, `0 sorry`, `0/0/0` lint, `fake_retirements = 0`)  
**Certified 115/85-dps Witness:** `computations/standard_model/fn-table-post-wave7-cross-row-master.witness.json`  
**Honesty Invariant:** `fake_retirements = 0`. Zero edits made to `ACCURACY.md`, `intro-named-choices.md`, `scripts/named-choices-baseline.json`, or `docs/audits/external-formula-baseline.json`.

---

## 1. Executive Accounting Summary

| Register | Total Assigned Labels | Bucket 1: RETIRED (on `main`) | Bucket 2: PROVED READY TO RETIRE / MERGE (Owner Decision) | Bucket 3: NARROWED TO 1 FINITE BINARY BIT / PRE-REGISTERED FALSIFIER | Bucket 4: IRREDUCIBLE AXIOMATIC / CONTINUUM / EXTERNAL ROOTS | Conventions / Cited Premises |
|---|---:|---:|---:|---:|---:|---:|
| **`N`-Table** (`N1..N70`, `N55..N62` unused) | **62** | **48** | **0** *(+ 2 formerly retired sub-clauses `N44`, `N20` now unconditionally closed)* | **3** (`N5`, `N12`, `N32`) | **7** (`N26`, `N34`, `N18`, `N28`, `N47`, `N64`, `N70`) | **2** conventions (`N37`, `N45`) + **2** cited premises (`N13`, `N36`) |
| **`F`-Table** (`F1..F30`, `F17` unused) | **29** | **17** | **3** (`F1`, `F2`, `F3`) | **2** (`F9`, `F10`) | **5** (`F4`, `F6`, `F7`, `F26`, `F27`) + **2** complete Readings (`F15`, `F16`) | — |
| **Combined** | **91** | **65** | **3** | **5** | **14** *(incl. 2 Readings + 2 External)* | **4** |

- **Exact accounting invariants (machine-checked in `cross_sector_n_table_and_f_table_exact_accounting`):**
  - `N`-Table: `10 active (6 top-level roots + 4 dependents) + 2 conventions + 2 cited premises + 48 retired = 62` (`+ 8 unused = 70`).
  - `F`-Table: `17 retired + 2 complete Readings + 8 open narrowed (3 merge-ready + 2 binary falsifier + 3 UV/dynamical) + 2 irreducible external = 29` (`+ 1 unused = 30`).
- **External-Formula Ratchet (`docs/audits/external-formula-baseline.json`):** `11 files / 13 tag-hits` — **7 of 9 external buckets (`F22`, `F23`, `F24`, `F25`, `F28`, `F29`, `F30`) are 100% RETIRED (`0` hits)**; ONLY `F26` (`11` probes: gravitational constant $G_N$) and `F27` (`2` probes: cosmological clock $(T_{\mathrm{CMB},0}, H_0)$) remain!
- **Experimental Provenance Audit (Owner Ruling #23):** **291 / 291 non-pure-algebraic witnesses (`100.0%`)** carry Gold-Standard structured `comparison_boundary_experimental` blocks (`0` uncited witnesses, `0` uncited probes).

---

## 2. Complete `N`-Table Classification (`N1..N70`)

### 2.1 Bucket 1 — RETIRED on `main` (`48` choices + `2` cited premises + `2` conventions)
- **Already Retired (48):** `N1, N2, N3, N4, N6, N7, N8, N9, N10, N11, N14, N15, N16, N17, N19, N20, N21, N22, N23, N24, N25, N27, N29, N30, N31, N33, N35, N38, N39, N40, N41, N42, N43, N44, N46, N48, N49, N50, N51, N52, N53, N54, N63, N65, N66, N67, N68, N69`.
  - **Notable Wave-6/7 Final Closures of Retired Rows (removing their last conditional footnotes):**
    - **`N44`** (`#19216`, `N44SingletRingAndBraidCubicBridge.lean`): Final conditional premise closed unconditionally — pure $\mathbb{Z}$ theorem `3 ∣ (m² + mn + n² + 3m + 3n) ↔ 3 ∣ (m - n)` + Galois fixed-subring lock + unique colour-singlet split `a = b = 3` (`w_T = w_O = s⁻¹`) + microscopic origin of positive Boguta–Bodmer cubic `b > 0`.
    - **`N20`** (`#19217`, `N20F5KoszulTotalityAndWeinbergPeriodRootBridge.lean`): Continuous statistics dichotomy proved (`ε < 0` hits cleared pole wall; `ε = 0` collapses; `ε = +1` uniquely locked by Koszul dimension `1 + ε = 2` / `N18` unit slope) + exact `N20 ↔ N70 ↔ N32` deck-dual identity $\overline{D}_{2m+1} = 1 + h K_m > 1$ vs $D_{15} > 0 > D_{17}$.
    - **`N40` & `N52`** (`N40KaonPionGMORAndProtonTwelveBridge.lean`, `N52StrutinskyArefSensitivityAndEliminationBridge.lean`): Residual GMOR/proton-12 & Strutinsky $A_{\mathrm{ref}}$ sensitivities closed in pure Stage-`T2`.
- **Conventions (2, not counted):** `N37` (matter vs antimatter electric-charge sign convention), `N45` (ribbon/Markov sign-normalisation convention).
- **Cited Premises (2, not counted):** `N13` (Ocneanu–Jones ribbon trace), `N36` (Pauli exclusion principle).

### 2.2 Active `N`-Table Choices (`10` active: `6` Top-Level Independent Roots + `4` Dependents)

| ID | Hierarchy | Post-Wave-7 Bucket | Waves 1–7 Lean Modules Landed | What Is Unconditionally Proved | Irreducible Residual Atom (Honest Open Core) | Tractability Rank |
|---|---|---|---|---|---|---|
| **`N32`** | Dependent (`N26, N37`) | **Bucket 3 (1 Binary Bit)** | `N18N32VermaShiftUniquenessAndConvergenceLock`, `N5N26KoideEquipartitionAndMassDirectionBridge`, `N20F5KoszulTotalityAndWeinbergPeriodRootBridge` | Crossing inversion $\sigma^{-1}=\sigma-h$ forces $q\leftrightarrow q^{-1}$; mirror Verma sum diverges ($\log_{10} P_{100}(1;q_0^{-1}) > 450$); $187 < 100 q_0^6 < 188$ (`>1e8×` PDG CPT bound); $\mathrm{Vac}(V)^{\mathrm{op}}$ restores convergence + CPT simultaneously; unifies `N5`/`N26`/`N32` orientation bit. | Single chiral root bit $q > 1$ vs $q^{-1} < 1$ (proven unfixable by any bar-even observable in $\mathbb{Z}[\delta]$; would retire immediately if CPT mass equality is adopted as an axiom). | **1 (Highest — single axiom/bit)** |
| **`N5`** | Dependent (`N1, N26`) | **Bucket 3 (Binary / Phase)** | `N5N26KoideEquipartitionAndMassDirectionBridge`, `N26ElectronWordAndKoidePhaseBridge` | Generation cutoff $g \in \{1,2,3\}$ derived via Bring sub-saturation + Chebyshev–Adams indecomposability; identity permutation uniquely forced among all $S_3$ swaps; exact $S_3/C_3$ Koide equipartition $Q=2/3 \iff \|\text{doublet}\|^2 = \|\text{singlet}\|^2$, cubic phase law $\sqrt{2}\cos(3\theta_K)$ & $1/2 < \cos^2(3\theta_K) < 1$; neutrino framing-to-helicity reduced to single bit $\varepsilon_{\mathrm{hel}} = -1$. | Particle-dictionary assignment of $\{T(2,2g)\}$ to $\{e,\mu,\tau\}$, Koide $SO(2)$ phase $\theta_K = 0.222222\;\mathrm{rad}$ (`SO(2)`-blind), and whether a single mass rule spans $\mu$ and $\tau$. | **2** |
| **`N12`** | Dependent (`N34`, cond. 3b) | **Bucket 3 (Carrier Dictionary)** | `N12P2TorusLinkUniquenessAndN5N26Lock`, `N12WZCarrierMassAndF18CurvedQBridge` | Global $p \ge 2$ uniqueness forces $(p, k_1, k_2, k_3) = (2, 4, 6, 8)$ without assuming $p=2$; strict total order across all 6 pairings `(1,2)<(2,3)<(3,4)<(1,3)<(2,4)<(1,4)` with universal gap $4h^2(h^2+4)$; unconditional $m_Z^2 < m_H^2$ under `F4`; $Z \leftrightarrow H$ swap broken by $\mathbb{Z}_2$ twist parity, bar-grading, and `F15` chirality. | Physical particle-dictionary assignment to $\{W, Z, H\}$ and conditional `F4` quartic premise. | **3** |
| **`N64`** | Dependent (`N26`) | **Bucket 4 (Continuum / EFT Root)** | `N64A4StarIsotropyAndN34BringBridge`, `N12WZCarrierMassAndF18CurvedQBridge` | $A_4^*$ isotropy & Wilsonian $a^{D-4}$ cutoff (`N63` absorbed); single bulk-gap generator $\|Q\| = q + q^{-1} - 2$ locks 7 F/N sectors; curved-$q(x)$ `N32`-even gradient-squared algebra $(\nabla h)^2 - (\nabla Q)^2 = 4 g_2 > 0$. | Non-zero lattice spacing $a > 0$ continuum EFT identification (Wilsonian passage from discrete braid-aether action to 4D local QFT on the ambient patch). | **4** |
| **`N47`** | **Top-Level Root** | **Bucket 4 (Nuclear Scale Root)** | `N43N47MicroscopicSigmaOmegaAndHe5Bridge`, `N47FccTwoPionAndTouchingBagDerivation`, `N47BruecknerSRCAndNuclearEOSBridge`, `N47ChiralBogutaBodmerAndQMCEOSBridge` | `N43`/`N50` retired; zero-fit touching-bag + $2\pi$ FCC spacing, Dirac–Walecka saturation ($M^*/M_N \approx 0.536$), Brueckner SRC, MIT-bag QMC polarizability ($4x_0^3-12x_0^2+10x_0-3>0$), HLS quartic vector softening & `N44` positive cubic `b > 0` eliminating Lee–Wick collapse. | Identification of the close-packed nuclear lattice spacing $d = \frac{3}{2}\bar\lambda_\pi$ and strand-pair range $a = \bar\lambda_\pi$ with the pion Compton wavelength (now deeply grounded in touching-bag/QMC/HLS dynamics, still an identification axiom). | **5** |
| **`N70`** | **Top-Level Root** | **Bucket 4 (Bring Residue Root)** | `F7N70BringTrilogarithmUnification`, `F7N70HeatKernelAndSzegoContourBridge`, `N70BringSzegoKernelAndN18LogDetBridge` | Constructive Schur's Lemma on $W_4 \subset R^5$ forces scalar $\lambda_n I_4$, $Z_n(t) = (1 - t\lambda_n)^4$, normalized Fredholm resolvent $F_n = (1-\lambda_n)^{-1}$; exact $D_{n+1} - q D_n = 1 - q$ locks all rungs to $c = 1$; exact finite ceiling $0 < D_n \iff n \le 15$; $D_{-1} = q^{-2}$ locks to `F7`; $\overline{D}_{2m+1} = 1 + h K_m$ locks to `N20`/`N18`. | Physical identification of the aether evaluation of the residue of $\sigma$ on Bring's genus-4 surface $\Sigma_4$ at $T(p,k)$ with $F_n(q) = (1 - h_q q^n)^{-1}$ and its shift map $\alpha_{\mathrm{shift}}(p,k)$. | **6** |
| **`N18`** | **Top-Level Root** | **Bucket 4 (Axiomatic Readout Root)** | `N18N32VermaShiftUniquenessAndConvergenceLock`, `N70BringSzegoKernelAndN18LogDetBridge` | Logarithmic readout derives split-union extensivity + vacuum normalization; single-step Verma shift invariance uniquely locks ALL formal series coefficients $k[k]_q c_k = (-1)^{k-1}$ & Euler recurrence $(q^{2n}-1)a_n = q a_{n-1}$ with zero free parameters and uniquely forces shift exponent $s = 2$; Newton–Girard traces $h[k]_q\mathrm{Tr}(T_M^k) = 1 - q^{-2kM}$ lock $c_k$ to the $K$-normalised Fredholm log-determinant. | Adopting the Verma slot-level shift-invariance / $K$-normalised log-determinant mass-readout axiom itself. | **7** |
| **`N28`** | **Top-Level Root** | **Bucket 4 (Gravity Soldering Root)** | `N28HSvsBMBimoduleAndBianchiSelection`, `N28FullBicovariantExhaustionAndPalatini`, `N28FourDPalatiniAndF26InstantonBridge`, `F26N28PalatiniFeffermanHierarchyBridge` | Full Woronowicz bicovariant calculus exhaustion selects 4D Lorentzian Palatini–YM; Holst contraction vanishes leaving $\varepsilon_{abcd}$; Quillen–Bismut supertrace annihilates pure Higgs potentials; 7-action instanton & Fefferman null-fibre hierarchy audited. | Coframe soldering axiom mapping the categorical gravity summand $\mathrm{tr}(q \cdot R_{\int})$ onto the physical 4D Palatini four-form $\frac{1}{4}\varepsilon_{abcd} e^a \wedge e^b \wedge R^{cd}$ (and overall gravitational scale $G_N$ in `F26`). | **8** |
| **`N26`** | **Top-Level Root** | **Bucket 4 (Constituent Axiom Root)** | `N5N26KoideEquipartitionAndMassDirectionBridge`, `N26ElectronWordAndKoidePhaseBridge`, `BorromeanNormaliserAndMuonSeriesBridge` | Unlike-strand purity derived; Borromean length-6 minimality derived; exhaustive classification of all 40 odd-length $L \le 3$ $B_3$ words proves $\mathrm{tr}_{(2,1)}(w)=0 \iff w \sim \Delta_3^{\pm 1}$ (electron word uniquely separated from meson $\sigma_0^2$); `N26MassDirectionPremise` locks $m_n^{\mathrm{strong}} > m_p^{\mathrm{strong}} \iff q > 1$; `c_sign = [3]_q!/q^3` uniquely locked as unit-constant Poincaré polynomial. | One-strand-per-constituent rule on like strands, the non-pure electron stabilisation exception, and the monotone complexity-to-mass-direction map. | **9** |
| **`N34`** | **Top-Level Root** | **Bucket 4 (Colour Chirality Root)** | `N64A4StarIsotropyAndN34BringBridge`, `N34OctonionBraidingAndChannelReconciliationBridge` | $G_{21}$ and Klein $\mathrm{PSL}(2,7)$ countermodels certified division-freely; classical-split octonion braiding fails Yang–Baxter by $\delta h^2(\tau_1-\tau_2) \neq 0$ while Jimbo $U_q(\mathfrak{sl}_3)$ passes; real ordered ring collapses the 6-braiding Feng–Rowell–Ming orbit onto `N32`; Ocneanu–Jones antisymmetriser ladder gives exact $z_2$/$z_3$/$z_5$ cutoffs & `N44` triality closure. | Irreducible colour two-strand chirality Reading on $W \otimes W$ (and colour-vs-two-row channel reconciliation premise). | **10 (Deepest axiomatic datum)** |

---

## 3. Complete `F`-Table Classification (`F1..F30`, `F17` Unused)

### 3.1 Bucket 1 — RETIRED on `main` (`17` rows)

| ID | Closure Mechanism / Lean Certification | Status |
|---|---|---|
| **`F5`** | Custodial $\mathrm{SO}(3)_V$ bosonic admissibility uniquely selects $c = 1, t_F = [2]_q^2 = 4 + h^2$ (`ElectroweakF1F4F5CustodialBridge`); Hoefsmit single-generator collapse no-go $s_{\mathrm{Hecke}} > 1/2 > 3/8$ & exact `571`-cleared two-stage LR inversion proved in `#19217`. *(Note: continuous scale-identification law stays explicitly tracked under `F2`/`F6`.)* | **RETIRED** |
| **`F8`** | Single joint 5D volume form $\Lambda^5(V \oplus W^*) \cong \mathbf{1}$ locks $a_{\mathbf{5}} = 3/4$ & Split-Levi Branch 2; merged into `N34`. | **RETIRED** |
| **`F11`** | Premise B ($g\,\overline{g} = [3]_q^2 = c_{10}$) derived from $C^*$-Hermiticity of $M(g, \overline{g})$ + `N32` (`F11PremiseBBarEvenYukawaBridge`, `#19208`, `360.9σ`/`156.6σ` exclusion of bar-broken arms); Premise A audited in `#19220`. | **RETIRED** *(conditional on Premise B physical Reading)* |
| **`F12`** | Trace-preserving centre conditional expectation $E_Z$ uniqueness; merged into `N26` + retired `N23`. | **RETIRED** |
| **`F13`** | Wilsonian $D \le 4$ cut + vertex-graph strand bound $N \le 12$; derived from `N64`/`N26`/`N34`. | **RETIRED** |
| **`F14`** | Gravity cell $S_{\mathrm{cell}} = (q-1)^2/q^3$ & Planck clock dilation; merged into `N64` + `N28`. | **RETIRED** |
| **`F18`** | **Retired on flat $d \le 4$** ($N_H = 1$ uniquely forced by Weinberg triangle $T = -1320(N_H - 1)$); exact tree/1-loop UV $d = 6$ Warsaw matching proved (`F18UVDimensionSixMicroscopicMatching`, `N12WZCarrierMassAndF18CurvedQBridge`, `#19219` neutral knot kernel). *(Non-perturbative curved-$q(x)$ & multi-loop finite thresholds remain open UV research.)* | **RETIRED (flat $d \le 4$)** |
| **`F19`** | Pati–Salam geometric mean $2 k_{4C} = k_R = 14$ + E871 $256(q^2-1)^4 < 1$; merged into `F2`. | **RETIRED** |
| **`F20`** | Zero-fit Borromean 3-channel $SU(6)$ + $\Delta(1232)$ + Peierls–Yoccoz CM-recoil derives $\delta G_{\mathrm{MEC}}$. | **RETIRED** |
| **`F21`** | CP-odd neutral $A = h\cdot\mathbf{1}$ excluded algebraically on real $q > 1$. | **RETIRED** |
| **`F22`** | First-principles QOU Sakurai–$SU(3)$ VMD + SVZ duality + running-QCD dispersion (`0` hits in baseline). | **RETIRED (`0` hits)** |
| **`F23`** | All `13/13` external QCD lattice/PDF/form-factor inputs & CLN fits eliminated (`QOUKaonBagParameterBKAndLargeNcBridge`, `0` hits). | **RETIRED (`0` hits)** |
| **`F24`** | Replaced by internal QOU RMF + degenerate-electron + Wigner–Seitz crust EOS (`0` hits). | **RETIRED (`0` hits)** |
| **`F25`** | First-principles QOU Sakurai–Weinberg $(\rho, a_1)$ VMD + 3-loop GLS $\gamma W$-box (`0` hits). | **RETIRED (`0` hits)** |
| **`F28`** | Replaced by QOU Cloudy-Bag $(r_E^p, r_M^p, \mu_p)$ (`0` hits). | **RETIRED (`0` hits)** |
| **`F29`** | All `64 -> 0` continuum effective-theory bridges machine-checked across 19 Stage-`T2` Lean modules (`0` hits). | **RETIRED (`0` hits)** |
| **`F30`** | All `15 -> 0` external hadron-mass & AME $Q$-value inputs switched to pure-QOU $\mu_{\mathrm{QOU}}$ (`0` hits). | **RETIRED (`0` hits)** |

### 3.2 Algebraically Complete Structural Readings (`2` rows)
- **`F15` (Yukawa chirality sandwich $\Pi_L \sigma_1^8 \Pi_R$)** & **`F16` (Covariant-derivative Jucys–Murphy element $J_2 - 1$):** Algebraically complete on $H_3(q)$ and Bring's $H_5(q)$ (`F15F16BringH5YukawaAndJucysMurphyUniqueness.lean`) and locked directly to `F11`, `N5`, and `N64`; only the physical operator-dictionary Reading remains.

### 3.3 Bucket 2 — PROVED READY TO RETIRE / MERGE (Awaiting Owner Ruling: `3` rows)

| ID | Candidate Action | Machine-Checked Basis | Exact Residual Premise |
|---|---|---|---|
| **`F2`** | **Merge into `N70`** (retire independent exponent) | `F2F6BringCeilingAndDoubletSeesaw.lean` + `#19222` (`F2LRRungUniquenessAndScaleIdBridge.lean`): exhaustive $k_R \in \{1..20\}$ classification proves **`k_R = 14, k_4C = 7` is the UNIQUE survivor** under BOTH pure-substrate (`N70` ceiling $0 < D_{2k} \iff k \le 7$ + `F19` even parity) AND parity-free 2-loop Machacek–Vaughn phenomenology (`k_R \le 8` Landau pole; `k_R \le 12` fails Davidson–Ibarra + E871; `k_R = 13` is `+41σ` $\alpha_s$; `k_R = 15` is excluded `5.5×–8.9×` by Super-K 2020; `k_R \ge 16` crosses `N70` pole wall; `k_R = 14` uniquely straddles PDG 2024 $\alpha_s$ between 1L `0.1124` and 2L `0.1243`, midpoint `13.997`). | `F2LRRungAndScaleIdPremise`: identifying the Sweedler step count with `N70`'s Bring index (and Part B honestly proves NO integer UV rung $k_U$ satisfies $(65\cdot 14 + 44 k_U)\Delta L_S = 109 t_F$: $M_U$ is fixed dynamically by coupling intersection). |
| **`F3`** | **Merge into `N18` / `N34`** | `F3BringDoubletMeanSelection.lean` + `F3F6N70SeesawMediatorAndSpectrumBridge.lean`: integer prefactor $4 = [2]_1^2 = \dim(\Phi)$ derived; $k = -1$ (`[2]_q^2 r_inv = 16 h^2`) uniquely selected under `F3LadderWellPosednessPremise`, locking directly to `d = 5` double-seesaw NO/IO neutrino spectrum & `F5` ($16 h^2 = 16(t_F - 4)$). | Single $\tau_\Phi$-readout / `F3LadderWellPosednessPremise`. |
| **`F1`** | **Merge single bit into `N32` + `F5`/`N12`** | `ElectroweakF1F4F5CustodialBridge.lean` + `F1F4SpectralActionAndPivotalFramingBridge.lean`: unified via $4 N_v^{\mathrm{tree}} = (t_F + [2]_q h)[4]_q[6]_q[8]_q$; Pivotal-Framing Parity Obstruction proves bar-even $n = 0$ is excluded at `>365,760σ` vs PDG $G_F$, narrowing `F1` to the single binary positive chiral framing bit $n = +1$ ($S_+ = 1 + q T$, locked to `N32`'s $q > 1$). | Single chiral ribbon-framing bit $n = +1$ (`F1` tree-level VEV fixed-point Reading). |

### 3.4 Bucket 3 — NARROWED TO 1 FINITE DISCRETE BIT / PRE-REGISTERED EXPERIMENTAL FALSIFIER (`2` rows)

| ID | Continuous Free Params | Remaining Discrete Bit | Experimental Falsifier | Lean Certification |
|---|---:|---|---|---|
| **`F9` (CKM)** | **0** *(down from 4)* | Single binary ribbon-dressing bit: `(0,0,1,0)` vs `(1,1,1,0)` (`14/16` subsets excluded) | Precision CKM $|V_{ub}|/|V_{cb}|$ & $\gamma$ (`Belle II` / `LHCb` Upgrade II) + axion-free Strong-CP bar-parity protection ($\bar\theta_{\mathrm{tree}} = 0$) | `F9F10SkewCayleyAndOctantSymmetryBridge.lean` + `#19221` |
| **`F10` (PMNS)** | **0** | Single $\theta_{23}$ octant binary pair ($\sin^2\theta_{23}^+ + \sin^2\theta_{23}^- = 1$; `N32` sheet sign already retired) | **DUNE & Hyper-Kamiokande** $\theta_{23}$ octant & $\delta_{CP}$ measurement | `F9F10SkewCayleyAndOctantSymmetryBridge.lean` |

### 3.5 Bucket 4 — IRREDUCIBLE DYNAMICAL / UV / EXTERNAL ROOTS (`5` rows, Ranked by Remaining Tractability)

| Rank | ID | Status | What Is Already Proved | Exact Remaining Open Core |
|---:|---|---|---|---|
| **1** | **`F6`** | Open (narrowed) | 2-loop Machacek–Vaughn running **excludes `(1,1,0,1)` triplet $\Delta_R$ by `5.16×–8.38×` vs Super-K**, uniquely leaving `(1,1,1,0)` doublet $\chi_R$ (`522.2×` longer $\tau_p$); `k_med = 15` is the unique `N70` pole-safe `d = 5` mediator rung above `k_R = 14` (`F3F6N70SeesawMediatorAndSpectrumBridge`). | UV unified coupling $\alpha_U^{-1}$ (fixed dynamically by $g_1=g_2=g_3$ intersection, not an integer Sweedler rung per `#19222`) and microscopic $d = 5$ Majorana mediator coupling $c_5$. |
| **2** | **`F7`** | Open (narrowed) | All-rung/all-mode `N70` lock ($D_{-1} = q^{-2}$), reciprocal pole partition of unity, Schwinger Bose–Einstein propagator identity, exact `64 π² = (4π)² g_Bring` genus-4 prefactor anatomy, cubic root uniqueness, and 3-loop sub-ppb stability (`F7TwoLoopEffectiveActionAndPrefactorBridge`). | First-principles analytic derivation of the exact `1/(64 π²)` 2-loop Bloch–Schwinger effective-action coefficient from Bring's genus-4 surface $\Sigma_4$. |
| **3** | **`F4`** | Open (narrowed) | Unified with `F1`/`F5`/`N12`; exact $72 \lambda_{\mathrm{Pl}} = [3]_q^2$ & repulsive-portal copositivity dichotomy ($\lambda_{HS} > 0$ forced at $M_R \ge \Lambda_{\mathrm{inst}}$); Connes–Chamseddine spectral-action separation proved (`F1F4SpectralActionAndPivotalFramingBridge`). | First-principles derivation of the tree-level Plancherel quartic identification $\lambda_{\mathrm{Pl}} = [3]_q^2 / 72$ (vs standard spectral-action Yukawa ratios). |
| **4** | **`F26`** | External input (`11` probes) | `13 -> 11` drained; Fefferman null-fibre obstruction, permanent Palatini–Planck hierarchy, and 7-action instanton obstructions proved (`F26GravitationalCouplingFeffermanBridge`, `F26N28PalatiniFeffermanHierarchyBridge`, `N28FourDPalatiniAndF26InstantonBridge`). | Irreducible gravitational scale input $G_N$ (requires a quantum-gravity derivation of $M_{\mathrm{Pl}} / m_e$ beyond `N28` classical soldering). |
| **5** | **`F27`** | External input (`2` probes) | All empirical cosmology fits (`Bryan–Norman`, `Hu–Sugiyama`, `RECFAST`) eliminated; exact epoch-free vs cosmic-clock separation proved (`F27CosmicEpochSeparationBridge`). | Irreducible Friedmann cosmic-clock epoch boundary $(T_{\mathrm{CMB},0}, H_0)$ — a contingent initial/age condition of our cosmic epoch, not a microphysical constant. |

---

## 4. Recommended Next Owner Actions (Zero Fake Retirements)

1. **Owner Ruling Candidate Batch (3 `F`-rows ready for merge/retire review):** `F2` (merge into `N70`), `F3` (merge into `N18`/`N34`), and `F1` (merge binary framing bit into `N32` + `F5`).
2. **Pre-Registered Experimental Predictions (2 `F`-rows):** Freeze `F9` (`(0,0,1,0)` vs `(1,1,1,0)`) and `F10` ($\theta_{23}$ octant mirror pair) as clean zero-continuous-parameter falsifiers for Belle II / LHCb Upgrade II and DUNE / Hyper-K.
3. **Focused Deep-Theory Frontier (3 remaining dynamical `F`-atoms + 6 top-level `N`-roots):**
   - `F7`: analytic derivation of `1/(64 π²)` on Bring's genus-4 surface $\Sigma_4$;
   - `F4`: microscopic origin of $\lambda_{\mathrm{Pl}} = [3]_q^2 / 72$ beyond spectral-action Yukawa traces;
   - `N32`: decide whether CPT mass equality is promoted to an explicit axiom (which would immediately retire `N32` + `F1`'s framing bit).
