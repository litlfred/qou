/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic

set_option autoImplicit false

/-!
# Stage-`T2` Branch-Locus Automorphism Invariance & `q`-Difference Prolongation Wall (`qou-d8de`), Chiral Fermion Braid Words (`qou-h0zz`), and Division-Free Furey `R[i] ⊗ 𝕆_R` Minimal-Ideal Obstructions (`qou-s4xb`)

Drains Wave-13B Eightfold Way derivation-gap beans `qou-d8de`, `qou-h0zz` (`htw2`), and `qou-s4xb`
under Epic `qou-8lxd` (tracking `#15293`), strictly at pre-transcription Stage `T2`
(`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` unproved goals,
`0` custom axioms, `0` coordinate-array or post-transcription linear-map types, `0` division-ring
hypotheses, `0` `Classical` openings, `0` `noncomputable`, `0` empirical decimal literals,
`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`):

1. **Section 1 (`qou-d8de` — Fibrewise Affine Cubic Branch-Locus Invariance, Cleared Palindromic
   Involution Lift & Reciprocal Quotient Cubic, and DVRSZ Twisted-Gauge Rigidity):**
   - Closes the final remaining prose link recorded in `qou-d8de` (*"an automorphism of `Σ`
     permutes the branch locus"*): proves over arbitrary `[CommRing R]` that for any general cubic
     `P(X) = a₃ X³ + a₂ X² + a₁ X + a₀`, any fibrewise affine substitution and equation rescaling
     `P'(X) = μ P(α X + β)` transforms the homogeneous degree-4 discriminant by
     `disc_X(μ P(α X + β)) = μ⁴ α⁶ disc_X(P)`. Consequently, whenever `μ` and `α` are units in `R`
     covering a base map `z ↦ z'`, the branch-locus condition `disc_X(P_z) = 0` is strictly
     preserved (`disc_X(P_z) = 0 ↔ disc_X(P_{z'}) = 0`).
   - Formalises over `[CommRing R]` (removing `[Field R]` from the palindromic law) the exact lift
     of the elliptic involution `ι̃ : (X, z) ↦ (X z⁻¹, z⁻¹)` on the colour spectral curve
     `C_z(X) = X³ + (z+1) X² + (z²+z+1) X + (z³+z²+z+1)` as `pullbackAffineScale (z³) z⁻¹ 0`,
     deriving `z⁶ · D(z⁻¹) = D(z)`, the division-free reciprocal quotient cubic factorisation
     `16(z² + 1)³ + 24 z(z² + 1)² - 13 z²(z² + 1) + 2 z³ = D(z)` (`D(z) = z³(16 w³ + 24 w² - 13 w + 2)`
     for `w = z + z⁻¹`), unramified fixed-fibre values `D(1) = 200` and `D(-1) = 4`, and the `3 + 1 = 4`
     Riemann–Hurwitz elliptic-involution fixed-point count (`2g - 2 = 3(-2) + 6 = 0`, `g = 1`).
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that under Di Vizio–Ramis–
     Sauloy–Zhang (DVRSZ) scalar twisted-gauge rescaling `(a₂, a₁, a₀) ↦ (t a₂, t² a₁, t³ a₀)` with
     `t > 1`, only `X³ = 0` is stable, excluding `C_z(X)` at every `z ≥ 0` and isolating the honest
     zero-instance `QDifferenceJetBundleProlongationPremise` (`selected = "none"`).

2. **Section 2 (`qou-h0zz` & `htw2` — Framed Chiral Lepton vs Borromean Baryon Braid Words,
   Writhe-Sign `L(β) = sign(w)` vs `Y = B - L`, and Shared-Quark-Word Determinant-Square Obstruction):**
   - Formalises 3-strand `B₃` words (`B3Gen`), proving mirror `b3Mirror` negates `b3Writhe` on every
     word (so `β_ν = σ₀ σ₁` with `w = +2` and `β̄_ν = σ₀⁻¹ σ₁⁻¹` with `w = -2` are distinct under
     mirror despite both closing to the 1-component unknot), proves transitive 3-cycle permutation
     of `β_ν` forces component-constant strand framing `t₀ = t₁ = t₂` whereas the 3-component
     Borromean word `β_B = (σ₀ σ₁⁻¹)³` has writhe `0` and identity permutation (admitting `{0, 1, 1}`
     and `{-1, 0, 0}`).
   - Proves `3 Y = 3 B - 3 sign(w)` matches all 6 carrier sectors while provably **not** factoring
     through writhe `w` (`w = 0` for both the gluon unit `3 B = 0` and Borromean baryon `3 B = 3`).
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` on coordinate-array-free
     `End3Quark R` that whenever up and down quarks share a generation mass endomorphism `M₀` up to
     reciprocal weak-isospin weights `K_u · K_d = 1`, `det(K_u M₀) · det(K_d M₀) = (det M₀)² ≥ 0`,
     isolating zero-instance `ChiralQuarkFockSlotBraidPremise` (`selected = "none"`).

3. **Section 3 (`qou-s4xb` — Stage-`T2` Division-Free 16-Component `GaussOctonion16 R` (`R[i] ⊗ 𝕆_R`),
   Cleared Witt `Cl(6)` CAR, `su(3)` Singlet & `G`-Parity Flavour Obstructions):**
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that bare ordered rings have
     `∀ j : R, j * j ≠ -1` (requiring the quadratic extension `GaussR R = R[i]/(i² + 1)`).
   - Builds `GaussOctonion16 R` over arbitrary `[CommRing R]` (`0 [Field]`, `0 Matrix`, `0 Module`),
     proving the cleared Witt `Cl(6)` canonical anticommutation relations `{2 α_a, 2 α_b†} = 4 δ_{ab}`,
     `{2 α_a, 2 α_b} = 0`, `{2 α_a†, 2 α_b†} = 0`, the `64`-cleared rank-one orthogonal vacuum
     projectors onto `Ω_u = 1 + i e₁` and `Ω_d = 1 - i e₁`, the `1 + 3 + 3 + 1 = 8` Fock number
     ladder `4 N (fock k) = 4 · level(k) · fock k`, and the `ℤ/2` chirality involution `G² = id`
     (`G(fock k) = (-1)^{level(k)} fock k`).
   - Proves the exact octonion Leibniz derivation law for the two Cartan generators `su3CartanA`,
     `su3CartanB ∈ Der(𝕆)` fixing `e₁`, proves their joint kernel over **every** `[CommRing R]` is
     strictly the 2-component leptonic singlet plane `(c₀, c₁, 0, 0, 0, 0, 0, 0)` (killing all 6
     quark/antiquark coordinates), proves no `G`-commuting chirality-blind operator maps `Ω_u ↦ Ω_d`
     when `(2 : R) ≠ 0`, and isolates zero-instance `FureyTowerFlavourBridgePremise` (`selected = "none"`).

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned ambient patch benchmark.

-- Ref: [divizio-ramis-sauloy-zhang] L. Di Vizio, J.-P. Ramis, J. Sauloy & C. Zhang, Gaz. Math. 96 (2003), 20–49
-- Ref: [rsz2013] J.-P. Ramis, J. Sauloy & C. Zhang, Astérisque 355 (2013) (Local q-difference modules)
-- Ref: [furey2016] C. Furey, Standard Model Physics from an Algebra, PhD Thesis (2016), arXiv:1611.09182 §6.6–6.8
-- Ref: [baez2002] J. C. Baez, The Octonions, Bull. Amer. Math. Soc. 39 (2002), 145–205
-- Ref: [bilson-thompson2005] S. O. Bilson-Thompson, A topological model of composite preons, arXiv:hep-ph/0503213
-/

namespace QOU.EightfoldWay.QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals

/-! ## Section 1: `qou-d8de` — Fibrewise Cubic Branch-Locus Automorphism Invariance, Cleared Palindromic Lift & Reciprocal Quotient Cubic, and DVRSZ Twisted-Gauge Rigidity -/

section QDiffBranchInvarianceAndProlongationWall

/-- General univariate cubic `a₃ X³ + a₂ X² + a₁ X + a₀` over `[CommRing R]` (`qou-d8de`). -/
@[ext]
structure GeneralCubic (R : Type*) where
  a3 : R
  a2 : R
  a1 : R
  a0 : R
  deriving DecidableEq, Repr

/-- Evaluate `P(x) = a₃ x³ + a₂ x² + a₁ x + a₀`. -/
def evalGeneralCubic {R : Type*} [CommRing R] (P : GeneralCubic R) (x : R) : R :=
  P.a3 * x ^ 3 + P.a2 * x ^ 2 + P.a1 * x + P.a0

/-- Homogeneous degree-4 cubic discriminant
`disc_X(P) = a₂² a₁² - 4 a₃ a₁³ - 4 a₂³ a₀ + 18 a₃ a₂ a₁ a₀ - 27 a₃² a₀²` (`qou-d8de`). -/
def generalCubicDisc {R : Type*} [CommRing R] (P : GeneralCubic R) : R :=
  P.a2 ^ 2 * P.a1 ^ 2 - 4 * P.a3 * P.a1 ^ 3 - 4 * P.a2 ^ 3 * P.a0
    + 18 * P.a3 * P.a2 * P.a1 * P.a0 - 27 * P.a3 ^ 2 * P.a0 ^ 2

/-- Fibrewise affine coordinate pullback and equation scale `P'(X) = μ · P(α X + β)` (`qou-d8de`). -/
def pullbackAffineScale {R : Type*} [CommRing R] (mu alpha beta : R)
    (P : GeneralCubic R) : GeneralCubic R :=
  ⟨mu * (P.a3 * alpha ^ 3),
   mu * (3 * P.a3 * alpha ^ 2 * beta + P.a2 * alpha ^ 2),
   mu * (3 * P.a3 * alpha * beta ^ 2 + 2 * P.a2 * alpha * beta + P.a1 * alpha),
   mu * (P.a3 * beta ^ 3 + P.a2 * beta ^ 2 + P.a1 * beta + P.a0)⟩

/-- **Algebraic Branch-Locus Invariance Under Fibrewise Cubic Automorphisms (`qou-d8de`, closing
the remaining prose link of W1):**
1. `evalGeneralCubic (pullbackAffineScale μ α β P) x = μ · evalGeneralCubic P (α x + β)`;
2. `disc_X(μ · P(α X + β)) = μ⁴ α⁶ · disc_X(P)` over **every** `[CommRing R]`;
3. Whenever `μ` and `α` are units (`μ · μ⁻¹ = 1`, `α · α⁻¹ = 1`) and a fibrewise automorphism
   covering `z ↦ z'` identifies `pullbackAffineScale μ α β P_target = P_source`, the branch-locus
   vanishing condition is strictly preserved: `disc_X(P_source) = 0 ↔ disc_X(P_target) = 0`. -/
theorem cubicDisc_pullbackAffineScale_and_branch_locus_invariance {R : Type*} [CommRing R]
    (P P_source P_target : GeneralCubic R) (mu muInv alpha alphaInv beta x : R)
    (hmu : mu * muInv = 1) (halpha : alpha * alphaInv = 1)
    (hcov : pullbackAffineScale mu alpha beta P_target = P_source) :
    evalGeneralCubic (pullbackAffineScale mu alpha beta P) x =
        mu * evalGeneralCubic P (alpha * x + beta) ∧
      generalCubicDisc (pullbackAffineScale mu alpha beta P) =
        mu ^ 4 * alpha ^ 6 * generalCubicDisc P ∧
      (generalCubicDisc P_source = 0 ↔ generalCubicDisc P_target = 0) := by
  have hdisc_scale : ∀ Q : GeneralCubic R,
      generalCubicDisc (pullbackAffineScale mu alpha beta Q) =
        mu ^ 4 * alpha ^ 6 * generalCubicDisc Q := by
    intro Q
    dsimp [generalCubicDisc, pullbackAffineScale]
    ring
  refine ⟨?_, hdisc_scale P, ?_⟩
  · dsimp [evalGeneralCubic, pullbackAffineScale]; ring
  · rw [← hcov, hdisc_scale P_target]
    constructor
    · intro hzero
      have hunit : (mu ^ 4 * alpha ^ 6) * (muInv ^ 4 * alphaInv ^ 6) = 1 := by
        calc
          (mu ^ 4 * alpha ^ 6) * (muInv ^ 4 * alphaInv ^ 6)
              = (mu * muInv) ^ 4 * (alpha * alphaInv) ^ 6 := by ring
          _ = 1 ^ 4 * 1 ^ 6 := by rw [hmu, halpha]
          _ = 1 := by ring
      calc
        generalCubicDisc P_target = 1 * generalCubicDisc P_target := by ring
        _ = ((mu ^ 4 * alpha ^ 6) * (muInv ^ 4 * alphaInv ^ 6)) * generalCubicDisc P_target := by
              rw [← hunit]
        _ = (muInv ^ 4 * alphaInv ^ 6) * (mu ^ 4 * alpha ^ 6 * generalCubicDisc P_target) := by
              ring
        _ = (muInv ^ 4 * alphaInv ^ 6) * 0 := by rw [hzero]
        _ = 0 := by ring
    · intro hzero
      rw [hzero, mul_zero]

/-- The Lever-1 colour spectral cubic `C_z(X) = X³ + (z+1) X² + (z²+z+1) X + (z³+z²+z+1)`
and its branch-locus sextic `D(z) = 16 z⁶ + 24 z⁵ + 35 z⁴ + 50 z³ + 35 z² + 24 z + 16` (`qou-d8de`). -/
def colorSpectralCubic {R : Type*} [CommRing R] (z : R) : GeneralCubic R :=
  ⟨1, z + 1, z ^ 2 + z + 1, z ^ 3 + z ^ 2 + z + 1⟩

def colorBranchSextic {R : Type*} [CommRing R] (z : R) : R :=
  16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z + 16

/-- The reciprocal quotient cubic `Q_rec(w) = 16 w³ + 24 w² - 13 w + 2` in `w = z + z⁻¹` (`qou-d8de`). -/
def reciprocalQuotientCubic {R : Type*} [CommRing R] (w : R) : R :=
  16 * w ^ 3 + 24 * w ^ 2 - 13 * w + 2

/-- **Division-Free `[CommRing R]` Palindromic Involution Lift, Reciprocal Quotient Cubic, and
Genus-1 Elliptic Fixed-Point Accounting (`qou-d8de`):**
1. `disc_X(C_z) = - D(z)`;
2. Division-free reciprocal factorisation:
   `16 (z² + 1)³ + 24 z (z² + 1)² - 13 z² (z² + 1) + 2 z³ = D(z)` over **any** `[CommRing R]`;
3. Whenever `z · z⁻¹ = 1`:
   - `pullbackAffineScale (z³) z⁻¹ 0 (C_{z⁻¹}) = C_z` (exact lift of `ι̃ : (X, z) ↦ (X z⁻¹, z⁻¹)`);
   - `z⁶ · D(z⁻¹) = D(z)` (upgrading palindromicity from `[Field R]` to `[CommRing R]`);
   - `D(z) = z³ · Q_rec(z + z⁻¹)`;
4. Unramified base fixed points `D(1) = 200`, `D(-1) = 4`, `C_{-1}(0) = 0`, and Riemann–Hurwitz
   counts `3 * (-2) + 6 = 0` (`g(Σ) = 1`) and `3 + 1 = 4` fixed points of `ι̃` (`2(-2) + 4 = 0`). -/
theorem colorCubic_cleared_palindromic_lift_and_reciprocal_quotient {R : Type*} [CommRing R]
    (z zinv : R) (hz : z * zinv = 1) :
    generalCubicDisc (colorSpectralCubic z) = -colorBranchSextic z ∧
      16 * (z ^ 2 + 1) ^ 3 + 24 * z * (z ^ 2 + 1) ^ 2 - 13 * z ^ 2 * (z ^ 2 + 1) + 2 * z ^ 3 =
        colorBranchSextic z ∧
      pullbackAffineScale (z ^ 3) zinv 0 (colorSpectralCubic zinv) = colorSpectralCubic z ∧
      z ^ 6 * colorBranchSextic zinv = colorBranchSextic z ∧
      colorBranchSextic z = z ^ 3 * reciprocalQuotientCubic (z + zinv) ∧
      colorBranchSextic (1 : R) = 200 ∧
      colorBranchSextic (-1 : R) = 4 ∧
      evalGeneralCubic (colorSpectralCubic (-1 : R)) (0 : R) = 0 ∧
      (3 * (-2) + 6 : Int) = 0 ∧
      (3 + 1 : Nat) = 4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, by decide, by decide⟩
  · dsimp [generalCubicDisc, colorSpectralCubic, colorBranchSextic]; ring
  · dsimp [colorBranchSextic]; ring
  · ext <;> dsimp [pullbackAffineScale, colorSpectralCubic]
    · linear_combination (z ^ 2 * zinv ^ 2 + z * zinv + 1) * hz
    · linear_combination (z ^ 2 * zinv ^ 2 + z ^ 2 * zinv + z * zinv + z + 1) * hz
    · linear_combination (z ^ 2 * zinv ^ 2 + z ^ 2 * zinv + z ^ 2 + z * zinv + z + 1) * hz
    · linear_combination (z ^ 2 * zinv ^ 2 + z ^ 2 * zinv + z ^ 2 + z * zinv + z + 1) * hz
  · dsimp [colorBranchSextic]
    linear_combination
      (16 * z ^ 5 * zinv ^ 5 + 24 * z ^ 5 * zinv ^ 4 + 35 * z ^ 5 * zinv ^ 3
       + 50 * z ^ 5 * zinv ^ 2 + 35 * z ^ 5 * zinv + 24 * z ^ 5
       + 16 * z ^ 4 * zinv ^ 4 + 24 * z ^ 4 * zinv ^ 3 + 35 * z ^ 4 * zinv ^ 2
       + 50 * z ^ 4 * zinv + 35 * z ^ 4
       + 16 * z ^ 3 * zinv ^ 3 + 24 * z ^ 3 * zinv ^ 2 + 35 * z ^ 3 * zinv + 50 * z ^ 3
       + 16 * z ^ 2 * zinv ^ 2 + 24 * z ^ 2 * zinv + 35 * z ^ 2
       + 16 * z * zinv + 24 * z + 16) * hz
  · dsimp [colorBranchSextic, reciprocalQuotientCubic]
    linear_combination
      (-48 * z ^ 4 - 48 * z ^ 3 * zinv - 48 * z ^ 3
       - 16 * z ^ 2 * zinv ^ 2 - 24 * z ^ 2 * zinv - 35 * z ^ 2
       - 16 * z * zinv - 24 * z - 16) * hz
  · dsimp [colorBranchSextic]; norm_num
  · dsimp [colorBranchSextic]; norm_num
  · dsimp [evalGeneralCubic, colorSpectralCubic]; norm_num

/-- **Ordered-Ring DVRSZ Scalar Twisted-Gauge Rigidity (`qou-d8de`):**
Under DVRSZ eq. (2.4.1) scalar twisted gauge `A ↦ t A` (`(a₂, a₁, a₀) ↦ (t a₂, t² a₁, t³ a₀)`),
for any `t > 1` in `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Stability `(t a₂, t² a₁, t³ a₀) = (a₂, a₁, a₀)` forces `a₂ = 0 ∧ a₁ = 0 ∧ a₀ = 0` (`X³ = 0`);
2. For every `z ≥ 0`, `C_z(X)` has `a₂ = z + 1 > 0`, so `t (z + 1) ≠ z + 1` (never gauge-stable). -/
theorem dvrsz_twisted_gauge_cubic_nonstability
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {t a2 a1 a0 z : R} (ht : 1 < t) (hz : 0 ≤ z) :
    ((t * a2 = a2 ∧ t ^ 2 * a1 = a1 ∧ t ^ 3 * a0 = a0) → (a2 = 0 ∧ a1 = 0 ∧ a0 = 0)) ∧
      t * (colorSpectralCubic z).a2 ≠ (colorSpectralCubic z).a2 := by
  have ht_pos : 0 < t := lt_trans zero_lt_one ht
  have ht1 : 0 < t - 1 := by linarith
  have ht2 : 0 < t ^ 2 - 1 := by
    have hsum : 0 < t + 1 := by linarith
    have hmul : 0 < (t - 1) * (t + 1) := mul_pos ht1 hsum
    have hid : (t - 1) * (t + 1) = t ^ 2 - 1 := by ring
    linarith
  have ht3 : 0 < t ^ 3 - 1 := by
    have hquad : 0 < t ^ 2 + t + 1 := by
      have htsq : 0 < t ^ 2 := by
        rw [sq]; exact mul_pos ht_pos ht_pos
      linarith
    have hmul : 0 < (t - 1) * (t ^ 2 + t + 1) := mul_pos ht1 hquad
    have hid : (t - 1) * (t ^ 2 + t + 1) = t ^ 3 - 1 := by ring
    linarith
  constructor
  · rintro ⟨h2, h1, h0⟩
    have eq2 : (t - 1) * a2 = 0 := by linear_combination h2
    have eq1 : (t ^ 2 - 1) * a1 = 0 := by linear_combination h1
    have eq0 : (t ^ 3 - 1) * a0 = 0 := by linear_combination h0
    refine ⟨?_, ?_, ?_⟩
    · exact (mul_eq_zero.mp eq2).resolve_left (ne_of_gt ht1)
    · exact (mul_eq_zero.mp eq1).resolve_left (ne_of_gt ht2)
    · exact (mul_eq_zero.mp eq0).resolve_left (ne_of_gt ht3)
  · dsimp [colorSpectralCubic]
    intro heq
    have hdiff : (t - 1) * (z + 1) = 0 := by linear_combination heq
    have hz1 : 0 < z + 1 := by linarith
    exact ne_of_gt (mul_pos ht1 hz1) hdiff

/-- Honest zero-instance premise carrier for W1 (`qou-d8de`, `selected = "none"`): isolates the
unconstructed `q`-difference jet-bundle prolongation operator `prolongationPeriod : Nat → R` over
`Σ` whose non-exact periods are conjectured to satisfy the C1 two-step `q`-recurrence
`qInt (m + 2) * b (m + 2) = b (m + 1) + b m` with positive seed `b 0 ≠ 0`. Per `AGENTS.md` §3b-cond,
**no global instance is declared**. -/
class QDifferenceJetBundleProlongationPremise
    {R : Type*} [CommRing R] (qInt : Nat → R) (prolongationPeriod : Nat → R) : Prop where
  seed_nonzero : prolongationPeriod 0 ≠ 0
  satisfies_c1_symbol_recurrence : ∀ m : Nat,
    qInt (m + 2) * prolongationPeriod (m + 2) =
      prolongationPeriod (m + 1) + prolongationPeriod m

/-- Conditional consequence & classical-jet exclusion (`qou-d8de`):
1. Under `QDifferenceJetBundleProlongationPremise`, `[2]_q [3]_q b₂ = ([3]_q + 1) b₁ + [3]_q b₀`?
   Specifically at `m = 0` and `m = 1`: `[2]_q b₂ = b₁ + b₀` and `[3]_q b₃ = b₂ + b₁`;
2. The exact classical differential jet tower (`prolongationPeriod ≡ 0`, proved exact in
   `sw-classical-jet-exactness`) provably fails `QDifferenceJetBundleProlongationPremise`. -/
theorem qdiffProlongationPremise_two_step_and_classical_exclusion
    {R : Type*} [CommRing R] (qInt : Nat → R) :
    (∀ (b : Nat → R) [QDifferenceJetBundleProlongationPremise qInt b],
      qInt 2 * b 2 = b 1 + b 0 ∧ qInt 3 * b 3 = b 2 + b 1) ∧
    ¬ QDifferenceJetBundleProlongationPremise qInt (fun _ => (0 : R)) := by
  constructor
  · intro b hPrem
    exact ⟨hPrem.satisfies_c1_symbol_recurrence 0, hPrem.satisfies_c1_symbol_recurrence 1⟩
  · intro hPrem
    exact hPrem.seed_nonzero rfl

end QDiffBranchInvarianceAndProlongationWall

/-! ## Section 2: `qou-h0zz` (`htw2`) — Framed Chiral Lepton vs Borromean Baryon Braid Words, Writhe-Sign vs `Y = B - L`, and Shared-Quark-Word Determinant-Square Obstruction -/

section ChiralFermionBraidWordsAndDeterminantObstruction

/-- Generators `σ₀^±1, σ₁^±1` of the 3-strand braid group `B₃` (`qou-h0zz`). -/
inductive B3Gen where
  | sig0Plus
  | sig0Minus
  | sig1Plus
  | sig1Minus
  deriving DecidableEq, Repr

def b3GenWrithe : B3Gen → Int
  | .sig0Plus => 1
  | .sig0Minus => -1
  | .sig1Plus => 1
  | .sig1Minus => -1

def b3Writhe : List B3Gen → Int
  | [] => 0
  | g :: rest => b3GenWrithe g + b3Writhe rest

def b3GenMirror : B3Gen → B3Gen
  | .sig0Plus => .sig0Minus
  | .sig0Minus => .sig0Plus
  | .sig1Plus => .sig1Minus
  | .sig1Minus => .sig1Plus

def b3Mirror (w : List B3Gen) : List B3Gen :=
  w.map b3GenMirror

def b3GenPerm : B3Gen → Fin 3 → Fin 3
  | .sig0Plus | .sig0Minus => fun
      | 0 => 1
      | 1 => 0
      | 2 => 2
  | .sig1Plus | .sig1Minus => fun
      | 0 => 0
      | 1 => 2
      | 2 => 1

def b3Perm : List B3Gen → Fin 3 → Fin 3
  | [], i => i
  | g :: rest, i => b3GenPerm g (b3Perm rest i)

/-- Corpus 3-strand words (`qou-h0zz`, `htw2`):
- `betaNuB3 = σ₀ σ₁` (`w = +2`, transitive 3-cycle permutation, 1-component unknot closure);
- `betaGluonUnit = σ₀ σ₁⁻¹` (`w = 0`, 3-cycle permutation);
- `betaBorromeanB3 = (σ₀ σ₁⁻¹)³` (`w = 0`, identity permutation, 3-component Brunnian link). -/
def betaNuB3 : List B3Gen := [.sig0Plus, .sig1Plus]
def betaGluonUnit : List B3Gen := [.sig0Plus, .sig1Minus]
def betaBorromeanB3 : List B3Gen :=
  [.sig0Plus, .sig1Minus, .sig0Plus, .sig1Minus, .sig0Plus, .sig1Minus]

/-- **Framed Lepton vs Borromean Baryon Braid-Word Separation (`qou-h0zz`, `htw2`):**
1. Mirror negates writhe on **every** `B₃` word (`b3Writhe (b3Mirror w) = - b3Writhe w`), so
   `betaNuB3` (`w = +2`) and `b3Mirror betaNuB3` (`w = -2`) are distinct under mirror despite both
   closing to the 1-component unknot;
2. `betaNuB3` has transitive 3-cycle permutation, forcing any component-constant strand framing
   `t : Fin 3 → Int` (`∀ i, t (π i) = t i`) to be constant (`t 0 = t 1 ∧ t 1 = t 2`);
3. `betaBorromeanB3` has writhe `0` and **identity** strand permutation (`∀ i, π i = i`), leaving
   non-constant quark strand framings `{0, 1, 1}` and `{-1, 0, 0}` unobstructed. -/
theorem framed_lepton_vs_borromean_braid_word_properties :
    (∀ w : List B3Gen, b3Writhe (b3Mirror w) = -b3Writhe w) ∧
      b3Writhe betaNuB3 = 2 ∧
      b3Writhe (b3Mirror betaNuB3) = -2 ∧
      (∀ t : Fin 3 → Int, (∀ i : Fin 3, t (b3Perm betaNuB3 i) = t i) →
        (t 0 = t 1 ∧ t 1 = t 2)) ∧
      b3Writhe betaGluonUnit = 0 ∧
      b3Writhe betaBorromeanB3 = 0 ∧
      (∀ i : Fin 3, b3Perm betaBorromeanB3 i = i) := by
  refine ⟨?_, by decide, by decide, ?_, by decide, by decide, ?_⟩
  · intro w
    induction w with
    | nil => rfl
    | cons g rest ih =>
        change b3GenWrithe (b3GenMirror g) + b3Writhe (b3Mirror rest) =
          -(b3GenWrithe g + b3Writhe rest)
        rw [ih]
        cases g <;> dsimp [b3GenMirror, b3GenWrithe] <;> omega
  · intro t hinv
    have h0 : t (b3Perm betaNuB3 0) = t 0 := hinv 0
    have h2 : t (b3Perm betaNuB3 2) = t 2 := hinv 2
    have p0 : b3Perm betaNuB3 0 = 1 := by decide
    have p2 : b3Perm betaNuB3 2 = 0 := by decide
    rw [p0] at h0
    rw [p2] at h2
    exact ⟨h0.symm, h0.trans h2⟩
  · intro i; fin_cases i <;> decide

/-- Parameter-free writhe-sign lepton number `L(w) = sign(w) ∈ {-1, 0, +1}` and `3×`-cleared
left-handed hypercharge `3 Y = 3 B - 3 L(w)` (`qou-h0zz`). -/
def writheSignL (w : Int) : Int :=
  if 0 < w then 1 else if w < 0 then -1 else 0

def clearedThreeYLH (threeB w : Int) : Int :=
  threeB - 3 * writheSignL w

/-- **Writhe-Sign Lepton Number & Dissolution of the `Y = B - L` Writhe-Factorisation Tension (`qou-h0zz`):**
1. `writheSignL (-w) = - writheSignL w`;
2. Reproduces cleared `3 Y` across all 6 carrier classes: `ν_L` (`3B=0, w=+2 ↦ -3`),
   `ν̄_R` (`3B=0, w=-2 ↦ +3`), `e_L⁻` (`3B=0, w=+3 ↦ -3`), `e_R⁺` (`3B=0, w=-3 ↦ +3`),
   gluon unit (`3B=0, w=0 ↦ 0`), and LH quark doublet (`3B=1, w=0 ↦ +1`);
3. **Does NOT factor through writhe `w` alone:** `¬ ∃ f : Int → Int, ∀ threeB w, clearedThreeYLH threeB w = f w`,
   because `threeB` varies (`0` vs `1`) at fixed writhe `w = 0`. -/
theorem writheSignLepton_and_hypercharge_nonfactorisation :
    (∀ w : Int, writheSignL (-w) = -writheSignL w) ∧
      clearedThreeYLH 0 2 = -3 ∧
      clearedThreeYLH 0 (-2) = 3 ∧
      clearedThreeYLH 0 3 = -3 ∧
      clearedThreeYLH 0 (-3) = 3 ∧
      clearedThreeYLH 0 0 = 0 ∧
      clearedThreeYLH 1 0 = 1 ∧
      ¬ (∃ f : Int → Int, ∀ threeB w : Int, clearedThreeYLH threeB w = f w) := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide, by decide, ?_⟩
  · intro w
    unfold writheSignL
    split_ifs <;> omega
  · rintro ⟨f, hf⟩
    have h0 := hf 0 0
    have h1 := hf 1 0
    have heq : clearedThreeYLH 0 0 = clearedThreeYLH 1 0 := h0.trans h1.symm
    revert heq; decide

/-- Coordinate-array-free `3 × 3` generation mass operator `End3Quark R` (`0 Matrix`, `qou-h0zz`). -/
@[ext]
structure End3Quark (R : Type*) where
  m11 : R
  m12 : R
  m13 : R
  m21 : R
  m22 : R
  m23 : R
  m31 : R
  m32 : R
  m33 : R
  deriving DecidableEq, Repr

def smulEnd3Quark {R : Type*} [CommRing R] (c : R) (M : End3Quark R) : End3Quark R :=
  ⟨c * M.m11, c * M.m12, c * M.m13,
   c * M.m21, c * M.m22, c * M.m23,
   c * M.m31, c * M.m32, c * M.m33⟩

def detEnd3Quark {R : Type*} [CommRing R] (M : End3Quark R) : R :=
  M.m11 * (M.m22 * M.m33 - M.m23 * M.m32)
    - M.m12 * (M.m21 * M.m33 - M.m23 * M.m31)
    + M.m13 * (M.m21 * M.m32 - M.m22 * M.m31)

/-- **Shared `u/d` Strand-Word Determinant-Square Obstruction (`qou-h0zz`, 2026-12-05 finding):**
When up and down quarks share the 3-generation strand-word mass operator `M₀ : End3Quark R` and
differ only by reciprocal weak-isospin scalar weights `K_u · K_d = 1` (`K = q^{2 T₃}`):
1. `det(K_u M₀) · det(K_d M₀) = (det M₀)²` over **every** `[CommRing R]`;
2. Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 ≤ det(K_u M₀) · det(K_d M₀)`
   (strictly non-negative square, unable to reverse determinant sign);
3. Scalar ribbon-twist cancellation on `d`-quark spellings: `q⁻¹ · q⁻¹ · q = q⁻¹ · 1 · 1` whenever
   `q · q⁻¹ = 1` (`(-1, -1, 1)` and `(-1, 0, 0)` carry identical scalar ribbon weight). -/
theorem shared_quark_word_det_product_is_nonneg_square
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M0 : End3Quark R) {Ku Kd q qinv : R} (hK : Ku * Kd = 1) (hq : q * qinv = 1) :
    detEnd3Quark (smulEnd3Quark Ku M0) * detEnd3Quark (smulEnd3Quark Kd M0) =
        (detEnd3Quark M0) ^ 2 ∧
      0 ≤ detEnd3Quark (smulEnd3Quark Ku M0) * detEnd3Quark (smulEnd3Quark Kd M0) ∧
      qinv * qinv * q = qinv * 1 * 1 := by
  have hdet : detEnd3Quark (smulEnd3Quark Ku M0) * detEnd3Quark (smulEnd3Quark Kd M0) =
      (detEnd3Quark M0) ^ 2 := by
    dsimp [detEnd3Quark, smulEnd3Quark]
    calc
      (Ku * M0.m11 * (Ku * M0.m22 * (Ku * M0.m33) - Ku * M0.m23 * (Ku * M0.m32)) -
         Ku * M0.m12 * (Ku * M0.m21 * (Ku * M0.m33) - Ku * M0.m23 * (Ku * M0.m31)) +
         Ku * M0.m13 * (Ku * M0.m21 * (Ku * M0.m32) - Ku * M0.m22 * (Ku * M0.m31))) *
        (Kd * M0.m11 * (Kd * M0.m22 * (Kd * M0.m33) - Kd * M0.m23 * (Kd * M0.m32)) -
         Kd * M0.m12 * (Kd * M0.m21 * (Kd * M0.m33) - Kd * M0.m23 * (Kd * M0.m31)) +
         Kd * M0.m13 * (Kd * M0.m21 * (Kd * M0.m32) - Kd * M0.m22 * (Kd * M0.m31)))
          = (Ku * Kd) ^ 3 * (detEnd3Quark M0) ^ 2 := by
              dsimp [detEnd3Quark]; ring
      _ = 1 ^ 3 * (detEnd3Quark M0) ^ 2 := by rw [hK]
      _ = (detEnd3Quark M0) ^ 2 := by ring
  refine ⟨hdet, ?_, ?_⟩
  · rw [hdet, sq]
    exact mul_self_nonneg (detEnd3Quark M0)
  · linear_combination qinv * hq

