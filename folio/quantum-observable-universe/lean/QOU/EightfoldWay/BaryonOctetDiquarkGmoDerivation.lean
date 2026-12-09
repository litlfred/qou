/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.EightfoldWay.USpinColemanGlashowLambdaSigma
import QOU.EightfoldWay.HyperbolicMesonClaspAndDiquarkSplit

/-!
# Baryon Octet `Λ⁰–Σ⁰` Diquark Exchange, `U_q(sl₃)` Schur–Weyl Cube, and 2nd-Order GMO / Decuplet Curvature (Stage `T2` `[CommRing R]`)

Stage-`T2` pre-fibre `[CommRing R]` formalization (`0 Matrix`, `0 [Field]`, `0 field_simp`,
`0 Module`, `0 ℝ`, `0 sorry`) establishing the representation-theoretic, Temperley–Lieb
diquark-exchange, and quantum-Casimir baryon multiplet theorems for `qou-8fw2`, `qou-d7h1`, and
`qou-wyy9` (Issue `#9375`):

1. **Section 1 — 3-Variable Schur Polynomial Cube & `U_q(sl₃)` Weyl Quantum-Dimension Identity (`[CommRing R]`):**
   - Proves over every `[CommRing R]` that `schur3_sym`, `schur3_mix`, and `schur3_alt` satisfy
     `schur3_sym x₁ x₂ x₃ + 2 * schur3_mix x₁ x₂ x₃ + schur3_alt x₁ x₂ x₃ = (x₁ + x₂ + x₃) ^ 3`,
     evaluating at `(1, 1, 1)` to `(10, 8, 1)` (`schur3_cube_decomposition`).
   - Specializing `(x₁, x₂, x₃) = (q², 1, q⁻²)` for any Laurent pair `q * qi = 1` over `[CommRing R]`
     proves the division-free Weyl quantum-dimension identities:
     `[2]_q · s_{(3)}(q², 1, q⁻²) = [4]_q [5]_q`, `s_{(2,1)}(q², 1, q⁻²) = [2]_q [4]_q = [3]_q² - 1`,
     `s_{(1,1,1)}(q², 1, q⁻²) = 1`, and
     `[4]_q [5]_q + 2 [2]_q ([2]_q [4]_q) + [2]_q = [2]_q [3]_q³` (`uq_sl3_weyl_qdim_cube_identity`).

2. **Section 2 — Temperley–Lieb `(u, d)` Diquark Exchange `e₁₂` & `Λ⁰–Σ⁰` Degeneracy Breaking (`[CommRing R]`):**
   - Defines `tlExchange12 q qi = Op2.smul q 1 - op21Sigma0 q qi` in `Op2 R` on `S^{(2,1)}` and
     proves over `[CommRing R]`: `e₁₂² = [2]_q · e₁₂`, `e₁₂ * P_{Σ⁰}^c = 0`,
     `tr(P_{Σ⁰}^c * e₁₂) = 0`, `e₁₂ * P_Λ^c = [2]_q · P_Λ^c`, `tr(P_Λ^c * e₁₂) = [2]_q²`,
     cleared hyperfine splitting `tr(P_{Σ⁰}^c H_hf) - tr(P_Λ^c H_hf) = κ_hf · [2]_q²`, and
     `[3]_q - 1 = q² + q⁻² = [2]_q² - 2` (`tlExchange12_diquark_eigenvalues_and_hyperfine_split`).

3. **Section 3 — First-Order Baryon GMO Cancellation & 2nd-Order Quantum Casimir Decuplet Asymmetry (`[CommRing R]`):**
   - Proves over **every** `[CommRing R]` (`4 ×` cleared hypercharge-isospin operator) that
     `4 M_Σ - 4 M_Λ = 8 b`, `2 (4 M_N + 4 M_Ξ) - (3 (4 M_Λ) + 4 M_Σ) = 0`, and all three decuplet
     spacings equal `-4 a - 6 b` (`firstOrder_baryon_gmo_and_decuplet_equal_spacing`).
   - Evaluates the `q² (q + 1)²`-cleared rational quantum Casimirs across
     `Δ(3/2, +1), Σ*(1, 0), Ξ*(1/2, -1), Ω⁻(0, -2)` over **every** `[CommRing R]`, proving exact
     `q = 1` recovery `(14, 8, 2, -4) = 4 × (7/2, 2, 1/2, -1)` and exact cleared second differences
     `Δ²_low = c (q - 1)² (q² + q + 1)²`, `Δ²_high = c q (q - 1)² (q² + q + 1)` satisfying the
     `(M₀, a, c)`-free cross-multiplied asymmetry law
     `(q² + q + 1) · Δ²_high = q · Δ²_low` (`qCasimir_decuplet_second_differences_and_ratio`).
