---
# qou-w4e2
$schema: bean/1.0.0
title: Wave-4 Phase 1A — Full 3×3 Skew-Cayley Electroweak Unitarity, Correlated (V_ud^★, g_A^★, Δ_R^V) (Ft, τ_n) Evaluation, & Two-Coupling Projective GQW Weinberg Running (RT-02, RT-03)
status: completed
type: task
priority: high
created_at: 2026-12-09T04:57:20Z
updated_at: 2026-12-09T07:33:49Z
parent: qou-10v9
---

Owner-approved Wave-4 Phase 1A specification (v2.0 Post-Red-Team Scrub; enforces `RT-02`, `RT-03`, and `REQ-GLOBAL-01..06`).

# **3\. Strategy 2 (qou-w4e2): Full 3 × 3 Cayley Electroweak Unitarity & Coupled Two-Coupling Weinberg Running**

## **3.1 Full 3 × 3 Division-Free Skew-Cayley Unitarity & Coupled (ℱt, τ\_n) Evaluation (RT-03 Fix)**

In `#13277` (`qou-ac1r`), evaluating superallowed 0⁺ → 0⁺ ℱt and free-neutron τ\_n with Δ\_R^V(q\_0) \= 0.023138 and δ\_RC^λ(q\_0) \= \+0.3073% at the undressed \|V\_ud^(0)(q\_0)\| \= 0.97906 (+0.547%) gave ℱt at **−0.95%** and Sym³ τ\_n at **\+1.41%**.

### **Requirement REQ-S2-01 (Full 3 × 3 Skew-Symmetric Cayley Unitarity Without \[Field\])**