/-- Honest zero-instance premise carrier for per-chiral-fermion quark Fock-slot braid words
(`qou-h0zz`, `selected = "none"`): isolates the unconstructed bridge deriving distinct framed `B₃`
braid words and total strand twists `T(f) = 3 Q(f)` for `(u_L, d_L, u_R, d_R)` without pinning
`T = 3 Q` as an external target. Per `AGENTS.md` §3b-cond, **no global instance is declared**. -/
class ChiralQuarkFockSlotBraidPremise
    (wordOf : Fin 4 → List B3Gen) (totalTwistOf : Fin 4 → Int) : Prop where
  separates_uL_dL_uR_dR : Function.Injective wordOf
  derives_first_gen_quark_totals :
    totalTwistOf 0 = 2 ∧ totalTwistOf 1 = -1 ∧ totalTwistOf 2 = 2 ∧ totalTwistOf 3 = -1

/-- Conditional consequence under `ChiralQuarkFockSlotBraidPremise`: nucleon total twists
`T_p = 2 T(u_L) + T(d_L) = 3` and `T_n = T(u_L) + 2 T(d_L) = 0` follow with distinct chiral
carrier words `wordOf 0 ≠ wordOf 2` (`u_L ≠ u_R`) (`qou-h0zz`). -/
theorem chiralQuarkPremise_nucleon_totals_and_chiral_separation
    {wordOf : Fin 4 → List B3Gen} {totalTwistOf : Fin 4 → Int}
    [hPrem : ChiralQuarkFockSlotBraidPremise wordOf totalTwistOf] :
    2 * totalTwistOf 0 + totalTwistOf 1 = 3 ∧
      totalTwistOf 0 + 2 * totalTwistOf 1 = 0 ∧
      wordOf 0 ≠ wordOf 2 := by
  obtain ⟨huL, hdL, _, _⟩ := hPrem.derives_first_gen_quark_totals
  refine ⟨by omega, by omega, ?_⟩
  intro heq
  have hidx : (0 : Fin 4) = 2 := hPrem.separates_uL_dL_uR_dR heq
  revert hidx; decide

