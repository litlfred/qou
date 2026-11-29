# Scorecard Gap Audit & Formal Reduction: `v_weak` (`qou-vewd`) and `m_{K^\pm}/m_{\pi^\pm}` (`qou-mkdv`)

**Date:** 2026-11-28  
**Beans:** `qou-vewd`, `qou-mkdv` (related: `qou-vhm1`, `qou-mk34`, `qou-mkem`, `qou-99qc`, `qou-ukqh`)  
**Pin & Anti-Fit Discipline:** Strictly proton-pinned $q_0 = q_{\mathrm{at}}(95) = 1.10997858275138080759\ldots$ (`q0Anchor = "proton"`, `physical_proton` in `computations/q0_anchor_manifest.json`; muon pin on hold per owner ruling `2026-11-28`), `80`-dps `mpmath` (`WORK_DPS = 95`, `0 float64`), **strictly zero fitting and zero target-peeking**.

---

## 1. Executive Verdicts for `ACCURACY.md`

| Scorecard Row | Prediction (`q_0` proton) | Residual vs Experiment | Previous Surface | New Formalized Surface (`0 sorry`) | Honest `ACCURACY.md` Status |
|---|---:|---:|---|---|---|
| **$v_{\mathrm{weak}}$** (`Table 3.4a`) | `246.219644 GeV` ($N_v = 262.418169$) | `-29.37 ppb` (`-0.11σ` vs CODATA $G_F$) | `2` premises (`BringZeroModeScaleIdentification` + `ElectroweakDressingFactor` $k=1$) | **`1` single geometric premise** (`BringZeroModeScaleIdentification`): `ElectroweakDressingFactor` ($D = [2]_q/2 = (4 p_+ p_-)^{-1/2}$) discharged from `OqSU2HaarYukawaAndPodlesHiggs`, and all $\pi$ factors reduced to `GmPeriod.gm_period` ($\oint_{|z|=1} dz/z = 2\pi i$) | **Stays `Conditional`** (physical scale-identification bridge still required) |
| **$m_{K^\pm} / m_{\pi^\pm}$** & **$m_{K^\pm}$** (`Table 3.1a`) | `3.537118621` (`493.677025 MeV`) | `+51.428 ppb` (`+0.0020σ`, `0.20×` of `100×` target) | Scan-selected `(3,4)` pair + chosen EM addend (`MesonKaonPionGMOREmBridgeClass`) | **Scope-(b) `V_3 \hookrightarrow V_4` Schur exclusion proved** (`no_schur3_v4_over_v3_eq_3x4`) + unique degree-`3` $V_2 \otimes \operatorname{Sym}_q^2 W_3^*$ theorem + factored **2-gate** `§3b-cond` bridge (`KaonPionStrongCoreChannelGate` $\times$ `KaonPionPlanckWorldlineUvGate`) | **Stays `Selected`** (neither gate is forced without target-peeking) |

---

## 2. Part I — `qou-vewd`: Discharging `ElectroweakDressingFactor` & Reducing `v_weak` to One Premise

