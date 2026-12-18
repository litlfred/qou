/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.Subgroup.Ker
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Fine-Structure Constant Derivation Lanes `CR-1` (`CR-D` + `CR-A`): Relative Motivic 3-Chain Boundary, `O(ħ_q)` `π²`-Cancellation Filter, Sesquilinear Dipole Coset, Exterior Trace Factor `4`, & `q`-Difference Ward Identity

Pure ring-first (`[CommRing R]`, `[AddCommGroup G]`, `ℤ`, and `ℚ`; `0` unproved goals, `0` custom
axioms, `0` `ℝ`/`ℂ` or analytic continuum imports, `0` `[Field]` binders, `0` coordinate-array or
module-category imports, `0` classical choice tactics, `0` empirical literals, under
`(Cal_e, Cal_q, Cal_pi)`) formalization of `CR-1` (`Closes #15390`), valid across locally varying
spacetime patches `q(x) > 1` (where `q_0` denotes solely our local ambient solar/galactic patch
benchmark):

1. **Part 1 (`CR-D`, Gap 4 — Relative Motivic 3-Chain Boundary, Suslin–Goncharov Non-Vanishing,
   `O(ħ_q)` `π²`-Cancellation Filter, & `S₅` Character Orthogonality):**
   - Formalizes the weight-3 relative motivic 3-chain `ξ₃(q) = [1]₃ - [q⁻²]₃` (`xi3Chain = (1, -1)`)
     and its boundary homomorphism `delta3Hom`, proving the exponent-inversion sign cancellation
     `δ₃([1]₃ - [q⁻²]₃) = -([q⁻²]₂ ⊗ (-2 • g_q)) = +2 • ([q⁻²]₂ ⊗ g_q)` (matching
     `q ∂_q Δ_{B₃}(q) = +2 Li₂(q⁻²)`).
   - For any antisymmetric biadditive Suslin symbol pairing `β : G → G → ℤ`
     (`PreArchimedeanBloch.lean`: `[z]₂ ↦ β(g_z, g_{1 - z})`) and additive valuation `ν : G →+ ℤ`,
     proves `δ₂([q⁻²]₂) = -2 β(g_q, g_{1 - q⁻²}) = +2 β(g_{1 - q⁻²}, g_q)` and
     `(δ₂ ⊗ ν)(δ₃(ξ₃)) = -4 β(g_q, g_{1 - q⁻²}) ν(g_q) = +4 β(g_{1 - q⁻²}, g_q) ν(g_q)`.
   - Instantiates explicitly on **both** (i) the rational-function divisor valuation pair
     `(ord_q, ord_{q-1})` on `ℚ(q)^×` (`1 - q⁻² = (q - 1)(q + 1) q⁻²`) and (ii) the arithmetic
     prime-valuation pair `(v₂, v₃)` on `ℚ^×` at `q = 2` (`1 - 2⁻² = 3/4 = 2⁻² · 3¹`), proving
     `(δ₂ ⊗ ν)(δ₃(ξ₃)) = ±4 ≠ 0`, `[q⁻²]₂ ∉ ker δ₂`, and `ξ₃(q) ∉ ker δ₃`.
   - Proves the `O(ħ_q)` rational-slope `π²`-cancellation filter on `(1, π², ζ(3))`-graded jets
     multiplied by `[2]₁ μ₁² = 2 / (64 π²) = 1 / (32 π²)`, selecting `C1` (`b₁ = 1/3`, rational
     slope `1/96`) and separating single-valued Bloch–Wigner `D₃(q⁻²)` (`b₁ = 0`, uncancelled
     `ζ(3)/(32 π²)` residue) and `C2..C6`.
   - Proves `S₅` character orthogonality on Bring's holomorphic 1-forms
     `H⁰(Σ₄, Ω¹) ≅ [2, 1³] = [4, 1] ⊗ sgn`: `∑ |C| χ_{[2,1³]}(C)² = 120 = 1 · |S₅|` (abelian
     photon singlet vertex multiplicity `1`) vs `∑ |C| χ_{[2,1³]}(C)³ = 0` (no `S₅`-invariant
     cubic vertex with three `H⁰(Σ₄, Ω¹)` legs; this says nothing about sunsets whose lines carry
     other modes, such as the flat-torus sunset of `AlphaEmHaarModularSunsetBlochDefect`), contrasted with untwisted `∑ |C| χ_{[4,1]}(C)³ = 120 ≠ 0`.

2. **Part 2 (`CR-A`, Gaps 1 & 3 — Trap-Fixed Without `× 3/4` on `α₀⁻¹`):**
   - Proves over arbitrary `[CommRing R]` (`q * qi = 1`) that the positive-framing 10-coset sum
     `S₁₀⁺(q) = ∑_{k<10} q^{2k} = q⁹ [10]_q` and conjugate opposite-framing 9-coset sum
     `S₉⁻(q_i) = ∑_{j<9} q_i^{2j} = q_i⁸ [9]_q` multiply to the exact sesquilinear dipole coset
     `S₁₀⁺(q) · S₉⁻(q_i) = q · [9]_q · [10]_q` (contrasted with same-framing `q¹⁷ [9]_q [10]_q`),
     completely uncoupled from `F8`.
   - Proves over arbitrary `[CommRing R]` the exterior-derivation trace identities on
     `Λ^{even}(R⁵) = Λ⁰ ⊕ Λ² ⊕ Λ⁴`: `tr_{Λ²}(d(X)²) = 3 tr₅(X²) + (tr₅ X)²` and
     `tr_{Λ⁴}(d(X)²) = tr₅(X²) + 3 (tr₅ X)²`, giving `tr_{Λ^{even}}(d(X)²) = 4 tr₅(X²)` under
     tracelessness `tr₅ X = 0`, and instantiating on `3Q = (-1, -1, -1, 3, 0)` (`12` vs `48`,
     `4/3` vs `16/3 = 4 × 4/3` for `F8`).
   - Proves block Schur-complement 1PI additivity `K_eff = K_gauge + V² G₀⁻¹` and the polynomial
     `q`-difference Ward–Takahashi identity `D_q(u z) - D_q(z) = (u - 1) Γ_{D_q}(u, z)` with
     zero-momentum limit `Γ_{D_q}(1, z) = (z ∂_z D_q)(z)` (`Z₁ = Z₂`).

-- Ref: [suslin1991] A. A. Suslin, K_3 of a field, and the Bloch group, Proc. Steklov Inst. Math. 183 (1991) 217-239
-- Ref: [goncharov1995] A. B. Goncharov, Geometry of configurations, polylogarithms, and motivic cohomology, Adv. Math. 114 (1995) 197-318
-- Ref: [zagier2007] D. Zagier, The dilogarithm function, in Frontiers in Number Theory, Physics, and Geometry II, Springer (2007) 3-65
-- Ref: [ward1950] J. C. Ward, An identity in quantum electrodynamics, Phys. Rev. 78 (1950) 182
-/

namespace QOU.StandardModel.AlphaEmRelativeMotivic3ChainDipoleCosetAndExteriorTrace

/-! ## Section 1A — `CR-D`: Relative Motivic 3-Chain Boundary & Suslin–Goncharov Non-Vanishing -/

section CrdRelativeMotivic3Chain

/-- Antisymmetric biadditive pairing `β : G → G → ℤ` representing Suslin's symbol
`[z]₂ ↦ β(g_z, g_{1 - z})` (`PreArchimedeanBloch.lean` lines 18–26) in additive group coordinates
on `F^×`. -/
structure SuslinSymbolPairing (G : Type*) [AddCommGroup G] where
  /-- Underlying integer-valued symbol pairing on additive coordinates of `F^×`. -/
  pair : G → G → ℤ
  /-- Antisymmetry `β(a, b) = -β(b, a)`. -/
  antisymm : ∀ a b : G, pair a b = -pair b a
  /-- Left additivity `β(a + b, c) = β(a, c) + β(b, c)`. -/
  add_left : ∀ a b c : G, pair (a + b) c = pair a c + pair b c

/-- `β(0, c) = 0` for any `SuslinSymbolPairing`. -/
lemma SuslinSymbolPairing.pair_zero_left {G : Type*} [AddCommGroup G]
    (β : SuslinSymbolPairing G) (c : G) : β.pair 0 c = 0 := by
  have h := β.add_left 0 0 c
  rw [zero_add] at h
  linarith

/-- `β(-a, c) = -β(a, c)` for any `SuslinSymbolPairing`. -/
lemma SuslinSymbolPairing.pair_neg_left {G : Type*} [AddCommGroup G]
    (β : SuslinSymbolPairing G) (a c : G) : β.pair (-a) c = -β.pair a c := by
  have h := β.add_left (-a) a c
  rw [neg_add_cancel, β.pair_zero_left] at h
  linarith

/-- `β(-(a + a), c) = -2 * β(a, c)` for any `SuslinSymbolPairing`. -/
lemma SuslinSymbolPairing.pair_neg_two_left {G : Type*} [AddCommGroup G]
    (β : SuslinSymbolPairing G) (a c : G) :
    β.pair (-(a + a)) c = -2 * β.pair a c := by
  rw [β.pair_neg_left, β.add_left]
  ring