end ChiralFermionBraidWordsAndDeterminantObstruction

/-! ## Section 3: `qou-s4xb` — Stage-`T2` `[CommRing R]` Division-Free 16-Component `GaussOctonion16 R` (`R[i] ⊗ 𝕆_R`), Cleared Witt `Cl(6)` CAR, `su(3)` Singlet & `G`-Parity Flavour Obstructions -/

section FureyGaussOctonionIdealsStageT2

/-- Ordered-ring square-root-of-`-1` obstruction (`qou-s4xb`): no element `j` of a strict ordered
commutative ring (such as bare `ℤ[q, q⁻¹] ⊂ ℝ`) satisfies `j * j = -1`, proving that Furey's
complexified octonions `ℂ ⊗ 𝕆` genuinely require adjoining a quadratic root `i² = -1` (`GaussR R`). -/
theorem no_sqrt_neg_one_in_strictOrderedRing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (j : R) :
    j * j ≠ -1 := by
  have hnn : (0 : R) ≤ j * j := mul_self_nonneg j
  intro heq
  rw [heq] at hnn
  linarith [zero_lt_one (α := R)]

/-- Quadratic Gaussian extension `GaussR R = R[i] / (i² + 1)` over arbitrary `[CommRing R]` (`qou-s4xb`). -/
@[ext]
structure GaussR (R : Type*) where
  re : R
  im : R
  deriving DecidableEq, Repr

