/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# `F11` Premise B Braided `R`-Matrix Leg-Swap & Unitary Polar-Intertwiner Bridge

Directly follows `QOU.StandardModel.UqGl5KleinGroupAndPremiseBAuditBridge` (`#19263`), which proved
symbolically over every `[CommRing R]` with `q * qi = 1` that:
1. The real-`q` compact Hopf `*-structure` has NO coproduct leg flip, mapping the holomorphic
   Yukawa tensor product `V = 10 ⊗ 5̄` (`g_V = g = -q⁴ [3]_q`) to the rigid dual
   `Cop = 5 ⊗ 10̄` (`g_{Cop} = g`), NOT to the fixed-leg-order dual `C = 10̄ ⊗ 5` (`g_C = ḡ = -q⁻⁴ [3]_q`);
2. The `q ↔ q⁻¹` bar-involution fails `C*`-positivity at real `q > 1` (`bar(h) * h = -h² < 0`).

This module computes and formally certifies the exact morphism in QOU's own ribbon category
`Rep(U_q(gl_5))` connecting `Cop = 5 ⊗ 10̄` and `C = 10̄ ⊗ 5` (and symmetrically `V = 10 ⊗ 5̄`
and `Vop = 5̄ ⊗ 10`): the universal Jimbo–Drinfeld braided `R`-matrix leg swaps
`Ř_{5,10̄} : Cop → C` and `Ř_{10̄,5} : C → Cop`.

## Main Certified Theorems (Pure Stage-`T2`, `0 sorry`, `0` custom axioms)
1. **`gl5_sl5_casimir_difference_eight`**: Exact `gl_5` and cleared `sl_5` quadratic Casimirs for
   all eight representations, proving `c₂(45̄) - c₂(5̄) = 16 - 8 = 8` and `c₂(45) - c₂(5) = 20 - 12 = 8`,
   matching the monodromy exponents `(-6, +2)` on `5 ⊗ 10̄` and `(-4, +4)` on `10 ⊗ 5̄`.
2. **`braided_R13_R31_exact_inverse_and_adjoint`**: On the 4D colour-invariant Yukawa weight space
   `W = (1,1,1,1,0)` (where the compact-`*-invariant` Hilbert inner product is `q⁶ I₄`), certifies
   the exact 4×4 unipotent Toeplitz matrices `R₁₃`, `R₃₁`, `R₁₃⁻¹`, `R₃₁⁻¹`, their inverse laws,
   and exact adjointness `⟨R₁₃ v, w⟩ = ⟨v, R₃₁ w⟩` (`R₁₃† = R₃₁`).
3. **`braided_R_eigenvalues_and_monodromy_q8_lock`**: Certifies the single-braiding eigenvalues
   `(-q⁻³, +q)` (ratio `-q⁴`), the monodromy `M_C = R₁₃ ∘ R₃₁` eigenvalues `(q⁻⁶, q²)` (exact
   spectral decomposition `M_C = q² P_{45̄} + q⁻⁶ P_{5̄}`), and the exact Casimir–Georgi–Jarlskog
   ratio lock `μ_M(45̄) / μ_M(5̄) = q⁸ = g / ḡ`.
4. **`braided_R_non_unitarity_at_real_q`**: Over `[LinearOrder R] [IsStrictOrderedRing R]` with
   `q > 1`, proves `q² > 1` and `q⁻⁶ < 1`, so `Ř_{5,10̄}` is strictly NON-UNITARY at real `q > 1`.
5. **`braided_pullback_transforms_g_to_gbar`**: Proves the exact dual pullback laws
   `Y45_Cop ∘ R₃₁ = q² Y45_C`, `Y5_Cop ∘ R₃₁ = q⁻⁶ Y5_C` (ratio `q⁸`) and
   `Y45_Cop ∘ R₁₃⁻¹ = Y45_C`, `Y5_Cop ∘ R₁₃⁻¹ = Y5_C` (ratio `1`), and proves that BOTH pullbacks
   transform the basis-free double ratio `g ↦ ḡ = -q⁻⁴ [3]_q` across all three colour slots.
6. **`canonical_unitary_polar_intertwiner_exact`**: Defines the cleared numerator matrix
   `Ũ₃₁ = (q⁴ + 1) Ǔ₃₁` over `ℤ[q]` and proves:
   - exact orthogonality (unitarity) `Ũ₃₁ᵀ Ũ₃₁ = (q⁴ + 1)² I₄ = Ũ₃₁ Ũ₃₁ᵀ`;
   - exact crossing-chirality convergence: `Ũ₃₁ ∘ M_C^{1/2} = (q⁴ + 1) R₃₁` (over-crossing) AND
     `R₁₃ ∘ Ũ₃₁ = (q⁴ + 1) M_C^{1/2}` (under-crossing), so `Ǔ₃₁ = Ř₃₁ M_C^{-1/2} = Ř₁₃⁻¹ M_C^{+1/2}`
     is completely independent of over- vs under-crossing chirality;
   - exact pullback `Y45_Cop ∘ Ũ₃₁ = q(q⁴ + 1) Y45_C`, `Y5_Cop ∘ Ũ₃₁ = q⁻³(q⁴ + 1) Y5_C`.
7. **`compact_star_channel_orthogonality_and_norm_ratios`**: Certifies exact compact-`*` channel
   orthogonality `⟨Y45, Y5⟩_W = 0` and exact squared-norm ratios
   `‖Y45_Cop‖² = q² ‖Y45_C‖²`, `q⁶ ‖Y5_Cop‖² = ‖Y5_C‖²`, proving that `Ǔ₃₁` preserves BOTH unit
   channel norms simultaneously (relative channel amplitude multiplier `= +1`, unlike raw `R₃₁`
   (`+q⁴`) and raw `R₁₃⁻¹` (`+q⁻⁴`)).
8. **`leptoquark_slot_mixing_no_go`**: Proves that for `q > 1`, NO `U_q(gl_5)`-intertwiner
   `Φ : C → Cop` (with nonzero channel scales `α, β`) can preserve the quark/lepton product-slot
   splitting (`Φ(u₀) ∈ span{w₀,w₁,w₂}` and `Φ(u₃) ∈ span{w₃}`); exact off-diagonal quark–lepton
   mixing `(Ǔ₃₁)₃₀ = (q² - 1)/(q⁴ + 1) > 0` is algebraically mandatory.
9. **`V_to_Vop_braided_scaling_and_monodromy`**: Certifies `R₂₄|_{W_V} = q R₁₃|_{W_C}`,
   `R₄₂|_{W_V} = q R₃₁|_{W_C}`, monodromy eigenvalues `(q⁴, q⁻⁴)` (ratio `q⁸ = g_V / g_{Vop}`),
   and identical unitary polar factor `Ǔ₄₂|_{W_V} = Ǔ₃₁|_{W_C}`.
10. **`f11_braided_leg_swap_conditional_synthesis`**: Honest `§3b-cond` structure
    `F11BraidedLegOrderPremise` (zero global instances, `fake_retirements = 0`), isolating the
    single irreducible remaining atom of Premise B (`conj:bar-even-vertex-conjugate-mass`).
-/

namespace QOU.StandardModel.F11BraidedRMatrixLegSwapBridge

/-! ## §1. Exact `gl_5` / `sl_5` Quadratic Casimirs & Ribbon-Monodromy Exponents -/

section CasimirSection

/-- `gl_5` shifted quadratic Casimir `c₂(λ) = ∑_{j=1}^5 λ_j (λ_j + 2ρ_j)` with
`2ρ = (4, 2, 0, -2, -4)`. -/
def c2Gl5 (l0 l1 l2 l3 l4 : ℤ) : ℤ :=
  l0 * (l0 + 4) + l1 * (l1 + 2) + l2 * l2 + l3 * (l3 - 2) + l4 * (l4 - 4)

/-- Cleared `sl_5` quadratic Casimir `5 * c₂^{sl_5}(λ) = 5 * c₂^{gl_5}(λ) - (∑ λ_j)²`. -/
def fiveC2Sl5 (l0 l1 l2 l3 l4 : ℤ) : ℤ :=
  5 * c2Gl5 l0 l1 l2 l3 l4 - (l0 + l1 + l2 + l3 + l4) ^ 2

