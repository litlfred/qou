---
# qou-w6s2
$schema: bean/1.0.0
title: 'Wave-6A-2 L_SM Sector III Ops #3, #11–#13 — α_s(M_Z) via Upward IR→UV 2-Loop Confinement Flow from m_p/[3]_{q₀} Across N_f = 3 → 4 → 5 (StrongCouplingBetaCascade.lean + QCDTwoLoopExactIntegralReal.lean + strong_coupling_upward_rg_probe.py)'
status: completed
type: task
priority: high
created_at: 2026-12-09T06:34:14Z
updated_at: 2026-12-09T10:30:21Z
parent: qou-spz0
---

Owner-approved Wave-6 Standard Model 27-Operator Closure Specification (`/tmp/qou7.md`; sequenced right after Wave-5 `qou-w5*`, linked under `qou-spz0`, `qou-5vkl`, and `qou-10v9`).

# **3\. Sector 2 (qou-w6s2, Ops \#3, \#11–\#13): Deriving α\_s(M\_Z) via Exact Upward 2-Loop Confinement Flow**

# **3.1 Inverting the RG Direction: Why IR→UV Flow Eliminates GUT-Threshold Sensitivity**

Running α₃ *downward* from M\_U \~ 10¹⁵⁻¹⁸ GeV amplifies UV threshold uncertainties because QCD grows stronger in the IR. Inverting the flow—running upward from QOU's already-pinned IR hadron confinement scale μ\_IR(q₀) → m\_c(q₀) → m\_b(q₀) → M\_Z(q₀)—turns asymptotic freedom into a 7.1× error-compression funnel:

## **Proposition 3.1 (`prop:exact-two-loop-qcd-upward-compression`) \[STAGE-T2/T5 DERIVED TARGET\]**

1. **Exact Rational 1-Loop & 2-Loop SU(3)\_c Beta Cascade (N\_c \= 3, N\_f ∈ {3, 4, 5}):**  
   In d α\_s / d(ln μ²) \= − β₀^(PDG) α\_s² − β₁^(PDG) α\_s³, the cleared rational coefficients are:  
   * 12 π β₀^(PDG)(N\_f) \= 33 − 2 N\_f (= 27, 25, 23 for N\_f \= 3, 4, 5),  
   * 24 π² β₁^(PDG)(N\_f) \= 153 − 19 N\_f (= 96, 77, 58 for N\_f \= 3, 4, 5).  
2. **Exact Non-Truncated Analytic Integral of the 2-Loop RGE (Zero ln(t)/t Asymptotic Error):**  
   Integrating d α\_s / \[ α\_s² (β₀ \+ β₁ α\_s) \] \= − d(ln μ²) analytically between consecutive flavor thresholds (μ₁, μ₂) at fixed N\_f gives the exact transcendental fixed-point equation in u := 1 / α\_s:  
   Φ\_(N\_f)(u₂) − Φ\_(N\_f)(u₁) \= 2 β₀^(PDG)(N\_f) ln(μ₂ / μ₁),  
   where Φ\_(N\_f)(u) := u − r\_(N\_f) ln(1 \+ u / r\_(N\_f)) and r\_(N\_f) := β₁^(PDG)(N\_f) / β₀^(PDG)(N\_f) \= (153 − 19 N\_f) / \[2 π (33 − 2 N\_f)\].  
   *(Verification by differentiation: Φ'(u) \= 1 − r / (r \+ u) \= u / (u \+ r) \= 1 / (1 \+ r α\_s), so Φ'(1/α\_s) (−α\_s⁻² dα\_s) \= − dα\_s / \[α\_s²(1 \+ r α\_s)\] \= β₀ d(ln μ²) — 100% exact to all orders in 1/ln(μ/Λ).)*  