namespace GaussR

def zero {R : Type*} [CommRing R] : GaussR R := ⟨0, 0⟩
def one {R : Type*} [CommRing R] : GaussR R := ⟨1, 0⟩
def unitI {R : Type*} [CommRing R] : GaussR R := ⟨0, 1⟩

def add {R : Type*} [CommRing R] (x y : GaussR R) : GaussR R :=
  ⟨x.re + y.re, x.im + y.im⟩

def sub {R : Type*} [CommRing R] (x y : GaussR R) : GaussR R :=
  ⟨x.re - y.re, x.im - y.im⟩

def neg {R : Type*} [CommRing R] (x : GaussR R) : GaussR R :=
  ⟨-x.re, -x.im⟩

def smulR {R : Type*} [CommRing R] (c : R) (x : GaussR R) : GaussR R :=
  ⟨c * x.re, c * x.im⟩

def mul {R : Type*} [CommRing R] (x y : GaussR R) : GaussR R :=
  ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re⟩

/-- Fast normal-form multiplication by `i = (0, 1)`: `i · (a + b i) = -b + a i`. -/
def mulI {R : Type*} [CommRing R] (x : GaussR R) : GaussR R :=
  ⟨-x.im, x.re⟩

/-- Galois conjugation `i ↦ -i` (`(a + b i) ↦ (a - b i)`). -/
def conjI {R : Type*} [CommRing R] (x : GaussR R) : GaussR R :=
  ⟨x.re, -x.im⟩

end GaussR

