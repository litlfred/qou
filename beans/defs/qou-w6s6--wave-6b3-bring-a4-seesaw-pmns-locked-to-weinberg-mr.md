---
# qou-w6s6
$schema: bean/1.0.0
title: 'Wave-6B-3 L_SM Sector V Op #27 — Sub-eV Neutrino Splittings (Δm²₃₁, Δm²₂₁) & U_PMNS (θ₁₂, θ₂₃, θ₁₃, δ_CP) Locking Majorana M_R Strictly to qou-w5e5 Weinberg B-L Scale M_R(q₀) + A₄ ⊂ Aut(Σ₄) TBM Frame Dressed by U_e† (BringA4SeesawPMNS.lean + seesaw_pmns_weinberg_lock_probe.py)'
status: completed
type: task
priority: high
created_at: 2026-12-09T06:34:14Z
updated_at: 2026-12-09T11:55:08Z
parent: qou-spz0
---

Owner-approved Wave-6 Standard Model 27-Operator Closure Specification (`/tmp/qou7.md`; sequenced right after Wave-5 `qou-w5*`, linked under `qou-spz0`, `qou-5vkl`, and `qou-10v9`).

# **7\. Sector 6 (qou-w6s6, Op \#27): Sub-eV Neutrino Masses (Δm²₂₁, Δm²₃₁) & U\_PMNS from the qou-w5e5 B − L Seesaw Lock**

# **7.1 The Cross-Sector Unification Lock: sin² θ\_W(M\_Z) \= 0.23122 ⟺ √(Δm²₃₁) ≈ 0.050 eV**

In Slot 09, QOU establishes m\_ν⁽⁰⁾ \= 0 because ν\_R \= Λ⁰ K⁵ \= 1 is the 0-strand unknot singlet (Vol(0₁) \= 0, Y\_(ν\_R) \= 0). The Wave-5 `qou-w5e5` two-stage Weinberg running locks the sub-eV neutrino scale:

1. **Exact Scale Identity (M\_R(q₀)):**  
   * In `qou-w5e5`, running sin² θ\_W(M\_U) \= 3/8 from QOU's Planck/Reeb causal scale M\_U(q₀) through the q ↔ q⁻¹ bar-chiral SU(2)*L × SU(2)R × U(1)(B−L) → SU(2)L × U(1)Y breaking scale M\_R(q₀) pins M\_R(q₀) ≈ (0.6–1.2) × 10¹⁵ GeV (with y(ν3)(M\_R) \= y\_t(M\_R) ≈ 0.56–0.94, so M(R,3) \= y\_R v*(B−L) ≈ (0.6–1.2) × 10¹⁵ GeV).  
   * Above M\_R(q₀), U(1)*(B−L) gauge invariance forbids ½ ν̄\_R^c M\_R ν\_R (B − L \= ±2). At M\_R(q₀), B − L breaks and Type-I seesaw generates:*  
     *m*(ν3)(q₀) \= m\_(D3)(q₀)² / M\_R(q₀) \= \[ y\_(ν3)(q₀)² v\_weak(q₀)² \] / \[ 2 M\_R(q₀) \] ≈ 0.0495 eV → Δm²₃₁(q₀) \= m\_(ν3)² − m\_(ν1)² ≈ 2.45–2.55 × 10⁻³ eV² (NuFIT 6.0 normal ordering: 2.511 ± 0.027 × 10⁻³ eV²). The 2nd-to-3rd handle step gives m\_(ν2) / m\_(ν3) ≈ √(Δm²₂₁ / Δm²₃₁) ≈ 0.172 (Δm²₂₁ ≈ 7.4 × 10⁻⁵ eV²), matching normal hierarchy.  
2. **Mixing Angles (θ₁₂ ≈ 33.6°, θ₂₃ ≈ 47.6°, θ₁₃ ≈ 8.52°):**  
   * Unlike quarks, ν\_R \= Λ⁰ K⁵ carries zero strands; its Majorana mass operator on Bring's curve Σ₄ is invariant under the alternating tetrahedral handle-permutation subgroup A₄ ⊂ S₄ ⊂ S₅ \= Aut(Σ₄).  
   * The exact eigenframe of the A₄ cyclic-shift Majorana operator is the Harrison–Perkins–Scott tri-bimaximal frame U\_(TBM) (sin² θ₁₂⁽⁰⁾ \= 1/3 \= 0.3333, sin² θ₂₃⁽⁰⁾ \= 1/2 \= 0.5000, sin² θ₁₃⁽⁰⁾ \= 0).  
   * Multiplying U\_PMNS \= U\_e† U\_(TBM) by the charged-lepton left rotation U\_e:  
     \|(U\_e† U\_(TBM))\_(e3)\| \= (1 / √2) \|sin θ₁₂^e\|.  
     With the Georgi–Jarlskog q₀⁻¹ framing factor (q₀⁻¹ \|V\_us\|) / √2 \= (0.9009 × 0.2243) / 1.4142 \= 0.1429 → sin² θ₁₃ \= 0.0204..0.0220, θ₁₃ \= 8.22°–8.54° (NuFIT: 8.52° ± 0.11°). Simultaneously, sin² θ₁₂ shifts from 1/3 with orthogonal leptonic phase (δ\_PMNS ≈ −π/2 \= 270°) to sin² θ₁₂ ≈ (1/3)(1 − 2 sin² θ₁₃) ≈ 0.318 (or 0.307 at cos φ\_e ≈ 0.2).