/-- Canonical determinant wedge pairing `β_{v_A, v_B}(x, y) = v_A(x) v_B(y) - v_B(x) v_A(y)` built
from any pair of additive valuations `v_A, v_B : G →+ ℤ`. -/
def detValuationPairing {G : Type*} [AddCommGroup G]
    (vA vB : G →+ ℤ) : SuslinSymbolPairing G where
  pair x y := vA x * vB y - vB x * vA y
  antisymm x y := by ring
  add_left x y z := by
    simp only [map_add]
    ring

/-- Suslin's weight-2 symbol `δ₂([z]₂) = β(g_z, g_{1 - z})` in corpus orientation. -/
def suslinDelta2 {G : Type*} [AddCommGroup G]
    (β : SuslinSymbolPairing G) (gz g1mz : G) : ℤ :=
  β.pair gz g1mz

/-- Suslin `δ₂` homomorphism on the cyclic weight-2 subgroup `ℤ · [q⁻²]₂`, sending `m • [q⁻²]₂` to
`m * δ₂([q⁻²]₂)` where `q⁻²` has additive coordinate `-(gq + gq)`. -/
def delta2Qi2Hom {G : Type*} [AddCommGroup G]
    (β : SuslinSymbolPairing G) (gq g1mqi2 : G) : ℤ →+ ℤ where
  toFun m := m * suslinDelta2 β (-(gq + gq)) g1mqi2
  map_zero' := by simp
  map_add' m₁ m₂ := by ring

/-- Relative motivic 3-chain `ξ₃(q) := [1]₃ - [q⁻²]₃` represented in the 2-generator basis
`ℤ · [1]₃ ⊕ ℤ · [q⁻²]₃` as `(1, -1)`. -/
def xi3Chain : ℤ × ℤ :=
  (1, -1)

/-- Weight-3 polylogarithm boundary homomorphism `δ₃ : ℤ · [1]₃ ⊕ ℤ · [q⁻²]₃ →+ G` into the
`[q⁻²]₂ ⊗ G` summand of `B₂ ⊗ G` (`[1]₃ ↦ [1]₂ ⊗ 1 = 0` since `g₁ = 0`, while
`[q⁻²]₃ ↦ [q⁻²]₂ ⊗ q⁻²` with additive coordinate `-(gq + gq)`). -/
def delta3Hom {G : Type*} [AddCommGroup G] (gq : G) : (ℤ × ℤ) →+ G where
  toFun p := p.1 • (0 : G) + p.2 • (-(gq + gq))
  map_zero' := by simp
  map_add' p₁ p₂ := by
    change (p₁.1 + p₂.1) • (0 : G) + (p₁.2 + p₂.2) • (-(gq + gq)) =
      (p₁.1 • (0 : G) + p₁.2 • (-(gq + gq))) + (p₂.1 • (0 : G) + p₂.2 • (-(gq + gq)))
    simp only [smul_zero, zero_add, add_zsmul]

/-- Composite Goncharov cochain detector `(δ₂([q⁻²]₂) ⊗ ν) : G →+ ℤ` sending `[q⁻²]₂ ⊗ x` to
`δ₂([q⁻²]₂) * ν(x)`. -/
def goncharovDetectorHom {G : Type*} [AddCommGroup G]
    (β : SuslinSymbolPairing G) (ν : G →+ ℤ) (gq g1mqi2 : G) : G →+ ℤ where
  toFun x := suslinDelta2 β (-(gq + gq)) g1mqi2 * ν x
  map_zero' := by simp
  map_add' x y := by
    simp only [map_add]
    ring

/-- **Relative Motivic 3-Chain Exponent-Inversion Sign Cancellation (`CR-D`, Step 1):**
On `ξ₃(q) = [1]₃ - [q⁻²]₃`, the double negation `(-1) • (-2 • g_q) = +2 • g_q` cancels identically:
`δ₃(ξ₃(q)) = g_q + g_q = (2 : ℤ) • g_q` (`+2 [q⁻²]₂ ⊗ q`, matching `q ∂_q Δ_{B₃}(q) = +2 Li₂(q⁻²)`). -/
theorem relative3ChainBoundary_sign_cancellation {G : Type*} [AddCommGroup G] (gq : G) :
    delta3Hom gq xi3Chain = gq + gq ∧
      delta3Hom gq xi3Chain = (2 : ℤ) • gq := by
  have h1 : delta3Hom gq xi3Chain = gq + gq := by
    change (1 : ℤ) • (0 : G) + (-1 : ℤ) • (-(gq + gq)) = gq + gq
    simp
  refine ⟨h1, ?_⟩
  rw [h1, two_zsmul]

/-- **General Suslin–Goncharov Symbol Formula & Kernel Obstruction (`CR-D`, Step 2):**
For any antisymmetric biadditive pairing `β : SuslinSymbolPairing G` and additive valuation
`ν : G →+ ℤ`:
1. `δ₂([q⁻²]₂) = -2 * β(g_q, g_{1 - q⁻²}) = 2 * β(g_{1 - q⁻²}, g_q)`;
2. `(δ₂ ⊗ ν)(δ₃(ξ₃(q))) = -4 * β(g_q, g_{1 - q⁻²}) * ν(g_q) = 4 * β(g_{1 - q⁻²}, g_q) * ν(g_q)`;
3. Whenever `β(g_q, g_{1 - q⁻²}) ≠ 0` and `ν(g_q) ≠ 0`, `[q⁻²]₂ ∉ ker δ₂` and `ξ₃(q) ∉ ker δ₃`. -/
theorem suslin_delta2_and_goncharov_xi3_pairing {G : Type*} [AddCommGroup G]
    (β : SuslinSymbolPairing G) (ν : G →+ ℤ) (gq g1mqi2 : G) :
    suslinDelta2 β (-(gq + gq)) g1mqi2 = -2 * β.pair gq g1mqi2 ∧
      suslinDelta2 β (-(gq + gq)) g1mqi2 = 2 * β.pair g1mqi2 gq ∧
      goncharovDetectorHom β ν gq g1mqi2 (delta3Hom gq xi3Chain) =
        -4 * β.pair gq g1mqi2 * ν gq ∧
      goncharovDetectorHom β ν gq g1mqi2 (delta3Hom gq xi3Chain) =
        4 * β.pair g1mqi2 gq * ν gq ∧
      (β.pair gq g1mqi2 ≠ 0 → (1 : ℤ) ∉ (delta2Qi2Hom β gq g1mqi2).ker) ∧
      (β.pair gq g1mqi2 ≠ 0 → ν gq ≠ 0 → xi3Chain ∉ (delta3Hom gq).ker) := by
  have hd2_neg : suslinDelta2 β (-(gq + gq)) g1mqi2 = -2 * β.pair gq g1mqi2 := by
    unfold suslinDelta2
    exact β.pair_neg_two_left gq g1mqi2
  have hd2_pos : suslinDelta2 β (-(gq + gq)) g1mqi2 = 2 * β.pair g1mqi2 gq := by
    rw [hd2_neg, β.antisymm gq g1mqi2]
    ring
  have hd3 : delta3Hom gq xi3Chain = gq + gq :=
    (relative3ChainBoundary_sign_cancellation gq).1
  have hgon_neg :
      goncharovDetectorHom β ν gq g1mqi2 (delta3Hom gq xi3Chain) =
        -4 * β.pair gq g1mqi2 * ν gq := by
    rw [hd3]
    change suslinDelta2 β (-(gq + gq)) g1mqi2 * ν (gq + gq) = -4 * β.pair gq g1mqi2 * ν gq
    rw [hd2_neg, map_add]
    ring
  have hgon_pos :
      goncharovDetectorHom β ν gq g1mqi2 (delta3Hom gq xi3Chain) =
        4 * β.pair g1mqi2 gq * ν gq := by
    rw [hgon_neg, β.antisymm gq g1mqi2]
    ring
  refine ⟨hd2_neg, hd2_pos, hgon_neg, hgon_pos, ?_, ?_⟩
  · intro hβ hmem
    rw [AddMonoidHom.mem_ker] at hmem
    change (1 : ℤ) * suslinDelta2 β (-(gq + gq)) g1mqi2 = 0 at hmem
    rw [one_mul, hd2_neg] at hmem
    have : β.pair gq g1mqi2 = 0 := by omega
    exact hβ this
  · intro hβ hν hmem
    rw [AddMonoidHom.mem_ker] at hmem
    have hval := hgon_neg
    rw [hmem, map_zero] at hval
    have hmul : (-4 * β.pair gq g1mqi2) * ν gq = 0 := by linarith
    rcases mul_eq_zero.mp hmul with h1 | h2
    · have : β.pair gq g1mqi2 = 0 := by omega
      exact hβ this
    · exact hν h2