/-- Coordinate-array-free 16-component complexified octonion `GaussOctonion16 R ≅ R[i] ⊗_R 𝕆_R`
(`8` `GaussR R` slots `c0 .. c7`, `0 Matrix`, `0 [Field]`, `qou-s4xb`). -/
@[ext]
structure GaussOctonion16 (R : Type*) where
  c0 : GaussR R
  c1 : GaussR R
  c2 : GaussR R
  c3 : GaussR R
  c4 : GaussR R
  c5 : GaussR R
  c6 : GaussR R
  c7 : GaussR R
  deriving DecidableEq, Repr

namespace GaussOctonion16

def zero {R : Type*} [CommRing R] : GaussOctonion16 R :=
  ⟨GaussR.zero, GaussR.zero, GaussR.zero, GaussR.zero,
   GaussR.zero, GaussR.zero, GaussR.zero, GaussR.zero⟩

def eOne {R : Type*} [CommRing R] : GaussOctonion16 R :=
  ⟨GaussR.zero, GaussR.one, GaussR.zero, GaussR.zero,
   GaussR.zero, GaussR.zero, GaussR.zero, GaussR.zero⟩

def add {R : Type*} [CommRing R] (x y : GaussOctonion16 R) : GaussOctonion16 R :=
  ⟨GaussR.add x.c0 y.c0, GaussR.add x.c1 y.c1, GaussR.add x.c2 y.c2, GaussR.add x.c3 y.c3,
   GaussR.add x.c4 y.c4, GaussR.add x.c5 y.c5, GaussR.add x.c6 y.c6, GaussR.add x.c7 y.c7⟩

def sub {R : Type*} [CommRing R] (x y : GaussOctonion16 R) : GaussOctonion16 R :=
  ⟨GaussR.sub x.c0 y.c0, GaussR.sub x.c1 y.c1, GaussR.sub x.c2 y.c2, GaussR.sub x.c3 y.c3,
   GaussR.sub x.c4 y.c4, GaussR.sub x.c5 y.c5, GaussR.sub x.c6 y.c6, GaussR.sub x.c7 y.c7⟩

def neg {R : Type*} [CommRing R] (x : GaussOctonion16 R) : GaussOctonion16 R :=
  ⟨GaussR.neg x.c0, GaussR.neg x.c1, GaussR.neg x.c2, GaussR.neg x.c3,
   GaussR.neg x.c4, GaussR.neg x.c5, GaussR.neg x.c6, GaussR.neg x.c7⟩

def smulG {R : Type*} [CommRing R] (s : GaussR R) (x : GaussOctonion16 R) : GaussOctonion16 R :=
  ⟨GaussR.mul s x.c0, GaussR.mul s x.c1, GaussR.mul s x.c2, GaussR.mul s x.c3,
   GaussR.mul s x.c4, GaussR.mul s x.c5, GaussR.mul s x.c6, GaussR.mul s x.c7⟩

def smulR {R : Type*} [CommRing R] (c : R) (x : GaussOctonion16 R) : GaussOctonion16 R :=
  ⟨GaussR.smulR c x.c0, GaussR.smulR c x.c1, GaussR.smulR c x.c2, GaussR.smulR c x.c3,
   GaussR.smulR c x.c4, GaussR.smulR c x.c5, GaussR.smulR c x.c6, GaussR.smulR c x.c7⟩

def galoisConj {R : Type*} [CommRing R] (x : GaussOctonion16 R) : GaussOctonion16 R :=
  ⟨GaussR.conjI x.c0, GaussR.conjI x.c1, GaussR.conjI x.c2, GaussR.conjI x.c3,
   GaussR.conjI x.c4, GaussR.conjI x.c5, GaussR.conjI x.c6, GaussR.conjI x.c7⟩

/-- Corpus Baez octonion multiplication (`e_a e_{a+1} = e_{a+3}` mod 7) lifted to `GaussOctonion16 R`. -/
def octMul {R : Type*} [CommRing R] (u v : GaussOctonion16 R) : GaussOctonion16 R :=
  let m := GaussR.mul
  let a := GaussR.add
  let s := GaussR.sub
  ⟨s (s (s (s (s (s (s (m u.c0 v.c0) (m u.c1 v.c1)) (m u.c2 v.c2)) (m u.c3 v.c3))
            (m u.c4 v.c4)) (m u.c5 v.c5)) (m u.c6 v.c6)) (m u.c7 v.c7),
   s (s (a (s (a (a (a (m u.c0 v.c1) (m u.c1 v.c0)) (m u.c2 v.c4)) (m u.c3 v.c7))
            (m u.c4 v.c2)) (m u.c5 v.c6)) (m u.c6 v.c5)) (m u.c7 v.c3),
   s (a (s (a (a (a (s (m u.c0 v.c2) (m u.c1 v.c4)) (m u.c2 v.c0)) (m u.c3 v.c5))
            (m u.c4 v.c1)) (m u.c5 v.c3)) (m u.c6 v.c7)) (m u.c7 v.c6),
   a (s (a (a (a (s (s (m u.c0 v.c3) (m u.c1 v.c7)) (m u.c2 v.c5)) (m u.c3 v.c0))
            (m u.c4 v.c6)) (m u.c5 v.c2)) (m u.c6 v.c4)) (m u.c7 v.c1),
   s (a (a (a (s (s (a (m u.c0 v.c4) (m u.c1 v.c2)) (m u.c2 v.c1)) (m u.c3 v.c6))
            (m u.c4 v.c0)) (m u.c5 v.c7)) (m u.c6 v.c3)) (m u.c7 v.c5),
   a (a (a (s (s (a (s (m u.c0 v.c5) (m u.c1 v.c6)) (m u.c2 v.c3)) (m u.c3 v.c2))
            (m u.c4 v.c7)) (m u.c5 v.c0)) (m u.c6 v.c1)) (m u.c7 v.c4),
   a (a (s (s (a (s (a (m u.c0 v.c6) (m u.c1 v.c5)) (m u.c2 v.c7)) (m u.c3 v.c4))
            (m u.c4 v.c3)) (m u.c5 v.c1)) (m u.c6 v.c0)) (m u.c7 v.c2),
   a (s (s (a (s (a (a (m u.c0 v.c7) (m u.c1 v.c3)) (m u.c2 v.c6)) (m u.c3 v.c1))
            (m u.c4 v.c5)) (m u.c5 v.c4)) (m u.c6 v.c2)) (m u.c7 v.c0)⟩

/-- Cleared Witt ladder elements `β₀ = -e₆ + i e₅`, `β₁ = -e₄ + i e₂`, `β₂ = -e₇ + i e₃` (`2 α_j`)
and hermitian conjugates `β₀† = e₆ + i e₅`, `β₁† = e₄ + i e₂`, `β₂† = e₇ + i e₃` (`2 α_j†`). -/
def betaElem {R : Type*} [CommRing R] : Fin 3 → GaussOctonion16 R
  | 0 => ⟨GaussR.zero, GaussR.zero, GaussR.zero, GaussR.zero,
          GaussR.zero, GaussR.unitI, GaussR.neg GaussR.one, GaussR.zero⟩
  | 1 => ⟨GaussR.zero, GaussR.zero, GaussR.unitI, GaussR.zero,
          GaussR.neg GaussR.one, GaussR.zero, GaussR.zero, GaussR.zero⟩
  | 2 => ⟨GaussR.zero, GaussR.zero, GaussR.zero, GaussR.unitI,
          GaussR.zero, GaussR.zero, GaussR.zero, GaussR.neg GaussR.one⟩

def betaDElem {R : Type*} [CommRing R] : Fin 3 → GaussOctonion16 R
  | 0 => ⟨GaussR.zero, GaussR.zero, GaussR.zero, GaussR.zero,
          GaussR.zero, GaussR.unitI, GaussR.one, GaussR.zero⟩
  | 1 => ⟨GaussR.zero, GaussR.zero, GaussR.unitI, GaussR.zero,
          GaussR.one, GaussR.zero, GaussR.zero, GaussR.zero⟩
  | 2 => ⟨GaussR.zero, GaussR.zero, GaussR.zero, GaussR.unitI,
          GaussR.zero, GaussR.zero, GaussR.zero, GaussR.one⟩

/-- Left-multiplication operators `wittBm j x = β_j · x` and `wittBd j x = β_j† · x` written in
2-term `mulI` normal form for fast kernel elaboration (`wittBm_eq_octMul`, `wittBd_eq_octMul`). -/
def wittBm {R : Type*} [CommRing R] : Fin 3 → GaussOctonion16 R → GaussOctonion16 R
  | 0 => fun x =>
      ⟨GaussR.add (GaussR.neg (GaussR.mulI x.c5)) x.c6,
       GaussR.add x.c5 (GaussR.mulI x.c6),
       GaussR.sub (GaussR.neg (GaussR.mulI x.c3)) x.c7,
       GaussR.add (GaussR.mulI x.c2) x.c4,
       GaussR.add (GaussR.neg x.c3) (GaussR.mulI x.c7),
       GaussR.sub (GaussR.mulI x.c0) x.c1,
       GaussR.sub (GaussR.neg x.c0) (GaussR.mulI x.c1),
       GaussR.sub x.c2 (GaussR.mulI x.c4)⟩
  | 1 => fun x =>
      ⟨GaussR.add (GaussR.neg (GaussR.mulI x.c2)) x.c4,
       GaussR.add x.c2 (GaussR.mulI x.c4),
       GaussR.sub (GaussR.mulI x.c0) x.c1,
       GaussR.sub (GaussR.neg (GaussR.mulI x.c5)) x.c6,
       GaussR.sub (GaussR.neg x.c0) (GaussR.mulI x.c1),
       GaussR.add (GaussR.mulI x.c3) x.c7,
       GaussR.sub x.c3 (GaussR.mulI x.c7),
       GaussR.add (GaussR.neg x.c5) (GaussR.mulI x.c6)⟩
  | 2 => fun x =>
      ⟨GaussR.add (GaussR.neg (GaussR.mulI x.c3)) x.c7,
       GaussR.add x.c3 (GaussR.mulI x.c7),
       GaussR.add (GaussR.mulI x.c5) x.c6,
       GaussR.sub (GaussR.mulI x.c0) x.c1,
       GaussR.sub x.c5 (GaussR.mulI x.c6),
       GaussR.sub (GaussR.neg (GaussR.mulI x.c2)) x.c4,
       GaussR.add (GaussR.neg x.c2) (GaussR.mulI x.c4),
       GaussR.sub (GaussR.neg x.c0) (GaussR.mulI x.c1)⟩