-/

set_option autoImplicit false

namespace QOU.EightfoldWay
namespace BaryonOctetDiquarkGmoDerivation

open QOU.Eightfold.USpinColemanGlashowLambdaSigma (Op2)
open QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit
  (op21Sigma0 projDiquarkLambda projDiquarkSigma0 projDiquarkLambda_eq projDiquarkSigma0_eq)

/-! ## Section 1: 3-Variable Schur Polynomial Cube & `U_q(sl₃)` Weyl Quantum-Dimension Identity -/

section SchurWeylCube

/-- Complete homogeneous / Schur polynomial `s_{(3)}(x₁, x₂, x₃)` of `Sym³(W₃)`. -/
def schur3_sym {R : Type*} [CommRing R] (x₁ x₂ x₃ : R) : R :=
  x₁ ^ 3 + x₂ ^ 3 + x₃ ^ 3 +
    x₁ ^ 2 * (x₂ + x₃) + x₂ ^ 2 * (x₁ + x₃) + x₃ ^ 2 * (x₁ + x₂) +
    x₁ * x₂ * x₃

/-- Mixed-symmetry Schur polynomial `s_{(2,1)}(x₁, x₂, x₃)` of the `8`-dimensional baryon octet. -/
def schur3_mix {R : Type*} [CommRing R] (x₁ x₂ x₃ : R) : R :=
  x₁ ^ 2 * (x₂ + x₃) + x₂ ^ 2 * (x₁ + x₃) + x₃ ^ 2 * (x₁ + x₂) +
    2 * x₁ * x₂ * x₃

/-- Elementary symmetric / Schur polynomial `s_{(1,1,1)}(x₁, x₂, x₃) = x₁ x₂ x₃` of `Λ³(W₃)`. -/
def schur3_alt {R : Type*} [CommRing R] (x₁ x₂ x₃ : R) : R :=
  x₁ * x₂ * x₃

/-- Balanced quantum integers `[2]_q, [3]_q, [4]_q, [5]_q` over `[CommRing R]`. -/
def qBal2 {R : Type*} [CommRing R] (q qi : R) : R := q + qi
def qBal3 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 2 + 1 + qi ^ 2
def qBal4 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3
def qBal5 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4