/-- First coordinate projection `ord_q : ℤ × ℤ × ℤ →+ ℤ` on the divisor lattice
`⟨q, q - 1, q + 1⟩ ≤ ℚ(q)^×` (and `v₂ : ℤ × ℤ →+ ℤ` when restricted to two factors). -/
def fst3Hom : (ℤ × ℤ × ℤ) →+ ℤ where
  toFun t := t.1
  map_zero' := rfl
  map_add' _ _ := rfl

/-- Second coordinate projection `ord_{q - 1} : ℤ × ℤ × ℤ →+ ℤ` on `⟨q, q - 1, q + 1⟩ ≤ ℚ(q)^×`. -/
def snd3Hom : (ℤ × ℤ × ℤ) →+ ℤ where
  toFun t := t.2.1
  map_zero' := rfl
  map_add' _ _ := rfl

/-- Divisor coordinates `(1, 0, 0)` of `q` in `⟨q, q - 1, q + 1⟩ ≤ ℚ(q)^×`. -/
def divCoordQ : ℤ × ℤ × ℤ := (1, 0, 0)

/-- Divisor coordinates `(-2, 1, 1)` of `1 - q⁻² = (q - 1)(q + 1) / q²` in
`⟨q, q - 1, q + 1⟩ ≤ ℚ(q)^×`. -/
def divCoordOneMinusQInv2 : ℤ × ℤ × ℤ := (-2, 1, 1)

/-- 2-adic valuation projection `v₂ : ℤ × ℤ →+ ℤ` on `⟨2, 3⟩ ≤ ℚ^×`. -/
def v2Hom : (ℤ × ℤ) →+ ℤ where
  toFun p := p.1
  map_zero' := rfl
  map_add' _ _ := rfl

/-- 3-adic valuation projection `v₃ : ℤ × ℤ →+ ℤ` on `⟨2, 3⟩ ≤ ℚ^×`. -/
def v3Hom : (ℤ × ℤ) →+ ℤ where
  toFun p := p.2
  map_zero' := rfl
  map_add' _ _ := rfl

/-- Prime-exponent coordinates `(1, 0)` of `q = 2 = 2¹ · 3⁰` in `⟨2, 3⟩ ≤ ℚ^×`. -/
def primeCoordTwo : ℤ × ℤ := (1, 0)

/-- Prime-exponent coordinates `(-2, 1)` of `1 - 2⁻² = 3/4 = 2⁻² · 3¹` in `⟨2, 3⟩ ≤ ℚ^×`. -/
def primeCoordThreeQuarters : ℤ × ℤ := (-2, 1)

/-- **Dual Divisor & Arithmetic Prime-Valuation Non-Vanishing of `ξ₃(q)` (`CR-D`, Step 3):**
1. Over any `[CommRing R]` (`q * qi = 1`), `1 - qi² = (q - 1) * (q + 1) * qi²`, justifying divisor
   coordinates `(ord_q, ord_{q-1}, ord_{q+1})(1 - q⁻²) = (-2, 1, 1)`; under `(ord_q, ord_{q-1})`,
   `δ₂([q⁻²]₂) = -2 ≠ 0`, `(δ₂ ⊗ ord_q)(δ₃(ξ₃)) = -4 ≠ 0` (`+4` under `ord_{q-1} ∧ ord_q`),
   `[q⁻²]₂ ∉ ker δ₂`, and `ξ₃(q) ∉ ker δ₃`.
2. Over `ℚ` at `q = 2`, `1 - (1/2)² = 3/4` and `2² * (3/4) = 3¹`, justifying `(v₂, v₃)(3/4) = (-2, 1)`;
   under `(v₂, v₃)`, `δ₂([1/4]₂) = -2 ≠ 0`, `(δ₂ ⊗ v₂)(δ₃(ξ₃(2))) = -4 ≠ 0` (`+4` under `v₃ ∧ v₂`),
   `[1/4]₂ ∉ ker δ₂`, and `ξ₃(2) ∉ ker δ₃`. -/
theorem relative_3chain_suslin_goncharov_nonvanishing
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    1 - qi ^ 2 = (q - 1) * (q + 1) * qi ^ 2 ∧
      ((1 : ℚ) - ((1 : ℚ) / 2) ^ 2 = 3 / 4 ∧ (2 : ℚ) ^ 2 * (3 / 4) = (3 : ℚ) ^ 1) ∧
      suslinDelta2 (detValuationPairing fst3Hom snd3Hom)
          (-(divCoordQ + divCoordQ)) divCoordOneMinusQInv2 = -2 ∧
      goncharovDetectorHom (detValuationPairing fst3Hom snd3Hom) fst3Hom
          divCoordQ divCoordOneMinusQInv2 (delta3Hom divCoordQ xi3Chain) = -4 ∧
      goncharovDetectorHom (detValuationPairing snd3Hom fst3Hom) fst3Hom
          divCoordQ divCoordOneMinusQInv2 (delta3Hom divCoordQ xi3Chain) = 4 ∧
      (1 : ℤ) ∉ (delta2Qi2Hom (detValuationPairing fst3Hom snd3Hom)
          divCoordQ divCoordOneMinusQInv2).ker ∧
      xi3Chain ∉ (delta3Hom divCoordQ).ker ∧
      suslinDelta2 (detValuationPairing v2Hom v3Hom)
          (-(primeCoordTwo + primeCoordTwo)) primeCoordThreeQuarters = -2 ∧
      goncharovDetectorHom (detValuationPairing v2Hom v3Hom) v2Hom
          primeCoordTwo primeCoordThreeQuarters (delta3Hom primeCoordTwo xi3Chain) = -4 ∧
      goncharovDetectorHom (detValuationPairing v3Hom v2Hom) v2Hom
          primeCoordTwo primeCoordThreeQuarters (delta3Hom primeCoordTwo xi3Chain) = 4 ∧
      (1 : ℤ) ∉ (delta2Qi2Hom (detValuationPairing v2Hom v3Hom)
          primeCoordTwo primeCoordThreeQuarters).ker ∧
      xi3Chain ∉ (delta3Hom primeCoordTwo).ker := by
  have hfac : 1 - qi ^ 2 = (q - 1) * (q + 1) * qi ^ 2 := by
    linear_combination -(1 + q * qi) * hq
  have hdiv_gen :=
    suslin_delta2_and_goncharov_xi3_pairing
      (detValuationPairing fst3Hom snd3Hom) fst3Hom divCoordQ divCoordOneMinusQInv2
  have harith_gen :=
    suslin_delta2_and_goncharov_xi3_pairing
      (detValuationPairing v2Hom v3Hom) v2Hom primeCoordTwo primeCoordThreeQuarters
  have hdiv_pair_ne :
      (detValuationPairing fst3Hom snd3Hom).pair divCoordQ divCoordOneMinusQInv2 ≠ 0 := by
    decide
  have hdiv_nu_ne : fst3Hom divCoordQ ≠ 0 := by decide
  have harith_pair_ne :
      (detValuationPairing v2Hom v3Hom).pair primeCoordTwo primeCoordThreeQuarters ≠ 0 := by
    decide
  have harith_nu_ne : v2Hom primeCoordTwo ≠ 0 := by decide
  refine ⟨hfac, ⟨by norm_num, by norm_num⟩, by decide, by decide, by decide,
    hdiv_gen.2.2.2.2.1 hdiv_pair_ne, hdiv_gen.2.2.2.2.2 hdiv_pair_ne hdiv_nu_ne,
    by decide, by decide, by decide,
    harith_gen.2.2.2.2.1 harith_pair_ne, harith_gen.2.2.2.2.2 harith_pair_ne harith_nu_ne⟩

end CrdRelativeMotivic3Chain

/-! ## Section 1B — `CR-D`: `O(ħ_q)` Rational-Slope `π²`-Cancellation Filter -/

section CrdOhbarPi2CancellationFilter

/-- First-order `(1, π², ζ(3))`-graded jet `J = (a₀ + b₀ π² + z₀ ζ(3)) + (a₁ + b₁ π² + z₁ ζ(3)) ħ_q`
of a two-loop period candidate `Δ(q)` as `q → 1⁺` (`ħ_q = 1 - q⁻¹`, `ħ_q / ln q → 1`). -/
structure GradedTwoLoopDefectJet (R : Type*) where
  /-- `O(1)` rational (`1`) component at `q = 1`. -/
  a0 : R
  /-- `O(1)` `π²` component at `q = 1`. -/
  b0 : R
  /-- `O(1)` `ζ(3)` component at `q = 1`. -/
  z0 : R
  /-- `O(ħ_q)` rational (`1`) slope component. -/
  a1 : R
  /-- `O(ħ_q)` `π²` slope component (whose `π²` cancels `[2]₁ μ₁² = 2 / (64 π²) = 1 / (32 π²)`). -/
  b1 : R
  /-- `O(ħ_q)` `ζ(3)` slope component. -/
  z1 : R

/-- Rational `O(1)` slot component after multiplying by `[2]₁ μ₁² = 2 / (64 π²) = 1 / (32 π²)`. -/
def slotO1Rat (J : GradedTwoLoopDefectJet ℚ) : ℚ := (2 / 64 : ℚ) * J.b0