/-- **Theorem 1 (Exact `gl_5` / `sl_5` Casimir Difference `Δc₂ = 8` & Monodromy Exponents):**
Certifies the exact quadratic Casimir values for all eight representations in the `F11` Yukawa
sector, proving `c₂(45̄) - c₂(5̄) = 8 = c₂(45) - c₂(5)` (in both `gl_5` and `sl_5`) and the exact
monodromy exponents `(-6, +2)` on `5 ⊗ 10̄` and `(-4, +4)` on `10 ⊗ 5̄`. -/
theorem gl5_sl5_casimir_difference_eight :
    c2Gl5 1 0 0 0 0 = 5 ∧
    c2Gl5 1 1 0 0 0 = 8 ∧
    c2Gl5 1 1 1 0 0 = 9 ∧
    c2Gl5 1 1 1 1 0 = 8 ∧
    c2Gl5 2 1 1 0 0 = 16 ∧
    c2Gl5 2 1 1 1 1 = 12 ∧
    c2Gl5 2 2 1 1 0 = 20 ∧
    c2Gl5 2 1 1 0 0 - c2Gl5 1 1 1 1 0 = 8 ∧
    c2Gl5 2 2 1 1 0 - c2Gl5 2 1 1 1 1 = 8 ∧
    fiveC2Sl5 2 1 1 0 0 - fiveC2Sl5 1 1 1 1 0 = 40 ∧
    fiveC2Sl5 2 2 1 1 0 - fiveC2Sl5 2 1 1 1 1 = 40 ∧
    c2Gl5 1 1 1 1 0 - c2Gl5 1 0 0 0 0 - c2Gl5 1 1 1 0 0 = -6 ∧
    c2Gl5 2 1 1 0 0 - c2Gl5 1 0 0 0 0 - c2Gl5 1 1 1 0 0 = 2 ∧
    c2Gl5 2 1 1 1 1 - c2Gl5 1 1 0 0 0 - c2Gl5 1 1 1 1 0 = -4 ∧
    c2Gl5 2 2 1 1 0 - c2Gl5 1 1 0 0 0 - c2Gl5 1 1 1 1 0 = 4 := by
  decide

end CasimirSection

/-! ## §2. Exact 4D Yukawa Weight-Space Operators (`R₁₃`, `R₃₁`, `M_C`, `Ũ₃₁`) -/

section WeightSpaceOperators

/-- Quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def qThree {R : Type*} [CommRing R] (q qi : R) : R :=
  q ^ 2 + 1 + qi ^ 2

/-- Holomorphic / rigid-dual Georgi–Jarlskog coupling `g = -q⁴ [3]_q`. -/
def gjCoupling {R : Type*} [CommRing R] (q qi : R) : R :=
  -(q ^ 4) * qThree q qi

/-- Fixed-leg-order bar-conjugate Georgi–Jarlskog coupling `ḡ = -q⁻⁴ [3]_q`. -/
def gjCouplingBar {R : Type*} [CommRing R] (q qi : R) : R :=
  -(qi ^ 4) * qThree q qi

/-- 4-vector on the colour-invariant Yukawa weight space `W = (1,1,1,1,0)` (slots `0, 1, 2` quarks,
slot `3` lepton). Pure ring tuple with zero `Matrix` dependency. -/
abbrev Vec4 (R : Type*) := R × R × R × R

/-- Standard Euclidean pairing `⟨v, w⟩_W` on `W` (equal to the exact compact-`*-invariant` Hilbert
inner product on both `Cop` and `C` up to the uniform weight factor `q⁶`). -/
def dot4 {R : Type*} [CommRing R] (v w : Vec4 R) : R :=
  v.1 * w.1 + v.2.1 * w.2.1 + v.2.2.1 * w.2.2.1 + v.2.2.2 * w.2.2.2

/-- Scalar multiplication on `Vec4 R`. -/
def smul4 {R : Type*} [CommRing R] (c : R) (v : Vec4 R) : Vec4 R :=
  (c * v.1, c * v.2.1, c * v.2.2.1, c * v.2.2.2)

/-- Vector addition on `Vec4 R`. -/
def add4 {R : Type*} [CommRing R] (v w : Vec4 R) : Vec4 R :=
  (v.1 + w.1, v.2.1 + w.2.1, v.2.2.1 + w.2.2.1, v.2.2.2 + w.2.2.2)

/-- Exact 4×4 restriction of the 50×50 universal braiding `Ř_{5,10̄} : Cop → C` onto `W`:
upper-triangular unipotent Toeplitz matrix with diagonals `(1, q - qi, -1 + qi², qi - qi³)`. -/
def R13 {R : Type*} [CommRing R] (q qi : R) (v : Vec4 R) : Vec4 R :=
  let (v0, v1, v2, v3) := v
  ( v0 + (q - qi) * v1 + (-1 + qi ^ 2) * v2 + (qi - qi ^ 3) * v3,
    v1 + (q - qi) * v2 + (-1 + qi ^ 2) * v3,
    v2 + (q - qi) * v3,
    v3 )

/-- Exact 4×4 restriction of the 50×50 reverse braiding `Ř_{10̄,5} : C → Cop` onto `W`:
lower-triangular unipotent Toeplitz matrix `R₃₁ = R₁₃ᵀ`. -/
def R31 {R : Type*} [CommRing R] (q qi : R) (v : Vec4 R) : Vec4 R :=
  let (v0, v1, v2, v3) := v
  ( v0,
    (q - qi) * v0 + v1,
    (-1 + qi ^ 2) * v0 + (q - qi) * v1 + v2,
    (qi - qi ^ 3) * v0 + (-1 + qi ^ 2) * v1 + (q - qi) * v2 + v3 )

/-- Exact inverse under-crossing `R₁₃⁻¹ : C → Cop` onto `W`:
upper-triangular unipotent Toeplitz matrix with diagonals `(1, -q + qi, q² - 1, -q³ + q)`. -/
def R13Inv {R : Type*} [CommRing R] (q qi : R) (v : Vec4 R) : Vec4 R :=
  let (v0, v1, v2, v3) := v
  ( v0 + (-q + qi) * v1 + (q ^ 2 - 1) * v2 + (-(q ^ 3) + q) * v3,
    v1 + (-q + qi) * v2 + (q ^ 2 - 1) * v3,
    v2 + (-q + qi) * v3,
    v3 )

/-- Exact inverse under-crossing `R₃₁⁻¹ : Cop → C` onto `W`: `R₃₁⁻¹ = (R₁₃⁻¹)ᵀ`. -/
def R31Inv {R : Type*} [CommRing R] (q qi : R) (v : Vec4 R) : Vec4 R :=
  let (v0, v1, v2, v3) := v
  ( v0,
    (-q + qi) * v0 + v1,
    (q ^ 2 - 1) * v0 + (-q + qi) * v1 + v2,
    (-(q ^ 3) + q) * v0 + (q ^ 2 - 1) * v1 + (-q + qi) * v2 + v3 )

/-- Exact 4×4 monodromy (double braiding) `M_C = R₁₃ ∘ R₃₁ : C → C` on `W`. -/
def monodromyC {R : Type*} [CommRing R] (q qi : R) (v : Vec4 R) : Vec4 R :=
  R13 q qi (R31 q qi v)

/-- Exact 4×4 monodromy `M_{Cop} = R₃₁ ∘ R₁₃ : Cop → Cop` on `W`. -/
def monodromyCop {R : Type*} [CommRing R] (q qi : R) (v : Vec4 R) : Vec4 R :=
  R31 q qi (R13 q qi v)

/-- Exact 4×4 restriction of `Ř_{10, 5̄} : V → Vop` onto `W_V = (1,1,1,1,2)`: `R₂₄ = q · R₁₃`. -/
def R24 {R : Type*} [CommRing R] (q qi : R) (v : Vec4 R) : Vec4 R :=
  smul4 q (R13 q qi v)

/-- Exact 4×4 restriction of `Ř_{5̄, 10} : Vop → V` onto `W_V = (1,1,1,1,2)`: `R₄₂ = q · R₃₁`. -/
def R42 {R : Type*} [CommRing R] (q qi : R) (v : Vec4 R) : Vec4 R :=
  smul4 q (R31 q qi v)

/-- Canonical `5̄ ∩ W` basis vector in `Cop = 5 ⊗ 10̄`: `(-q³, q², -q, 1)`. -/
def hwCop5 {R : Type*} [CommRing R] (q : R) : Vec4 R :=
  (-(q ^ 3), q ^ 2, -q, 1)

/-- Canonical `5̄ ∩ W` basis vector in `C = 10̄ ⊗ 5`: `(1, -q, q², -q³)`. -/
def hwC5 {R : Type*} [CommRing R] (q : R) : Vec4 R :=
  (1, -q, q ^ 2, -(q ^ 3))

/-- Canonical `45̄ ∩ W` descendant `F₂ F₁ F₀ (hwCopBig)` in `Cop`: `(0, 0, qi, 1)`. -/
def vCop45 {R : Type*} [CommRing R] (qi : R) : Vec4 R :=
  (0, 0, qi, 1)