/-- **Universal 3-Variable Schur–Weyl Cube Identity (`[CommRing R]`):** -/
theorem schur3_cube_decomposition {R : Type*} [CommRing R] (x₁ x₂ x₃ : R) :
    schur3_sym x₁ x₂ x₃ + 2 * schur3_mix x₁ x₂ x₃ + schur3_alt x₁ x₂ x₃ =
      (x₁ + x₂ + x₃) ^ 3 ∧
    schur3_sym (1 : R) 1 1 = 10 ∧
    schur3_mix (1 : R) 1 1 = 8 ∧
    schur3_alt (1 : R) 1 1 = 1 := by
  unfold schur3_sym schur3_mix schur3_alt
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Division-Free `U_q(sl₃)` Weyl Quantum-Dimension Cube Identity (`[CommRing R]`):** -/
theorem uq_sl3_weyl_qdim_cube_identity {R : Type*} [CommRing R] {q qi : R}
    (hqi : q * qi = 1) :
    qBal2 q qi * schur3_sym (q ^ 2) 1 (qi ^ 2) = qBal4 q qi * qBal5 q qi ∧
      schur3_mix (q ^ 2) 1 (qi ^ 2) = qBal2 q qi * qBal4 q qi ∧
      qBal2 q qi * qBal4 q qi = (qBal3 q qi) ^ 2 - 1 ∧
      schur3_alt (q ^ 2) 1 (qi ^ 2) = 1 ∧
      qBal4 q qi * qBal5 q qi + 2 * (qBal2 q qi * (qBal2 q qi * qBal4 q qi)) + qBal2 q qi =
        qBal2 q qi * (qBal3 q qi) ^ 3 := by
  have hqi2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hqi
  have hsym : qBal2 q qi * schur3_sym (q ^ 2) 1 (qi ^ 2) = qBal4 q qi * qBal5 q qi := by
    unfold qBal2 qBal4 qBal5 schur3_sym
    linear_combination (q ^ 5 + q ^ 4 * qi + q ^ 3 + q * qi ^ 4 + qi ^ 5 + qi ^ 3) * hqi
  have hmix : schur3_mix (q ^ 2) 1 (qi ^ 2) = qBal2 q qi * qBal4 q qi := by
    unfold qBal2 qBal4 schur3_mix
    linear_combination (q ^ 3 * qi + q * qi ^ 3 + 2 * q * qi) * hqi
  have hoct : qBal2 q qi * qBal4 q qi = (qBal3 q qi) ^ 2 - 1 := by
    unfold qBal2 qBal4 qBal3
    linear_combination (q ^ 2 - 2 * q * qi + qi ^ 2) * hqi
  have halt : schur3_alt (q ^ 2) 1 (qi ^ 2) = 1 := by
    unfold schur3_alt
    linear_combination hqi2
  refine ⟨hsym, hmix, hoct, halt, ?_⟩
  have hc := congrArg (fun x => qBal2 q qi * x) (schur3_cube_decomposition (q ^ 2) (1 : R) (qi ^ 2)).1
  have h3 : q ^ 2 + 1 + qi ^ 2 = qBal3 q qi := rfl
  rw [h3] at hc
  calc
    qBal4 q qi * qBal5 q qi + 2 * (qBal2 q qi * (qBal2 q qi * qBal4 q qi)) + qBal2 q qi
        = qBal2 q qi * schur3_sym (q ^ 2) 1 (qi ^ 2) +
            2 * (qBal2 q qi * schur3_mix (q ^ 2) 1 (qi ^ 2)) +
            qBal2 q qi * schur3_alt (q ^ 2) 1 (qi ^ 2) := by
            rw [hsym, hmix, halt]; ring
    _ = qBal2 q qi *
          (schur3_sym (q ^ 2) 1 (qi ^ 2) + 2 * schur3_mix (q ^ 2) 1 (qi ^ 2) +
            schur3_alt (q ^ 2) 1 (qi ^ 2)) := by ring
    _ = qBal2 q qi * (qBal3 q qi) ^ 3 := hc

end SchurWeylCube

/-! ## Section 2: Temperley–Lieb `(u, d)` Diquark Exchange `e₁₂` & `Λ⁰–Σ⁰` Hyperfine Splitting -/

section DiquarkTemperleyLiebExchange

/-- Temperley–Lieb `(u, d)` diquark exchange operator `e₁₂ = q · I₂ - σ₁` on `S^{(2,1)}` in `Op2 R`. -/
def tlExchange12 {R : Type*} [CommRing R] (q qi : R) : Op2 R :=
  Op2.smul q 1 - op21Sigma0 q qi

/-- Diquark colour-magnetic / Hecke hyperfine Hamiltonian `H_hf = M_uds · I₂ - κ_hf · e₁₂` in `Op2 R`. -/
def hyperfineDiquarkHamiltonian {R : Type*} [CommRing R] (q qi M_uds κ_hf : R) : Op2 R :=
  Op2.smul M_uds 1 - Op2.smul κ_hf (tlExchange12 q qi)