# **7.2 Stage-T2 Zero-sorry Lean 4 Proof (`QOU/StandardModel/BringA4SeesawPMNS.lean`)**

```
namespace QOU.StandardModel.BringA4SeesawPMNS

/-- Radical-free cleared integer orthogonality of the `A₄ ⊂ Aut(Σ₄)` tri-bimaximal Majorana eigencolumns:
    `v₁ = (2, -1, -1)` (norm² `6`), `v₂ = (1, 1, 1)` (norm² `3`), `v₃ = (0, 1, -1)` (norm² `2`).
    Over ANY `CommRing R`, `v₁, v₂, v₃` are mutually orthogonal AND decompose `6 * I₃ = v₁⊗v₁ + 2(v₂⊗v₂) + 3(v₃⊗v₃)`,
    proving `sin² θ₁₂^(0) = 2/6 = 1/3`, `sin² θ₂₃^(0) = 3/6 = 1/2`, `sin² θ₁₃^(0) = 0` without `√2, √3, √6`! -/
def tbmCol1 : Fin 3 → ℤ | 0 => 2 | 1 => -1 | 2 => -1
def tbmCol2 : Fin 3 → ℤ | _ => 1
def tbmCol3 : Fin 3 → ℤ | 0 => 0 | 1 => 1  | 2 => -1

theorem a4_tbm_columns_orthogonal_and_complete :
    (Finset.univ.sum fun i : Fin 3 => tbmCol1 i * tbmCol2 i) = 0 ∧
    (Finset.univ.sum fun i : Fin 3 => tbmCol1 i * tbmCol3 i) = 0 ∧
    (Finset.univ.sum fun i : Fin 3 => tbmCol2 i * tbmCol3 i) = 0 ∧
    (∀ i j : Fin 3,
      tbmCol1 i * tbmCol1 j + 2 * (tbmCol2 i * tbmCol2 j) + 3 * (tbmCol3 i * tbmCol3 j) =
        if i = j then 6 else 0) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro i j; fin_cases i <;> fin_cases j <;> decide

/-- Exact reactor-angle lifting identity under charged-lepton `1–2` skew-Cayley rotation `U_e`:
    acting with cleared `1–2` rotation `[[1 - t², 2t, 0], [-2t, 1 - t², 0], [0, 0, 1 + t²]]` (denominator `1 + t²`,
    so `sin θ₁₂^e = 2t / (1 + t²)`) on `v₃ = (0, 1, -1)` lifts the `(e, 3)` component from `0` to `2t`,
    giving `2 * |U_{e3}|² = (2t / (1 + t²))² = sin²(θ₁₂^e)` (`sin² θ₁₃ = ½ sin² θ₁₂^e`) over ANY `CommRing R`! -/
theorem charged_lepton_rotation_lifts_reactor_theta13 {R : Type*} [CommRing R] (t : R) :
    let ue3_num := (1 - t ^ 2) * (0 : R) + (2 * t) * (1 : R) + 0 * (-1 : R)
    let umu3_num := (-2 * t) * (0 : R) + (1 - t ^ 2) * (1 : R) + 0 * (-1 : R)
    let utau3_num := (0 : R) * 0 + 0 * 1 + (1 + t ^ 2) * (-1 : R)
    ue3_num ^ 2 + umu3_num ^ 2 + utau3_num ^ 2 = 2 * (1 + t ^ 2) ^ 2 ∧
    ue3_num ^ 2 = (2 * t) ^ 2 := by
  dsimp only
  exact ⟨by ring, by ring⟩

end QOU.StandardModel.BringA4SeesawPMNS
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

- 2026-12-09T11:55Z (merge-steward): Completed Wave-6B-3 L_SM Sector V Op #27 (`QOU.StandardModel.BringA4SeesawPMNS` Stage-`T2` `0 sorry` + 85-dps witness: Weinberg-locked Type-I seesaw `sqrt(Δm_{31}^2)` `+0.803%`, `A_4 ⊂ Aut(Σ_4)` TBM frame dressed by `U_e†` giving `θ_{13}^{PMNS} = 8.48°-8.50°` `-0.22σ` to `-0.36σ`, plus `folio/values/registry.ts` closure verified; `12/12` strangler ratchets clean) and landed on `origin/main` via PR #13305 (`313c4fe1d5b80fb708dbd352e3984fe621838b8d` -> `092a8a177b3f1fdffbedb3364b3978e83e86b169`).