/-- `π⁻²` `O(1)` slot pole component after multiplying by `2 / (64 π²)`. -/
def slotO1InvPi2 (J : GradedTwoLoopDefectJet ℚ) : ℚ := (2 / 64 : ℚ) * J.a0

/-- `ζ(3) / π²` `O(1)` slot pole component after multiplying by `2 / (64 π²)`. -/
def slotO1Zeta3InvPi2 (J : GradedTwoLoopDefectJet ℚ) : ℚ := (2 / 64 : ℚ) * J.z0

/-- Rational `O(ħ_q)` slot slope after `π²` cancels `2 / (64 π²) = 1 / (32 π²)`. -/
def slotOhbarRat (J : GradedTwoLoopDefectJet ℚ) : ℚ := (2 / 64 : ℚ) * J.b1

/-- `π⁻²` `O(ħ_q)` slot pole component after multiplying by `2 / (64 π²)`. -/
def slotOhbarInvPi2 (J : GradedTwoLoopDefectJet ℚ) : ℚ := (2 / 64 : ℚ) * J.a1

/-- `ζ(3) / π²` `O(ħ_q)` slot pole component after multiplying by `2 / (64 π²)`. -/
def slotOhbarZeta3InvPi2 (J : GradedTwoLoopDefectJet ℚ) : ℚ := (2 / 64 : ℚ) * J.z1

/-- A two-loop defect jet passes the `O(ħ_q)` `π²`-cancellation filter iff its `[2]₁ μ₁²`-weighted
slot vanishes classically at `q = 1` (`O(1) = 0`) and carries zero transcendental `π⁻²` or
`ζ(3)/π²` poles at `O(ħ_q)`. -/
def PassesPi2CancellationFilter (J : GradedTwoLoopDefectJet ℚ) : Prop :=
  slotO1Rat J = 0 ∧
    slotO1InvPi2 J = 0 ∧
    slotO1Zeta3InvPi2 J = 0 ∧
    slotOhbarInvPi2 J = 0 ∧
    slotOhbarZeta3InvPi2 J = 0

/-- Exact criterion for passing the `O(ħ_q)` `π²`-cancellation filter:
`a₀ = b₀ = z₀ = a₁ = z₁ = 0`. -/
theorem ohbar_pi2_cancellation_iff (J : GradedTwoLoopDefectJet ℚ) :
    PassesPi2CancellationFilter J ↔
      (J.a0 = 0 ∧ J.b0 = 0 ∧ J.z0 = 0 ∧ J.a1 = 0 ∧ J.z1 = 0) := by
  unfold PassesPi2CancellationFilter slotO1Rat slotO1InvPi2 slotO1Zeta3InvPi2
    slotOhbarInvPi2 slotOhbarZeta3InvPi2
  constructor
  · rintro ⟨hb0, ha0, hz0, ha1, hz1⟩
    exact ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩
  · rintro ⟨ha0, hb0, hz0, ha1, hz1⟩
    simp [ha0, hb0, hz0, ha1, hz1]

/-- `C1` relative motivic 3-chain jet `Δ_{B₃}(q) = ζ(3) - Li₃(q⁻²) = (π²/3) ħ_q + O(ħ_q² ln ħ_q)`. -/
def c1Relative3ChainJet : GradedTwoLoopDefectJet ℚ :=
  ⟨0, 0, 0, 0, 1 / 3, 0⟩

/-- Unsubtracted single-valued Bloch–Wigner trilogarithm jet `D₃(q⁻²) = ζ(3) + 0 · ħ_q + ...`
(whose `-ln(q⁻²) Li₂(q⁻²)` counterterm cancels `-(π²/3) ħ_q` identically). -/
def d3SingleValuedRawJet : GradedTwoLoopDefectJet ℚ :=
  ⟨0, 0, 1, 0, 0, 0⟩

/-- Basepoint-subtracted single-valued trilogarithm jet `ζ(3) - D₃(q⁻²) = 0 + 0 · ħ_q + ...`. -/
def d3SingleValuedSubJet : GradedTwoLoopDefectJet ℚ :=
  ⟨0, 0, 0, 0, 0, 0⟩

/-- `C2` bare `Δ_{B₃} / (64 π²)` jet (missing the fundamental doublet trace `[2]₁ = 2`). -/
def c2BareNoDoubletJet : GradedTwoLoopDefectJet ℚ :=
  ⟨0, 0, 0, 0, 1 / 6, 0⟩

/-- `C3` 4D QED Jost–Luttinger ratio `3 H / (4 π)` equivalent defect jet (`a₀ = 6 ≠ 0`). -/
def c3JostLuttingerJet : GradedTwoLoopDefectJet ℚ :=
  ⟨6, 0, 0, 0, 0, 0⟩

/-- `C5` Bring zero-mode `h²` jet (`O(ħ_q² / π)`, vanishing through `O(ħ_q)`). -/
def c5BringZeroModeH2Jet : GradedTwoLoopDefectJet ℚ :=
  ⟨0, 0, 0, 0, 0, 0⟩

/-- `C6` theta-graph residual `-[3]_q / (64 π²) + H h²` equivalent defect jet (`a₀ = -3/2 ≠ 0`). -/
def c6ThetaGraphJet : GradedTwoLoopDefectJet ℚ :=
  ⟨-3 / 2, 0, 0, 0, 0, 0⟩

/-- **`O(ħ_q)` Rational-Slope `π²`-Cancellation Filter Theorem (`CR-D`, Step 4):**
1. `C1` passes the filter with exact rational `O(ħ_q)` slope `1 / 96` (matching `[2]_q / 192` at
   `q → 1`, and over any `[CommRing R]` with `q * qi = 1` the doublet factor satisfies
   `(q + qi) * (1 - qi) = 2 * (1 - qi) + qi * (q - 1)² * (1 - qi)` with zero `O(ħ_q²)` shift);
2. Single-valued `D₃(q⁻²)` fails the filter with uncancelled `ζ(3) / (32 π²)` residue
   (`1 / 32 ≠ 0`) and zero rational `O(ħ_q)` slope (`0 ≠ 1 / 96`), and subtracted `ζ(3) - D₃(q⁻²)`
   also has zero `O(ħ_q)` slope (`0 ≠ 1 / 96`);
3. `C2` gives `1 / 192 ≠ 1 / 96`, while `C3` and `C6` fail `q = 1` vanishing and `C5` has zero
   `O(ħ_q)` slope (`0 ≠ 1 / 96`). -/
theorem ohbar_pi2_cancellation_filter_selects_c1_slope_1_over_96
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    (q + qi) * (1 - qi) = 2 * (1 - qi) + qi * (q - 1) ^ 2 * (1 - qi) ∧
      PassesPi2CancellationFilter c1Relative3ChainJet ∧
      slotOhbarRat c1Relative3ChainJet = 1 / 96 ∧
      ¬ PassesPi2CancellationFilter d3SingleValuedRawJet ∧
      slotO1Zeta3InvPi2 d3SingleValuedRawJet = 1 / 32 ∧
      slotOhbarRat d3SingleValuedRawJet = 0 ∧
      slotOhbarRat d3SingleValuedSubJet = 0 ∧
      slotOhbarRat d3SingleValuedSubJet ≠ slotOhbarRat c1Relative3ChainJet ∧
      slotOhbarRat c2BareNoDoubletJet = 1 / 192 ∧
      slotOhbarRat c2BareNoDoubletJet ≠ slotOhbarRat c1Relative3ChainJet ∧
      ¬ PassesPi2CancellationFilter c3JostLuttingerJet ∧
      slotOhbarRat c5BringZeroModeH2Jet = 0 ∧
      ¬ PassesPi2CancellationFilter c6ThetaGraphJet := by
  have hdoublet : (q + qi) * (1 - qi) = 2 * (1 - qi) + qi * (q - 1) ^ 2 * (1 - qi) := by
    linear_combination (2 - q) * (1 - qi) * hq
  refine ⟨hdoublet, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [ohbar_pi2_cancellation_iff]
    simp [c1Relative3ChainJet]
  · unfold slotOhbarRat c1Relative3ChainJet
    norm_num
  · rw [ohbar_pi2_cancellation_iff]
    simp [d3SingleValuedRawJet]
  · unfold slotO1Zeta3InvPi2 d3SingleValuedRawJet
    norm_num
  · unfold slotOhbarRat d3SingleValuedRawJet
    norm_num
  · unfold slotOhbarRat d3SingleValuedSubJet
    norm_num
  · unfold slotOhbarRat d3SingleValuedSubJet c1Relative3ChainJet
    norm_num
  · unfold slotOhbarRat c2BareNoDoubletJet
    norm_num
  · unfold slotOhbarRat c2BareNoDoubletJet c1Relative3ChainJet
    norm_num
  · rw [ohbar_pi2_cancellation_iff]
    simp [c3JostLuttingerJet]
  · unfold slotOhbarRat c5BringZeroModeH2Jet
    norm_num
  · rw [ohbar_pi2_cancellation_iff]
    simp [c6ThetaGraphJet]