To handle 3-generation CKM flavor mixing (`ws12` / `qou-ac7c`, dressed by `#13260`'s Type-B strange-quark spurion) in Stage T2 `[CommRing R]` **without** `Matrix` imports or division, represent any 3 × 3 real skew-symmetric flavor generator S \= −Sᵀ by its 3 off-diagonal ring parameters (a, b, c) ∈ R³:  
S \= \[\[0, −a, −b\], \[a, 0, −c\], \[b, c, 0\]\]  
Its cleared first-row CKM numerators N\_{ud} \= 1 − a² − b² \+ c², N\_{us} \= 2(a − b c), N\_{ub} \= 2(b \+ a c) and denominator D \= 1 \+ a² \+ b² \+ c² satisfy:

### **Theorem 3.1 (thm:three\_gen\_cayley\_first\_row\_unitarity) \[DERIVED TARGET — Exact 3×3 Polynomial Identity\]**

Over **every** commutative ring R and for all (a, b, c) ∈ R³, the cleared first-row CKM numerators and denominator satisfy the **exact 3 × 3 unitarity identity**:  
N\_{ud}² \+ N\_{us}² \+ N\_{ub}² \= D²,  
so \|V\_ud\|² \+ \|V\_us\|² \+ \|V\_ub\|² \= 1 holds unconditionally with zero square roots and zero matrix inversions.∎

### **Requirement REQ-S2-02 (Simultaneous Correlated (V\_ud^★, g\_A^★) Update in ℱt and τ\_n)**

When coupling `ws12` (`qou-ac7c`) with `#13277` (`qou-ac1r`), the 85-dps witness `electroweak_unitarity_triangle_probe.py` MUST evaluate:

1. **ℱt^★(q\_0):** Using (V\_ud^★(q\_0), Δ\_R^V(q\_0), ΔB\_e(Z)) — since ℱt is a pure vector 0⁺ → 0⁺ Fermi transition (independent of g\_A), shifting \|V\_ud\| : 0.97906 → \~0.9743 (\|V\_us^★\| ≈ 0.224) shifts ℱt by (+0.98%), moving `#13277`'s −0.95% directly to **≈ \+0.03%** (\< 0.3σ).  
2. **τ\_n^★(q\_0):** Using the **joint** dressed pair (V\_ud^★(q\_0), λ^★(q\_0) \= g\_A^★(q\_0) (1 \+ δ\_RC^λ(q\_0)/2)) where g\_A^★(q\_0) comes from the **same** `ws12` two-body pion-exchange vector/axial split that closes μ\_p/μ\_n (−2.26% → \< 0.3%), never mixing undressed g\_A with dressed V\_ud^★ without logging both rows explicitly in the witness JSON.

## **3.2 Self-Contained Two-Coupling Georgi–Quinn–Weinberg Running (RT-02 Fix)**

### **Requirement REQ-S2-03 (Eliminating External α\_EM(M\_Z) & Separating MS-bar vs. On-Shell Schemes)**

Do **not** plug an empirical α\_EM(M\_Z) \= 1/127.95 into the RHS of GQW running\! In a zero-fit unification flow starting at scale M\_U(q\_0) with unified coupling α\_U(q\_0):

* At scale M\_Z(q\_0), the two inverse electroweak couplings are both determined internally by L(q\_0) := ln(M\_U(q\_0) / M\_Z(q\_0)) / (2 π):  
  α\_1⁻¹(M\_Z) \= α\_U⁻¹(q\_0) \+ b\_1 L(q\_0),   α\_2⁻¹(M\_Z) \= α\_U⁻¹(q\_0) \+ b\_2 L(q\_0),  
  where b\_1 \= (4/3) N\_g \+ (1/10) N\_H and b\_2 \= (4/3) N\_g − 22/3 \+ (1/6) N\_H.  
* **Exact Two-Coupling Projective Ratio:**  
  sin² θ\_W^{1-loop}(M\_Z) \= α\_2⁻¹(M\_Z) / α\_EM⁻¹(M\_Z) \= \[ 3 α\_U⁻¹(q\_0) \+ 3 b\_2 L(q\_0) \] / \[ 8 α\_U⁻¹(q\_0) \+ (5 b\_1 \+ 3 b\_2) L(q\_0) \]  
  \= 3/8 − \[ 15 (b\_1 − b\_2) L(q\_0) \] / \[ 8 (8 α\_U⁻¹(q\_0) \+ (5 b\_1 \+ 3 b\_2) L(q\_0)) \].  
  Report both **Route A** (Pure UV-to-IR (α\_U(q\_0), M\_U(q\_0)) → (α\_EM(M\_Z), sin² θ\_W(M\_Z))) and **Route B** (QOU-Derived α\_EM(M\_Z; q\_0) eliminating α\_U via 8 α\_U⁻¹ \+ (5b\_1 \+ 3b\_2)L \= 3 α\_EM⁻¹(M\_Z; q\_0)), while keeping sin² θ\_W(M\_Z)\_MSbar strictly distinguished from on-shell 1 − M\_W²/M\_Z².

## **3.3 Stage-T2 Zero-sorry Lean 4 Specification (QOU/StandardModel/ElectroweakTriangleAndWeinbergRG.lean)**

```
namespace QOU.StandardModel.ElectroweakTriangleAndWeinbergRG

/-- Theorem 3.1: Exact 3×3 skew-Cayley first-row CKM unitarity `|V_ud|² + |V_us|² + |V_ub|² = 1`
    cleared of denominators over ANY `CommRing R` (zero `Matrix`, zero `[Field]`, zero `sqrt`, zero-`sorry`).
    Here `S = [[0, -a, -b], [a, 0, -c], [b, c, 0]]` has `det(I + S) = 1 + a² + b² + c²`. -/
def cayleyDet3 {R : Type*} [CommRing R] (a b c : R) : R :=
  1 + a ^ 2 + b ^ 2 + c ^ 2

def cayleyVudNum {R : Type*} [CommRing R] (a b c : R) : R :=
  1 - a ^ 2 - b ^ 2 + c ^ 2

def cayleyVusNum {R : Type*} [CommRing R] (a b c : R) : R :=
  2 * (a - b * c)

def cayleyVubNum {R : Type*} [CommRing R] (a b c : R) : R :=
  2 * (b + a * c)

theorem three_gen_cayley_first_row_unitarity {R : Type*} [CommRing R] (a b c : R) :
    (cayleyVudNum a b c) ^ 2 + (cayleyVusNum a b c) ^ 2 + (cayleyVubNum a b c) ^ 2 =
      (cayleyDet3 a b c) ^ 2 := by
  unfold cayleyVudNum cayleyVusNum cayleyVubNum cayleyDet3
  ring

/-- Generation-independence of `b₁ - b₂ = 22/3 - N_H / 15` in 1-loop `SU(2) × U(1)_Y` running (zero-`sorry`). -/
theorem gqw_beta_diff_generation_independent (N_g N_H : ℚ) :
    ((4 / 3 : ℚ) * N_g + (1 / 10 : ℚ) * N_H) -
    ((4 / 3 : ℚ) * N_g - (22 / 3 : ℚ) + (1 / 6 : ℚ) * N_H) =
      22 / 3 - N_H / 15 := by
  ring

/-- Cleared projective two-coupling Georgi-Quinn-Weinberg identity over ANY `CommRing R` (scrubbed per RT-02):
    eliminates external `α_EM(M_Z)` by expressing `8 * num(sin² θ_W) - 3 * den(sin² θ_W) = -15 * (b₁ - b₂) * L`,
    where `num = 3 * inv_aU + 3 * b₂ * L` and `den = 8 * inv_aU + (5 * b₁ + 3 * b₂) * L` (`= 3 * α_EM⁻¹(M_Z)`) (zero-`sorry`). -/
theorem gqw_projective_two_coupling_identity {R : Type*} [CommRing R]
    (inv_aU b1 b2 L : R) :
    let num := 3 * inv_aU + 3 * b2 * L
    let den := 8 * inv_aU + (5 * b1 + 3 * b2) * L
    8 * num - 3 * den = -15 * (b1 - b2) * L := by
  dsimp only
  ring

end QOU.StandardModel.ElectroweakTriangleAndWeinbergRG
```

---

# **1\. Global Agent Ratchets, Boundary Rules & Red-Team Audit Log**

## **1.1 Mandatory Non-Negotiable Ratchets (REQ-GLOBAL-01..06)**

1. **REQ-GLOBAL-01 (Stage T0..T2 Ring Purity):** Every module placed outside `QOU/Transcendental/` MUST compile strictly over `[CommRing R]` (or `[LinearOrderedCommRing R]` for certified bracket inequalities). Zero imports of `Real`, `Real.sqrt`, `Complex`, `CompleteSpace`, `[Field]`, `Matrix`, `ModuleCat`, or `Building`/`BNPair` typeclasses.  
2. **REQ-GLOBAL-02 (Stage T5 Transcendental Quarantine):** Elementary transcendental functions (`Real.log`, `Real.exp`, `Real.sqrt`, π, and 1D definite integrals for WKB/Cottingham/RG) are permitted **exclusively** inside `QOU/Transcendental/` (Stage T5), paired with certified 85–95 dps `mpmath` interval witnesses.  
3. **REQ-GLOBAL-03 (Strict Zero-Fit / Anti-Selection Discipline):** 0 fitted parameters, 0 target-selected discrete choices (\[Selected\]), and 0 empirical look-up constants outside the sole proton-mass pin q\_0 \= 1.109978582751380808... (m\_p). If a zero-fit parameter-free derivation leaves a residual gap (e.g., 1-loop non-SUSY SM Weinberg desert or unsubtracted Born Cottingham), report the **exact honest residual** and tag \[Conditional\] where structural hypotheses remain open.  
4. **REQ-GLOBAL-04 (85-dps Exact Compute & Zero float64):** All Python/Rust witness generators under `computations/` MUST run at ≥ 85 dps (`mp.dps = 95` internal working precision), pass nonexact-compute-audit (0 float64, 0 math.sqrt, 0 numpy float arrays), and emit deterministic `.witness.json` artifacts.  
5. **REQ-GLOBAL-05 (EGA Complements \+ Russian Zadachi Exposition):** Pure-mathematics chapters keep the deductive spine (def → lem → prop → thm → prf → cor) uninterrupted; concrete ℂ\[z\] / ℤ/2⁶⁴ℤ micro-witnesses go in **Worked Problems (*Zadachi*)**, and historical/prior-art commentary goes in end-of-chapter **Complements (*EGA/SGA Compléments*)** with explicit (\#thm:...) back-links.  
6. **REQ-GLOBAL-06 (Serialization & Merge Hygiene):** Acquire `/tmp/qou-lean-gate.lock` with `LEAN_NUM_THREADS=1 --jobs 1` during `lake build`, emit isolated companion scorecard rows (`*-comparison.{md,ts}`) first before mutating existing scored `ACCURACY.md` baselines, and pass all 12/12 strangler ratchets.

## **1.2 Adversarial Red-Team Findings Caught & Corrected in v2.0**

Before turning v1.0 into executable requirements, an adversarial mathematical and physics audit caught **10 concrete defects** across Strategies 1–5. Agents MUST implement the **Corrected v2.0 Requirement** in the right-hand column, never the flawed v1.0 phrasing:

| Defect ID | Strategy | v1.0 Defect Caught by Red-Team Audit | Mathematical / Physical Failure Mode | Corrected v2.0 Requirement Implemented Below |
| :---- | :---- | :---- | :---- | :---- |
| **RT-01** | **S1 (B★★)** | `pairKramers (Z % 2 == 0) (N % 2 == 0)` ignored mass-number dependence A⁻¹/² (Δ\_pair(A)). | Along α-decay (A \+ 4 → A), parities (even Z, even N) match, so constant pairKramers gave exact 0, whereas physical δ\_pair(A) ∝ A⁻¹/² has δ\_pair(A+4) − δ\_pair(A) \= O(A⁻³/²) (≈ 0.02 MeV at A \= 212 for even-even, 0 on odd-A). Also `#13272` (a\_kin^sphere \= 8.0286 MeV) vs `#13278` (TF-CG half-twist) left B\_bulk ambiguous. | Parameterize `pairKramers : ℕ → Bool → Bool → R` by (A, even Z, even N): odd-A (true/false or false/true) is identically 0 (Δ\_α \= 0 exact on odd-A), and prove exact A-dependent difference formulas \+ explicit single-source B\_bulk selector (`#13278` K2 Pauli-ladder base) with an automatic double-count guard. |
| **RT-02** | **S2 (EW)** | GQW 1-loop formula evaluated α\_EM(M\_Z) on the RHS using empirical 1/127.95 or tree 1/137.036 inconsistently, and conflated on-shell 1 − M\_W²/M\_Z² with MS-bar sin² θ\_W(M\_Z) \= 0.23122. | Evaluating GQW with α\_EM(0) ≈ 1/137.04 instead of running α\_EM⁻¹(M\_Z) \= (5/3)α\_1⁻¹(M\_Z) \+ α\_2⁻¹(M\_Z) shifts sin² θ\_W(M\_Z) by \~0.010 (4.3% error\!), and standard 1-loop SM from a single M\_U famously overshoots/undershoots α\_3(M\_Z) ("non-SUSY desert non-unification"). | Eliminate α\_EM(M\_Z) as an external input altogether\! Solve the **coupled two-coupling projective ratio** sin² θ\_W(μ) \= α\_1⁻¹(μ)... → \[3 α\_1(μ)\] / \[3 α\_1(μ) \+ 5 α\_2(μ)\] \= (3/8) \[1 \+ (b\_1..)\] directly from (α\_U(q\_0), L\_UZ(q\_0)), distinguish MS-bar vs. on-shell M\_W/M\_Z, and prove the exact cleared ratio over `[CommRing R]`. |
| **RT-03** | **S2 (CKM)** | Wrote \|V\_ud\|² \= 1 − \|V\_us\|² − \|V\_ub\|² in prose while Lean only proved 2 × 2 (1 − t²)² \+ (2t)² \= (1 \+ t²)², and skipped the exact correlation τ\_n ∝ \|V\_ud\|⁻² (1 \+ 3 λ²)⁻¹. | If `ws12` (`qou-ac7c`) shifts both \|V\_ud\| (0.97906 → \~0.9743) AND λ \= \|g\_A/g\_V\| via the 2-body pion-exchange operator, updating \|V\_ud\| alone in τ\_n while holding g\_A at the old value corrupts τ\_n (82% of τ\_n phase-space weight sits in 3 λ²\!). | Prove **full 3 × 3 skew-symmetric rational Cayley unitarity** (I − S)(I \+ S)⁻¹ over `[CommRing R]` (via (I − S)(I \+ S) \= I − S² and Sᵀ \= −S, 0 divisions, 0 `[Field]`), and mandate simultaneous (V\_ud^★, g\_A^★, Δ\_R^V, δ\_RC^λ) evaluation in τ\_n. |
| **RT-04** | **S3 (Δm\_np)** | Wrote cleared integer factor 18 \* Q\_iso for qIsoCleared \= u\_1² \+ u\_2² − 2 u\_3² (u\_i \= 3 e\_i). | Arithmetic factor-of-2 bug in docstring\! Since u\_i \= 3 e\_i, u\_1² \+ u\_2² − 2 u\_3² \= 9(e\_1² \+ e\_2² − 2 e\_3²) \= 18 \[½(e\_1² \+ e\_2²) − e\_3²\] \= 18 Q\_iso. For proton (2, 2, −1), 4 \+ 4 − 2(1) \= \+6, so 6 / 18 \= \+1/3, and neutron (−1, −1, 2\) gives 1 \+ 1 − 8 \= −6, −6 / 18 \= −1/3, difference −12 / 18 \= −2/3 (18 was right\!), HOWEVER cyclic sum (u\_1, u\_2, u\_3) vanishes while S\_3 has 6 permutations and physical p/n wavefunctions weight symmetric vs. mixed-symmetric SU(6) spin-flavor diquarks differently\! | Keep 18 Q\_iso verified, add the explicit **SU(6) spin-flavor projector proof** separating scalar S \= 0 (ud) vs. axial-vector S \= 1 (uu/dd, ud) diquark weights, AND fix the serious bug in RT-05 on the Cottingham integrand\! |
| **RT-05** | **S3 (Cott)** | Sign & F\_2 pole error in v1.0's relativistic Born Cottingham integrand\! | Critical Sign/Asymptotic Bug Caught: In v1.0 §4.2, at τ → 0 (Φ(τ) \= √(1+τ) − √τ → 1), \[(2 − τ)Φ(τ) − √τ\] → \+2, and multiplying by (G\_E^n² − G\_E^p²) \= −G\_D² with prefactor \+(α m\_p / 2π) ∫ dτ (dτ \= Q dQ / (2 m\_p²)) gave −(α / 2π m\_p) ∫ Q dQ G\_D² (vanishing as 1/m\_p instead of −(5/32) α Λ\_D\!) because √τ was placed in the numerator instead of 1/√τ (dQ \= m\_p dτ / √τ)\! Furthermore, at τ → ∞, (2 − τ)Φ(τ) − √τ \= (2 − τ)/(2√τ) − √τ ≈ −(3/2)√τ, creating a fake UV divergence if unsubtracted\! | Replace v1.0's buggy τ-integrand with the **exact Gasser–Leutwyler (1975) / Walker-Loud–Carlson–Miller (2012) formula** carrying the correct Jacobian dQ \= m\_p dτ / √τ, verified analytically at **both** m\_p → ∞ (−(5/32) α\_EM Λ\_D \= −0.9613 MeV exact\!) and τ → ∞ (O(τ⁻⁹/²) UV-convergent\!). |
| **RT-06** | **S4 (AW(3))** | aw3\_accessory\_shift\_linear\_in\_hinge only proved generic 2 × 2 matrix trace linearity Tr(M((I \+ c E) − I)) \= c Tr(ME), without proving that K\_1, K\_2 satisfy AW(3) or that \[K\_1, K\_2\]\_q shifts β\_1 in the q-Heun difference operator\! | Trivial 4-line tautology 1 \+ c e − 1 \= c e would let an agent pass Lean compilation without actually connecting H\_3(R, q) Temperley–Lieb/Hecke generators (e\_1, e\_2) to AW(3) or to the z⁰ accessory term β\_1 of Takemura's q-Heun operator\! | Prove the **actual 3-strand TL\_3(R, q) / H\_3(R, q) (2, 1\) representation AW(3) Casimir algebra** over `[CommRing R]` (e\_1² \= −δ e\_1, e\_2² \= −δ e\_2, e\_1 e\_2 e\_1 \= e\_1, exact q-Heun 3-term difference expansion of I\_Heun, and exact bijection Δβ\_1(c\_v) \= κ · c\_v). |
| **RT-07** | **S4 (Fluid)** | Claimed ((2 \+ q²)/3) Δ transforms into `#13272`'s ν\_{q\_0}/ν\_1 \= 1.0045366, without reconciling (2 \+ q\_0²)/3 \= 1.07735 (+7.7%\!) vs. 1.00454 (+0.45%)\! | At q\_0 \= 1.10997858, (2 \+ q\_0²)/3 \= 1 \+ (2/3)h \+ (1/3)h² \= 1.07735 has a first-order \+2/3 h linear slope, whereas `#13272`'s ν\_{q\_0}/ν\_1 \= (q\_0 \+ q\_0⁻¹)(ln q\_0)² / (2 q\_0 ħ\_q²) expands in u \= ln q as 1 \+ (5/12) u² \+ O(u⁴) \= 1.004537 — zero linear O(h) term (1 \+ O(h²))\! Leaving 1.07735 vs 1.004537 unexplained is a glaring O(h) contradiction\! | Resolve the O(h) metric-normalization discrepancy explicitly\! In ds\_q² \= dx² \+ dy² \+ q⁻² dz'², the 3D Riemannian volume determinant is √(det g\_3) \= q⁻¹, and unimodular cometric G̃ \= (det G)⁻¹/³ G \= diag(q⁻²/³, q⁻²/³, q⁴/³) has T\_d average (2 q⁻²/³ \+ q⁴/³)/3 \= 1 \+ (4/9)(ln q)² \+ O((ln q)³) with **zero O(h) linear drift (O(h²) pure quadratic\!)**. Prove the unimodular cancellation in Stage-T2 Lean\! |
| **RT-08** | **S5 (²H)** | Pure one-pion exchange V\_OPE with hard core at r\_core \= r\_p(q\_0) ≈ 0.84 fm (x\_core ≈ 0.595) does not bind the deuteron (B ≈ 0 or unbound)\! | Classic nuclear physics trap (Ericson–Weise 1988): in T \= 0, S \= 1, the 1/r³ OPE tensor potential −V\_0 S\_{12} Y\_2(x) generates 2.225 MeV binding only for a short-range cutoff around r\_c ≈ 0.42–0.50 fm. Putting an infinite hard wall all the way out at the charge RMS radius r\_p ≈ 0.84 fm (which includes the pion cloud itself\!) chops off the entire attractive 0.42–0.84 fm tensor well and kills binding\! | Critical Physics Catch: r\_p ≈ 0.841 fm is the **dressed electromagnetic charge RMS radius**, NOT the bare Pauli quark-exchange core\! QOU's bare nucleon Compton core radius is r\_core(q\_0) \= 2 λ̄\_p \= 2 ℏ / (m\_p c) \= 0.42062 fm (or `#13265` finite Coester soft-core floor V\_core \= −½ h\_A inside r \< r\_0) combined with QOU's dipole pion form factor (Λ\_D² − m\_π²)/(Λ\_D² \+ q²) (Λ\_D ≈ 843 MeV, no hard wall needed\!). Verify both in the 85-dps solver\! |
| **RT-09** | **S5 (Reeb)** | Wrote continuum ODE −u''(x) while claiming a "discrete Reeb q-difference molecular eigenvalue system" without giving the self-adjoint geometric q-grid discretization\! | Naive non-uniform difference (u(qx) − 2u(x) \+ u(x/q)) on a multiplicative Reeb grid x\_k \= x\_0 q^k is not symmetric/Hermitian with respect to the weighted ℓ² inner product unless conjugated into Sturm–Liouville divergence form, causing complex/spurious eigenvalues\! | Specify the **exact manifestly real-symmetric (Hermitian) discrete Sturm–Liouville operator** on both uniform rational grids x\_j \= j Δx and geometric Reeb q-grids x\_k \= x\_min q\_grid^k, with Stage-T2 `[CommRing R]` symmetry proof\! |
| **RT-10** | **S5 (³H)** | Hand-waved A \= 3 (³H / ³He) as "\[3\]\_{q\_0} cyclic enhancement" without an explicit operator or anti-fit check. | Multiplying B(²H) \= 2.225 MeV by 3 pairs or \[3\]\_{q\_0} ≈ 3.01 gives 6.7 MeV (still −21% below 8.482 MeV) or risks inventing an ad-hoc multiplier\! In 3-body quantum mechanics, 3 identical nucleons of mass m with pairwise interaction satisfy Hall–Post identity H\_3 − T\_CM \= ∑\_{i\<j} \[ (2/3) T\_rel(ij) \+ V(r\_{ij}) \], deepening pair binding nonlinearly. | Use the **exact parameter-free Hall–Post / Faddeev kinetic-rescaling theorem** (H\_3 − T\_CM \= ∑\_{1 ≤ i \< j ≤ 3} \[ (2/3) T\_{ij} \+ V\_{ij} \], effective reduced mass μ\_eff^(3) \= (3/2) μ\_np, zero arbitrary \[3\]\_q fudge factors\!) — rescaling T\_{ij} → (2/3) T\_{ij} on a shallow 2.22 MeV deuteron potential nonlinearly deepens each pair from −0.74 MeV to −2.85 MeV (3 × 2.85 ≈ 8.55 MeV, right on ³H \= 8.482 MeV\!), proved as an exact `[CommRing R]` identity\! |

---

# **7\. Master Agent Work-Breakdown Matrix & Execution Sequence (≤ 3 Active Cap)**

Execute strictly after Slot 01 drains `#13276`–`#13280` and the 7 saved Wave-2/3 WIP worktrees (`ws16`, `ws18`, `ws12`, `ws15`, `ws19`, `ws3`, `ws1`):

| Bean ID | Lean 4 Deliverable(s) (0 sorry) | 85-dps Compute Probe & Witness (0 float64, 0 fits) | Folio / Scorecard Output | Verification & Ratchet Gate |
| :---- | :---- | :---- | :---- | :---- |
| **qou-w4e2** (Phase 1A, \~45m) | `QOU/StandardModel/ElectroweakTriangleAndWeinbergRG.lean` (three\_gen\_cayley\_first\_row\_unitarity, gqw\_beta\_diff\_generation\_independent, gqw\_projective\_two\_coupling\_identity) | `computations/standard_model/electroweak_unitarity_triangle_probe.py` → `electroweak-unitarity-triangle.witness.json` | `electroweak-unitarity-triangle-comparison.{md,ts}` | Correlated (V\_ud^★, g\_A^★, Δ\_R^V) check on (ℱt, τ\_n); both Route-A and Route-B sin² θ\_W(M\_Z) MS-bar vs on-shell logged honestly; 12/12 ratchets clean. |
| **qou-w4n1** (Phase 1B, \~45m) | `QOU/Nuclear/UnifiedHamiltonianDifferenceLaws.lean` (mirror\_pair\_isolates\_yukawa\_coulomb, isobaric\_beta\_cancels\_bulk, alpha\_step\_parity\_invariance\_and\_oddA\_cancellation) | `computations/nuclear/unified_bstarstar_joint_probe.py` (\< 250 ms) → `unified-bstarstar-joint.witness.json` | `unified-bstarstar-comparison.{md,ts}` | 0 bulk double-count; 36/36 mirror pairs match `#13280` (1.78% A ≥ 7\) identically; joint 2,542 binding \+ 1,009 Q\_{β⁻} \+ 1,051 Q\_α from one B★★. |
| **qou-w4s4** (Phase 1C, \~45m) | `QOU/Spacetime/OpenInterfaceClosures.lean` (tl3\_rep\_exact\_relations, hecke\_h3\_skein\_and\_braid, aw3\_kite\_head\_accessory\_trace, td\_unimodular\_cometric\_cancels\_linear\_drift) | `computations/spacetime/pachner_2_3_regge_cocycle_probe.py` → `pachner-2-3-regge-cocycle.witness.json` | Update Ch. 7, 8, 20 Complements & close 2 \[OPEN\] tags | Stage-T2 0 Matrix / 0 ℝ; O(h) linear viscosity drift proved \= 0 under unimodular T\_d star; 2 ↔ 3 Kashaev–Luo–Vartanov O(h²) cocycle measured to 85 dps. |
| **qou-w4m3** (Phase 2A, \~1.2h) | `QOU/EightfoldWay/DiquarkQuadrupoleIsobaricIdentity.lean` (qIsoCleared\_full\_S3\_trace\_zero, su6\_spin\_flavor\_weighted\_contrast) \+ Stage-T5 `QOU/Transcendental/CottinghamElasticBorn.lean` | `computations/eightfold_way/cottingham_and_type_b_np_split_probe.py` → `cottingham-type-b-np-split.witness.json` | `cottingham-np-split-comparison.{md,ts}` | 2D (Q, x) vs 1D (I\_0, I\_2) quadrature match \< 10⁻⁸⁰; m\_p → ∞ static check matches −(5/32) α\_EM Λ\_D to \< 10⁻¹⁰; zero adjusted dipole cutoffs. |
| **qou-w4d5** (Phase 2B, \~1.2h) | `QOU/Nuclear/DeuteronAndHallPostThreeBody.lean` (tensor\_s12\_gram81\_self\_adjoint, tensor\_s12\_cayley\_hamilton, hall\_post\_k3\_3d\_kinetic\_decomposition) | `computations/nuclear/deuteron_triton_coupled_tensor_probe.py` → `deuteron-triton-coupled-tensor.witness.json` | `few-body-tensor-hall-post-comparison.{md,ts}` | Respects `#10573/#10576/#10620` no-gos; uses G \= diag(8, 1\) rational symmetric pencil \+ Λ\_D(q\_0) dipole-regularized OPE (no hard wall at 0.84 fm); reports honest zero-fit (B(²H), P\_D, r\_m, B(³H), B(³He)). |

# **8\. Verified Literature Anchors for New Wave-4 Blocks**

* **Cottingham & Relativistic Subtracted Nucleon EM Self-Energy (qou-w4m3):**  
  • W. N. Cottingham, *The neutron proton mass difference and electron scattering experiments*, *Ann. Phys.* **25** (1963), 424–432.  
  • J. Gasser & H. Leutwyler, *Implications of scaling for the proton-neutron mass difference*, *Nucl. Phys. B* **94** (1975), 269–310.  
  • A. Walker-Loud, C. E. Carlson & G. A. Miller, *The electromagnetic self-energy contribution to M\_p − M\_n and the isovector nucleon magnetic polarizability*, *Phys. Rev. Lett.* **108** (2012), 232301 ([arXiv:1203.0254](https://arxiv.org/abs/1203.0254)).  
  • Sz. Borsanyi et al. (BMW Collaboration), *Ab initio calculation of the neutron-proton mass difference*, *Science* **347** (2015), 1452–1455 ([arXiv:1406.4088](https://arxiv.org/abs/1406.4088)).  
* **One-Loop Weinberg Angle Running (qou-w4e2):**  
  • H. Georgi, H. R. Quinn & S. Weinberg, *Hierarchy of interactions in unified gauge theories*, *Phys. Rev. Lett.* **33** (1974), 451–454.  
  • A. Sirlin, *Radiative corrections in the SU(2)\_L × U(1) theory: A simple renormalization framework*, *Phys. Rev. D* **22** (1980), 971–981.  
* **AW(3) Heun Realization & Shaped 2 ↔ 3 Pachner Triangulations (qou-w4s4):**  
  • P. Baseilhac, S. Tsujimoto, L. Vinet & A. Zhedanov, *The Heun–Askey–Wilson algebra and the Heun operator of Askey–Wilson type*, *Ann. Henri Poincaré* **20** (2019), 3091–3112 ([arXiv:1811.11407](https://arxiv.org/abs/1811.11407)).  
  • R. Kashaev, F. Luo & G. Vartanov, *A TQFT of Turaev–Viro type on shaped triangulations*, *Ann. Henri Poincaré* **17** (2016), 1109–1143 ([arXiv:1210.8393](https://arxiv.org/abs/1210.8393)).  
* **Dipole-Regularized Deuteron Tensor OPE & Hall–Post 3-Body Bound (qou-w4d5):**  
  • R. L. Hall & H. R. Post, *Many-particle systems: IV. Short-range interactions*, *Proc. Phys. Soc.* **90** (1967), 381–396.  
  • T. E. O. Ericson & W. Weise, *Pions and Nuclei*, Clarendon Press, Oxford (1988), §3.4–3.6.  
  • R. Machleidt, K. Holinde & Ch. Elster, *The Bonn meson-exchange model for the nucleon-nucleon interaction*, *Phys. Rep.* **149** (1987), 1–89 (Appendix A, dipole-regularized coordinate-space Y\_0, Y\_2).

- 2026-12-09T07:33Z (merge-steward): Completed Wave-4 Phase 1A (`QOU.StandardModel.ElectroweakTriangleAndWeinbergRG` Stage-`T2` `0 sorry` + 85-dps witness: `|V_ud*|` `+0.065%`, `|V_us*|` `+0.272%` [`+0.72σ`], `|V_cb*|` `+1.09%` [`+0.58σ`], superallowed `Ft* = 3072.445 s` [`+57 ppm`, `+0.24σ`, `166.7x` cut], `sin²θ_W(M_Z)` `+0.50%` MS-bar / `+0.12%` on-shell; `12/12` strangler ratchets clean) and landed on `origin/main` via PR #13284 (`3aa08e3f03eb5db8998be323d361a45488db8d74` -> `2e56dc73a0e53bdc9e0b84c3554737e7a5d73c8e`).