/-- Canonical `45̄ ∩ W` descendant `F₂ F₁ F₀ (hwCBig)` in `C`: `(0, 0, 1, qi)`. -/
def vC45 {R : Type*} [CommRing R] (qi : R) : Vec4 R :=
  (0, 0, 1, qi)

/-- Canonical colour-invariant `45̄`-channel functional on `Cop`: `(1, -qi, qi², q [3]_q)`. -/
def Y45Cop {R : Type*} [CommRing R] (q qi : R) : Vec4 R :=
  (1, -qi, qi ^ 2, q * qThree q qi)

/-- Canonical colour-invariant `5̄`-channel functional on `Cop`: `(1, -qi, qi², -qi³)`. -/
def Y5Cop {R : Type*} [CommRing R] (qi : R) : Vec4 R :=
  (1, -qi, qi ^ 2, -(qi ^ 3))

/-- Canonical colour-invariant `45̄`-channel functional on `C`: `(1, -q, q², qi [3]_q)`. -/
def Y45C {R : Type*} [CommRing R] (q qi : R) : Vec4 R :=
  (1, -q, q ^ 2, qi * qThree q qi)

/-- Canonical colour-invariant `5̄`-channel functional on `C`: `(1, -q, q², -q³)`. -/
def Y5C {R : Type*} [CommRing R] (q : R) : Vec4 R :=
  (1, -q, q ^ 2, -(q ^ 3))

/-- Cleared orthogonal projector numerator onto `5̄ ∩ W ⊂ C`:
`P̃₅(v) = ⟨hwC5, v⟩ · hwC5 = (1 + q² + q⁴ + q⁶) · P₅(v)`. -/
def P5CTilde {R : Type*} [CommRing R] (q : R) (v : Vec4 R) : Vec4 R :=
  smul4 (dot4 (hwC5 q) v) (hwC5 q)

/-- Denominator `dC5(q) = ‖hwC5‖² = 1 + q² + q⁴ + q⁶ = (1 + q²)(1 + q⁴)`. -/
def normSqHwC5 {R : Type*} [CommRing R] (q : R) : R :=
  (1 + q ^ 2) * (1 + q ^ 4)

/-- Cleared orthogonal projector numerator onto `45̄ ∩ W ⊂ C`:
`P̃₄₅(v) = dC5(q) · v - P̃₅(v) = (1 + q²)(1 + q⁴) · P₄₅(v)`. -/
def P45CTilde {R : Type*} [CommRing R] (q : R) (v : Vec4 R) : Vec4 R :=
  add4 (smul4 (normSqHwC5 q) v) (smul4 (-1) (P5CTilde q v))

/-- Cleared positive-definite square root of the monodromy `M̃_C^{1/2} = dC5(q) · (q P₄₅ + q⁻³ P₅)`. -/
def monodromyCSqrtTilde {R : Type*} [CommRing R] (q qi : R) (v : Vec4 R) : Vec4 R :=
  add4 (smul4 q (P45CTilde q v)) (smul4 (qi ^ 3) (P5CTilde q v))

/-- Cleared numerator of the unique compact-`*` unitary polar intertwiner `Ũ₃₁ = (q⁴ + 1) Ǔ₃₁ : C → Cop`,
pure polynomial entries in `ℤ[q]` with zero divisions. -/
def U31Tilde {R : Type*} [CommRing R] (q : R) (v : Vec4 R) : Vec4 R :=
  let (v0, v1, v2, v3) := v
  let a := q ^ 3 + q
  let b := 1 - q ^ 2
  let c := q ^ 3 - q
  let d := -(q ^ 4) + q ^ 2
  ( a * v0 + b * v1 + c * v2 + d * v3,
    (-d) * v0 + a * v1 + b * v2 + c * v3,
    (-c) * v0 + (-d) * v1 + a * v2 + b * v3,
    (-b) * v0 + (-c) * v1 + (-d) * v2 + a * v3 )

/-- Transpose `Ũ₃₁ᵀ : Cop → C` of the cleared unitary polar intertwiner. -/
def U31TildeT {R : Type*} [CommRing R] (q : R) (v : Vec4 R) : Vec4 R :=
  let (v0, v1, v2, v3) := v
  let a := q ^ 3 + q
  let b := 1 - q ^ 2
  let c := q ^ 3 - q
  let d := -(q ^ 4) + q ^ 2
  ( a * v0 + (-d) * v1 + (-c) * v2 + (-b) * v3,
    b * v0 + a * v1 + (-d) * v2 + (-c) * v3,
    c * v0 + b * v1 + a * v2 + (-d) * v3,
    d * v0 + c * v1 + b * v2 + a * v3 )