end CrdOhbarPi2CancellationFilter

/-! ## Section 1C — `CR-D`: `S₅` Character Orthogonality on Bring Holomorphic `1`-Forms -/

section CrdS5CharacterOrthogonality

/-- Conjugacy-class sizes `[1, 10, 15, 20, 20, 30, 24]` of `S₅` ordered by cycle partitions
`(1⁵), (2,1³), (2²,1), (3,1²), (3,2), (4,1), (5)`. -/
def s5ClassSize : Fin 7 → ℤ
  | ⟨0, _⟩ => 1
  | ⟨1, _⟩ => 10
  | ⟨2, _⟩ => 15
  | ⟨3, _⟩ => 20
  | ⟨4, _⟩ => 20
  | ⟨5, _⟩ => 30
  | ⟨6, _⟩ => 24

/-- Sign character `sgn` of `S₅` across the `7` conjugacy classes: `[1, -1, 1, 1, -1, -1, 1]`. -/
def s5SignChar : Fin 7 → ℤ
  | ⟨0, _⟩ => 1
  | ⟨1, _⟩ => -1
  | ⟨2, _⟩ => 1
  | ⟨3, _⟩ => 1
  | ⟨4, _⟩ => -1
  | ⟨5, _⟩ => -1
  | ⟨6, _⟩ => 1

/-- Standard 4-dimensional permutation-zero-sum irreducible character `χ_{[4,1]}` of `S₅`:
`[4, 2, 0, 1, -1, 0, -1]`. -/
def s5Chi41 : Fin 7 → ℤ
  | ⟨0, _⟩ => 4
  | ⟨1, _⟩ => 2
  | ⟨2, _⟩ => 0
  | ⟨3, _⟩ => 1
  | ⟨4, _⟩ => -1
  | ⟨5, _⟩ => 0
  | ⟨6, _⟩ => -1

/-- Bring genus-4 holomorphic 1-form character `H⁰(Σ₄, Ω¹) ≅ [2, 1³] = [4, 1] ⊗ sgn` of `S₅`:
`[4, -2, 0, 1, 1, 0, -1]`. -/
def s5Chi2111 : Fin 7 → ℤ
  | ⟨0, _⟩ => 4
  | ⟨1, _⟩ => -2
  | ⟨2, _⟩ => 0
  | ⟨3, _⟩ => 1
  | ⟨4, _⟩ => 1
  | ⟨5, _⟩ => 0
  | ⟨6, _⟩ => -1

/-- **`S₅` Character Orthogonality Separating Internal 3-Mode Sunset from Abelian Photon Vertex
(`CR-D`, Step 5):**
1. `∑ |C| = 120 = |S₅|` and `χ_{[2,1³]} = χ_{[4,1]} · sgn` across all `7` conjugacy classes;
2. `∑ |C| χ_{[2,1³]}(C) = 0` (`⟨[2,1³], 1⟩ = 0`);
3. `∑ |C| χ_{[2,1³]}(C)² = 120 = 1 · |S₅|` (abelian `S₅`-singlet photon coupling
   `1 ⊗ [2,1³]^{⊗2}` has exact multiplicity `1`);
4. `∑ |C| χ_{[2,1³]}(C)³ = 0` (there is no `S₅`-invariant cubic vertex with three `H⁰(Σ₄, Ω¹)`
   legs, i.e. on `[2,1³]^{⊗3}`; sunsets whose lines carry other modes are not covered);
5. `∑ |C| χ_{[4,1]}(C)³ = 120 ≠ 0` (the chiral `sgn` twist of `[2,1³]` is essential). -/
theorem s5_bring_holomorphic_character_orthogonality :
    (∑ c : Fin 7, s5ClassSize c) = 120 ∧
      (∀ c : Fin 7, s5Chi2111 c = s5Chi41 c * s5SignChar c) ∧
      (∑ c : Fin 7, s5ClassSize c * s5Chi2111 c) = 0 ∧
      (∑ c : Fin 7, s5ClassSize c * (s5Chi2111 c) ^ 2) = 120 ∧
      (∑ c : Fin 7, s5ClassSize c * (s5Chi2111 c) ^ 3) = 0 ∧
      (∑ c : Fin 7, s5ClassSize c * (s5Chi41 c) ^ 3) = 120 := by
  exact ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

end CrdS5CharacterOrthogonality

/-! ## Section 2A — `CR-A`: Sesquilinear Opposite-Framing Dipole Coset `q [9]_q [10]_q` -/

section CraSesquilinearDipoleCoset

/-- Balanced 9-strand quantum integer `[9]_q = ∑_{j : Fin 9} q⁸ q_i^{2j}` over `[CommRing R]`. -/
def qInt9 {R : Type*} [CommRing R] (q qi : R) : R :=
  ∑ j : Fin 9, q ^ 8 * qi ^ (2 * j.val)

/-- Balanced 10-strand quantum integer `[10]_q = ∑_{k : Fin 10} q⁹ q_i^{2k}` over `[CommRing R]`. -/
def qInt10 {R : Type*} [CommRing R] (q qi : R) : R :=
  ∑ k : Fin 10, q ^ 9 * qi ^ (2 * k.val)

/-- Positive-framing 10-coset Poincaré sum `S₁₀⁺(q) = ∑_{k : Fin 10} q^{2k}`. -/
def cosetSum10Pos {R : Type*} [CommRing R] (q : R) : R :=
  ∑ k : Fin 10, q ^ (2 * k.val)

/-- Conjugate opposite-framing 9-coset Poincaré sum `S₉⁻(q_i) = ∑_{j : Fin 9} q_i^{2j}`. -/
def cosetSum9Neg {R : Type*} [CommRing R] (qi : R) : R :=
  ∑ j : Fin 9, qi ^ (2 * j.val)

/-- Same-framing 9-coset Poincaré sum `S₉⁺(q) = ∑_{j : Fin 9} q^{2j}` (contrast control). -/
def cosetSum9Pos {R : Type*} [CommRing R] (q : R) : R :=
  ∑ j : Fin 9, q ^ (2 * j.val)

private lemma expand_sum_fin9 {R : Type*} [CommRing R] (f : ℕ → R) :
    (∑ j : Fin 9, f j.val) =
      f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 := by
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, Fin.val_zero, Fin.val_succ]
  change f 0 + (f 1 + (f 2 + (f 3 + (f 4 + (f 5 + (f 6 + (f 7 + (f 8 + 0)))))))) =
    f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8
  ring

private lemma expand_sum_fin10 {R : Type*} [CommRing R] (f : ℕ → R) :
    (∑ k : Fin 10, f k.val) =
      f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 + f 9 := by
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, Fin.val_zero, Fin.val_succ]
  change f 0 + (f 1 + (f 2 + (f 3 + (f 4 + (f 5 + (f 6 + (f 7 + (f 8 + (f 9 + 0))))))))) =
    f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 + f 9
  ring

private lemma q_pow_mul_qi_pow_sub {R : Type*} [CommRing R] {q qi : R}
    (hq : q * qi = 1) (N m : ℕ) (hm : m ≤ N) :
    q ^ N * qi ^ m = q ^ (N - m) := by
  have hN : N = (N - m) + m := (Nat.sub_add_cancel hm).symm
  have hqm : q ^ m * qi ^ m = 1 := by rw [← mul_pow, hq, one_pow]
  calc q ^ N * qi ^ m
      = q ^ (N - m) * (q ^ m * qi ^ m) := by
          conv_lhs => rw [hN, pow_add]
          ring
    _ = q ^ (N - m) := by rw [hqm, mul_one]