def wittBd {R : Type*} [CommRing R] : Fin 3 → GaussOctonion16 R → GaussOctonion16 R
  | 0 => fun x =>
      ⟨GaussR.sub (GaussR.neg (GaussR.mulI x.c5)) x.c6,
       GaussR.add (GaussR.neg x.c5) (GaussR.mulI x.c6),
       GaussR.add (GaussR.neg (GaussR.mulI x.c3)) x.c7,
       GaussR.sub (GaussR.mulI x.c2) x.c4,
       GaussR.add x.c3 (GaussR.mulI x.c7),
       GaussR.add (GaussR.mulI x.c0) x.c1,
       GaussR.sub x.c0 (GaussR.mulI x.c1),
       GaussR.sub (GaussR.neg x.c2) (GaussR.mulI x.c4)⟩
  | 1 => fun x =>
      ⟨GaussR.sub (GaussR.neg (GaussR.mulI x.c2)) x.c4,
       GaussR.add (GaussR.neg x.c2) (GaussR.mulI x.c4),
       GaussR.add (GaussR.mulI x.c0) x.c1,
       GaussR.add (GaussR.neg (GaussR.mulI x.c5)) x.c6,
       GaussR.sub x.c0 (GaussR.mulI x.c1),
       GaussR.sub (GaussR.mulI x.c3) x.c7,
       GaussR.sub (GaussR.neg x.c3) (GaussR.mulI x.c7),
       GaussR.add x.c5 (GaussR.mulI x.c6)⟩
  | 2 => fun x =>
      ⟨GaussR.sub (GaussR.neg (GaussR.mulI x.c3)) x.c7,
       GaussR.add (GaussR.neg x.c3) (GaussR.mulI x.c7),
       GaussR.sub (GaussR.mulI x.c5) x.c6,
       GaussR.add (GaussR.mulI x.c0) x.c1,
       GaussR.sub (GaussR.neg x.c5) (GaussR.mulI x.c6),
       GaussR.add (GaussR.neg (GaussR.mulI x.c2)) x.c4,
       GaussR.add x.c2 (GaussR.mulI x.c4),
       GaussR.sub x.c0 (GaussR.mulI x.c1)⟩

/-- Vacuum vectors `Ω_u = 1 + i e₁` (`S_u`) and `Ω_d = 1 - i e₁ = galoisConj Ω_u` (`S_d`). -/
def vacU {R : Type*} [CommRing R] : GaussOctonion16 R :=
  ⟨GaussR.one, GaussR.unitI, GaussR.zero, GaussR.zero,
   GaussR.zero, GaussR.zero, GaussR.zero, GaussR.zero⟩

def vacD {R : Type*} [CommRing R] : GaussOctonion16 R :=
  galoisConj vacU

/-- Cleared `64 ω ω† = β₀ β₁ β₂ β₂† β₁† β₀†` and `64 ω† ω = β₀† β₁† β₂† β₂ β₁ β₀` operators. -/
def proj64Su {R : Type*} [CommRing R] (x : GaussOctonion16 R) : GaussOctonion16 R :=
  wittBm 0 (wittBm 1 (wittBm 2 (wittBd 2 (wittBd 1 (wittBd 0 x)))))

def proj64Sd {R : Type*} [CommRing R] (x : GaussOctonion16 R) : GaussOctonion16 R :=
  wittBd 0 (wittBd 1 (wittBd 2 (wittBm 2 (wittBm 1 (wittBm 0 x)))))

/-- The 8 cleared Fock basis vectors (`1 + 3 + 3 + 1 = 8`, scaled by `2^level`) of `S_u` (`qou-s4xb`):
`0: ν = Ω_u`, `1..3: d̄^{rgb}`, `4..6: u^{rgb}`, `7: e⁺`. -/
def fockState {R : Type*} [CommRing R] : Fin 8 → GaussOctonion16 R
  | 0 => vacU
  | 1 => wittBd 0 vacU
  | 2 => wittBd 1 vacU
  | 3 => wittBd 2 vacU
  | 4 => wittBd 2 (wittBd 1 vacU)
  | 5 => wittBd 0 (wittBd 2 vacU)
  | 6 => wittBd 1 (wittBd 0 vacU)
  | 7 => wittBd 2 (wittBd 1 (wittBd 0 vacU))

def fockLevel : Fin 8 → Nat
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 2
  | 5 => 2
  | 6 => 2
  | 7 => 3

/-- Scaled number operator `4 N(x) = ∑_{j=0}^2 β_j† (β_j x)` and canonical `ℤ/2` chirality
grading `G(x) = i · (e₁ · x)` (`qou-s4xb`). -/
def numOp4 {R : Type*} [CommRing R] (x : GaussOctonion16 R) : GaussOctonion16 R :=
  add (add (wittBd 0 (wittBm 0 x)) (wittBd 1 (wittBm 1 x))) (wittBd 2 (wittBm 2 x))

def gradingG {R : Type*} [CommRing R] (x : GaussOctonion16 R) : GaussOctonion16 R :=
  smulG GaussR.unitI (octMul eOne x)

/-- Explicit integer-coefficient Cartan derivations `su3CartanA = R_{56} - R_{24}` and
`su3CartanB = R_{24} - R_{37}` of `su(3)_{e₁} ⊂ Der(𝕆)` (`qou-s4xb`). -/
def su3CartanA {R : Type*} [CommRing R] (x : GaussOctonion16 R) : GaussOctonion16 R :=
  ⟨GaussR.zero, GaussR.zero, x.c4, GaussR.zero,
   GaussR.neg x.c2, GaussR.neg x.c6, x.c5, GaussR.zero⟩

def su3CartanB {R : Type*} [CommRing R] (x : GaussOctonion16 R) : GaussOctonion16 R :=
  ⟨GaussR.zero, GaussR.zero, GaussR.neg x.c4, x.c7,
   x.c2, GaussR.zero, GaussR.zero, GaussR.neg x.c3⟩

end GaussOctonion16

private theorem wittBm_anticomm_aux {R : Type*} [CommRing R] (a b : Fin 3) (x : GaussOctonion16 R) :
    GaussOctonion16.add (GaussOctonion16.wittBm a (GaussOctonion16.wittBm b x))
                        (GaussOctonion16.wittBm b (GaussOctonion16.wittBm a x)) =
      GaussOctonion16.zero := by
  fin_cases a <;> fin_cases b <;> ext <;>
    dsimp [GaussOctonion16.wittBm, GaussOctonion16.add, GaussOctonion16.zero,
      GaussR.mulI, GaussR.add, GaussR.sub, GaussR.neg, GaussR.zero] <;> ring

private theorem wittBd_anticomm_aux {R : Type*} [CommRing R] (a b : Fin 3) (x : GaussOctonion16 R) :
    GaussOctonion16.add (GaussOctonion16.wittBd a (GaussOctonion16.wittBd b x))
                        (GaussOctonion16.wittBd b (GaussOctonion16.wittBd a x)) =
      GaussOctonion16.zero := by
  fin_cases a <;> fin_cases b <;> ext <;>
    dsimp [GaussOctonion16.wittBd, GaussOctonion16.add, GaussOctonion16.zero,
      GaussR.mulI, GaussR.add, GaussR.sub, GaussR.neg, GaussR.zero] <;> ring

private theorem wittBm_wittBd_car_aux {R : Type*} [CommRing R] (a b : Fin 3) (x : GaussOctonion16 R) :
    GaussOctonion16.add (GaussOctonion16.wittBm a (GaussOctonion16.wittBd b x))
                        (GaussOctonion16.wittBd b (GaussOctonion16.wittBm a x)) =
      (if a = b then GaussOctonion16.smulR 4 x else GaussOctonion16.zero) := by
  fin_cases a <;> fin_cases b <;> simp <;> ext <;>
    dsimp [GaussOctonion16.wittBm, GaussOctonion16.wittBd, GaussOctonion16.add,
      GaussOctonion16.smulR, GaussOctonion16.zero,
      GaussR.mulI, GaussR.add, GaussR.sub, GaussR.neg, GaussR.smulR, GaussR.zero] <;> ring

/-- **Stage-`T2` `[CommRing R]` Cleared Witt `Cl(6)` CAR on `GaussOctonion16 R` (`qou-s4xb`):**
1. `wittBm j x = octMul (betaElem j) x` and `wittBd j x = octMul (betaDElem j) x`;
2. `{2 α_a, 2 α_b} x = 0` and `{2 α_a†, 2 α_b†} x = 0` for all `a, b : Fin 3`;
3. `{2 α_a, 2 α_b†} x = 4 δ_{ab} · x` over **every** `[CommRing R]` (`0 [Field]`). -/
theorem gaussOctonion_witt_clifford_car {R : Type*} [CommRing R]
    (a b : Fin 3) (x : GaussOctonion16 R) :
    GaussOctonion16.wittBm a x = GaussOctonion16.octMul (GaussOctonion16.betaElem a) x ∧
      GaussOctonion16.wittBd a x = GaussOctonion16.octMul (GaussOctonion16.betaDElem a) x ∧
      GaussOctonion16.add (GaussOctonion16.wittBm a (GaussOctonion16.wittBm b x))
                          (GaussOctonion16.wittBm b (GaussOctonion16.wittBm a x)) =
        GaussOctonion16.zero ∧
      GaussOctonion16.add (GaussOctonion16.wittBd a (GaussOctonion16.wittBd b x))
                          (GaussOctonion16.wittBd b (GaussOctonion16.wittBd a x)) =
        GaussOctonion16.zero ∧
      GaussOctonion16.add (GaussOctonion16.wittBm a (GaussOctonion16.wittBd b x))
                          (GaussOctonion16.wittBd b (GaussOctonion16.wittBm a x)) =
        (if a = b then GaussOctonion16.smulR 4 x else GaussOctonion16.zero) := by
  refine ⟨?_, ?_, wittBm_anticomm_aux a b x, wittBd_anticomm_aux a b x, wittBm_wittBd_car_aux a b x⟩
  · fin_cases a <;> ext <;>
      dsimp [GaussOctonion16.wittBm, GaussOctonion16.octMul, GaussOctonion16.betaElem,
        GaussR.mulI, GaussR.mul, GaussR.add, GaussR.sub, GaussR.neg, GaussR.zero, GaussR.one,
        GaussR.unitI] <;> ring
  · fin_cases a <;> ext <;>
      dsimp [GaussOctonion16.wittBd, GaussOctonion16.octMul, GaussOctonion16.betaDElem,
        GaussR.mulI, GaussR.mul, GaussR.add, GaussR.sub, GaussR.neg, GaussR.zero, GaussR.one,
        GaussR.unitI] <;> ring