/-- **Cleared Temperley–Lieb Relation, `(0, [2]_q)` `Σ⁰/Λ⁰` Eigenvalues, and Hyperfine Splitting (`[CommRing R]`):** -/
theorem tlExchange12_diquark_eigenvalues_and_hyperfine_split {R : Type*} [CommRing R]
    {q qi : R} (M_uds κ_hf : R) (hqi : q * qi = 1) :
    tlExchange12 q qi * tlExchange12 q qi = Op2.smul (qBal2 q qi) (tlExchange12 q qi) ∧
      tlExchange12 q qi * projDiquarkSigma0 q qi = 0 ∧
      (projDiquarkSigma0 q qi * tlExchange12 q qi).trace = 0 ∧
      tlExchange12 q qi * projDiquarkLambda q qi =
        Op2.smul (qBal2 q qi) (projDiquarkLambda q qi) ∧
      (projDiquarkLambda q qi * tlExchange12 q qi).trace = (qBal2 q qi) ^ 2 ∧
      (projDiquarkSigma0 q qi * hyperfineDiquarkHamiltonian q qi M_uds κ_hf).trace -
        (projDiquarkLambda q qi * hyperfineDiquarkHamiltonian q qi M_uds κ_hf).trace =
        κ_hf * (qBal2 q qi) ^ 2 ∧
      qBal3 q qi - 1 = q ^ 2 + qi ^ 2 ∧
      q ^ 2 + qi ^ 2 = (qBal2 q qi) ^ 2 - 2 := by
  have htl : tlExchange12 q qi = ⟨q + qi, 1, 0, 0⟩ := by
    unfold tlExchange12 op21Sigma0
    ext <;> simp <;> ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [htl]
    unfold qBal2; ext <;> simp <;> ring
  · rw [htl, projDiquarkSigma0_eq]
    ext <;> simp <;> ring
  · rw [projDiquarkSigma0_eq, htl]
    unfold Op2.trace; simp
  · rw [htl, projDiquarkLambda_eq]
    unfold qBal2; ext <;> simp <;> ring
  · rw [projDiquarkLambda_eq, htl]
    unfold qBal2 Op2.trace; simp; try ring
  · unfold hyperfineDiquarkHamiltonian
    rw [projDiquarkSigma0_eq, projDiquarkLambda_eq, htl]
    unfold qBal2 Op2.trace; simp; try ring
  · unfold qBal3; ring
  · unfold qBal2
    linear_combination -2 * hqi

end DiquarkTemperleyLiebExchange

/-! ## Section 3: First-Order Baryon GMO & 2nd-Order Quantum Casimir Decuplet Asymmetry (`[CommRing R]`) -/

section FirstOrderGmoAndQuantumDecuplet

/-- Cleared (`4 ×`) first-order `SU(3)_f`-breaking hadron mass operator
`4 M(I, Y) = 4 M₀ + 4 a Y + b ((2I)(2I + 2) - Y²)` over **every** `[CommRing R]` (`twoI = 2 I`). -/
def fourFirstOrderHadronMass {R : Type*} [CommRing R] (M₀ a b twoI Y_val : R) : R :=
  4 * M₀ + 4 * a * Y_val + b * (twoI * (twoI + 2) - Y_val ^ 2)