### 2.1 Lean 4 Modules (`0 sorry`, Standard Axioms Only, Ratchets Clean)
1. [`folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakConditionalDischarge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakConditionalDischarge.lean) (§7, `0` `[Field]`/`field_simp`, `0` transcendental tokens):
   - **`oqsu2_haar_discharges_ew_dressing_commRing` (`[CommRing R]`):** Composes `OqSU2HaarYukawaAndPodlesHiggs.haar_eq_jimbo_yukawa_weights_and_variance` (`#10022`) and `podlesProj_idem_and_resid` to prove over any commutative ring $R$ that Woronowicz's normalized Haar state $h : \mathcal{O}_q(\mathrm{SU}(2)) \to R$ satisfies
     $$[2]_q^2 \, h(\delta\alpha)\,h(\alpha\delta) = 1, \qquad (2 N_v^{\mathrm{tree}}(q))^2 \, h(\delta\alpha)\,h(\alpha\delta) = (q\,[4]_q\,[6]_q\,[8]_q)^2,$$
     while `podlesProj q * podlesProj q = podlesProj q` certifies a single shared $\mathcal{O}_q(\mathrm{SU}(2))$ Higgs condensate across $\{W, Z, H\}$.
   - **`electroweakDressingFactor_iff_half_qInt2` & `electroweakDressingFactor_existsUnique`:** Defines `ElectroweakDressingFactor q D` ($D \ge 0 \wedge 4 D^2 q^2 = (1 + q^2)^2$, the normalized inverse KMS variance $D^2 = (4 p_+(q) p_-(q))^{-1}$ of $p_+(q_0) = 0.55198186$, $p_-(q_0) = 0.44801814$) and proves unconditionally for all $q > 1$ that $D = [2]_q / 2$ ($k = 1$, $D(q_0) = 1.00544843$) is its **unique** solution, with `ewBareCrossingComplexity q * D = ewDressedTreeComplexity q`.
   - **`BringZeroModeScaleIdentification` & `bringZeroModeScale_discharges_all_ew_classes`:** Reduces `MinimalElectroweakVevBridgeClass`, `EwVevReducedHypotheses`, `EwVevHypotheses`, and `ElectroweakVevFixedPointClass` to the single premise `BringZeroModeScaleIdentification q Nv` (paired with non-vacuity witness `trivialModelBringZeroModeScale`).
2. [`folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/ElectroweakGmPeriodZeroModeScaleReal.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/ElectroweakGmPeriodZeroModeScaleReal.lean) (wired into `QOU.lean`):
   - **`gm_residue_unit` & `ew_transcendentals_from_gmPeriod_and_bringMap`:** Proves $\oint_{|z|=1} \frac{dz}{2\pi i z} = 1$, $\Pi_{\mathbb{G}_m} := \Vert \oint_{|z|=1} z^{-1}\,dz \Vert = 2\pi$, $\mathrm{Area}(\Sigma_4) = (-\chi(\Sigma_4))\,\Pi_{\mathbb{G}_m} = 6 \cdot 2\pi$, $\mathrm{ewBringZeroMode} = \frac{2\,\mathrm{ewSeifertSum}}{(-\chi(\Sigma_4))\,\Pi_{\mathbb{G}_m}} = \frac{2}{\Pi_{\mathbb{G}_m}}$, and $\mathrm{ewHabiroNorm}(q) = \frac{[2]_q}{(b_1(\Sigma_4)/2)\,\Pi_{\mathbb{G}_m}}$ (identifying `GmPeriod.inv_eight_pi_eq`'s factor $1/4$ with $1 / g(\Sigma_4) = 2 / b_1(\Sigma_4)$).
   - **Why `BringZeroModeScaleIdentification` stays conditional:** `GmPeriod.gm_period` eliminates every independent transcendental constant in `BringZeroModeScaleIdentification` (`bringZeroModeScale_iff_gmPeriod_equation`), but `∮ dz/(2πi z) = 1` is an identity of complex analysis and does **not** prove the physical coupling law that $N_v = v_{\mathrm{weak}}/m_p$ satisfies the additive self-consistent Bring–Schwinger fixed point (`su2_coupling_not_selfConsistent`). Thus $v_{\mathrm{weak}}$ remains **`Conditional`** on this single geometric premise.

---

## 3. Part II — `qou-mkdv`: Does $H_3(q_0) \hookrightarrow H_4(q_0)$ or Eightfold-Way Uniquely Force `(3, 4)` and `1 + \ln(1 + \hbar_q)`?

### 3.1 Lean 4 Modules (`0 sorry`, Standard Axioms Only, Ratchets Clean)
1. [`folio/quantum-observable-universe/lean/QOU/EightfoldWay/MesonH4StrandPairAndUvGate.lean`](../../folio/quantum-observable-universe/lean/QOU/EightfoldWay/MesonH4StrandPairAndUvGate.lean) (`[CommRing R]` / `ℕ` / `ℚ`, `0` `[Field]`/`field_simp`, `0` transcendental tokens; wired into `QOU.lean`):
   - **`qFactU_four_eq_two_mul_3x4` & `stiefel_h4_vs_h3_ne_3x4_at_two`:** In 4-strand flavoured $H_4(q)$ (Annex A `#10019`), ordered 2-strand meson frames have quantum Stiefel index $[4]_q! / [2]_q! = [3]_q [4]_q$ (`12` at $q = 1$). However, the symmetric 3-strand index in $H_3(q)$ is $[3]_q! / [1]_q! = [2]_q [3]_q$ (`6` at $q = 1$), so the symmetric $H_4$-to-$H_3$ frame ratio is $[4]_q / [2]_q \to 2 \neq 12$ (`17/5 \neq 1785/32` at $q = 2$; $\sqrt{[4]_{q_0}/[2]_{q_0}} = 1.42958 \neq 3.53712$). Obtaining $[3]_q [4]_q$ requires normalizing $H_4 / H_2$ against a trivial unit baseline `1` rather than $H_3 / H_1$.
   - **`schur3_v4_over_v3_classical_twelve_iff` & `no_schur3_v4_over_v3_eq_3x4` (Infinite-Family Scope-(b) Exclusion):** For **every** 3-row Young diagram $\lambda = (\lambda_1 \ge \lambda_2 \ge \lambda_3 \ge 0) \in \mathbb{N}^3$, the quantum Weyl hook-content ratio $\dim_q S^\lambda(V_4) / \dim_q S^\lambda(V_3)$ between 4-strand $V_4$ and 3-strand $V_3$ telescopes to $\frac{[\lambda_1+3]_q [\lambda_2+2]_q [\lambda_3+1]_q}{[3]_q [2]_q}$. Exactly **8** partitions give classical ratio $12$ at $q = 1$ (`(33,0,0)`, `(21,1,0)`, `(15,2,0)`, `(9,4,0)`, `(6,6,0)`, `(9,1,1)`, `(6,2,1)`, `(3,2,2)`), and **all 8 fail at $q = 2$** (`no_schur3_v4_over_v3_eq_3x4`), proving **no** 3-row Schur functor produces $[3]_q [4]_q$ from the `(3, 4)` strand embedding $V_3 \hookrightarrow V_4$. Moreover, in Annex A `#10019`'s 12 Reading-3-passing $H_4(q_0)$ flavoured $\gamma\gamma$ words, $\operatorname{tr}_M^{(4)}(W) / \operatorname{tr}_M^{(3)}(\pi^\pm) \in [0.8814, 0.9156] \approx O(1)$.
   - **`unique_min_degree_twelve_channel`:** Once classical multiplicity `12` is posited in `FlavouredQuantumObservableUniverse` ($F = V_2 \oplus W_3^*$), $V_2 \otimes \operatorname{Sym}_q^2 W_3^*$ (`(n,a,b) = (2,0,2)`) is proved to be the **unique** isotype occurring at minimal tensor degree $k = 3$ in $(V_2 \oplus W_3^*)^{\otimes k}$ (`k = 3` vs `4, 5, 5, 11` on the other four solutions).
   - **`reeb_sub_planck_uv_eq_habiro_norm` (`[CommRing R]`):** Proves that $1 + \hbar_q = 2 - q^{-1}$ is $1 + \operatorname{tr}_{\mathrm{asym}}(T_i)$ for the asymmetric Hecke eigenvalues $(1, -q^{-1})$, and that the exact difference between the multiplicative Reeb UV endpoint $q$ and the additive Planck UV endpoint $1 + \hbar_q$ is Habiro's cyclotomic norm $q - (1 + \hbar_q) = q \hbar_q^2 = [2]_q - 2$.
2. [`folio/quantum-observable-universe/lean/QOU/Transcendental/EightfoldWay/MesonTwoGateConditionalBridgeReal.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/EightfoldWay/MesonTwoGateConditionalBridgeReal.lean) (wired into `QOU.lean`, together with wiring `MesonKaonPionSchwingerBridge`):
   - Factors `MesonKaonPionGMOREmBridgeClass` (`twoGates_iff_mesonBridgeClass`, `trivialModelTwoGates`) into:
     1. **`KaonPionStrongCoreChannelGate`**: selects $R_{\mathrm{strong}} = [3]_q [4]_q$ against unit pion baseline `1`;
     2. **`KaonPionPlanckWorldlineUvGate`**: selects the unit pion-scale additive worldline term $+(\alpha_{\mathrm{EM}}/\pi)(1 + \ln(1 + \hbar_q))$ (`multiplicative_vs_pion_scale_em_gap`).

### 3.2 80-dps Proton-Pinned Alternative Matrix (`computations/probes/scorecard_vewd_mk_mpi_audit_probe.py`)

| Formula Variant ($q_0$ proton, Form-B $\alpha_{\mathrm{EM}}$) | Predicted $m_K / m_\pi$ | Rel. Error vs PDG `3.537118439` | Vs `100×` Target (`263.65 ppb`) | Status |
|---|---:|---:|---|---|
| Strong core only ($\sqrt{[3]_{q_0}[4]_{q_0}}$) | `3.536759232700` | `-101,553.36 ppb` | Misses `385.2×` | Unforced Gate 1 alone |
| Symmetric $H_4/H_3$ Stiefel frame ratio ($\sqrt{[4]_{q_0}/[2]_{q_0}}$) | `1.429582509665` | `-59.58%` | Excluded | Symmetric `(3,4)` ratio fails |
| Annex A `#10019` $H_4(q_0)$ $\gamma\gamma$ word traces / $\operatorname{tr}_M(\pi^\pm)$ | `0.8814 – 0.9156` | `-75.1% to -74.1%` | Excluded | Bare $H_4/H_3$ traces $\approx O(1)$ |
| IR Schwinger e-fold $[e^{-1}, 1]$ only ($F_{\mathrm{EM}} = 1$) | `3.537087599927` | `-8,718.68 ppb` | Misses `33.1×` | Missing UV excursion |
| **Additive Planck UV $[e^{-1}, 1 + \hbar_{q_0}]$ (shipped)** | **`3.537118620853`** | **`+51.428 ppb`** (`+0.0020σ`) | **Meets (`0.195×`)** | **Gate 1 + Gate 2 (`Selected`)** |
| Multiplicative Reeb UV $[e^{-1}, q_0]$ ($1 + \ln q_0$) | `3.537121860243` | `+967.255 ppb` (`+0.0367σ`) | Misses `3.67×` (`< 0.04σ`) | Unresolved 1-bit UV gate |
| $R_{\mathrm{strong}}$-multiplicative scale $\sqrt{R_0(1 + \frac{\alpha}{\pi}F_{\mathrm{EM}})}$ | `3.541070894964` | `+1,117,423 ppb` (`+0.112%`) | Misses `4,238×` | Excluded if pion-scale not assumed |

**Conclusion:** Promoting `m_{K^\pm}/m_{\pi^\pm}` from `Selected` to `Conditional` or `Derived` without first deriving `KaonPionStrongCoreChannelGate` and `KaonPionPlanckWorldlineUvGate` from the meson braid/worldline construction would violate `STRICT NO FITTING`. Both `mk_over_mpi` and `m_k` therefore remain **`Selected`** in `ACCURACY.md`, now backed by exact scope-(b) `V_3 \hookrightarrow V_4` Schur exclusion and the factored 2-gate `§3b-cond` formalization.