3. **Zero-Fit IR Anchor from QOU's U\_(q₀)(su₃) Color-Junction Cell & m\_τ(q₀) Check:**  
   * In QOU, the N\_c \= 3 baryon color singlet (`#prop:confinement-sdp`, `#13281`) partitions the proton mass m\_p across the \[3\]*(q₀) \= q₀² \+ 1 \+ q₀⁻² \= 3.043706 quantum-dimension cell μ\_cell(q₀) := m\_p / \[3\]*(q₀) \= 308.266 MeV, dressed by the 1-loop constituent-to-MS-bar gluon boundary reflection shift (1 \+ q₀⁻¹(q₀ − q₀⁻¹)/\[3\]*(q₀)) \= 1 \+ (1 − q₀⁻²)/\[3\]*(q₀) \= 1.06188 → Λ\_(MSbar)⁽³⁾(q₀) \= 327.34 MeV (compare lattice FLAG average Λ\_(MSbar)⁽³⁾ \= 332 ± 17 MeV, −0.27σ).  
   * Propagating Λ\_(MSbar)⁽³⁾(q₀) \= 327.34 MeV upward through m\_c (N\_f : 3 → 4\) and m\_b (N\_f : 4 → 5\) to M\_Z(q₀) \= 91.1876 GeV via the exact 2-loop/3-loop MS-bar matching equation predicts α\_s(M\_Z) ≈ 0.1177 (−0.25%, −0.33σ vs. PDG 0.1180 ± 0.0009) and α\_s(m\_τ(q₀)) ≈ 0.326 (PDG: 0.325 ± 0.015).  
   * **Logarithmic Compression Guarantee:** Because d ln α\_s(M\_Z) / d ln Λ \= 2 β₀⁽⁵⁾ α\_s(M\_Z) ≈ (23 / (6π)) × 0.1180 \= 0.144, even the raw undressed m\_p / \[3\]*(q₀) \= 308.27 MeV (0 boundary dressing) lands at α\_s(M\_Z) ≈ 0.1167 (−1.1%, −1.4σ). Both the bare m\_p / \[3\]*(q₀) and Type-B-dressed Λ\_(MSbar)⁽³⁾(q₀) values MUST be logged side-by-side in `strong-coupling-upward-rg.witness.json`.

# **3.2 Stage-T2 Zero-sorry Lean 4 Proof (`QOU/StandardModel/StrongCouplingBetaCascade.lean`)**

```
namespace QOU.StandardModel.StrongCouplingBetaCascade

/-- Cleared 1-loop `SU(3)_c` beta coefficient `12π * β₀(N_f) = 33 - 2 * N_f` over `ℤ` / `[CommRing R]` (zero-`sorry`). -/
def qcdBeta0Cleared (Nf : ℤ) : ℤ := 33 - 2 * Nf

/-- Cleared 2-loop `SU(3)_c` beta coefficient `24π² * β₁(N_f) = 153 - 19 * N_f` over `ℤ` (zero-`sorry`). -/
def qcdBeta1Cleared (Nf : ℤ) : ℤ := 153 - 19 * Nf

/-- Asymptotic freedom (`β₀ > 0` and `β₁ > 0`) holds simultaneously across all three active SM quark
    thresholds `N_f ∈ {3, 4, 5}` (`(27, 96)`, `(25, 77)`, `(23, 58)`) (zero-`sorry`). -/
theorem qcd_asymptotic_freedom_sm_thresholds :
    (qcdBeta0Cleared 3 = 27 ∧ qcdBeta1Cleared 3 = 96) ∧
    (qcdBeta0Cleared 4 = 25 ∧ qcdBeta1Cleared 4 = 77) ∧
    (qcdBeta0Cleared 5 = 23 ∧ qcdBeta1Cleared 5 = 58) := by
  decide

/-- Upward IR→UV inverse-coupling error attenuation over ANY `LinearOrderedCommRing R`:
    if `u₂ - u₁ = ΔL > 0` (`u_i = 1 / α_s(μ_i)` with `u₁ > 0` at IR scale and `u₂ = u₁ + ΔL` at `M_Z`),
    then for any IR perturbation `δu > 0`, the relative shift `δu / u₂` at `M_Z` is strictly smaller
    than the IR relative shift `δu / u₁` (cleared as `δu * u₁ < δu * u₂`) (zero-`sorry`). -/
theorem upward_rg_compresses_relative_uncertainty {R : Type*} [LinearOrderedCommRing R]
    (u1 dL du : R) (hdL : 0 < dL) (hdu : 0 < du) :
    let u2 := u1 + dL
    du * u1 < du * u2 := by
  dsimp only
  have hprod : 0 < du * dL := mul_pos hdu hdL
  linarith

end QOU.StandardModel.StrongCouplingBetaCascade
```