/-- **Sesquilinear Opposite-Framing Dipole Coset Theorem (`CR-A`, Gap 1 — Zero `3/4` Factor on
`α₀⁻¹`):**
Over every `[CommRing R]` with `q * qi = 1`:
1. `(q - qi) * [9]_q = q⁹ - qi⁹` and `(q - qi) * [10]_q = q¹⁰ - qi¹⁰`;
2. `S₁₀⁺(q) = q⁹ * [10]_q`, `S₉⁻(qi) = qi⁸ * [9]_q`, and `S₉⁺(q) = q⁸ * [9]_q`;
3. **Sesquilinear opposite-framing dipole coset:** `S₁₀⁺(q) * S₉⁻(qi) = q * [9]_q * [10]_q`;
4. **Same-framing contrast:** `S₁₀⁺(q) * S₉⁺(q) = q¹⁷ * [9]_q * [10]_q`;
5. Classical `q = qi = 1` specialization: `S₁₀⁺(1) * S₉⁻(1) = 90`. -/
theorem sesquilinear_dipole_coset_eq_q_q9_q10
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    (q - qi) * qInt9 q qi = q ^ 9 - qi ^ 9 ∧
      (q - qi) * qInt10 q qi = q ^ 10 - qi ^ 10 ∧
      cosetSum10Pos q = q ^ 9 * qInt10 q qi ∧
      cosetSum9Neg qi = qi ^ 8 * qInt9 q qi ∧
      cosetSum9Pos q = q ^ 8 * qInt9 q qi ∧
      cosetSum10Pos q * cosetSum9Neg qi = q * qInt9 q qi * qInt10 q qi ∧
      cosetSum10Pos q * cosetSum9Pos q = q ^ 17 * qInt9 q qi * qInt10 q qi ∧
      cosetSum10Pos (1 : R) * cosetSum9Neg (1 : R) = 90 := by
  have hq8 : q ^ 8 * qi ^ 8 = 1 := by rw [← mul_pow, hq, one_pow]
  have hq9 : q ^ 9 * qi ^ 9 = 1 := by rw [← mul_pow, hq, one_pow]
  have hq10 : q ^ 10 * qi ^ 10 = 1 := by rw [← mul_pow, hq, one_pow]
  have hq9_fac : qInt9 q qi = q ^ 8 * cosetSum9Neg qi := by
    unfold qInt9 cosetSum9Neg
    rw [expand_sum_fin9 (fun n => q ^ 8 * qi ^ (2 * n)),
      expand_sum_fin9 (fun n => qi ^ (2 * n))]
    ring
  have hS9_neg : cosetSum9Neg qi = qi ^ 8 * qInt9 q qi := by
    calc cosetSum9Neg qi
        = (qi ^ 8 * q ^ 8) * cosetSum9Neg qi := by
            rw [mul_comm (qi ^ 8) (q ^ 8), hq8, one_mul]
      _ = qi ^ 8 * (q ^ 8 * cosetSum9Neg qi) := by ring
      _ = qi ^ 8 * qInt9 q qi := by rw [hq9_fac]
  have htel9 : (q - qi) * qInt9 q qi = q ^ 9 - qi ^ 9 := by
    have hgeom9 : (1 - qi ^ 2) * cosetSum9Neg qi = 1 - qi ^ 18 := by
      unfold cosetSum9Neg
      rw [expand_sum_fin9 (fun n => qi ^ (2 * n))]
      ring
    have hstep1 : (q - qi) * q ^ 8 = q ^ 9 * (1 - qi ^ 2) := by
      linear_combination q ^ 8 * qi * hq
    have hstep2 : q ^ 9 * qi ^ 18 = qi ^ 9 := by
      calc q ^ 9 * qi ^ 18 = (q ^ 9 * qi ^ 9) * qi ^ 9 := by ring
        _ = qi ^ 9 := by rw [hq9, one_mul]
    calc (q - qi) * qInt9 q qi
        = ((q - qi) * q ^ 8) * cosetSum9Neg qi := by rw [hq9_fac]; ring
      _ = q ^ 9 * ((1 - qi ^ 2) * cosetSum9Neg qi) := by rw [hstep1]; ring
      _ = q ^ 9 * (1 - qi ^ 18) := by rw [hgeom9]
      _ = q ^ 9 - q ^ 9 * qi ^ 18 := by ring
      _ = q ^ 9 - qi ^ 9 := by rw [hstep2]
  have htel10 : (q - qi) * qInt10 q qi = q ^ 10 - qi ^ 10 := by
    have hq10_fac :
        qInt10 q qi = q ^ 9 * (∑ k : Fin 10, qi ^ (2 * k.val)) := by
      unfold qInt10
      rw [expand_sum_fin10 (fun n => q ^ 9 * qi ^ (2 * n)),
        expand_sum_fin10 (fun n => qi ^ (2 * n))]
      ring
    have hgeom10 : (1 - qi ^ 2) * (∑ k : Fin 10, qi ^ (2 * k.val)) = 1 - qi ^ 20 := by
      rw [expand_sum_fin10 (fun n => qi ^ (2 * n))]
      ring
    have hstep1 : (q - qi) * q ^ 9 = q ^ 10 * (1 - qi ^ 2) := by
      linear_combination q ^ 9 * qi * hq
    have hstep2 : q ^ 10 * qi ^ 20 = qi ^ 10 := by
      calc q ^ 10 * qi ^ 20 = (q ^ 10 * qi ^ 10) * qi ^ 10 := by ring
        _ = qi ^ 10 := by rw [hq10, one_mul]
    calc (q - qi) * qInt10 q qi
        = ((q - qi) * q ^ 9) * (∑ k : Fin 10, qi ^ (2 * k.val)) := by rw [hq10_fac]; ring
      _ = q ^ 10 * ((1 - qi ^ 2) * (∑ k : Fin 10, qi ^ (2 * k.val))) := by rw [hstep1]; ring
      _ = q ^ 10 * (1 - qi ^ 20) := by rw [hgeom10]
      _ = q ^ 10 - q ^ 10 * qi ^ 20 := by ring
      _ = q ^ 10 - qi ^ 10 := by rw [hstep2]
  have hS10_pos : cosetSum10Pos q = q ^ 9 * qInt10 q qi := by
    unfold cosetSum10Pos qInt10
    rw [expand_sum_fin10 (fun n => q ^ (2 * n)),
      expand_sum_fin10 (fun n => q ^ 9 * qi ^ (2 * n))]
    have e0 := q_pow_mul_qi_pow_sub hq 18 0 (by omega)
    have e2 := q_pow_mul_qi_pow_sub hq 18 2 (by omega)
    have e4 := q_pow_mul_qi_pow_sub hq 18 4 (by omega)
    have e6 := q_pow_mul_qi_pow_sub hq 18 6 (by omega)
    have e8 := q_pow_mul_qi_pow_sub hq 18 8 (by omega)
    have e10 := q_pow_mul_qi_pow_sub hq 18 10 (by omega)
    have e12 := q_pow_mul_qi_pow_sub hq 18 12 (by omega)
    have e14 := q_pow_mul_qi_pow_sub hq 18 14 (by omega)
    have e16 := q_pow_mul_qi_pow_sub hq 18 16 (by omega)
    have e18 := q_pow_mul_qi_pow_sub hq 18 18 (by omega)
    linear_combination -e0 - e2 - e4 - e6 - e8 - e10 - e12 - e14 - e16 - e18
  have hS9_pos : cosetSum9Pos q = q ^ 8 * qInt9 q qi := by
    unfold cosetSum9Pos qInt9
    rw [expand_sum_fin9 (fun n => q ^ (2 * n)),
      expand_sum_fin9 (fun n => q ^ 8 * qi ^ (2 * n))]
    have e0 := q_pow_mul_qi_pow_sub hq 16 0 (by omega)
    have e2 := q_pow_mul_qi_pow_sub hq 16 2 (by omega)
    have e4 := q_pow_mul_qi_pow_sub hq 16 4 (by omega)
    have e6 := q_pow_mul_qi_pow_sub hq 16 6 (by omega)
    have e8 := q_pow_mul_qi_pow_sub hq 16 8 (by omega)
    have e10 := q_pow_mul_qi_pow_sub hq 16 10 (by omega)
    have e12 := q_pow_mul_qi_pow_sub hq 16 12 (by omega)
    have e14 := q_pow_mul_qi_pow_sub hq 16 14 (by omega)
    have e16 := q_pow_mul_qi_pow_sub hq 16 16 (by omega)
    linear_combination -e0 - e2 - e4 - e6 - e8 - e10 - e12 - e14 - e16
  have hsesqui : cosetSum10Pos q * cosetSum9Neg qi = q * qInt9 q qi * qInt10 q qi := by
    calc cosetSum10Pos q * cosetSum9Neg qi
        = (q ^ 9 * qInt10 q qi) * (qi ^ 8 * qInt9 q qi) := by rw [hS10_pos, hS9_neg]
      _ = q * (q ^ 8 * qi ^ 8) * qInt9 q qi * qInt10 q qi := by ring
      _ = q * qInt9 q qi * qInt10 q qi := by rw [hq8, mul_one]
  have hsame : cosetSum10Pos q * cosetSum9Pos q = q ^ 17 * qInt9 q qi * qInt10 q qi := by
    calc cosetSum10Pos q * cosetSum9Pos q
        = (q ^ 9 * qInt10 q qi) * (q ^ 8 * qInt9 q qi) := by rw [hS10_pos, hS9_pos]
      _ = q ^ 17 * qInt9 q qi * qInt10 q qi := by ring
  have h90 : cosetSum10Pos (1 : R) * cosetSum9Neg (1 : R) = 90 := by
    unfold cosetSum10Pos cosetSum9Neg
    rw [expand_sum_fin10 (fun n => (1 : R) ^ (2 * n)),
      expand_sum_fin9 (fun n => (1 : R) ^ (2 * n))]
    norm_num
  exact ⟨htel9, htel10, hS10_pos, hS9_neg, hS9_pos, hsesqui, hsame, h90⟩

end CraSesquilinearDipoleCoset

/-! ## Section 2B — `CR-A`: Exterior-Derivation Factor-of-4 Trace Identity (`F8`) -/

section CraExteriorDerivationTrace