/-- **Division-Free First-Order Baryon Octet GMO Cancellation, `Σ–Λ` Split `8b = 4(2b)`, & Decuplet Equal Spacing (`[CommRing R]`):** -/
theorem firstOrder_baryon_gmo_and_decuplet_equal_spacing {R : Type*} [CommRing R]
    (M₀ a b : R) :
    let mN4 := fourFirstOrderHadronMass M₀ a b 1 1
    let mXi4 := fourFirstOrderHadronMass M₀ a b 1 (-1)
    let mLam4 := fourFirstOrderHadronMass M₀ a b 0 0
    let mSig4 := fourFirstOrderHadronMass M₀ a b 2 0
    let mDel4 := fourFirstOrderHadronMass M₀ a b 3 1
    let mSigS4 := fourFirstOrderHadronMass M₀ a b 2 0
    let mXiS4 := fourFirstOrderHadronMass M₀ a b 1 (-1)
    let mOm4 := fourFirstOrderHadronMass M₀ a b 0 (-2)
    mSig4 - mLam4 = 8 * b ∧
      2 * (mN4 + mXi4) - (3 * mLam4 + mSig4) = 0 ∧
      mSigS4 - mDel4 = -4 * a - 6 * b ∧
      mXiS4 - mSigS4 = -4 * a - 6 * b ∧
      mOm4 - mXiS4 = -4 * a - 6 * b := by
  dsimp only [fourFirstOrderHadronMass]
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Cleared (`q² (q + 1)² ×`) quantum Casimir `q⁶ + 2q⁵ + 3q⁴ + 2q³ + 3q² + 2q + 1` on `Δ(3/2, +1)`. -/
def qCasimirDecupletDeltaCleared {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 6 + 2 * q ^ 5 + 3 * q ^ 4 + 2 * q ^ 3 + 3 * q ^ 2 + 2 * q + 1

/-- Cleared (`q² (q + 1)² ×`) quantum Casimir `q (q² + 1)(q + 1)²` on `Σ*(1, 0)`. -/
def qCasimirDecupletSigmaStarCleared {R : Type*} [CommRing R] (q : R) : R :=
  q * (q ^ 2 + 1) * (q + 1) ^ 2

/-- Cleared (`q² (q + 1)² ×`) quantum Casimir `q² (q² + 1)` on `Ξ*(1/2, -1)`. -/
def qCasimirDecupletXiStarCleared {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 2 * (q ^ 2 + 1)

/-- Cleared (`q² (q + 1)² ×`) quantum Casimir `-q² (q + 1)²` on `Ω⁻(0, -2)`. -/
def qCasimirDecupletOmegaCleared {R : Type*} [CommRing R] (q : R) : R :=
  -(q ^ 2 * (q + 1) ^ 2)

/-- Cleared (`q² (q + 1)² ×`) decuplet mass operator `q² (q + 1)² (M₀ + a Y) + c · d_cleared`. -/
def qDecupletMassCleared {R : Type*} [CommRing R] (M₀ a c q dCleared Y : R) : R :=
  q ^ 2 * (q + 1) ^ 2 * (M₀ + a * Y) + c * dCleared

/-- **Division-Free Quantum Casimir Decuplet Second-Difference Asymmetry Theorem (`[CommRing R]`):**
Over **every** commutative ring `R`:
1. Classical `q = 1` recovery (with clearing factor `1² · 2² = 4`):
   `(d_Δ^c(1), d_{Σ*}^c(1), d_{Ξ*}^c(1), d_Ω^c(1)) = (14, 8, 2, -4) = 4 × (7/2, 2, 1/2, -1)`;
2. Exact cleared lower second difference:
   `M_c(Ξ*) - 2 M_c(Σ*) + M_c(Δ) = c · (q - 1)² · (q² + q + 1)²`;
3. Exact cleared upper second difference:
   `M_c(Ω⁻) - 2 M_c(Ξ*) + M_c(Σ*) = c · q · (q - 1)² · (q² + q + 1)`;
4. Universal `(M₀, a, c)`-free cross-multiplied asymmetry law (`upper / lower = q / (q² + q + 1) = 1 / (q + 1 + q⁻¹)`):
   `(q² + q + 1) · (M_c(Ω⁻) - 2 M_c(Ξ*) + M_c(Σ*)) = q · (M_c(Ξ*) - 2 M_c(Σ*) + M_c(Δ))`. -/
theorem qCasimir_decuplet_second_differences_and_ratio {R : Type*} [CommRing R]
    (M₀ a c q : R) :
    let mDel := qDecupletMassCleared M₀ a c q (qCasimirDecupletDeltaCleared q) 1
    let mSigS := qDecupletMassCleared M₀ a c q (qCasimirDecupletSigmaStarCleared q) 0
    let mXiS := qDecupletMassCleared M₀ a c q (qCasimirDecupletXiStarCleared q) (-1)
    let mOm := qDecupletMassCleared M₀ a c q (qCasimirDecupletOmegaCleared q) (-2)
    (qCasimirDecupletDeltaCleared (1 : R) = 14 ∧
      qCasimirDecupletSigmaStarCleared (1 : R) = 8 ∧
      qCasimirDecupletXiStarCleared (1 : R) = 2 ∧
      qCasimirDecupletOmegaCleared (1 : R) = -4) ∧
      mXiS - 2 * mSigS + mDel = c * (q - 1) ^ 2 * (q ^ 2 + q + 1) ^ 2 ∧
      mOm - 2 * mXiS + mSigS = c * q * (q - 1) ^ 2 * (q ^ 2 + q + 1) ∧
      (q ^ 2 + q + 1) * (mOm - 2 * mXiS + mSigS) = q * (mXiS - 2 * mSigS + mDel) := by
  dsimp only [qDecupletMassCleared, qCasimirDecupletDeltaCleared,
    qCasimirDecupletSigmaStarCleared, qCasimirDecupletXiStarCleared,
    qCasimirDecupletOmegaCleared]
  refine ⟨⟨by ring, by ring, by ring, by ring⟩, by ring, by ring, by ring⟩

end FirstOrderGmoAndQuantumDecuplet

end BaryonOctetDiquarkGmoDerivation
end QOU.EightfoldWay