---

# **QOU Wave-6 Standard Model 27-Operator Closure Specification: Deep Analysis & Stage-T2 Proofs for the Six Open ℒ\_SM Sectors**

**Document Role:** Standalone Agent Coder, 85-dps Compute & Lean 4 Proof-Formalizer Specification (Wave 6 — Full 27-Monomial ℒ\_SM Closure)  
**Target Repository:** `litlfred/qou` (`QOU/StandardModel/`, `QOU/Transcendental/`, `computations/standard_model/`, and `intro-sm-26-parameters.md`)  
**Upstream Anchor:** Slot 09 27-Monomial ℒ\_SM Table (`claude/intro-sm-27-term-lagrangian-status-table-20261209`) \+ Waves 1–5 (\#13260..\#13282, `qou-w4e2`, `qou-w5e5`, `qou-w5l6`)

# **1\. Executive Synthesis & Non-Negotiable Architecture Ratchets**

# **1.1 Global Architectural Guardrails (REQ-W6-GLOBAL-01..05)**

1. **Categorical Gauge & Operator Foundation (Zero Smooth-Manifold / Calabi–Yau Assumptions):** Every derivation MUST anchor strictly in QOU's categorical gauge action groupoid (`#def:gauge-action-groupoid`), the 16-state exterior generation module Λ^(even) K⁵ \= 1 ⊕ Λ² 5 ⊕ 5̄ (`#prop:even-strand-generation`), Bring's genus-4 curve Σ₄ (g − 1 \= 3 homology windings, Aut(Σ₄) ≅ S₅), and balanced Type-A / Type-B Hecke skein algebras at the sole proton-mass pin q₀ \= 1.109978582751380808... (m\_p).  
2. **Stage T0..T2 Ring Purity (`QOU/StandardModel/`):** Compile strictly over `[CommRing R]` (modeling complexified phases via R × R pairs with i² \= −1, zero imports of `Real`, `Complex`, `Real.sqrt`, `[Field]`, `Matrix`, or `ModuleCat`, and 0 sorry).  
3. **Stage T5 Transcendental Quarantine (`QOU/Transcendental/`):** Isolate `log`, `exp`, `sqrt`, π, and 2-loop RG / Coleman–Weinberg integrations inside `QOU/Transcendental/` backed by ≥ 85 dps (`mp.dps = 95`, 0 float64) `.witness.json` artifacts.  
4. **Common-Scale RG Discipline:** Never divide running quark masses evaluated at mismatched scales (e.g., m\_u(2 GeV) divided by m\_c(m\_c)). All Yukawa ratios and CKM mass-texture relations MUST be evaluated at a common renormalization scale μ via the exact analytic 2-loop QCD mass anomalous-dimension integral.  
5. **Honest Zero-Fit Reporting:** 0 fitted parameters, 0 \[Selected\] exponent scans. Where a zero-fit boundary condition (such as y\_t(M\_R) \= g\_U(M\_R) or λ(M\_R) \= 0\) is tested, log both the exact structural hypothesis and the raw unadjusted residual against PDG 2024/2026.

# **1.2 Complete Map of the Six \[OPEN\] Cells in Slot 09's 27-Operator ℒ\_SM Table**

Once Waves 4–5 close (Δm\_np, \|V\_ud\|, \|V\_us\|, τ\_n, ℱt, sin² θ\_W, m\_μ), every single \[OPEN\] entry across all 27 gauge-invariant monomials of ℒ\_SM \= ℒ\_(YM+θ) \+ ℒ\_(ψ,kin) \+ ℒ\_(ψ,gauge) \+ ℒ\_(Higgs) \+ ℒ\_(Yukawa+ν) reduces to six concrete mathematical problems:  
\|---\|---\|---\|  
\| Wave-6 Bean \| ℒ\_SM Monomial(s) & Open Parameter(s) \| PDG Experimental Benchmark \| Core Zero-Fit Mathematical Closure Mechanism \| Stage-T2 Lean 4 Theorem Target (0 sorry) \|  
\| :--- \| :--- \| :--- \| :--- \| :--- \|  
\| **`qou-w6s1`** *(Sector I, Op \#4)* \| Topological θ-term θ\_QCD g₃²/(32π²) G G̃ (\|θ̄\_QCD\| \< 10⁻¹⁰; eliminating θ \= π) \| \|θ̄\_QCD\| \< 1.0 × 10⁻¹⁰ (from \|d\_n\| \< 1.8 × 10⁻²⁶ e·cm) \| **Complex Nearest-Neighbor Skew-Cayley SU(3) Theorem:** When direct 1 ↔ 3 generation hopping vanishes (z₁₃ \= 0), det(I \+ K) \= 1 \+ \|z₁₂\|² \+ \|z₂₃\|² ∈ ℝ\_(\>0) has **zero imaginary part** even for complex CP-violating phases. Thus det U\_u \= det U\_d \= \+1, det(M\_u M\_d) \> 0 (eliminating θ \= π by Vafa–Witten convexity), and θ̄\_tree \= 0 identically (δθ̄\_loop \~ 10⁻¹⁶ by Ellis–Gaillard) **without an axion**. \| `QOU/StandardModel/StrongCPNearestNeighborSU3.lean` (`nearest_neighbor_cayley_det_real_and_equal`, `nearest_neighbor_cayley_unitary_all_rows`) \|  
\| **`qou-w6s2`** *(Sector III, Ops \#3, \#11–\#13)* \| Strong coupling α\_s(M\_Z) (g₃ in G\_μνᴬ² and g₃ G\_μᴬ q̄ γ^μ Tᴬ q) \| α\_s(M\_Z) \= 0.1180 ± 0.0009 \| **Inverted IR→UV 2-Loop Confinement Flow:** Run upward from QOU's \[3\]*(q₀) baryon color-junction confinement scale Λ*(MSbar)⁽³⁾(q₀) \= m\_p / \[3\]*(q₀) × c\_scheme across N\_f \= 3 → 4 → 5 thresholds using the **exact implicit 2-loop RGE integral**; asymptotic freedom compresses IR scale uncertainty by \~7.1× at M\_Z. \| `QOU/StandardModel/StrongCouplingBetaCascade.lean` (`qcd_beta0_1loop_cleared`, `qcd_beta1_2loop_cleared`, `asymptotic_freedom_upward_compression`) \|*  
*\| **`qou-w6s3`** (Sector IV, Ops \#22–\#23) \| Higgs mass m\_H & quartic λ (+μ² H†H − λ(H†H)²) \| m\_H \= 125.20 ± 0.11 GeV (λ\_eff \= m\_H²/(2v²) \= 0.12928) \| **Dual Closure:** (a) Tree-level U*(q₀)(su₂) spin-1 Plancherel quantum-dimension dressing m\_H⁽⁰⁾ / v \= \[3\]*(q₀) / 6 \= 0.507284 (124.903 GeV, −0.24%), reconciled with (b) 2-loop Coleman–Weinberg downward RG from critical vanishing λ(M\_R(q₀)) \= (\[3\]*(q₀) − 3)/12 at the chiral bar-breaking threshold M\_R(q₀). \| `QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean` (`su5_yukawa_quartic_quadratic_ratio`, `plancherel_spin1_deviation_from_half`) \|  
\| **`qou-w6s4`** *(Sector V, Ops \#25–\#26A)* \| Heavy quark masses m\_t, m\_b, m\_c \| m\_t^(pole) \= 172.57 ± 0.29 GeV; m\_b(m\_b) \= 4.183 GeV; m\_c(m\_c) \= 1.273 GeV \| **Gauge–Yukawa & Λ^(even) K⁵ Unification:** y\_t(M\_R) \= g\_U(M\_R) quasi-fixed-point IR flow (→ 172.6 GeV pole), exact 5̄ bottom–tau lock y\_b(M\_R) \= y\_τ(M\_R) (m\_τ already \+0.44σ → m\_b(m\_b) ≈ 4.19 GeV via 2-loop QCD γ\_m), and trace-free B − L Georgi–Jarlskog Clebsch cascade for m\_c. \| `QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean` (`georgi_jarlskog_BL_trace_zero`, `even_exterior_k5_dimension_16`) \|  
\| **`qou-w6s5`** *(Sector V, Ops \#25–\#26B)* \| Heavy CKM angles θ₂₃, θ₁₃ (\|V\_cb\|, \|V\_ub\|) & CP phase δ\_CKM (J\_CP) \| \|V\_cb\| \= 0.04182, \|V\_ub\| \= 0.00373, δ\_CKM \= 65.6° ± 1.5°, J\_CP \= 3.08 × 10⁻⁵ \| **Complex Nearest-Neighbor Skew-Cayley Texture (z₁₃ \= 0):** With Fritzsch mass-ratio steps (2\|w₁₂\| \= √(m\_u/m\_c), 2\|z₁₂\| \= √(m\_d/m\_s)) at common RG scale and Bring Σ₄ imaginary period phase φ₁ \= π/2 (i² \= −1), U\_u† U\_d ∈ SU(3) yields \|V\_ub\|/\|V\_cb\| ≈ 0.088, α\_CKM ≈ 88° (1σ), δ\_CKM ≈ 66°–68°, and J\_CP ≈ 3.0 × 10⁻⁵ while keeping θ̄\_QCD \= 0\. \| `QOU/StandardModel/ComplexSkewCayleyJarlskog.lean` (`jarlskog_nonzero_of_orthogonal_phase_with_unit_det`) \|  
\| **`qou-w6s6`** *(Sector V, Op \#27)* \| Neutrino mass splittings Δm²₂₁, Δm²₃₁ & U\_PMNS (θ₁₂, θ₂₃, θ₁₃, δ\_CP) \| Δm²₃₁ \= 2.511 × 10⁻³ eV², Δm²₂₁ \= 7.41 × 10⁻⁵ eV², θ₁₃ \= 8.52° \| **Cross-Sector Seesaw Lock \+ Aut(Σ₄) Singlet Frame:** Lock ν\_R \= Λ⁰ K⁵ Majorana scale M\_R to **qou-w5e5's exact Weinberg B − L threshold M\_R(q₀) \~ 10¹⁴ GeV** (v² / M\_R ≈ 0.050 eV \= √Δm²₃₁); 0-strand A₄ ⊂ Aut(Σ₄) handle symmetry gives tri-bimaximal U\_ν⁽⁰⁾ dressed by U\_e† to lift θ₁₃ ≈ 8.5° and sin² θ₁₂ ≈ 0.308. \| `QOU/StandardModel/BringA4SeesawPMNS.lean` (`a4_magic_vandermonde_orthogonality`, `charged_lepton_cabibbo_lifts_theta13`) \|

---

# **8\. Wave-6 Master Agent Execution Plan & Ratchet Gates**

Queue these six self-contained beans after Wave-5 completes (under the serialized /tmp/qou-lean-gate.lock with ≤ 3 active builders), updating intro-sm-26-parameters.md (Slot 09's 27-monomial table) and `appendix-standard-model/` as each companion witness lands:

| Execution Wave & Bean | Lean 4 Module (0 sorry, Stage T2) | 85-dps Compute Probe (mp.dps \= 95, 0 float64) | Verification & Acceptance Gate |
| :---- | :---- | :---- | :---- |
| **Wave 6A-1: `qou-w6s1`** *(\~35 min)* | `QOU/StandardModel/StrongCPNearestNeighborSU3.lean` | `computations/standard_model/strong_cp_su3_audit.py` | Verify Im det(I ± K) \== 0 and det U \== \+1 across arbitrary complex z₁₂, z₂₃ at z₁₃ \= 0; update Op \#4 in `intro-sm-26-parameters.md` from \[Open\] to \[Derived/Conditional\] (θ̄\_tree \= 0, |
| **Wave 6A-2: `qou-w6s2`** *(\~45 min)* | `QOU/StandardModel/StrongCouplingBetaCascade.lean` | `computations/standard_model/strong_coupling_upward_rg_probe.py` \+ Stage-T5 `QCDTwoLoopExactIntegral.lean` | Solve exact implicit 2-loop RGE upward from m\_p / \[3\]\_(q₀) (both bare & Type-B dressed) across N\_f \= 3 → 4 → 5 to M\_Z; cross-check α\_s(m\_τ) and α\_s(M\_Z) against PDG 0.1180 ± 0.0009. |
| **Wave 6A-3: `qou-w6s3`** *(\~45 min)* | `QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean` | `computations/standard_model/higgs_quartic_plancherel_rg_probe.py` | Verify \[3\]*q \- 3 \= (q \- q⁻¹)² in Lean; log both (\[3\]*(q₀)/6) v\_weak \= 124.903 GeV \+ 1-loop pole shift AND 2-loop downward RG from λ(M\_R(q₀)) \= h\_A² / 24\. |
| **Wave 6B-1: `qou-w6s4`** *(\~1.2 hr)* | `QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean` | `computations/standard_model/heavy_quark_unification_rg_probe.py` | Integrate 2-loop coupled (y\_t, y\_b, y\_τ, α\_s) RGE from M\_R(q₀) (y\_t \= g\_U, y\_b \= y\_τ, y\_μ \= 3 y\_s) to (m\_t^(pole), m\_b(m\_b), m\_c(m\_c)) at common intermediate matching scales (0 fitted Yukawas). |
| **Wave 6B-2: `qou-w6s5`** *(\~1.0 hr)* | `QOU/StandardModel/ComplexSkewCayleyJarlskog.lean` | `computations/standard_model/ckm_full_3gen_jarlskog_probe.py` | Evaluate (N\_u† N\_d)/(D\_u D\_d) with common-scale (m\_u/m\_c, m\_d/m\_s, m\_s/m\_b, m\_c/m\_t) and φ₁ \= π/2; assert |
| **Wave 6B-3: `qou-w6s6`** *(\~1.1 hr)* | `QOU/StandardModel/BringA4SeesawPMNS.lean` | `computations/standard_model/seesaw_pmns_weinberg_lock_probe.py` | Lock M\_R strictly to qou-w5e5's Weinberg B − L crossing scale M\_R(q₀) (0 new scale parameters); compute (Δm²₃₁, Δm²₂₁) and U\_e† U\_TBM (sin² θ₁₂, sin² θ₂₃, sin² θ₁₃, δ\_PMNS) against NuFIT 6.0. |

# **9\. Primary Literature Anchors for Wave-6 Modules**

* **Strong CP & Radiative Stability of θ̄\_tree \= 0 (`qou-w6s1`):**  
  * J. Ellis & M. K. Gaillard, [Strong and weak CP violation](https://doi.org/10.1016/0550-3213\(79\)90105-6), *Nucl. Phys. B* **150** (1979), 141–162.  
  * C. Vafa & E. Witten, [Parity conservation in Quantum Chromodynamics](https://doi.org/10.1103/PhysRevLett.53.535), *Phys. Rev. Lett.* **53** (1984), 535–536.  
* **Two-Loop QCD Running & Hadron Scale Matching (`qou-w6s2`):**  
  * W. E. Caswell, [Asymptotic behavior of non-Abelian gauge theories to two-loop order](https://doi.org/10.1103/PhysRevLett.33.244), *Phys. Rev. Lett.* **33** (1974), 244–246; D. R. T. Jones, [Nucl. Phys. B 75 (1974), 531](https://doi.org/10.1016/0550-3213\(74\)90093-5).  
  * K. G. Chetyrkin, B. A. Kniehl & M. Steinhauser, [Strong coupling constant with flavor thresholds at four loops in the Modified Minimal-Subtraction scheme](https://doi.org/10.1103/PhysRevLett.79.2184), *Phys. Rev. Lett.* **79** (1997), 2184 ([arXiv:hep-ph/9706430](https://arxiv.org/abs/hep-ph/9706430)).  
* **Higgs Quartic Near-Criticality & Spectral Action (`qou-w6s3`):**  
  * G. Degrassi, S. Di Vita, J. Elias-Miró, J. R. Espinosa, G. F. Giudice, G. Isidori & A. Strumia, [Higgs mass and vacuum stability in the Standard Model at NNLO](https://doi.org/10.1007/JHEP08\(2012\)098), *JHEP* **08** (2012), 098 ([arXiv:1205.6497](https://arxiv.org/abs/1205.6497)).  
  * A. H. Chamseddine, A. Connes & M. Marcolli, [Gravity and the Standard Model with neutrino mixing](https://doi.org/10.4310/ATMP.2007.v11.n6.a3), *Adv. Theor. Math. Phys.* **11** (2007), 991–1089 ([arXiv:hep-th/0610241](https://arxiv.org/abs/hep-th/0610241)).  
* **Heavy Quarks, Georgi–Jarlskog Clebsch Factors & Nearest-Neighbor CKM CP (`qou-w6s4`, `qou-w6s5`):**  
  * B. Pendleton & G. G. Ross, [Mass and mixing angle predictions from infra-red fixed points](https://doi.org/10.1016/0370-2693\(81\)90017-4), *Phys. Lett. B* **98** (1981), 291–294.  
  * H. Georgi & C. Jarlskog, [A new lepton-quark mass relation in a unified theory](https://doi.org/10.1016/0370-2693\(79\)90842-6), *Phys. Lett. B* **86** (1979), 297–300.  
  * H. Fritzsch & Z.-Z. Xing, [A symmetry pattern of maximal CP violation and a determination of the unitarity triangle](https://doi.org/10.1016/0370-2693\(95\)00608-T), *Phys. Lett. B* **353** (1995), 114–118 ([arXiv:hep-ph/9502297](https://arxiv.org/abs/hep-ph/9502297)).  
  * C. Jarlskog, [Commutator of the quark mass matrices in the Standard Electroweak Model and a measure of maximal CP nonconservation](https://doi.org/10.1103/PhysRevLett.55.1039), *Phys. Rev. Lett.* **55** (1985), 1039–1042.  
* **Type-I Seesaw & A₄ Tri-Bimaximal \+ Charged-Lepton Reactor Mixing (`qou-w6s6`):**  
  * P. Minkowski, [μ → e γ at a rate of one out of 10⁹ muon decays?](https://doi.org/10.1016/0370-2693\(77\)90435-X), *Phys. Lett. B* **67** (1977), 421–428.  
  * P. F. Harrison, D. H. Perkins & W. G. Scott, [Tri-bimaximal mixing and the neutrino oscillation data](https://doi.org/10.1016/S0370-2693\(02\)01336-9), *Phys. Lett. B* **530** (2002), 167 ([arXiv:hep-ph/0202074](https://arxiv.org/abs/hep-ph/0202074)).  
  * G. Altarelli & F. Feruglio, [Tri-bimaximal neutrino mixing, A₄ and the modular symmetry](https://doi.org/10.1016/j.nuclphysb.2006.02.015), *Nucl. Phys. B* **741** (2006), 215–235 ([arXiv:hep-ph/0512103](https://arxiv.org/abs/hep-ph/0512103)).

- 2026-12-09T10:30Z (merge-steward): Completed Wave-6A-2 L_SM Sector III Ops #3, #11-#13 (`QOU.StandardModel.StrongCouplingBetaCascade` Stage-`T2` `0 sorry` + 1-theorem Stage-`T5` `QCDTwoLoopExactIntegralReal.lean` + 85-dps witness: closed-form Lambert-`W_{-1}` upward `α_s(M_Z) = 0.11730-0.11859`, midpoint `0.11795` `-0.045%` / `-0.06σ`; `12/12` strangler ratchets clean) and landed on `origin/main` via PR #13298 (`431d06b65364d6b7fc6c1727c266ab5afc6b7bb8` -> `62ebfad0637103a725cb83e001ea4c7917d5f106`).