/-- Linear trace `tr₅(X) = ∑_{i : Fin 5} x_i` on `R⁵`. -/
def tr1Fin5 {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  ∑ i : Fin 5, x i

/-- Quadratic trace `tr₅(X²) = ∑_{i : Fin 5} x_i²` on `R⁵`. -/
def trSqFin5 {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  ∑ i : Fin 5, (x i) ^ 2

/-- Quadratic derivation trace `tr_{Λ⁰ R⁵}(d(X)²) = 0` on `Λ⁰(R⁵)`. -/
def trWedge0Sq {R : Type*} [CommRing R] (_x : Fin 5 → R) : R :=
  0

/-- Quadratic derivation trace `tr_{Λ² R⁵}(d(X)²) = ∑_{i < j} (x_i + x_j)²` on `Λ²(R⁵)`. -/
def trWedge2Sq {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  ∑ i : Fin 5, ∑ j : Fin 5, if i < j then (x i + x j) ^ 2 else 0

/-- Equivalently written over `Finset.univ.filter (fun j => i < j)`. -/
theorem trWedge2Sq_eq_filter_sum {R : Type*} [CommRing R] (x : Fin 5 → R) :
    trWedge2Sq x =
      ∑ i : Fin 5, ∑ j ∈ Finset.univ.filter (fun j : Fin 5 => i < j), (x i + x j) ^ 2 := by
  unfold trWedge2Sq
  congr 1
  ext i
  rw [Finset.sum_filter]

/-- Quadratic derivation trace `tr_{Λ⁴ R⁵}(d(X)²) = ∑_{i : Fin 5} ((∑_k x_k) - x_i)²` on
`Λ⁴(R⁵)`. -/
def trWedge4Sq {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  ∑ i : Fin 5, (tr1Fin5 x - x i) ^ 2

/-- Even-exterior chiral generation quadratic trace `tr_{Λ^{even} R⁵}(d(X)²)` on
`Λ^{even}(R⁵) = Λ⁰ ⊕ Λ² ⊕ Λ⁴` (`dim = 1 + 10 + 5 = 16`). -/
def trExteriorEvenSq {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  trWedge0Sq x + trWedge2Sq x + trWedge4Sq x

private lemma expand_sum_fin5 {R : Type*} [CommRing R] (f : Fin 5 → R) :
    (∑ i : Fin 5, f i) = f 0 + f 1 + f 2 + f 3 + f 4 :=
  Fin.sum_univ_five f

/-- **Exterior-Derivation Factor-of-4 Trace Identities (`CR-A`, `F8` Algebra):**
Over every `[CommRing R]` and `x : Fin 5 → R`:
1. `tr_{Λ² R⁵}(d(X)²) = 3 tr₅(X²) + (tr₅ X)²`;
2. `tr_{Λ⁴ R⁵}(d(X)²) = tr₅(X²) + 3 (tr₅ X)²`;
3. `tr_{Λ^{even} R⁵}(d(X)²) = 4 tr₅(X²) + 4 (tr₅ X)²`;
4. Under tracelessness `tr₅ X = 0`, `tr_{Λ²}(d(X)²) = 3 tr₅(X²)`, `tr_{Λ⁴}(d(X)²) = tr₅(X²)`, and
   `tr_{Λ^{even} R⁵}(d(X)²) = 4 tr₅(X²)`. -/
theorem exterior_even_trace_identities {R : Type*} [CommRing R] (x : Fin 5 → R) :
    trWedge2Sq x = 3 * trSqFin5 x + (tr1Fin5 x) ^ 2 ∧
      trWedge4Sq x = trSqFin5 x + 3 * (tr1Fin5 x) ^ 2 ∧
      trExteriorEvenSq x = 4 * trSqFin5 x + 4 * (tr1Fin5 x) ^ 2 ∧
      (tr1Fin5 x = 0 →
        trWedge2Sq x = 3 * trSqFin5 x ∧
          trWedge4Sq x = trSqFin5 x ∧
          trExteriorEvenSq x = 4 * trSqFin5 x) := by
  have hw2 : trWedge2Sq x = 3 * trSqFin5 x + (tr1Fin5 x) ^ 2 := by
    unfold trWedge2Sq trSqFin5 tr1Fin5
    rw [expand_sum_fin5, expand_sum_fin5, expand_sum_fin5]
    simp only [expand_sum_fin5]
    have h00 : ¬ ((0 : Fin 5) < 0) := by decide
    have h01 : (0 : Fin 5) < 1 := by decide
    have h02 : (0 : Fin 5) < 2 := by decide
    have h03 : (0 : Fin 5) < 3 := by decide
    have h04 : (0 : Fin 5) < 4 := by decide
    have h10 : ¬ ((1 : Fin 5) < 0) := by decide
    have h11 : ¬ ((1 : Fin 5) < 1) := by decide
    have h12 : (1 : Fin 5) < 2 := by decide
    have h13 : (1 : Fin 5) < 3 := by decide
    have h14 : (1 : Fin 5) < 4 := by decide
    have h20 : ¬ ((2 : Fin 5) < 0) := by decide
    have h21 : ¬ ((2 : Fin 5) < 1) := by decide
    have h22 : ¬ ((2 : Fin 5) < 2) := by decide
    have h23 : (2 : Fin 5) < 3 := by decide
    have h24 : (2 : Fin 5) < 4 := by decide
    have h30 : ¬ ((3 : Fin 5) < 0) := by decide
    have h31 : ¬ ((3 : Fin 5) < 1) := by decide
    have h32 : ¬ ((3 : Fin 5) < 2) := by decide
    have h33 : ¬ ((3 : Fin 5) < 3) := by decide
    have h34 : (3 : Fin 5) < 4 := by decide
    have h40 : ¬ ((4 : Fin 5) < 0) := by decide
    have h41 : ¬ ((4 : Fin 5) < 1) := by decide
    have h42 : ¬ ((4 : Fin 5) < 2) := by decide
    have h43 : ¬ ((4 : Fin 5) < 3) := by decide
    have h44 : ¬ ((4 : Fin 5) < 4) := by decide
    simp only [h00, h01, h02, h03, h04, h10, h11, h12, h13, h14,
      h20, h21, h22, h23, h24, h30, h31, h32, h33, h34,
      h40, h41, h42, h43, h44, ↓reduceIte]
    ring
  have hw4 : trWedge4Sq x = trSqFin5 x + 3 * (tr1Fin5 x) ^ 2 := by
    unfold trWedge4Sq trSqFin5 tr1Fin5
    simp only [expand_sum_fin5]
    ring
  have heven : trExteriorEvenSq x = 4 * trSqFin5 x + 4 * (tr1Fin5 x) ^ 2 := by
    unfold trExteriorEvenSq trWedge0Sq
    rw [hw2, hw4]
    ring
  refine ⟨hw2, hw4, heven, ?_⟩
  intro htr0
  rw [hw2, hw4, heven, htr0]
  exact ⟨by ring, by ring, by ring⟩

/-- Integer-scaled electric charge `3Q = (-1, -1, -1, 3, 0)` on `5 = d^c ⊕ L`. -/
def threeQVec : Fin 5 → ℤ
  | ⟨0, _⟩ => -1
  | ⟨1, _⟩ => -1
  | ⟨2, _⟩ => -1
  | ⟨3, _⟩ => 3
  | ⟨4, _⟩ => 0

/-- Rational electric charge `Q = (-1/3, -1/3, -1/3, 1, 0)` on `5 = d^c ⊕ L`. -/
def qChargeVec : Fin 5 → ℚ
  | ⟨0, _⟩ => -1 / 3
  | ⟨1, _⟩ => -1 / 3
  | ⟨2, _⟩ => -1 / 3
  | ⟨3, _⟩ => 1
  | ⟨4, _⟩ => 0

/-- **`F8` Instantiation on `3Q` and `Q` (`12` vs `48`, `4/3` vs `16/3 = 4 × 4/3`):**
On `3Q = (-1, -1, -1, 3, 0)`, `tr₅(3Q) = 0`, `tr₅((3Q)²) = 12`, `tr_{Λ²}(d(3Q)²) = 36`,
`tr_{Λ⁴}(d(3Q)²) = 12`, and `tr_{Λ^{even}}(d(3Q)²) = 48 = 4 × 12`; in rational charge units `Q`,
`tr₅(Q²) = 4/3` (`a_5 = 3/4`) and `tr_{Λ^{even}}(d(Q)²) = 16/3 = 4 * (4/3)` (`a_16 = 3/16`). -/
theorem exterior_even_trace_on_three_Q :
    tr1Fin5 threeQVec = 0 ∧
      trSqFin5 threeQVec = 12 ∧
      trWedge2Sq threeQVec = 36 ∧
      trWedge4Sq threeQVec = 12 ∧
      trExteriorEvenSq threeQVec = 48 ∧
      trSqFin5 qChargeVec = (4 : ℚ) / 3 ∧
      trExteriorEvenSq qChargeVec = (16 : ℚ) / 3 ∧
      trExteriorEvenSq qChargeVec = 4 * trSqFin5 qChargeVec := by
  have htr_q : tr1Fin5 qChargeVec = 0 := by
    unfold tr1Fin5 qChargeVec
    rw [expand_sum_fin5]
    norm_num
  have hsq_q : trSqFin5 qChargeVec = (4 : ℚ) / 3 := by
    unfold trSqFin5 qChargeVec
    rw [expand_sum_fin5]
    norm_num
  have hev_q : trExteriorEvenSq qChargeVec = 4 * trSqFin5 qChargeVec :=
    ((exterior_even_trace_identities qChargeVec).2.2.2 htr_q).2.2
  refine ⟨by decide, by decide, by decide, by decide, by decide, hsq_q, ?_, hev_q⟩
  rw [hev_q, hsq_q]
  norm_num

end CraExteriorDerivationTrace

/-! ## Section 2C — `CR-A`: Block Schur-Complement 1PI Additivity & `q`-Difference Ward Identity -/

section CraSchur1PiAndWardIdentity

/-- Coupled quadratic gauge–matter action `K_gauge A² + 2 V A η - G₀ η²` over `[CommRing R]`. -/
def coupledGaugeMatterAction {R : Type*} [CommRing R] (K_gauge V G0 A η : R) : R :=
  K_gauge * A ^ 2 + 2 * V * A * η - G0 * η ^ 2

/-- **Block Schur-Complement 1PI Stiffness Additivity (`CR-A`, Gap 3A):**
Over `[CommRing R]` with invertible matter propagator `G0 * G0_inv = 1`:
1. `K_gauge A² + 2 V A η - G₀ η² = (K_gauge + V² G₀⁻¹) A² - G₀ (η - G₀⁻¹ V A)²`;
2. Evaluating at the Gaussian matter saddle `η = G₀⁻¹ V A` yields the additive effective inverse
   coupling stiffness `K_eff = K_gauge + Π_{1PI}(0)` with `Π_{1PI}(0) = V² G₀⁻¹`. -/
theorem block_schur_complement_1pi_additivity {R : Type*} [CommRing R]
    (K_gauge V A η G0 G0_inv : R) (hG : G0 * G0_inv = 1) :
    coupledGaugeMatterAction K_gauge V G0 A η =
        (K_gauge + V ^ 2 * G0_inv) * A ^ 2 - G0 * (η - G0_inv * V * A) ^ 2 ∧
      coupledGaugeMatterAction K_gauge V G0 A (G0_inv * V * A) =
        (K_gauge + V ^ 2 * G0_inv) * A ^ 2 := by
  have hschur :
      coupledGaugeMatterAction K_gauge V G0 A η =
        (K_gauge + V ^ 2 * G0_inv) * A ^ 2 - G0 * (η - G0_inv * V * A) ^ 2 := by
    unfold coupledGaugeMatterAction
    linear_combination -(2 * V * A * η - V ^ 2 * G0_inv * A ^ 2) * hG
  refine ⟨hschur, ?_⟩
  have hsaddle :=
    (show coupledGaugeMatterAction K_gauge V G0 A (G0_inv * V * A) =
        (K_gauge + V ^ 2 * G0_inv) * A ^ 2 -
          G0 * (G0_inv * V * A - G0_inv * V * A) ^ 2 from by
      unfold coupledGaugeMatterAction
      linear_combination -(2 * V * A * (G0_inv * V * A) - V ^ 2 * G0_inv * A ^ 2) * hG)
  rw [hsaddle]
  ring

/-- Divided gauge-transport vertex kernel `Γ_m(u, z) = (∑_{r < m} u^r) z^m` for monomial `z^m`. -/
def monomialWardVertex {R : Type*} [CommRing R] (m : ℕ) (u z : R) : R :=
  (∑ r ∈ Finset.range m, u ^ r) * z ^ m

/-- **Monomial `q`-Difference Ward Identity (`CR-A`, Gap 3B):**
Over every `[CommRing R]`, `(u * z)^m - z^m = (u - 1) * Γ_m(u, z)`, and at zero photon momentum
(`u = 1`), `Γ_m(1, z) = m * z^m = z ∂_z (z^m)`. -/
theorem monomial_q_difference_ward_identity {R : Type*} [CommRing R]
    (m : ℕ) (u z : R) :
    (u * z) ^ m - z ^ m = (u - 1) * monomialWardVertex m u z ∧
      monomialWardVertex m 1 z = (m : R) * z ^ m := by
  have hgeom : u ^ m - 1 = (u - 1) * (∑ r ∈ Finset.range m, u ^ r) := by
    induction m with
    | zero => simp
    | succ k ih =>
        rw [Finset.sum_range_succ, mul_add, ← ih, pow_succ]
        ring
  refine ⟨?_, ?_⟩
  · unfold monomialWardVertex
    rw [mul_pow]
    linear_combination z ^ m * hgeom
  · unfold monomialWardVertex
    simp

/-- Finite polynomial `q`-difference fermion hopping action `D_q(z) = ∑_{m < N} c_m z^m`. -/
def polyHoppingAction {R : Type*} [CommRing R] (N : ℕ) (c : ℕ → R) (z : R) : R :=
  ∑ m ∈ Finset.range N, c m * z ^ m

/-- Gauged polynomial `q`-difference vertex operator `Γ_{D_q}(u, z) = ∑_{m < N} c_m Γ_m(u, z)`. -/
def polyWardVertex {R : Type*} [CommRing R] (N : ℕ) (c : ℕ → R) (u z : R) : R :=
  ∑ m ∈ Finset.range N, c m * monomialWardVertex m u z

/-- Formal logarithmic derivative `(z ∂_z D_q)(z) = ∑_{m < N} c_m (m z^m)`. -/
def polyLogDeriv {R : Type*} [CommRing R] (N : ℕ) (c : ℕ → R) (z : R) : R :=
  ∑ m ∈ Finset.range N, c m * ((m : R) * z ^ m)

/-- **Polynomial `q`-Difference Ward–Takahashi Identity & `Z₁ = Z₂` Equality (`CR-A`, Gap 3C):**
Over every `[CommRing R]`, for any polynomial `q`-difference fermion hopping action
`D_q(z) = ∑_{m < N} c_m z^m` and wave-function renormalization scalar `Z₂ ∈ R`:
1. Exact finite-momentum Ward identity: `D_q(u * z) - D_q(z) = (u - 1) * Γ_{D_q}(u, z)`;
2. Exact zero-momentum (`u = 1`, `k → 0`) Ward identity: `Γ_{D_q}(1, z) = (z ∂_z D_q)(z)`;
3. Scaling `c ↦ Z₂ • c` scales `Γ_{Z₂ D_q}(1, z) = Z₂ * Γ_{D_q}(1, z) = (z ∂_z (Z₂ D_q))(z)`
   (`Z₁ = Z₂`). -/
theorem polynomial_q_difference_ward_identity {R : Type*} [CommRing R]
    (N : ℕ) (c : ℕ → R) (Z2 u z : R) :
    polyHoppingAction N c (u * z) - polyHoppingAction N c z =
        (u - 1) * polyWardVertex N c u z ∧
      polyWardVertex N c 1 z = polyLogDeriv N c z ∧
      polyWardVertex N (fun m => Z2 * c m) 1 z = Z2 * polyWardVertex N c 1 z ∧
      polyWardVertex N (fun m => Z2 * c m) 1 z = polyLogDeriv N (fun m => Z2 * c m) z := by
  have hfin :
      polyHoppingAction N c (u * z) - polyHoppingAction N c z =
        (u - 1) * polyWardVertex N c u z := by
    unfold polyHoppingAction polyWardVertex
    rw [← Finset.sum_sub_distrib, Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro m _
    have hm := (monomial_q_difference_ward_identity m u z).1
    calc c m * (u * z) ^ m - c m * z ^ m
        = c m * ((u * z) ^ m - z ^ m) := by ring
      _ = c m * ((u - 1) * monomialWardVertex m u z) := by rw [hm]
      _ = (u - 1) * (c m * monomialWardVertex m u z) := by ring
  have hzero : polyWardVertex N c 1 z = polyLogDeriv N c z := by
    unfold polyWardVertex polyLogDeriv
    refine Finset.sum_congr rfl ?_
    intro m _
    rw [(monomial_q_difference_ward_identity m 1 z).2]
  have hscale :
      polyWardVertex N (fun m => Z2 * c m) 1 z = Z2 * polyWardVertex N c 1 z := by
    unfold polyWardVertex
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro m _
    ring
  have hzero_ren :
      polyWardVertex N (fun m => Z2 * c m) 1 z = polyLogDeriv N (fun m => Z2 * c m) z := by
    unfold polyWardVertex polyLogDeriv
    refine Finset.sum_congr rfl ?_
    intro m _
    rw [(monomial_q_difference_ward_identity m 1 z).2]
  exact ⟨hfin, hzero, hscale, hzero_ren⟩

end CraSchur1PiAndWardIdentity

end QOU.StandardModel.AlphaEmRelativeMotivic3ChainDipoleCosetAndExteriorTrace