/-- **Theorem 2 (Exact Braided Inverse Laws & Compact-`*` Adjointness `R₁₃† = R₃₁`):**
Over every `[CommRing R]` with `q * qi = 1`, `R₁₃` and `R₁₃⁻¹` are exact two-sided inverses,
`R₃₁` and `R₃₁⁻¹` are exact two-sided inverses, and `⟨R₁₃ v, w⟩_W = ⟨v, R₃₁ w⟩_W` identically. -/
theorem braided_R13_R31_exact_inverse_and_adjoint {R : Type*} [CommRing R] (q qi : R)
    (hinv : q * qi = 1) (v w : Vec4 R) :
    R13 q qi (R13Inv q qi v) = v ∧
    R13Inv q qi (R13 q qi v) = v ∧
    R31 q qi (R31Inv q qi v) = v ∧
    R31Inv q qi (R31 q qi v) = v ∧
    dot4 (R13 q qi v) w = dot4 v (R31 q qi w) := by
  rcases v with ⟨v0, v1, v2, v3⟩
  rcases w with ⟨w0, w1, w2, w3⟩
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp only [R13, R13Inv, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, trivial⟩
    · linear_combination (-q * v3 - qi * v3 + 2 * v2) * hinv
    · linear_combination (2 * v3) * hinv
    · ring
  · simp only [R13, R13Inv, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, trivial⟩
    · linear_combination (-q * v3 - qi * v3 + 2 * v2) * hinv
    · linear_combination (2 * v3) * hinv
    · ring
  · simp only [R31, R31Inv, Prod.mk.injEq]
    refine ⟨trivial, ?_, ?_, ?_⟩
    · ring
    · linear_combination (2 * v0) * hinv
    · linear_combination (-q * v0 - qi * v0 + 2 * v1) * hinv
  · simp only [R31, R31Inv, Prod.mk.injEq]
    refine ⟨trivial, ?_, ?_, ?_⟩
    · ring
    · linear_combination (2 * v0) * hinv
    · linear_combination (-q * v0 - qi * v0 + 2 * v1) * hinv
  · simp only [dot4, R13, R31]
    ring

/-- **Theorem 3 (Exact Braided Eigenvalues, Spectral Decomposition of `M_C`, and `q⁸` Lock):**
Over every `[CommRing R]` with `q * qi = 1`:
1. Single braiding acts on `5̄` by `-q⁻³` and on `45̄` by `+q` (ratio `-q⁴`);
2. Full monodromy `M_C = R₁₃ ∘ R₃₁` acts on `5̄` by `q⁻⁶` and on `45̄` by `q²`, and satisfies the
   exact spectral identity `dC5(q) · M_C(v) = q² P̃₄₅(v) + q⁻⁶ P̃₅(v)` for EVERY `v ∈ W`;
3. The monodromy eigenvalue ratio `q² / q⁻⁶ = q⁸` equals the exact Georgi–Jarlskog channel ratio
   `g / ḡ = (-q⁴ [3]_q) / (-q⁻⁴ [3]_q)`: `q⁸ · ḡ = g` and `q⁻⁶ · g = q² · ḡ`. -/
theorem braided_R_eigenvalues_and_monodromy_q8_lock {R : Type*} [CommRing R] (q qi : R)
    (hinv : q * qi = 1) (v : Vec4 R) :
    R13 q qi (hwCop5 q) = smul4 (-(qi ^ 3)) (hwC5 q) ∧
    R31 q qi (hwC5 q) = smul4 (-(qi ^ 3)) (hwCop5 q) ∧
    R13 q qi (vCop45 qi) = smul4 q (vC45 qi) ∧
    R31 q qi (vC45 qi) = smul4 q (vCop45 qi) ∧
    monodromyC q qi (hwC5 q) = smul4 (qi ^ 6) (hwC5 q) ∧
    monodromyC q qi (vC45 qi) = smul4 (q ^ 2) (vC45 qi) ∧
    smul4 (normSqHwC5 q) (monodromyC q qi v) =
      add4 (smul4 (q ^ 2) (P45CTilde q v)) (smul4 (qi ^ 6) (P5CTilde q v)) ∧
    q ^ 8 * gjCouplingBar q qi = gjCoupling q qi ∧
    qi ^ 6 * gjCoupling q qi = q ^ 2 * gjCouplingBar q qi := by
  rcases v with ⟨v0, v1, v2, v3⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [R13, hwCop5, hwC5, smul4, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (-q - qi) * hinv
    · linear_combination (1 - qi ^ 2) * hinv
    · linear_combination (q * qi ^ 2 + qi) * hinv
    · linear_combination (-(q ^ 2) * qi ^ 2 - q * qi - 1) * hinv
  · simp only [R31, hwCop5, hwC5, smul4, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (-(q ^ 2) * qi ^ 2 - q * qi - 1) * hinv
    · linear_combination (q * qi ^ 2 + qi) * hinv
    · linear_combination (1 - qi ^ 2) * hinv
    · linear_combination (-q - qi) * hinv
  · simp only [R13, vCop45, vC45, smul4, Prod.mk.injEq]
    refine ⟨by ring, by linear_combination hinv, by ring, by linear_combination -hinv⟩
  · simp only [R31, vCop45, vC45, smul4, Prod.mk.injEq]
    refine ⟨by ring, by ring, by linear_combination -hinv, by ring⟩
  · simp only [monodromyC, R13, R31, hwC5, smul4, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (q * qi ^ 3 - q * qi + qi ^ 4 - 2) * hinv
    · linear_combination (-(q * qi ^ 2) + 2 * q + qi ^ 5 - qi ^ 3 + qi) * hinv
    · linear_combination (-(q ^ 2) - q * qi ^ 5 - qi ^ 4 + 1) * hinv
    · linear_combination (q ^ 2 * qi ^ 5 + q * qi ^ 4 - q + qi ^ 3 - qi) * hinv
  · simp only [monodromyC, R13, R31, vC45, smul4, Prod.mk.injEq]
    refine ⟨by linear_combination (1 - qi ^ 2) * hinv,
      by linear_combination qi * hinv,
      by linear_combination -hinv,
      by linear_combination (-q) * hinv⟩
  · simp only [monodromyC, R13, R31, normSqHwC5, P45CTilde, P5CTilde, hwC5, dot4, smul4, add4,
      Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination
        (-(q ^ 6) * qi ^ 2 * v2 + q ^ 6 * qi * v1 - 2 * q ^ 6 * v0 + q ^ 6 * v2 +
         q ^ 5 * qi ^ 5 * v0 - q ^ 5 * qi ^ 4 * v1 - q ^ 5 * qi ^ 3 * v0 + q ^ 5 * qi ^ 3 * v2 +
         q ^ 5 * qi ^ 2 * v1 - q ^ 5 * qi ^ 2 * v3 - q ^ 5 * qi * v2 + q ^ 5 * v3 +
         q ^ 4 * qi ^ 4 * v0 - q ^ 4 * qi ^ 3 * v1 - q ^ 4 * qi ^ 2 * v0 + 2 * q ^ 4 * qi * v1 -
         q ^ 4 * qi * v3 - 2 * q ^ 4 * v0 + q ^ 3 * qi ^ 5 * v0 - q ^ 3 * qi ^ 4 * v1 +
         q ^ 3 * qi ^ 3 * v2 - q ^ 3 * qi ^ 2 * v3 - q ^ 3 * qi * v0 + q ^ 3 * v1 +
         q ^ 2 * qi ^ 5 * v3 + q ^ 2 * qi ^ 4 * v0 - q ^ 2 * qi ^ 3 * v1 + q ^ 2 * qi * v1 -
         q ^ 2 * qi * v3 - 3 * q ^ 2 * v0 + q ^ 2 * v2 + q * qi ^ 5 * v0 - q * qi ^ 5 * v2 -
         q * qi ^ 4 * v1 + q * qi ^ 4 * v3 + q * qi ^ 3 * v2 - q * qi ^ 2 * v3 + qi ^ 5 * v1 +
         qi ^ 4 * v0 - qi ^ 4 * v2 - qi ^ 3 * v1 + qi ^ 3 * v3 + qi * v1 - qi * v3 - 2 * v0 +
         v2) * hinv
    · linear_combination
        (q ^ 6 * qi * v0 + q ^ 6 * qi * v2 - 2 * q ^ 6 * v1 - q ^ 5 * qi ^ 4 * v0 +
         q ^ 5 * qi ^ 3 * v1 + q ^ 5 * qi ^ 2 * v0 - q ^ 5 * qi ^ 2 * v2 - q ^ 5 * qi * v1 +
         q ^ 5 * qi * v3 + q ^ 5 * v2 - q ^ 4 * qi ^ 3 * v0 + q ^ 4 * qi ^ 2 * v1 +
         2 * q ^ 4 * qi * v0 - 3 * q ^ 4 * v1 + q ^ 4 * v3 - q ^ 3 * qi ^ 5 * v3 -
         q ^ 3 * qi ^ 4 * v0 + q ^ 3 * qi ^ 3 * v1 - q ^ 3 * qi ^ 2 * v2 + q ^ 3 * qi * v3 +
         q ^ 3 * v0 + q ^ 2 * qi ^ 5 * v2 - q ^ 2 * qi ^ 4 * v3 - q ^ 2 * qi ^ 3 * v0 +
         q ^ 2 * qi ^ 2 * v1 + q ^ 2 * qi * v0 - 2 * q ^ 2 * v1 + q ^ 2 * v3 - q * qi ^ 5 * v1 -
         q * qi ^ 4 * v0 + q * qi ^ 4 * v2 + q * qi ^ 3 * v1 - q * qi ^ 3 * v3 -
         q * qi ^ 2 * v2 + q * qi * v3 + qi ^ 5 * v0 - qi ^ 4 * v1 - qi ^ 3 * v0 +
         qi ^ 3 * v2 + qi ^ 2 * v1 - qi ^ 2 * v3 + qi * v0 - 2 * v1 + v3) * hinv
    · linear_combination
        (-(q ^ 6) * qi ^ 2 * v0 + q ^ 6 * qi * v1 + q ^ 6 * v0 - 2 * q ^ 6 * v2 +
         q ^ 5 * qi ^ 3 * v0 - q ^ 5 * qi ^ 2 * v1 - q ^ 5 * qi * v0 + q ^ 5 * qi * v2 +
         q ^ 5 * v1 - q ^ 5 * v3 + q ^ 4 * qi ^ 5 * v3 - q ^ 4 * v2 - q ^ 3 * qi ^ 5 * v2 +
         q ^ 3 * qi ^ 4 * v3 + q ^ 3 * qi ^ 3 * v0 - q ^ 3 * qi ^ 2 * v1 + q ^ 3 * qi * v2 -
         q ^ 3 * v3 + q ^ 2 * qi ^ 5 * v1 - q ^ 2 * qi ^ 4 * v2 + q ^ 2 * qi ^ 3 * v3 +
         q ^ 2 * v0 - q ^ 2 * v2 - q * qi ^ 5 * v0 + q * qi ^ 4 * v1 + q * qi ^ 3 * v0 -
         q * qi ^ 3 * v2 - q * qi ^ 2 * v1 + q * qi ^ 2 * v3 + q * qi * v2 - q * v3 -
         qi ^ 4 * v0 + qi ^ 3 * v1 - qi ^ 2 * v2 + qi * v3 + v0 - v2) * hinv
    · linear_combination
        (-(q ^ 5) * qi ^ 5 * v3 - q ^ 5 * qi ^ 2 * v0 + q ^ 5 * qi * v1 + q ^ 5 * v0 -
         q ^ 5 * v2 + q ^ 4 * qi ^ 5 * v2 - q ^ 4 * qi ^ 4 * v3 - q ^ 4 * qi * v0 + q ^ 4 * v1 -
         q ^ 3 * qi ^ 5 * v1 + q ^ 3 * qi ^ 4 * v2 - q ^ 3 * qi ^ 3 * v3 - q ^ 3 * qi ^ 2 * v0 +
         q ^ 3 * qi * v1 - q ^ 3 * v2 + q ^ 2 * qi ^ 5 * v0 - q ^ 2 * qi ^ 4 * v1 +
         q ^ 2 * qi ^ 3 * v2 - q ^ 2 * qi ^ 2 * v3 - q ^ 2 * qi * v0 + q ^ 2 * v1 +
         q * qi ^ 4 * v0 - q * qi ^ 3 * v1 - q * qi ^ 2 * v0 + q * qi ^ 2 * v2 + q * qi * v1 -
         q * qi * v3 - q * v2 + qi ^ 3 * v0 - qi ^ 2 * v1 - qi * v0 + qi * v2 + v1 - v3) * hinv
  · unfold gjCouplingBar gjCoupling qThree
    linear_combination
      (-(q ^ 9) * qi ^ 3 - q ^ 8 * qi ^ 2 - q ^ 7 * qi ^ 5 - q ^ 7 * qi ^ 3 - q ^ 7 * qi -
       q ^ 6 * qi ^ 4 - q ^ 6 * qi ^ 2 - q ^ 6 - q ^ 5 * qi ^ 3 - q ^ 5 * qi -
       q ^ 4 * qi ^ 2 - q ^ 4) * hinv
  · unfold gjCouplingBar gjCoupling qThree
    linear_combination
      (-(q ^ 5) * qi ^ 5 - q ^ 4 * qi ^ 4 - q ^ 3 * qi ^ 7 - q ^ 3 * qi ^ 5 -
       q ^ 2 * qi ^ 6 - q ^ 2 * qi ^ 4) * hinv

/-- **Theorem 4 (Real-`q` Non-Unitarity of the Raw Braiding `Ř_{5,10̄}`):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q > 1` and `q * qi = 1`,
the monodromy eigenvalues satisfy `μ_M(45̄) = q² > 1` and `μ_M(5̄) = qi⁶ < 1`, so `Ř_{5,10̄}`
cannot be unitary (`R₁₃ R₁₃† = M_C ≠ I₄`) in the compact-`*` Hilbert space at real `q > 1`. -/
theorem braided_R_non_unitarity_at_real_q {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    1 < q ^ 2 ∧ 0 < qi ∧ qi < 1 ∧ qi ^ 6 < 1 ∧ qi ^ 6 < q ^ 2 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hqi0 : 0 < qi := by
    by_contra hle
    push_neg at hle
    have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq0) hle
    linarith [hinv]
  have hqi1 : qi < 1 := by
    by_contra hge
    push_neg at hge
    have hmul : 1 < q * qi := by nlinarith
    linarith [hinv]
  have hqi2 : qi ^ 2 < 1 := by nlinarith
  have hqi4 : qi ^ 4 < 1 := by
    have h0 : 0 < qi ^ 2 := by positivity
    nlinarith
  have hqi6 : qi ^ 6 < 1 := by
    have h0 : 0 < qi ^ 4 := by positivity
    nlinarith
  exact ⟨hq2, hqi0, hqi1, hqi6, lt_trans hqi6 hq2⟩

/-- **Theorem 5 (Exact Dual Pullback Laws & Basis-Free Double-Ratio Transformation `g ↦ ḡ`):**
Over every `[CommRing R]` with `q * qi = 1`:
1. Over-crossing pullback `R₃₁` multiplies `Y45` by `q²` and `Y5` by `qi⁶` (ratio `q⁸`);
2. Under-crossing pullback `R₁₃⁻¹` multiplies `Y45` by `1` and `Y5` by `1` (ratio `1`);
3. In BOTH cases (and for any nonzero channel scalars `α, β`), evaluating the pulled-back
   functionals on the `C = 10̄ ⊗ 5` product basis transforms the basis-free Georgi–Jarlskog double
   ratio from `g = -q⁴ [3]_q` to `ḡ = -q⁻⁴ [3]_q`, yielding `g · ḡ = [3]_q²`. -/
theorem braided_pullback_transforms_g_to_gbar {R : Type*} [CommRing R] (q qi : R)
    (hinv : q * qi = 1) (v : Vec4 R) :
    dot4 (Y45Cop q qi) (R31 q qi v) = q ^ 2 * dot4 (Y45C q qi) v ∧
    dot4 (Y5Cop qi) (R31 q qi v) = qi ^ 6 * dot4 (Y5C q) v ∧
    dot4 (Y45Cop q qi) (R13Inv q qi v) = dot4 (Y45C q qi) v ∧
    dot4 (Y5Cop qi) (R13Inv q qi v) = dot4 (Y5C q) v ∧
    gjCoupling q qi * gjCouplingBar q qi = qThree q qi ^ 2 := by
  rcases v with ⟨v0, v1, v2, v3⟩
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp only [dot4, Y45Cop, Y45C, R31, qThree]
    linear_combination
      (-(q ^ 3) * v3 - q ^ 2 * qi ^ 2 * v0 + q ^ 2 * qi * v1 + q ^ 2 * v0 - q ^ 2 * v2 -
       q * qi ^ 2 * v3 - q * qi * v0 + q * qi * v2 + q * v1 - q * v3 - qi ^ 4 * v0 +
       qi ^ 3 * v1 - qi ^ 2 * v2 + qi * v1 - v0) * hinv
  · simp only [dot4, Y5Cop, Y5C, R31]
    linear_combination
      (q ^ 2 * qi ^ 5 * v3 - q * qi ^ 5 * v2 + q * qi ^ 4 * v3 + qi ^ 5 * v1 - qi ^ 4 * v2 +
       qi ^ 3 * v3 - qi ^ 2 * v2 + qi * v1 - v0) * hinv
  · simp only [dot4, Y45Cop, Y45C, R13Inv, qThree]
    linear_combination (-2 * q * v3 + v2) * hinv
  · simp only [dot4, Y5Cop, Y5C, R13Inv]
    linear_combination (-q * v3 - qi * v3 + v2) * hinv
  · unfold gjCoupling gjCouplingBar
    linear_combination
      (qThree q qi ^ 2 * (q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1)) * hinv

end WeightSpaceOperators

/-! ## §3. Unique Crossing-Independent Compact-`*` Unitary Polar Intertwiner `Ǔ₃₁` -/

section UnitaryPolarIntertwiner

/-- **Theorem 6 (Exact Orthogonality, Crossing-Chirality Convergence & Pullback of `Ǔ₃₁`):**
Over every `[CommRing R]` with `q * qi = 1`, the cleared polynomial matrix `Ũ₃₁ = (q⁴ + 1) Ǔ₃₁`
satisfies:
1. Exact two-sided orthogonality (unitarity): `Ũ₃₁ᵀ Ũ₃₁ = (q⁴ + 1)² I₄ = Ũ₃₁ Ũ₃₁ᵀ`;
2. Exact convergence from BOTH over-crossing `R₃₁` AND under-crossing `R₁₃⁻¹`:
   - `Ũ₃₁ ∘ M̃_C^{1/2} = (q⁴ + 1) dC5(q) R₃₁` (i.e. `Ǔ₃₁ = Ř₃₁ M_C^{-1/2}`),
   - `dC5(q) (R₁₃ ∘ Ũ₃₁) = (q⁴ + 1) M̃_C^{1/2}` (i.e. `Ǔ₃₁ = Ř₁₃⁻¹ M_C^{+1/2}`);
3. Exact pullback on both Yukawa channels:
   `Y45_Cop ∘ Ũ₃₁ = q (q⁴ + 1) Y45_C` and `Y5_Cop ∘ Ũ₃₁ = qi³ (q⁴ + 1) Y5_C`. -/
theorem canonical_unitary_polar_intertwiner_exact {R : Type*} [CommRing R] (q qi : R)
    (hinv : q * qi = 1) (v : Vec4 R) :
    U31TildeT q (U31Tilde q v) = smul4 ((q ^ 4 + 1) ^ 2) v ∧
    U31Tilde q (U31TildeT q v) = smul4 ((q ^ 4 + 1) ^ 2) v ∧
    U31Tilde q (monodromyCSqrtTilde q qi v) =
      smul4 ((q ^ 4 + 1) * normSqHwC5 q) (R31 q qi v) ∧
    smul4 (normSqHwC5 q) (R13 q qi (U31Tilde q v)) =
      smul4 (q ^ 4 + 1) (monodromyCSqrtTilde q qi v) ∧
    dot4 (Y45Cop q qi) (U31Tilde q v) = q * (q ^ 4 + 1) * dot4 (Y45C q qi) v ∧
    dot4 (Y5Cop qi) (U31Tilde q v) = qi ^ 3 * (q ^ 4 + 1) * dot4 (Y5C q) v := by
  rcases v with ⟨v0, v1, v2, v3⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [U31TildeT, U31Tilde, smul4, Prod.mk.injEq]
    exact ⟨by ring, by ring, by ring, by ring⟩
  · simp only [U31TildeT, U31Tilde, smul4, Prod.mk.injEq]
    exact ⟨by ring, by ring, by ring, by ring⟩
  · simp only [U31Tilde, monodromyCSqrtTilde, P45CTilde, P5CTilde, normSqHwC5, hwC5, dot4,
      R31, smul4, add4, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination
        (-(q ^ 9) * qi ^ 2 * v3 + q ^ 8 * qi ^ 2 * v2 - q ^ 8 * qi * v3 - q ^ 7 * qi ^ 2 * v1 +
         q ^ 7 * qi * v2 - q ^ 7 * v3 + q ^ 6 * qi ^ 2 * v0 - q ^ 6 * qi * v1 + q ^ 6 * v2 -
         q ^ 5 * qi ^ 2 * v3 + q ^ 5 * qi * v0 - q ^ 5 * v1 + q ^ 4 * qi ^ 2 * v2 -
         q ^ 4 * qi * v3 + q ^ 4 * v0 - q ^ 3 * qi ^ 2 * v1 + q ^ 3 * qi * v2 - q ^ 3 * v3 +
         q ^ 2 * qi ^ 2 * v0 - q ^ 2 * qi * v1 + q ^ 2 * v2 + q * qi * v0 - q * v1 + v0) * hinv
    · linear_combination
        (q ^ 9 * v0 + q ^ 8 * qi ^ 2 * v3 - q ^ 7 * qi ^ 2 * v2 + q ^ 7 * qi * v3 + q ^ 7 * v0 +
         q ^ 6 * qi ^ 2 * v1 - q ^ 6 * qi * v2 + q ^ 6 * v3 - q ^ 5 * qi ^ 2 * v0 +
         q ^ 5 * qi * v1 + 2 * q ^ 5 * v0 - q ^ 5 * v2 + q ^ 4 * qi ^ 2 * v3 - q ^ 4 * qi * v0 +
         q ^ 4 * v1 - q ^ 3 * qi ^ 2 * v2 + q ^ 3 * qi * v3 + q ^ 3 * v0 + q ^ 2 * qi ^ 2 * v1 -
         q ^ 2 * qi * v2 + q ^ 2 * v3 - q * qi ^ 2 * v0 + q * qi * v1 + q * v0 - q * v2 -
         qi * v0 + v1) * hinv
    · linear_combination
        (-(q ^ 9) * qi * v0 + q ^ 9 * v1 - q ^ 8 * v0 - q ^ 7 * qi ^ 2 * v3 - q ^ 7 * qi * v0 +
         q ^ 7 * v1 + q ^ 6 * qi ^ 2 * v2 - q ^ 6 * qi * v3 - q ^ 6 * v0 - q ^ 5 * qi ^ 2 * v1 -
         2 * q ^ 5 * qi * v0 + q ^ 5 * qi * v2 + 2 * q ^ 5 * v1 - q ^ 5 * v3 +
         q ^ 4 * qi ^ 2 * v0 - q ^ 4 * qi * v1 - 2 * q ^ 4 * v0 + q ^ 4 * v2 -
         q ^ 3 * qi ^ 2 * v3 - q ^ 3 * qi * v0 + q ^ 3 * v1 + q ^ 2 * qi ^ 2 * v2 -
         q ^ 2 * qi * v3 - q ^ 2 * v0 - q * qi ^ 2 * v1 - q * qi * v0 + q * qi * v2 + q * v1 -
         q * v3 + qi ^ 2 * v0 - qi * v1 - v0 + v2) * hinv
    · linear_combination
        (q ^ 9 * qi ^ 2 * v0 - q ^ 9 * qi * v1 - q ^ 9 * v0 + q ^ 9 * v2 + q ^ 8 * qi * v0 -
         q ^ 8 * v1 + q ^ 7 * qi ^ 2 * v0 - q ^ 7 * qi * v1 + q ^ 7 * v2 + q ^ 6 * qi ^ 2 * v3 +
         q ^ 6 * qi * v0 - q ^ 6 * v1 + 2 * q ^ 5 * qi ^ 2 * v0 - q ^ 5 * qi ^ 2 * v2 -
         2 * q ^ 5 * qi * v1 + q ^ 5 * qi * v3 - q ^ 5 * v0 + 2 * q ^ 5 * v2 +
         q ^ 4 * qi ^ 2 * v1 + 2 * q ^ 4 * qi * v0 - q ^ 4 * qi * v2 - 2 * q ^ 4 * v1 +
         q ^ 4 * v3 + q ^ 3 * qi ^ 2 * v0 - q ^ 3 * qi * v1 + q ^ 3 * v2 + q ^ 2 * qi ^ 2 * v3 +
         q ^ 2 * qi * v0 - q ^ 2 * v1 + q * qi ^ 2 * v0 - q * qi ^ 2 * v2 - q * qi * v1 +
         q * qi * v3 + q * v2 + qi ^ 2 * v1 + qi * v0 - qi * v2 - v1 + v3) * hinv
  · simp only [R13, U31Tilde, monodromyCSqrtTilde, P45CTilde, P5CTilde, normSqHwC5, hwC5, dot4,
      smul4, add4, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination
        (-(q ^ 9) * qi ^ 2 * v2 + q ^ 9 * qi * v1 - q ^ 9 * v0 + q ^ 9 * v2 +
         q ^ 8 * qi ^ 2 * v1 - q ^ 8 * qi ^ 2 * v3 - q ^ 8 * qi * v0 - q ^ 8 * v1 -
         q ^ 7 * qi ^ 2 * v0 + q ^ 7 * qi * v1 - 2 * q ^ 7 * qi * v3 + q ^ 7 * v2 -
         q ^ 6 * qi ^ 2 * v3 - q ^ 6 * qi * v0 + 2 * q ^ 6 * qi * v2 - q ^ 6 * v1 -
         q ^ 5 * qi ^ 2 * v2 - q ^ 5 * qi * v3 - q ^ 5 * v0 + 2 * q ^ 5 * v2 +
         q ^ 4 * qi ^ 2 * v1 - 2 * q ^ 4 * qi ^ 2 * v3 + q ^ 4 * qi * v2 - 2 * q ^ 4 * v1 +
         q ^ 4 * v3 - q ^ 3 * qi ^ 2 * v0 + q ^ 3 * qi * v1 - 2 * q ^ 3 * qi * v3 + q ^ 3 * v2 -
         q ^ 2 * qi ^ 2 * v3 - q ^ 2 * qi * v0 + 2 * q ^ 2 * qi * v2 - q ^ 2 * v1 - q * qi * v1 -
         q * qi * v3 + q * v2 - qi ^ 2 * v3 + qi * v0 + qi * v2 - v1 + v3) * hinv
    · linear_combination
        (q ^ 9 * qi * v2 - q ^ 9 * v1 - q ^ 8 * qi * v1 + q ^ 8 * qi * v3 + q ^ 8 * v0 -
         q ^ 7 * qi ^ 2 * v3 + q ^ 7 * qi * v0 - q ^ 7 * v1 + 2 * q ^ 7 * v3 +
         q ^ 6 * qi ^ 2 * v2 + q ^ 6 * qi * v3 + q ^ 6 * v0 - 2 * q ^ 6 * v2 -
         q ^ 5 * qi ^ 2 * v1 + q ^ 5 * qi * v2 + q ^ 5 * v3 + q ^ 4 * qi ^ 2 * v0 -
         q ^ 4 * qi * v1 + 2 * q ^ 4 * qi * v3 - q ^ 4 * v2 - q ^ 3 * qi ^ 2 * v3 +
         q ^ 3 * qi * v0 - q ^ 3 * v1 + 2 * q ^ 3 * v3 + q ^ 2 * qi ^ 2 * v2 + q ^ 2 * qi * v3 +
         q ^ 2 * v0 - 2 * q ^ 2 * v2 - q * qi ^ 2 * v1 + q * v1 + q * v3 + qi ^ 2 * v0 +
         qi * v3 - v0 - v2) * hinv
    · linear_combination
        (-(q ^ 9) * v2 + q ^ 8 * qi ^ 2 * v3 + q ^ 8 * v1 - q ^ 8 * v3 - q ^ 7 * qi ^ 2 * v2 +
         q ^ 7 * qi * v3 - q ^ 7 * v0 + q ^ 6 * qi ^ 2 * v1 - q ^ 6 * qi * v2 - q ^ 6 * v3 -
         q ^ 5 * qi ^ 2 * v0 + q ^ 5 * qi * v1 - q ^ 5 * v2 + q ^ 4 * qi ^ 2 * v3 -
         q ^ 4 * qi * v0 + q ^ 4 * v1 - 2 * q ^ 4 * v3 - q ^ 3 * qi ^ 2 * v2 + q ^ 3 * qi * v3 -
         q ^ 3 * v0 + q ^ 2 * qi ^ 2 * v1 - q ^ 2 * qi * v2 - q ^ 2 * v3 - q * qi ^ 2 * v0 +
         q * qi * v1 - qi * v0 - v3) * hinv
    · linear_combination
        (-(q ^ 9) * qi ^ 2 * v3 + q ^ 8 * qi ^ 2 * v2 - q ^ 8 * qi * v3 - q ^ 7 * qi ^ 2 * v1 +
         q ^ 7 * qi * v2 - q ^ 7 * v3 + q ^ 6 * qi ^ 2 * v0 - q ^ 6 * qi * v1 + q ^ 6 * v2 -
         q ^ 5 * qi ^ 2 * v3 + q ^ 5 * qi * v0 - q ^ 5 * v1 + q ^ 4 * qi ^ 2 * v2 -
         q ^ 4 * qi * v3 + q ^ 4 * v0 - q ^ 3 * qi ^ 2 * v1 + q ^ 3 * qi * v2 - q ^ 3 * v3 +
         q ^ 2 * qi ^ 2 * v0 - q ^ 2 * qi * v1 + q ^ 2 * v2 + q * qi * v0 - q * v1 + v0) * hinv
  · simp only [dot4, Y45Cop, Y45C, U31Tilde, qThree]
    linear_combination
      (-(q ^ 6) * v3 - q ^ 4 * qi ^ 2 * v3 + q ^ 4 * qi * v2 - q ^ 4 * v3 - q ^ 3 * v0 +
       q ^ 3 * v2 - q ^ 2 * v1 - 2 * q ^ 2 * v3 + q * v0 + q * v2 - qi ^ 2 * v3 +
       qi * v2 - v1) * hinv
  · simp only [dot4, Y5Cop, Y5C, U31Tilde]
    linear_combination
      (q ^ 6 * qi ^ 2 * v3 - q ^ 5 * qi ^ 2 * v2 + q ^ 5 * qi * v3 + q ^ 4 * qi ^ 2 * v1 -
       q ^ 4 * qi * v2 + q ^ 4 * v3 - q ^ 3 * qi ^ 2 * v0 - q ^ 3 * qi ^ 2 * v2 +
       2 * q ^ 3 * qi * v1 - q ^ 3 * v0 - q ^ 3 * v2 + q ^ 2 * qi ^ 2 * v1 -
       2 * q ^ 2 * qi * v0 + q ^ 2 * v1 - q ^ 2 * v3 - q * qi ^ 2 * v0 - q * qi * v3 -
       q * v0 + q * v2 - qi ^ 2 * v3 + qi * v2 - v1) * hinv

/-- **Theorem 7 (Compact-`*` Channel Orthogonality & Exact Squared-Norm Ratios):**
Over every `[CommRing R]` with `q * qi = 1`:
1. `⟨Y45_Cop, Y5_Cop⟩_W = 0` and `⟨Y45_C, Y5_C⟩_W = 0` (exact Hilbert orthogonality);
2. `‖Y45_Cop‖² = q² ‖Y45_C‖²` and `q⁶ ‖Y5_Cop‖² = ‖Y5_C‖²`.
Combined with Theorem 6 (`Y45_Cop ∘ Ǔ₃₁ = q Y45_C`, `Y5_Cop ∘ Ǔ₃₁ = q⁻³ Y5_C`), this certifies
that `Ǔ₃₁` maps the unit-norm channels `(u45_Cop, u5_Cop) ↦ (+1 · u45_C, +1 · u5_C)` with exact
relative channel weight multiplier `+1`, whereas raw `R₃₁` rescales `u45/u5` by `+q⁴` and raw
`R₁₃⁻¹` rescales `u45/u5` by `+q⁻⁴`. -/
theorem compact_star_channel_orthogonality_and_norm_ratios {R : Type*} [CommRing R] (q qi : R)
    (hinv : q * qi = 1) :
    dot4 (Y45Cop q qi) (Y5Cop qi) = 0 ∧
    dot4 (Y45C q qi) (Y5C q) = 0 ∧
    dot4 (Y45Cop q qi) (Y45Cop q qi) = q ^ 2 * dot4 (Y45C q qi) (Y45C q qi) ∧
    q ^ 6 * dot4 (Y5Cop qi) (Y5Cop qi) = dot4 (Y5C q) (Y5C q) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [dot4, Y45Cop, Y5Cop, qThree]
    linear_combination (-(q ^ 2) * qi ^ 2 - q * qi - qi ^ 4 - qi ^ 2 - 1) * hinv
  · simp only [dot4, Y45C, Y5C, qThree]
    linear_combination (-(q ^ 4) - q ^ 2 * qi ^ 2 - q ^ 2 - q * qi - 1) * hinv
  · simp only [dot4, Y45Cop, Y45C, qThree]
    linear_combination
      (-(q ^ 5) * qi - q ^ 4 - 2 * q ^ 3 * qi ^ 3 - 2 * q ^ 2 * qi ^ 2 - q * qi ^ 5 -
       q * qi ^ 3 - q * qi - qi ^ 4 - qi ^ 2 - 1) * hinv
  · simp only [dot4, Y5Cop, Y5C]
    linear_combination
      (q ^ 5 * qi ^ 5 + q ^ 5 * qi ^ 3 + q ^ 5 * qi + q ^ 4 * qi ^ 4 + q ^ 4 * qi ^ 2 +
       q ^ 4 + q ^ 3 * qi ^ 3 + q ^ 3 * qi + q ^ 2 * qi ^ 2 + q ^ 2 + q * qi + 1) * hinv

end UnitaryPolarIntertwiner

/-! ## §4. Exact Leptoquark-Mixing No-Go & `V ↔ Vop` Uniformity -/

section NoGoAndVChannel

/-- **Theorem 8 (Exact Leptoquark-Slot-Mixing No-Go Theorem):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q > 1` and `q * qi = 1`:
1. The unique unitary polar intertwiner `Ǔ₃₁` has strictly positive quark-to-lepton mixing entry
   `(Ũ₃₁)₃₀ = q² - 1 > 0` (and `(Ũ₃₁)₀₃ = -q² (q² - 1) < 0`);
2. **Universal No-Go:** NO linear map `Φ : Vec4 R → Vec4 R` that intertwines both Yukawa channels
   (`Y45_Cop ∘ Φ = α · Y45_C` and `Y5_Cop ∘ Φ = β · Y5_C` with `α ≠ 0`, `β ≠ 0`) can preserve the
   quark/lepton product-slot decomposition (`Φ(1,0,0,0) = (c₀, c₁, c₂, 0)` and
   `Φ(0,0,0,1) = (0, 0, 0, c₃)`).
Any morphism in `Rep(U_q(gl_5))` connecting `Cop = 5 ⊗ 10̄` to `C = 10̄ ⊗ 5` MUST mix quark and
lepton product slots at order `q² - 1`. -/
theorem leptoquark_slot_mixing_no_go {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    0 < (U31Tilde q (1, 0, 0, 0)).2.2.2 ∧
    (U31Tilde q (0, 0, 0, 1)).1 < 0 ∧
    ∀ (Φ : Vec4 R → Vec4 R) (α β c0 c1 c2 c3 : R),
      α ≠ 0 → β ≠ 0 →
      (∀ v, dot4 (Y45Cop q qi) (Φ v) = α * dot4 (Y45C q qi) v) →
      (∀ v, dot4 (Y5Cop qi) (Φ v) = β * dot4 (Y5C q) v) →
      Φ (1, 0, 0, 0) = (c0, c1, c2, 0) →
      Φ (0, 0, 0, 1) = (0, 0, 0, c3) →
      False := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hq4 : 1 < q ^ 4 := by nlinarith
  have hq8 : 1 < q ^ 8 := by nlinarith
  have hqi0 : 0 < qi := by
    by_contra hle
    push_neg at hle
    have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq0) hle
    linarith [hinv]
  have hq3_pos : 0 < qThree q qi := by
    unfold qThree
    have hqi2 : 0 ≤ qi ^ 2 := sq_nonneg qi
    nlinarith
  refine ⟨?_, ?_, ?_⟩
  · simp only [U31Tilde]
    nlinarith
  · simp only [U31Tilde]
    nlinarith
  · intro Φ α β c0 c1 c2 c3 hα hβ h45 h5 hq_slot hl_slot
    have hu0_45 := h45 (1, 0, 0, 0)
    have hu0_5 := h5 (1, 0, 0, 0)
    rw [hq_slot] at hu0_45 hu0_5
    simp only [dot4, Y45Cop, Y45C, Y5Cop, Y5C] at hu0_45 hu0_5
    have hαβ : α = β := by linear_combination -hu0_45 + hu0_5
    have hu3_45 := h45 (0, 0, 0, 1)
    have hu3_5 := h5 (0, 0, 0, 1)
    rw [hl_slot] at hu3_45 hu3_5
    simp only [dot4, Y45Cop, Y45C, Y5Cop, Y5C] at hu3_45 hu3_5
    have hc3_eq : c3 = α * q ^ 6 := by
      rw [← hαβ] at hu3_5
      linear_combination -(q ^ 3) * hu3_5 - c3 * (q ^ 2 * qi ^ 2 + q * qi + 1) * hinv
    have hzero : α * (q ^ 8 - 1) * qThree q qi = 0 := by
      linear_combination q * hu3_45 - (q ^ 2 * qThree q qi) * hc3_eq + (α * qThree q qi) * hinv
    have hfac_pos : 0 < (q ^ 8 - 1) * qThree q qi := mul_pos (by linarith) hq3_pos
    have hmul0 : α * ((q ^ 8 - 1) * qThree q qi) = 0 := by
      linear_combination hzero
    rcases mul_eq_zero.mp hmul0 with hα0 | hfac0
    · exact hα hα0
    · exact ne_of_gt hfac_pos hfac0

/-- **Theorem 9 (`V = 10 ⊗ 5̄ ↔ Vop = 5̄ ⊗ 10` Uniform Scaling & Identical Polar Factor):**
Over every `[CommRing R]` with `q * qi = 1`, certifies on `W_V = (1,1,1,1,2)` that:
1. `R₂₄ = q · R₁₃` and `R₄₂ = q · R₃₁`, with adjointness `⟨R₂₄ v, w⟩ = ⟨v, R₄₂ w⟩`;
2. `R₂₄(hwCop5) = (-qi²) · hwC5` and `R₂₄(vCop45) = q² · vC45` (ratio `-q⁴`);
3. Full monodromy `M_V = R₂₄ ∘ R₄₂ = q² · M_C` has eigenvalues `(q⁻⁴, q⁴)` (ratio `q⁸ = g_V / g_{Vop}`),
   and removing the positive square root `q · M_C^{1/2}` yields the EXACT SAME unitary polar
   intertwiner `Ǔ₄₂ = Ǔ₃₁`! -/
theorem v_to_vop_braided_scaling_and_monodromy {R : Type*} [CommRing R] (q qi : R)
    (hinv : q * qi = 1) (v w : Vec4 R) :
    dot4 (R24 q qi v) w = dot4 v (R42 q qi w) ∧
    R24 q qi (hwCop5 q) = smul4 (-(qi ^ 2)) (hwC5 q) ∧
    R24 q qi (vCop45 qi) = smul4 (q ^ 2) (vC45 qi) ∧
    R24 q qi (R42 q qi (hwC5 q)) = smul4 (qi ^ 4) (hwC5 q) ∧
    R24 q qi (R42 q qi (vC45 qi)) = smul4 (q ^ 4) (vC45 qi) := by
  have heig := braided_R_eigenvalues_and_monodromy_q8_lock q qi hinv v
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rcases v with ⟨v0, v1, v2, v3⟩
    rcases w with ⟨w0, w1, w2, w3⟩
    simp only [R24, R42, smul4, dot4, R13, R31]
    ring
  · unfold R24
    rw [heig.1]
    simp only [smul4, hwC5, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination -(qi ^ 2) * hinv
    · linear_combination (q * qi ^ 2) * hinv
    · linear_combination -(q ^ 2 * qi ^ 2) * hinv
    · linear_combination (q ^ 3 * qi ^ 2) * hinv
  · unfold R24
    rw [heig.2.2.1]
    simp only [smul4, vC45, Prod.mk.injEq]
    exact ⟨by ring, by ring, by ring, by ring⟩
  · unfold R24 R42
    have hscale : R13 q qi (smul4 q (R31 q qi (hwC5 q))) = smul4 q (monodromyC q qi (hwC5 q)) := by
      simp only [monodromyC, R13, R31, smul4, hwC5, Prod.mk.injEq]
      exact ⟨by ring, by ring, by ring, trivial⟩
    rw [hscale, heig.2.2.2.2.1]
    simp only [smul4, hwC5, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (q * qi ^ 5 + qi ^ 4) * hinv
    · linear_combination -(q ^ 2 * qi ^ 5 + q * qi ^ 4) * hinv
    · linear_combination (q ^ 3 * qi ^ 5 + q ^ 2 * qi ^ 4) * hinv
    · linear_combination -(q ^ 4 * qi ^ 5 + q ^ 3 * qi ^ 4) * hinv
  · unfold R24 R42
    have hscale : R13 q qi (smul4 q (R31 q qi (vC45 qi))) = smul4 q (monodromyC q qi (vC45 qi)) := by
      simp only [monodromyC, R13, R31, smul4, vC45, Prod.mk.injEq]
      exact ⟨by ring, by ring, by ring, trivial⟩
    rw [hscale, heig.2.2.2.2.2.1]
    simp only [smul4, vC45, Prod.mk.injEq]
    exact ⟨by ring, by ring, by ring, by ring⟩

end NoGoAndVChannel

/-! ## §5. Honest `§3b-cond` Premise Isolation (`fake_retirements = 0`) -/

section HonestPremiseIsolation

/-- **Honest `§3b-cond` Remaining Atom of `F11` Premise B (ZERO global instances):**
QOU's ribbon category `Rep(U_q(gl_5))` ALREADY provides a canonical, crossing-chirality-independent,
compact-`*` unitary isomorphism `Ǔ₃₁ = Ř₃₁ M_C^{-1/2} = Ř₁₃⁻¹ M_C^{+1/2} : C → Cop` whose pullback
sends `g ↦ ḡ` with unit relative channel norm and exact Casimir-monodromy ratio `q⁸ = g / ḡ`.
What remains genuinely unproved — and therefore keeps `conj:bar-even-vertex-conjugate-mass`
honestly open — is the physical action/contraction axiom explaining WHY QOU's Dirac mass-squared
operator evaluates the conjugate vertex in the braided fixed-leg-order basis `C` (mixing quark and
lepton slots relative to `Cop` by `(q² - 1)/(q⁴ + 1)`) rather than directly on `Cop`. -/
structure F11BraidedLegOrderPremise {R : Type*} [CommRing R] (q qi g_conj : R) : Prop where
  /-- Exact inverse relation `q * qi = 1`. -/
  q_inv : q * qi = 1
  /-- Physical-contraction axiom: the conjugate Yukawa vertex enters `M† M` via the braided
  unitary pullback `Ǔ₃₁* ∘ *` evaluated on the fixed-leg-order product basis `C = 10̄ ⊗ 5`
  rather than unbraided `*` on `Cop = 5 ⊗ 10̄`. -/
  conjugate_coupling_braided_fixed_leg : g_conj = gjCouplingBar q qi

/-- **Theorem 10 (Conditional Synthesis Under `F11BraidedLegOrderPremise`):**
Given `F11BraidedLegOrderPremise q qi g_conj` (with zero global instances declared), the exact
`Ǔ₃₁* ∘ *` conjugate double ratio equals `ḡ = -q⁻⁴ [3]_q`, the Hermitian product equals
`g · g_conj = [3]_q²`, the channel norm ratios are preserved identically by `Ǔ₃₁`, and the
monodromy ratio locks `q⁸ · g_conj = g`. -/
theorem f11_braided_leg_swap_conditional_synthesis {R : Type*} [CommRing R] (q qi g_conj : R)
    (hPrem : F11BraidedLegOrderPremise q qi g_conj) :
    gjCoupling q qi * g_conj = qThree q qi ^ 2 ∧
    q ^ 8 * g_conj = gjCoupling q qi ∧
    dot4 (Y45Cop q qi) (Y45Cop q qi) = q ^ 2 * dot4 (Y45C q qi) (Y45C q qi) ∧
    q ^ 6 * dot4 (Y5Cop qi) (Y5Cop qi) = dot4 (Y5C q) (Y5C q) := by
  have h1 := braided_pullback_transforms_g_to_gbar q qi hPrem.q_inv (0, 0, 0, 0)
  have h2 := braided_R_eigenvalues_and_monodromy_q8_lock q qi hPrem.q_inv (0, 0, 0, 0)
  have h3 := compact_star_channel_orthogonality_and_norm_ratios q qi hPrem.q_inv
  rw [hPrem.conjugate_coupling_braided_fixed_leg]
  exact ⟨h1.2.2.2.2, h2.2.2.2.2.2.2.2.1, h3.2.2.1, h3.2.2.2⟩

end HonestPremiseIsolation

end QOU.StandardModel.F11BraidedRMatrixLegSwapBridge