private theorem proj64Su_eq_rank1 {R : Type*} [CommRing R] (y : GaussOctonion16 R) :
    GaussOctonion16.proj64Su y =
      GaussOctonion16.smulG
        (GaussR.smulR 32 (GaussR.sub y.c0 (GaussR.mul GaussR.unitI y.c1)))
        GaussOctonion16.vacU := by
  ext <;> dsimp [GaussOctonion16.proj64Su, GaussOctonion16.wittBm, GaussOctonion16.wittBd,
    GaussOctonion16.smulG, GaussOctonion16.vacU,
    GaussR.mulI, GaussR.smulR, GaussR.sub, GaussR.add, GaussR.neg, GaussR.mul,
    GaussR.one, GaussR.zero, GaussR.unitI] <;> ring

private theorem proj64Sd_eq_rank1 {R : Type*} [CommRing R] (y : GaussOctonion16 R) :
    GaussOctonion16.proj64Sd y =
      GaussOctonion16.smulG
        (GaussR.smulR 32 (GaussR.add y.c0 (GaussR.mul GaussR.unitI y.c1)))
        GaussOctonion16.vacD := by
  ext <;> dsimp [GaussOctonion16.proj64Sd, GaussOctonion16.wittBm, GaussOctonion16.wittBd,
    GaussOctonion16.smulG, GaussOctonion16.vacD, GaussOctonion16.vacU, GaussOctonion16.galoisConj,
    GaussR.mulI, GaussR.conjI, GaussR.smulR, GaussR.sub, GaussR.add, GaussR.neg, GaussR.mul,
    GaussR.one, GaussR.zero, GaussR.unitI] <;> ring

private theorem numOp4_fockState_single {R : Type*} [CommRing R] (k : Fin 8) :
    (k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3) →
    GaussOctonion16.numOp4 (GaussOctonion16.fockState k : GaussOctonion16 R) =
      GaussOctonion16.smulR (4 * (GaussOctonion16.fockLevel k : R)) (GaussOctonion16.fockState k) := by
  rintro (rfl | rfl | rfl | rfl) <;> ext <;>
    dsimp [GaussOctonion16.numOp4, GaussOctonion16.fockState, GaussOctonion16.fockLevel,
      GaussOctonion16.vacU, GaussOctonion16.wittBm, GaussOctonion16.wittBd,
      GaussOctonion16.add, GaussOctonion16.smulR, GaussR.mulI, GaussR.add, GaussR.sub,
      GaussR.neg, GaussR.smulR, GaussR.one, GaussR.zero, GaussR.unitI] <;>
    norm_num

private theorem numOp4_fockState_upper {R : Type*} [CommRing R] (k : Fin 8) :
    (k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7) →
    GaussOctonion16.numOp4 (GaussOctonion16.fockState k : GaussOctonion16 R) =
      GaussOctonion16.smulR (4 * (GaussOctonion16.fockLevel k : R)) (GaussOctonion16.fockState k) := by
  rintro (rfl | rfl | rfl | rfl) <;> ext <;>
    dsimp [GaussOctonion16.numOp4, GaussOctonion16.fockState, GaussOctonion16.fockLevel,
      GaussOctonion16.vacU, GaussOctonion16.wittBm, GaussOctonion16.wittBd,
      GaussOctonion16.add, GaussOctonion16.smulR, GaussR.mulI, GaussR.add, GaussR.sub,
      GaussR.neg, GaussR.smulR, GaussR.one, GaussR.zero, GaussR.unitI] <;>
    norm_num

private theorem gradingG_normal {R : Type*} [CommRing R] (x : GaussOctonion16 R) :
    GaussOctonion16.gradingG x =
      ⟨GaussR.neg (GaussR.mulI x.c1), GaussR.mulI x.c0,
       GaussR.neg (GaussR.mulI x.c4), GaussR.neg (GaussR.mulI x.c7),
       GaussR.mulI x.c2, GaussR.neg (GaussR.mulI x.c6),
       GaussR.mulI x.c5, GaussR.mulI x.c3⟩ := by
  ext <;> dsimp [GaussOctonion16.gradingG, GaussOctonion16.smulG, GaussOctonion16.octMul,
    GaussOctonion16.eOne, GaussR.mulI, GaussR.neg, GaussR.mul, GaussR.add, GaussR.sub,
    GaussR.one, GaussR.zero, GaussR.unitI] <;> ring

private theorem numOp4_fockState_aux {R : Type*} [CommRing R] (k : Fin 8) :
    GaussOctonion16.numOp4 (GaussOctonion16.fockState k : GaussOctonion16 R) =
      GaussOctonion16.smulR (4 * (GaussOctonion16.fockLevel k : R)) (GaussOctonion16.fockState k) := by
  fin_cases k
  · exact numOp4_fockState_single 0 (Or.inl rfl)
  · exact numOp4_fockState_single 1 (Or.inr (Or.inl rfl))
  · exact numOp4_fockState_single 2 (Or.inr (Or.inr (Or.inl rfl)))
  · exact numOp4_fockState_single 3 (Or.inr (Or.inr (Or.inr rfl)))
  · exact numOp4_fockState_upper 4 (Or.inl rfl)
  · exact numOp4_fockState_upper 5 (Or.inr (Or.inl rfl))
  · exact numOp4_fockState_upper 6 (Or.inr (Or.inr (Or.inl rfl)))
  · exact numOp4_fockState_upper 7 (Or.inr (Or.inr (Or.inr rfl)))

/-- **Cleared Rank-One Vacuum Projectors `64 ω ω†`, `64 ω† ω` & `1 + 3 + 3 + 1 = 8` Fock Grading (`qou-s4xb`):**
1. Annihilation `β_j Ω_u = 0` and ladder termination `β_j† (fock 7) = 0`;
2. Rank-one evaluation `(64 ω ω†)(x) = 32 (x₀ - i x₁) · Ω_u`, cleared idempotency
   `(64 ω ω†)((64 ω ω†) x) = 64 · (64 ω ω†) x`, and mutual orthogonality `(64 ω ω†)((64 ω† ω) x) = 0`;
3. Fock number eigenvalues `(4 N)(fock k) = (4 · level k) · fock k` (`1 + 3 + 3 + 1 = 8`);
4. Chirality involution `G(G(x)) = x` with `G(Ω_u) = Ω_u` (`+1`) and `G(Ω_d) = -Ω_d` (`-1`). -/
theorem gaussOctonion_vacuum_projectors_and_fock_ladder {R : Type*} [CommRing R]
    (j : Fin 3) (k : Fin 8) (x : GaussOctonion16 R) :
    GaussOctonion16.wittBm j (GaussOctonion16.vacU : GaussOctonion16 R) = GaussOctonion16.zero ∧
      GaussOctonion16.wittBd j (GaussOctonion16.fockState 7 : GaussOctonion16 R) = GaussOctonion16.zero ∧
      GaussOctonion16.proj64Su x =
        GaussOctonion16.smulG
          (GaussR.smulR 32 (GaussR.sub x.c0 (GaussR.mul GaussR.unitI x.c1)))
          GaussOctonion16.vacU ∧
      GaussOctonion16.proj64Su (GaussOctonion16.proj64Su x) =
        GaussOctonion16.smulR 64 (GaussOctonion16.proj64Su x) ∧
      GaussOctonion16.proj64Su (GaussOctonion16.proj64Sd x) = GaussOctonion16.zero ∧
      GaussOctonion16.numOp4 (GaussOctonion16.fockState k : GaussOctonion16 R) =
        GaussOctonion16.smulR (4 * (GaussOctonion16.fockLevel k : R)) (GaussOctonion16.fockState k) ∧
      GaussOctonion16.gradingG (GaussOctonion16.gradingG x) = x ∧
      GaussOctonion16.gradingG (GaussOctonion16.vacU : GaussOctonion16 R) = GaussOctonion16.vacU ∧
      GaussOctonion16.gradingG (GaussOctonion16.vacD : GaussOctonion16 R) =
        GaussOctonion16.neg GaussOctonion16.vacD ∧
      (1 + 3 + 3 + 1 : Nat) = 8 := by
  refine ⟨?_, ?_, proj64Su_eq_rank1 x, ?_, ?_, numOp4_fockState_aux k, ?_, ?_, ?_, by decide⟩
  · fin_cases j <;> ext <;>
      dsimp [GaussOctonion16.wittBm, GaussOctonion16.vacU, GaussOctonion16.zero,
        GaussR.mulI, GaussR.add, GaussR.sub, GaussR.neg, GaussR.one, GaussR.zero,
        GaussR.unitI] <;> ring
  · fin_cases j <;> ext <;>
      dsimp [GaussOctonion16.wittBd, GaussOctonion16.fockState, GaussOctonion16.vacU,
        GaussOctonion16.zero, GaussR.mulI, GaussR.add, GaussR.sub, GaussR.neg, GaussR.one,
        GaussR.zero, GaussR.unitI] <;> ring
  · rw [proj64Su_eq_rank1 x, proj64Su_eq_rank1]
    ext <;> dsimp [GaussOctonion16.smulG, GaussOctonion16.smulR, GaussOctonion16.vacU,
      GaussR.smulR, GaussR.sub, GaussR.mul, GaussR.one, GaussR.zero, GaussR.unitI] <;> ring
  · rw [proj64Sd_eq_rank1 x, proj64Su_eq_rank1]
    ext <;> dsimp [GaussOctonion16.smulG, GaussOctonion16.vacD, GaussOctonion16.vacU,
      GaussOctonion16.galoisConj, GaussOctonion16.zero,
      GaussR.conjI, GaussR.smulR, GaussR.sub, GaussR.add, GaussR.neg, GaussR.mul,
      GaussR.one, GaussR.zero, GaussR.unitI] <;> ring
  · rw [gradingG_normal (GaussOctonion16.gradingG x), gradingG_normal x]
    ext <;> dsimp [GaussR.mulI, GaussR.neg] <;> ring
  · rw [gradingG_normal]
    ext <;> dsimp [GaussOctonion16.vacU, GaussR.mulI, GaussR.neg, GaussR.one, GaussR.zero,
      GaussR.unitI] <;> ring
  · rw [gradingG_normal]
    ext <;> dsimp [GaussOctonion16.vacD, GaussOctonion16.vacU, GaussOctonion16.galoisConj,
      GaussOctonion16.neg, GaussR.conjI, GaussR.mulI, GaussR.neg, GaussR.one, GaussR.zero,
      GaussR.unitI] <;> ring

/-- **Stage-`T2` `[CommRing R]` `su(3)_{e₁}` Derivation Law, Colour-Blind Singlet Obstruction, and
`G`-Parity Flavour Obstruction (`qou-s4xb`, Verdict (c)):**
1. Both `su3CartanA` and `su3CartanB` are exact Leibniz derivations of `GaussOctonion16.octMul`
   fixing the colour unit `e₁` (`D(x · y) = D(x) · y + x · D(y)` and `D(e₁) = 0`);
2. **Colour-blind singlet theorem (`0` division needed!):** over **any** `[CommRing R]`,
   `su3CartanA x = 0 ∧ su3CartanB x = 0` holds **if and only if** all six quark/antiquark slots
   `x.c2 .. x.c7` vanish (`x` lies strictly in the leptonic singlet plane `(c₀, c₁, 0, 0, 0, 0, 0, 0)`);
3. **`G`-parity flavour obstruction:** whenever `(2 : R) ≠ 0`, **no** chirality-blind (`G`-commuting)
   operator `F : GaussOctonion16 R → GaussOctonion16 R` can carry the `S_u` vacuum `Ω_u` to the
   `S_d` vacuum `Ω_d`. -/
theorem gaussOctonion_su3_singlets_and_gparity_flavour_obstruction {R : Type*} [CommRing R]
    (x y : GaussOctonion16 R) (htwo : (2 : R) ≠ 0)
    (F : GaussOctonion16 R → GaussOctonion16 R)
    (hcomm : ∀ z : GaussOctonion16 R, F (GaussOctonion16.gradingG z) = GaussOctonion16.gradingG (F z)) :
    GaussOctonion16.su3CartanA (GaussOctonion16.octMul x y) =
        GaussOctonion16.add (GaussOctonion16.octMul (GaussOctonion16.su3CartanA x) y)
                            (GaussOctonion16.octMul x (GaussOctonion16.su3CartanA y)) ∧
      GaussOctonion16.su3CartanB (GaussOctonion16.octMul x y) =
        GaussOctonion16.add (GaussOctonion16.octMul (GaussOctonion16.su3CartanB x) y)
                            (GaussOctonion16.octMul x (GaussOctonion16.su3CartanB y)) ∧
      GaussOctonion16.su3CartanA (GaussOctonion16.eOne : GaussOctonion16 R) = GaussOctonion16.zero ∧
      GaussOctonion16.su3CartanB (GaussOctonion16.eOne : GaussOctonion16 R) = GaussOctonion16.zero ∧
      ((GaussOctonion16.su3CartanA x = GaussOctonion16.zero ∧
        GaussOctonion16.su3CartanB x = GaussOctonion16.zero) ↔
        (x.c2 = GaussR.zero ∧ x.c3 = GaussR.zero ∧ x.c4 = GaussR.zero ∧
         x.c5 = GaussR.zero ∧ x.c6 = GaussR.zero ∧ x.c7 = GaussR.zero)) ∧
      F GaussOctonion16.vacU ≠ GaussOctonion16.vacD := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> dsimp [GaussOctonion16.su3CartanA, GaussOctonion16.octMul, GaussOctonion16.add,
      GaussR.mul, GaussR.add, GaussR.sub, GaussR.neg, GaussR.zero] <;> ring
  · ext <;> dsimp [GaussOctonion16.su3CartanB, GaussOctonion16.octMul, GaussOctonion16.add,
      GaussR.mul, GaussR.add, GaussR.sub, GaussR.neg, GaussR.zero] <;> ring
  · ext <;> dsimp [GaussOctonion16.su3CartanA, GaussOctonion16.eOne, GaussOctonion16.zero,
      GaussR.neg, GaussR.zero] <;> ring
  · ext <;> dsimp [GaussOctonion16.su3CartanB, GaussOctonion16.eOne, GaussOctonion16.zero,
      GaussR.neg, GaussR.zero] <;> ring
  · constructor
    · rintro ⟨hA, hB⟩
      have hA4 : x.c4 = GaussR.zero := congrArg GaussOctonion16.c2 hA
      have hA2_neg : GaussR.neg x.c2 = GaussR.zero := congrArg GaussOctonion16.c4 hA
      have hA6_neg : GaussR.neg x.c6 = GaussR.zero := congrArg GaussOctonion16.c5 hA
      have hA5 : x.c5 = GaussR.zero := congrArg GaussOctonion16.c6 hA
      have hB7 : x.c7 = GaussR.zero := congrArg GaussOctonion16.c3 hB
      have hB3_neg : GaussR.neg x.c3 = GaussR.zero := congrArg GaussOctonion16.c7 hB
      have hA2 : x.c2 = GaussR.zero := by
        ext
        · have hre := congrArg GaussR.re hA2_neg; dsimp [GaussR.neg, GaussR.zero] at hre ⊢; linear_combination -hre
        · have him := congrArg GaussR.im hA2_neg; dsimp [GaussR.neg, GaussR.zero] at him ⊢; linear_combination -him
      have hA6 : x.c6 = GaussR.zero := by
        ext
        · have hre := congrArg GaussR.re hA6_neg; dsimp [GaussR.neg, GaussR.zero] at hre ⊢; linear_combination -hre
        · have him := congrArg GaussR.im hA6_neg; dsimp [GaussR.neg, GaussR.zero] at him ⊢; linear_combination -him
      have hB3 : x.c3 = GaussR.zero := by
        ext
        · have hre := congrArg GaussR.re hB3_neg; dsimp [GaussR.neg, GaussR.zero] at hre ⊢; linear_combination -hre
        · have him := congrArg GaussR.im hB3_neg; dsimp [GaussR.neg, GaussR.zero] at him ⊢; linear_combination -him
      exact ⟨hA2, hB3, hA4, hA5, hA6, hB7⟩
    · rintro ⟨h2, h3, h4, h5, h6, h7⟩
      constructor <;> ext <;>
        simp [GaussOctonion16.su3CartanA, GaussOctonion16.su3CartanB, GaussOctonion16.zero,
          h2, h3, h4, h5, h6, h7, GaussR.neg, GaussR.zero]
  · intro hF
    have hGU : GaussOctonion16.gradingG (GaussOctonion16.vacU : GaussOctonion16 R) =
        GaussOctonion16.vacU := by
      rw [gradingG_normal]
      ext <;> dsimp [GaussOctonion16.vacU, GaussR.mulI, GaussR.neg, GaussR.one, GaussR.zero,
        GaussR.unitI] <;> ring
    have hGD : GaussOctonion16.gradingG (GaussOctonion16.vacD : GaussOctonion16 R) =
        GaussOctonion16.neg GaussOctonion16.vacD := by
      rw [gradingG_normal]
      ext <;> dsimp [GaussOctonion16.vacD, GaussOctonion16.vacU, GaussOctonion16.galoisConj,
        GaussOctonion16.neg, GaussR.conjI, GaussR.mulI, GaussR.neg, GaussR.one, GaussR.zero,
        GaussR.unitI] <;> ring
    have hstep := hcomm GaussOctonion16.vacU
    rw [hGU, hF, hGD] at hstep
    have hc0 : (GaussOctonion16.vacD : GaussOctonion16 R).c0.re =
        (GaussOctonion16.neg (GaussOctonion16.vacD : GaussOctonion16 R)).c0.re :=
      congrArg (fun z => z.c0.re) hstep
    dsimp [GaussOctonion16.vacD, GaussOctonion16.vacU, GaussOctonion16.galoisConj,
      GaussOctonion16.neg, GaussR.conjI, GaussR.neg, GaussR.one] at hc0
    apply htwo
    linear_combination hc0

/-- Honest zero-instance premise carrier for Furey `ℂ ⊗ 𝕆` tower embedding (`qou-s4xb`,
`selected = "none"`): isolates the three extra non-forced bridges identified by Verdict (c)
(an explicit `su(3)`-equivariant colour-triplet map reaching non-singlet Fock coordinates and a
`G`-odd flavour swap `S_u ↔ S_d`). Per `AGENTS.md` §3b-cond, **no global instance is declared**. -/
class FureyTowerFlavourBridgePremise
    {R : Type*} [CommRing R]
    (embedTriplet : Fin 3 → GaussOctonion16 R)
    (flavourSwap : GaussOctonion16 R → GaussOctonion16 R) : Prop where
  reaches_quark_level : (embedTriplet 0).c5 ≠ GaussR.zero
  swaps_vacua_g_odd :
    flavourSwap GaussOctonion16.vacU = GaussOctonion16.vacD ∧
      ∀ z : GaussOctonion16 R,
        flavourSwap (GaussOctonion16.gradingG z) =
          GaussOctonion16.neg (GaussOctonion16.gradingG (flavourSwap z))

/-- Conditional consequence under `FureyTowerFlavourBridgePremise`: the embedded colour triplet
state `embedTriplet 0` is provably non-zero under `su3CartanA` (not colour-blind) (`qou-s4xb`). -/
theorem fureyBridgePremise_triplet_not_su3_invariant
    {R : Type*} [CommRing R]
    {embedTriplet : Fin 3 → GaussOctonion16 R}
    {flavourSwap : GaussOctonion16 R → GaussOctonion16 R}
    [hPrem : FureyTowerFlavourBridgePremise embedTriplet flavourSwap] :
    GaussOctonion16.su3CartanA (embedTriplet 0) ≠ GaussOctonion16.zero := by
  intro hA
  exact hPrem.reaches_quark_level (congrArg GaussOctonion16.c6 hA)

end FureyGaussOctonionIdealsStageT2

end QOU.EightfoldWay.QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals
