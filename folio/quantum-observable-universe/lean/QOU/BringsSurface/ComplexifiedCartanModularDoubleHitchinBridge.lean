/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.BringsSurface.BringMapChain
import QOU.BringsSurface.ThetaArfCount
import QOU.Nuclear.TetrahedronEdgeQWeylBridge

/-!
# Complexified Cartan Subalgebra, Bring `T¹B` Gysin & `Δ⁺(2,4,5) ⧸↠ A₅` No-Go, Faddeev Modular Double, & Algebraic Hitchin `2g - 2` Bridge (`W3-00`)

Purely algebraic (`[CommRing R]` / `ℤ` / `ℕ`, **zero `sorry`**, **zero `[Field]`**, **zero
`Real.*` / `Complex.*` / `QOU/Transcendental/*` imports**, `outside boundary: 0`) formalization of
the four pre-Archimedean pillars of `W3-00`:

1. **Complexified Cartan Subalgebra & Loxodromic Polar Split (`section ComplexifiedCartan`):**
   - `cartanDiag (z : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![z, 0; 0, z⁻¹]` over any `[CommRing R]`:
     unit determinant (`cartanDiag_det`), multiplicative group law (`cartanDiag_mul`,
     `cartanDiag_inv`), trace `z + z⁻¹` (`cartanDiag_trace`), and exact `𝔰𝔩₂` Chevalley root
     scaling `(z², z⁻², 1)` under adjoint conjugation (`cartanAdjoint_root_scaling`).
   - `LoxodromicPolarSplit`: commutative radial-dilation × compact-twist factorization `z = r * u`
     with bar involution `bar r = r`, `bar u = u⁻¹`, giving `z * bar z = r²`,
     `z * (bar z)⁻¹ = u²`, and commuting Cartan matrices `cartanDiag r * cartanDiag u`.

2. **Bring Unit Tangent Bundle `T¹B = Γ \ PSL(2, ℝ)` Index `120`, Gysin `ℤ⁸ ⊕ ℤ/6ℤ`, &
   `Δ⁺(2,4,5) ⧸↠ A₅` Group-Theoretic No-Go (`section BringUnitTangentAndTriangleNoGo`):**
   - `gysin_split_exact_bring_g4`: `[Δ⁺(2,4,5) : Γ] = |S₅| = 120` on `BringMapChain.Dart`,
     with `bring_genus = 4`, `bring_chi = -6`, free Betti rank `b₁(B) = 8`, and Gysin circle-bundle
     Euler torsion order `bringEulerTorsionOrder 4 = 2 * 4 - 2 = 6`, giving the split Gysin model
     `BringUnitTangentH1 := (Fin 8 → ℤ) × ZMod 6`.
   - `no_order_four_in_A5` & `no_vonDyck245_surjection_to_A5`: every non-involutive solution of
     `σ⁴ = 1` in `S₅` factors as a product of three transpositions (a `4`-cycle of sign `-1`), so
     `A₅` has zero elements of order `4`; hence `b⁴ = 1 ⟹ b² = 1` in `A₅`, collapsing the image of
     `Δ⁺(2,4,5)` into a dihedral subgroup of cardinality `≤ 10 < 60 = |A₅|`.

3. **Faddeev Modular Double `ModularDoubleQWeylTetrahedron` (`section FaddeevModularDouble`):**
   - Extends `TetrahedronEdgeQWeylBridge.QWeylTetrahedron R A qHalf` by a dual `qTildeHalf`-sector
     whose `(z, zp)` commute with `(dual.z, dual.zp)`.
   - `cross_comm_zpp`: proves (without assuming!) that `zpp` commutes with `dual.z`, `dual.zp`, and
     `dual.zpp` from `prod_cyclic : z * zp * zpp = -qHalf • 1`.
   - `modularSwapEquiv`: involutive S-duality equivalence exchanging the `qHalf` and `qTildeHalf`
     tetrahedral Weyl sectors, plus `standardBishiftModularDouble` constructive non-vacuity witness
     on `Module.End R ((ℤ × ℤ) → R)` for **every** `[CommRing R]` and `qHalf, qTildeHalf : Rˣ`.
   - `cleared_modular_double_casimir_comm`: proves division-free over `[CommRing R]` that the
     cleared `U_q(𝔰𝔩₂)` and `U_{q̃}(𝔰𝔩₂)` quadratic Casimirs commute (`[C_q, C_{q̃}] = 0`).

4. **Algebraic Hitchin Split Higgs Bundles, Goldman `13 = 7 + 6` Strata, Shatz Jump `(0,0) → (3,-3)`,
   & Verlinde `136` Even Spin Bundles (`section HitchinMilnorWoodAndVerlinde`):**
   - `SplitHiggsBundleDatum` & `algebraic_milnor_wood_splitHiggs`: for any semistable split
     `SL(2, ℂ)` Higgs bundle `E = L ⊕ L⁻¹` (`Φ = [[0, β], [γ, 0]]`) on a curve of genus `g ≥ 2`,
     holomorphicity of `β ∈ H⁰(K ⊗ L²)` and `γ ∈ H⁰(K ⊗ L⁻²)` forces `|2 deg L| ≤ 2g - 2`
     (`|e| ≤ 6` at `g = 4`), saturated at `deg L = g - 1 = 3` (`|e_Fuch| = 6`, Shatz jump
     `(0, 0) → (3, -3)`).
   - `goldman_strata_partition_g4`: partitions the `4g - 3 = 13` Goldman connected components of
     `ℳ_flat(B, PSL(2, ℝ))` at `g = 4` into `7` unobstructed even `w₂ = 0` strata
     (`{-6, -4, -2, 0, 2, 4, 6}`) and `6` obstructed odd `w₂ = 1` strata (`{-5, -3, -1, 1, 3, 5}`).
   - `bring_spin_and_verlinde_counts`: proves `evenSpinCount 4 = 2³(2⁴ + 1) = 136`,
     `oddSpinCount 4 = 2³(2⁴ - 1) = 120 = |S₅|`, `136 + 120 = 256 = 2⁸`, and integer `SU(2)_k`
     Verlinde dimensions `(16, 136, 800, 3611)` for `k = 1, 2, 3, 4` at `g = 4`.
   - `spinCounts_eq_arf_counts`: for `g ≥ 1`, `evenSpinCount g` and `oddSpinCount g` are the numbers
     of quadratic refinements of the standard symplectic form on `F₂^{2g}` with Arf invariant `0`
     and `1` (`QOU.BringsSurface.ThetaArfCount`, product decomposition into `g` hyperbolic planes).

-- Ref: [faddeev-kashaev-volkov2000] https://arxiv.org/abs/hep-th/0006156
-- Ref: [kashaev1998] https://doi.org/10.1023/A:1007460128279
-- Ref: [chekhov-fock1999] https://doi.org/10.1007/BF02557246
-- Ref: [dimofte-gaiotto-gukov2013] https://doi.org/10.4310/ATMP.2013.v17.n5.a3
-- Ref: [verlinde1988] Verlinde (1988), Fusion rules and modular transformations in 2D conformal field theory, Nucl. Phys. B 300, 360-376.
-- Ref: [edge1978] Edge (1978), Bring's curve, J. London Math. Soc. (2) 18, 539-545.
-- Ref: [riera-rodriguez-1992] Riera & Rodriguez (1992), Pac. J. Math. 154, 179-200.
-- Ref: [leitner2026] prop:complexified-cartan-modular-double-hitchin
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge

open Matrix
open QOU.Nuclear.TetrahedronEdgeQWeylBridge

/-! ## §1. Complexified Cartan Subalgebra & Loxodromic Polar Split -/

section ComplexifiedCartan

variable {R : Type*} [CommRing R]

/-- Diagonal `SL₂(R)` Cartan element `diag(z, z⁻¹)` for a unit `z : Rˣ` over any `[CommRing R]`. -/
def cartanDiag (z : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![(z : R), 0; 0, ((z⁻¹ : Rˣ) : R)]

/-- Raising Chevalley generator `E = [[0, 1], [0, 0]] ∈ 𝔰𝔩₂(R)`. -/
def sl2E : Matrix (Fin 2) (Fin 2) R := !![0, 1; 0, 0]

/-- Lowering Chevalley generator `F = [[0, 0], [1, 0]] ∈ 𝔰𝔩₂(R)`. -/
def sl2F : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, 0]

/-- Cartan Chevalley generator `H = [[1, 0], [0, -1]] ∈ 𝔰𝔩₂(R)`. -/
def sl2H : Matrix (Fin 2) (Fin 2) R := !![1, 0; 0, -1]

/-- Adjoint conjugation `Ad(cartanDiag z)(X) = cartanDiag z * X * cartanDiag z⁻¹`. -/
def cartanAdjoint (z : Rˣ) (X : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R :=
  cartanDiag z * X * cartanDiag z⁻¹

@[simp] theorem cartanDiag_one : cartanDiag (1 : Rˣ) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [cartanDiag]

@[simp] theorem cartanDiag_det (z : Rˣ) : (cartanDiag z).det = 1 := by
  simp [cartanDiag, Matrix.det_fin_two, Units.mul_inv]

theorem cartanDiag_trace (z : Rˣ) : (cartanDiag z).trace = (z : R) + ((z⁻¹ : Rˣ) : R) := by
  simp [cartanDiag, Matrix.trace_fin_two]

theorem cartanDiag_mul (z w : Rˣ) :
    cartanDiag z * cartanDiag w = cartanDiag (z * w) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [cartanDiag, Matrix.mul_apply, Fin.sum_univ_two, _root_.mul_inv_rev, mul_comm]

theorem cartanDiag_inv (z : Rˣ) :
    cartanDiag z * cartanDiag z⁻¹ = 1 ∧ cartanDiag z⁻¹ * cartanDiag z = 1 := by
  rw [cartanDiag_mul, cartanDiag_mul, mul_inv_cancel, inv_mul_cancel, cartanDiag_one]
  exact ⟨rfl, rfl⟩

/-- **Exact `𝔰𝔩₂` Root Scaling `(z², z⁻², 1)` Under `cartanDiag z`:**
Adjoint conjugation by `cartanDiag z` scales `(E, F, H)` by `(z², (z⁻¹)², 1)` over any
`[CommRing R]`. -/
theorem cartanAdjoint_root_scaling (z : Rˣ) :
    cartanAdjoint z (sl2E (R := R)) = ((z : R) ^ 2) • sl2E ∧
    cartanAdjoint z (sl2F (R := R)) = (((z⁻¹ : Rˣ) : R) ^ 2) • sl2F ∧
    cartanAdjoint z (sl2H (R := R)) = (1 : R) • sl2H := by
  have hzz : (z : R) * ((z⁻¹ : Rˣ) : R) = 1 := Units.mul_inv z
  have hzzi : ((z⁻¹ : Rˣ) : R) * (z : R) = 1 := Units.inv_mul z
  refine ⟨?_, ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [cartanAdjoint, cartanDiag, sl2E, Matrix.mul_apply, Fin.sum_univ_two, sq]
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [cartanAdjoint, cartanDiag, sl2F, Matrix.mul_apply, Fin.sum_univ_two, sq]
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [cartanAdjoint, cartanDiag, sl2H, Matrix.mul_apply, Fin.sum_univ_two, hzz, hzzi]

/-- **Algebraic Loxodromic Polar Split** of a complexified Cartan multiplier `z = r * u` into a
bar-real hyperbolic dilation `r : Rˣ` (`bar r = r`, geodesic length factor) and a bar-unitary
compact holonomy twist `u : Rˣ` (`bar u = u⁻¹`, torsion / framing phase). -/
structure LoxodromicPolarSplit (R : Type*) [CommRing R] where
  /-- Involutive bar conjugation on `Rˣ`. -/
  bar : Rˣ →* Rˣ
  bar_involutive : ∀ x : Rˣ, bar (bar x) = x
  /-- Hyperbolic radial dilation unit (`bar r = r`). -/
  r : Rˣ
  /-- Compact phase / framing holonomy unit (`bar u = u⁻¹`). -/
  u : Rˣ
  bar_r : bar r = r
  bar_u : bar u = u⁻¹

namespace LoxodromicPolarSplit

/-- Composite loxodromic multiplier `z = r * u`. -/
def z (L : LoxodromicPolarSplit R) : Rˣ := L.r * L.u

/-- Polar factorization and commutativity of the radial and compact Cartan matrices, together with
the exact algebraic recovery `z * bar z = r²` and `z * (bar z)⁻¹ = u²`. -/
theorem polar_identities (L : LoxodromicPolarSplit R) :
    cartanDiag L.z = cartanDiag L.r * cartanDiag L.u ∧
    cartanDiag L.r * cartanDiag L.u = cartanDiag L.u * cartanDiag L.r ∧
    L.bar L.z = L.r * L.u⁻¹ ∧
    L.z * L.bar L.z = L.r ^ 2 ∧
    L.z * (L.bar L.z)⁻¹ = L.u ^ 2 := by
  have hbar : L.bar L.z = L.r * L.u⁻¹ := by
    unfold z
    rw [map_mul, L.bar_r, L.bar_u]
  refine ⟨(cartanDiag_mul L.r L.u).symm, ?_, hbar, ?_, ?_⟩
  · rw [cartanDiag_mul, cartanDiag_mul, mul_comm]
  · rw [hbar]
    ext
    push_cast
    have hu : (L.u : R) * ((L.u⁻¹ : Rˣ) : R) = 1 := Units.mul_inv L.u
    calc (L.r : R) * L.u * ((L.r : R) * ↑L.u⁻¹)
        = (L.r : R) ^ 2 * ((L.u : R) * ↑L.u⁻¹) := by ring
      _ = (L.r : R) ^ 2 := by rw [hu, mul_one]
  · rw [hbar]
    ext
    have hinv : (L.r * L.u⁻¹)⁻¹ = L.u * L.r⁻¹ := by
      rw [_root_.mul_inv_rev, inv_inv]
    rw [hinv]
    push_cast
    have hr : (L.r : R) * ((L.r⁻¹ : Rˣ) : R) = 1 := Units.mul_inv L.r
    calc (L.r : R) * L.u * ((L.u : R) * ↑L.r⁻¹)
        = ((L.r : R) * ↑L.r⁻¹) * (L.u : R) ^ 2 := by ring
      _ = (L.u : R) ^ 2 := by rw [hr, one_mul]

/-- Constructive sign-twist polar witness (`u = -1`, `bar = id`) on any `[CommRing R]`. -/
def realSignPolarSplit (r : Rˣ) : LoxodromicPolarSplit R where
  bar := MonoidHom.id Rˣ
  bar_involutive := fun _ => rfl
  r := r
  u := -1
  bar_r := rfl
  bar_u := by ext; simp

end LoxodromicPolarSplit

end ComplexifiedCartan

/-! ## §2. Bring `T¹B` Index `120`, Gysin `ℤ⁸ ⊕ ℤ/6ℤ`, & `Δ⁺(2,4,5) ⧸↠ A₅` No-Go -/

section BringUnitTangentAndTriangleNoGo

/-- Euler-class Gysin torsion modulus `|χ(Σ_g)| = 2g - 2` of `S¹ → T¹Σ_g → Σ_g` for `g ≥ 2`. -/
@[reducible] def bringEulerTorsionOrder (g : ℕ) : ℕ := 2 * g - 2

/-- Combinatorial Euler characteristic `(V : ℤ) - E + F` of the Bring regular map `(σ, α)`. -/
def bringMapEulerChar : ℤ :=
  (CombinatorialMapEuler.numCycles QOU.BringsSurface.BringMapChain.σ : ℤ) -
    CombinatorialMapEuler.numCycles QOU.BringsSurface.BringMapChain.α +
    CombinatorialMapEuler.numCycles
      (QOU.BringsSurface.BringMapChain.σ * QOU.BringsSurface.BringMapChain.α)

/-- Abelianized first homology model `H₁(T¹B; ℤ) ≅ ℤ⁸ ⊕ ℤ/6ℤ` of the unit tangent bundle of
Bring's genus-`4` surface (`b₁(B) = 8`, Euler torsion `|χ(B)| = 2g - 2 = 6`). -/
abbrev BringUnitTangentH1 := (Fin 8 → ℤ) × ZMod 6

/-- Fiber inclusion `ℤ/6ℤ ↪ ℤ⁸ ⊕ ℤ/6ℤ` in the split Gysin sequence at `g = 4`. -/
def gysinFiberInl : ZMod 6 →+ BringUnitTangentH1 where
  toFun t := (0, t)
  map_zero' := rfl
  map_add' _ _ := by ext <;> simp

/-- Base projection `ℤ⁸ ⊕ ℤ/6ℤ ↠ ℤ⁸ = H₁(B; ℤ)` in the split Gysin sequence at `g = 4`. -/
def gysinBaseProj : BringUnitTangentH1 →+ (Fin 8 → ℤ) where
  toFun x := x.1
  map_zero' := rfl
  map_add' _ _ := rfl

/-- **Bring `T¹B = Γ \ PSL(2, ℝ)` Flag Index `120` & Split Gysin `ℤ⁸ ⊕ ℤ/6ℤ` Theorem:**
1. `Fintype.card BringMapChain.Dart = 120` (`[Δ⁺(2,4,5) : Γ] = |S₅| = 120`), double-covered by
   `2 * 120 = 240` hyperbolic `(2,4,5)` fundamental triangles.
2. `BringMapChain.bring_chi` (`χ = -6`) forces free Betti rank `2 - χ = 8` and Euler torsion order
   `bringEulerTorsionOrder 4 = 6 = -χ`.
3. `0 → ZMod 6 → BringUnitTangentH1 → (Fin 8 → ℤ) → 0` is exact (`injective`, `surjective`, and
   `range gysinFiberInl = ker gysinBaseProj`), with torsion subgroup cardinality `6`. -/
theorem gysin_split_exact_bring_g4 :
    Fintype.card QOU.BringsSurface.BringMapChain.Dart = 120 ∧
    bringMapEulerChar = -6 ∧
    (bringEulerTorsionOrder 4 : ℤ) = -bringMapEulerChar ∧
    Fintype.card (ZMod (bringEulerTorsionOrder 4)) = 6 ∧
    Function.Injective gysinFiberInl ∧
    Function.Surjective gysinBaseProj ∧
    ∀ x : BringUnitTangentH1, x ∈ gysinFiberInl.range ↔ x ∈ gysinBaseProj.ker := by
  have hchi : bringMapEulerChar = -6 := QOU.BringsSurface.BringMapChain.bring_chi
  refine ⟨?_, hchi, ?_, ?_, ?_, ?_, ?_⟩
  · change Fintype.card (Equiv.Perm (Fin 5)) = 120
    rw [Fintype.card_perm, Fintype.card_fin]
    norm_num [Nat.factorial]
  · rw [hchi]
    norm_num [bringEulerTorsionOrder]
  · change Fintype.card (ZMod 6) = 6
    exact ZMod.card 6
  · intro a b hab
    exact (Prod.mk.inj hab).2
  · intro v
    exact ⟨(v, 0), rfl⟩
  · intro ⟨v, t⟩
    constructor
    · rintro ⟨s, hs⟩
      have hv : (0 : Fin 8 → ℤ) = v := (Prod.mk.inj hs).1
      exact hv.symm
    · intro hv
      exact ⟨t, Prod.ext hv.symm rfl⟩

/-- Homomorphic image of the orientation-preserving `(2,4,5)` von Dyck triangle group
`Δ⁺(2,4,5) = ⟨a, b, c | a² = b⁴ = c⁵ = a b c = 1⟩` inside a target group `G`. -/
structure VonDyck245Hom (G : Type*) [Group G] where
  a : G
  b : G
  c : G
  ha : a ^ 2 = 1
  hb : b ^ 4 = 1
  hc : c ^ 5 = 1
  habc : a * b * c = 1

namespace VonDyck245Hom

/-- Subgroup of `G` generated by `{a, b, c}` under a `Δ⁺(2,4,5)` presentation homomorphism. -/
def imageSubgroup {G : Type*} [Group G] (φ : VonDyck245Hom G) : Subgroup G :=
  Subgroup.closure ({φ.a, φ.b, φ.c} : Set G)

/-- In any group `G`, `a b c = 1` and `c⁵ = 1` force `c = (a * b)⁻¹` and `(a * b)⁵ = 1`. -/
theorem ab_pow_five_eq_one {G : Type*} [Group G] (φ : VonDyck245Hom G) :
    φ.c = (φ.a * φ.b)⁻¹ ∧ (φ.a * φ.b) ^ 5 = 1 := by
  have hc_eq : φ.c = (φ.a * φ.b)⁻¹ := eq_inv_of_mul_eq_one_right φ.habc
  refine ⟨hc_eq, ?_⟩
  have hinv5 : ((φ.a * φ.b)⁻¹) ^ 5 = 1 := by rw [← hc_eq, φ.hc]
  rw [inv_pow, inv_eq_one] at hinv5
  exact hinv5

/-- Explicit `10`-element dihedral enumeration `Fin 5 ⊕ Fin 5 → G` sending `inl k ↦ (a b)^k` and
`inr k ↦ a (a b)^k`. -/
def dihedralTenMap {G : Type*} [Group G] (φ : VonDyck245Hom G) : Fin 5 ⊕ Fin 5 → G
  | Sum.inl k => (φ.a * φ.b) ^ (k : ℕ)
  | Sum.inr k => φ.a * (φ.a * φ.b) ^ (k : ℕ)

/-- **Dihedral Collapse Subgroup Lemma:** whenever `b² = 1` (in addition to `a² = 1` and `(a b)⁵ = 1`),
`Set.range φ.dihedralTenMap` forms a subgroup of `G` containing `{a, b, c}`, so `φ.imageSubgroup`
is contained in a `10`-element image. -/
theorem imageSubgroup_subset_dihedralTen {G : Type*} [Group G] (φ : VonDyck245Hom G)
    (hb2 : φ.b ^ 2 = 1) :
    (φ.imageSubgroup : Set G) ⊆ Set.range φ.dihedralTenMap := by
  obtain ⟨hc_eq, hab5⟩ := φ.ab_pow_five_eq_one
  have hainv : φ.a⁻¹ = φ.a := inv_eq_of_mul_eq_one_right (by simpa [sq] using φ.ha)
  have hbinv : φ.b⁻¹ = φ.b := inv_eq_of_mul_eq_one_right (by simpa [sq] using hb2)
  have hba : φ.b * φ.a = (φ.a * φ.b) ^ 4 := by
    have h1 : (φ.a * φ.b)⁻¹ = φ.b * φ.a := by rw [_root_.mul_inv_rev, hbinv, hainv]
    have h2 : (φ.a * φ.b) * (φ.a * φ.b) ^ 4 = 1 := by
      simpa [pow_succ'] using hab5
    exact h1.symm.trans (inv_eq_of_mul_eq_one_right h2)
  have hmod : ∀ n : ℕ, (φ.a * φ.b) ^ (n % 5) = (φ.a * φ.b) ^ n := fun n => by
    conv_rhs => rw [← Nat.div_add_mod n 5]
    rw [pow_add, pow_mul, hab5, one_pow, one_mul]
  have hmul_a : ∀ x ∈ Set.range φ.dihedralTenMap, φ.a * x ∈ Set.range φ.dihedralTenMap := by
    rintro _ ⟨k | k, rfl⟩
    · exact ⟨Sum.inr k, rfl⟩
    · refine ⟨Sum.inl k, ?_⟩
      change (φ.a * φ.b) ^ (k : ℕ) = φ.a * (φ.a * (φ.a * φ.b) ^ (k : ℕ))
      rw [← mul_assoc, ← sq, φ.ha, one_mul]
  have hmul_b : ∀ x ∈ Set.range φ.dihedralTenMap, φ.b * x ∈ Set.range φ.dihedralTenMap := by
    rintro _ ⟨k | k, rfl⟩
    · refine ⟨Sum.inr ⟨((k : ℕ) + 1) % 5, Nat.mod_lt _ (by decide)⟩, ?_⟩
      change φ.a * (φ.a * φ.b) ^ (((k : ℕ) + 1) % 5) = φ.b * (φ.a * φ.b) ^ (k : ℕ)
      rw [hmod, pow_succ', ← mul_assoc, ← mul_assoc, ← sq, φ.ha, one_mul]
    · refine ⟨Sum.inl ⟨((k : ℕ) + 4) % 5, Nat.mod_lt _ (by decide)⟩, ?_⟩
      change (φ.a * φ.b) ^ (((k : ℕ) + 4) % 5) = φ.b * (φ.a * (φ.a * φ.b) ^ (k : ℕ))
      rw [hmod, ← mul_assoc, hba, ← pow_add, add_comm]
  have hmul_ab_pow : ∀ (m : ℕ) {y : G}, y ∈ Set.range φ.dihedralTenMap →
      (φ.a * φ.b) ^ m * y ∈ Set.range φ.dihedralTenMap := by
    intro m
    induction m with
    | zero => intro y hy; simpa using hy
    | succ m ihm =>
      intro y hy
      rw [pow_succ', mul_assoc, mul_assoc]
      exact hmul_a _ (hmul_b _ (ihm hy))
  have hrefl : ∀ m : ℕ, (φ.a * (φ.a * φ.b) ^ m) * (φ.a * (φ.a * φ.b) ^ m) = 1 := by
    intro m
    induction m with
    | zero => simpa [sq] using φ.ha
    | succ m ihm =>
      have hmid : (φ.a * φ.b) * φ.a * (φ.a * φ.b) = φ.a := by
        calc (φ.a * φ.b) * φ.a * (φ.a * φ.b)
            = φ.a * φ.b * (φ.a ^ 2) * φ.b := by simp only [sq, mul_assoc]
          _ = φ.a * (φ.b ^ 2) := by rw [φ.ha, mul_one, sq, mul_assoc]
          _ = φ.a := by rw [hb2, mul_one]
      have hstep : (φ.a * (φ.a * φ.b) ^ (m + 1)) * (φ.a * (φ.a * φ.b) ^ (m + 1)) =
          φ.a * (φ.a * φ.b) ^ m * ((φ.a * φ.b) * φ.a * (φ.a * φ.b)) * (φ.a * φ.b) ^ m := by
        conv_lhs =>
          lhs
          rw [pow_succ]
        conv_lhs =>
          rhs
          rw [pow_succ']
        simp only [mul_assoc]
      rw [hstep, hmid]
      simpa only [mul_assoc] using ihm
  let H : Subgroup G :=
    { carrier := Set.range φ.dihedralTenMap
      one_mem' := ⟨Sum.inl ⟨0, by decide⟩, by simp [dihedralTenMap]⟩
      mul_mem' := by
        rintro _ y ⟨k | k, rfl⟩ hy
        · exact hmul_ab_pow (k : ℕ) hy
        · change (φ.a * (φ.a * φ.b) ^ (k : ℕ)) * y ∈ Set.range φ.dihedralTenMap
          rw [mul_assoc]
          exact hmul_a _ (hmul_ab_pow (k : ℕ) hy)
      inv_mem' := by
        rintro _ ⟨k | k, rfl⟩
        · refine ⟨Sum.inl ⟨(5 - (k : ℕ)) % 5, Nat.mod_lt _ (by decide)⟩, ?_⟩
          change (φ.a * φ.b) ^ ((5 - (k : ℕ)) % 5) = ((φ.a * φ.b) ^ (k : ℕ))⁻¹
          rw [hmod]
          apply eq_inv_of_mul_eq_one_left
          rw [← pow_add]
          have hk5 : 5 - (k : ℕ) + (k : ℕ) = 5 := Nat.sub_add_cancel (Nat.le_of_lt k.isLt)
          rw [hk5, hab5]
        · refine ⟨Sum.inr k, ?_⟩
          exact eq_inv_of_mul_eq_one_left (hrefl (k : ℕ)) }
  have hle : φ.imageSubgroup ≤ H := by
    refine (Subgroup.closure_le H).mpr ?_
    intro g hg
    rcases hg with rfl | rfl | rfl
    · exact ⟨Sum.inr ⟨0, by decide⟩, by simp [dihedralTenMap]⟩
    · change φ.b ∈ Set.range φ.dihedralTenMap
      have h1 : (1 : G) ∈ Set.range φ.dihedralTenMap :=
        ⟨Sum.inl ⟨0, by decide⟩, by simp [dihedralTenMap]⟩
      have hfb := hmul_b 1 h1
      rwa [mul_one] at hfb
    · refine ⟨Sum.inl ⟨4, by decide⟩, ?_⟩
      change (φ.a * φ.b) ^ 4 = φ.c
      rw [hc_eq, ← hba, _root_.mul_inv_rev, hbinv, hainv]
  exact hle

end VonDyck245Hom

/-- **`A₅` Has Zero Elements of Order `4` (Constructive `4`-Cycle Sign Proof):**
Every permutation `σ ∈ S₅` with `σ⁴ = 1` and `σ² ≠ 1` moves a `4`-element orbit `{i₀, i₁, i₂, i₃}`,
fixes the unique remaining point of `Fin 5`, and factors as `swap i₀ i₁ * swap i₁ i₂ * swap i₂ i₃`
of odd sign `-1`. Consequently, every `x ∈ A₅` with `x⁴ = 1` satisfies `x² = 1`. -/
theorem no_order_four_in_A5 (x : alternatingGroup (Fin 5)) (hx : x ^ 4 = 1) :
    x ^ 2 = 1 := by
  by_contra hne
  let σ : Equiv.Perm (Fin 5) := x.1
  have hsign : Equiv.Perm.sign σ = 1 := Equiv.Perm.mem_alternatingGroup.mp x.2
  have h4 : σ ^ 4 = 1 := congrArg Subtype.val hx
  have h2ne : σ ^ 2 ≠ 1 := fun h2 => hne (Subtype.ext h2)
  have hex : ∃ i : Fin 5, (σ ^ 2) i ≠ i := by
    by_contra hall
    push_neg at hall
    exact h2ne (Equiv.ext hall)
  obtain ⟨i₀, hi₂₀⟩ := hex
  let i₁ : Fin 5 := σ i₀
  let i₂ : Fin 5 := σ i₁
  let i₃ : Fin 5 := σ i₂
  have hi₂_eq : (σ ^ 2) i₀ = i₂ := by simp [sq, Equiv.Perm.mul_apply, i₂, i₁]
  have hi₂_ne_i₀ : i₂ ≠ i₀ := by rwa [← hi₂_eq]
  have hi₄_eq : σ i₃ = i₀ := by
    calc σ i₃ = (σ ^ 4) i₀ := by
          simp [pow_succ, Equiv.Perm.mul_apply, i₃, i₂, i₁]
      _ = i₀ := by rw [h4]; rfl
  have hi₁_ne_i₀ : i₁ ≠ i₀ := fun h =>
    hi₂_ne_i₀ (calc i₂ = σ i₁ := rfl
      _ = σ i₀ := congrArg σ h
      _ = i₁ := rfl
      _ = i₀ := h)
  have hi₂_ne_i₁ : i₂ ≠ i₁ := fun h => hi₁_ne_i₀ (σ.injective h)
  have hi₃_ne_i₂ : i₃ ≠ i₂ := fun h => hi₂_ne_i₁ (σ.injective h)
  have hi₃_ne_i₁ : i₃ ≠ i₁ := fun h =>
    hi₂_ne_i₀ (calc i₂ = σ i₁ := rfl
      _ = σ i₃ := congrArg σ h.symm
      _ = i₀ := hi₄_eq)
  have hi₃_ne_i₀ : i₃ ≠ i₀ := fun h => hi₁_ne_i₀ ((congrArg σ h).symm.trans hi₄_eq)
  let S : Finset (Fin 5) := {i₀, i₁, i₂, i₃}
  have hScard : S.card = 4 := by
    rw [Finset.card_insert_of_notMem, Finset.card_insert_of_notMem,
      Finset.card_insert_of_notMem, Finset.card_singleton]
    · simp [hi₃_ne_i₂.symm]
    · simp [hi₂_ne_i₁.symm, hi₃_ne_i₁.symm]
    · simp [hi₁_ne_i₀.symm, hi₂_ne_i₀.symm, hi₃_ne_i₀.symm]
  have hcomp_card : (Finset.univ \ S).card = 1 := by
    rw [Finset.card_sdiff, Finset.inter_univ, Finset.card_univ, Fintype.card_fin, hScard]
  obtain ⟨k, hk_eq⟩ := Finset.card_eq_one.mp hcomp_card
  have hk_not_S : k ∉ S := by
    have hk_mem : k ∈ Finset.univ \ S := by rw [hk_eq]; exact Finset.mem_singleton_self k
    exact (Finset.mem_sdiff.mp hk_mem).2
  have hσk_not_S : σ k ∉ S := by
    intro hmem
    simp only [S, Finset.mem_insert, Finset.mem_singleton] at hmem
    rcases hmem with h | h | h | h
    · exact hk_not_S (by simp [S, σ.injective (h.trans hi₄_eq.symm)])
    · exact hk_not_S (by simp [S, σ.injective h])
    · exact hk_not_S (by simp [S, σ.injective h])
    · exact hk_not_S (by simp [S, σ.injective h])
  have hσk : σ k = k := by
    have hmem : σ k ∈ Finset.univ \ S := Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, hσk_not_S⟩
    rw [hk_eq] at hmem
    exact Finset.mem_singleton.mp hmem
  have hσ_decomp : σ = Equiv.swap i₀ i₁ * Equiv.swap i₁ i₂ * Equiv.swap i₂ i₃ := by
    refine Equiv.ext fun u => ?_
    by_cases huS : u ∈ S
    · simp only [S, Finset.mem_insert, Finset.mem_singleton] at huS
      rcases huS with h | h | h | h <;> rw [h]
      · simp only [Equiv.Perm.mul_apply,
          Equiv.swap_apply_of_ne_of_ne hi₂_ne_i₀.symm hi₃_ne_i₀.symm,
          Equiv.swap_apply_of_ne_of_ne hi₁_ne_i₀.symm hi₂_ne_i₀.symm,
          Equiv.swap_apply_left]
        rfl
      · simp only [Equiv.Perm.mul_apply,
          Equiv.swap_apply_of_ne_of_ne hi₂_ne_i₁.symm hi₃_ne_i₁.symm,
          Equiv.swap_apply_left,
          Equiv.swap_apply_of_ne_of_ne hi₂_ne_i₀ hi₂_ne_i₁]
        rfl
      · simp only [Equiv.Perm.mul_apply,
          Equiv.swap_apply_left,
          Equiv.swap_apply_of_ne_of_ne hi₃_ne_i₁ hi₃_ne_i₂,
          Equiv.swap_apply_of_ne_of_ne hi₃_ne_i₀ hi₃_ne_i₁]
        rfl
      · simp only [Equiv.Perm.mul_apply, Equiv.swap_apply_right, hi₄_eq]
    · have huk : u = k := by
        have hmem : u ∈ Finset.univ \ S := Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, huS⟩
        rw [hk_eq] at hmem
        exact Finset.mem_singleton.mp hmem
      rw [huk]
      have hne0 : k ≠ i₀ := fun h => hk_not_S (by rw [h]; simp [S])
      have hne1 : k ≠ i₁ := fun h => hk_not_S (by rw [h]; simp [S])
      have hne2 : k ≠ i₂ := fun h => hk_not_S (by rw [h]; simp [S])
      have hne3 : k ≠ i₃ := fun h => hk_not_S (by rw [h]; simp [S])
      simp only [Equiv.Perm.mul_apply, hσk, Equiv.swap_apply_of_ne_of_ne hne2 hne3,
        Equiv.swap_apply_of_ne_of_ne hne1 hne2, Equiv.swap_apply_of_ne_of_ne hne0 hne1]
  have hodd : Equiv.Perm.sign σ = -1 := by
    rw [hσ_decomp, map_mul, map_mul, Equiv.Perm.sign_swap hi₁_ne_i₀.symm,
      Equiv.Perm.sign_swap hi₂_ne_i₁.symm, Equiv.Perm.sign_swap hi₃_ne_i₂.symm]
    decide
  rw [hsign] at hodd
  exact absurd hodd (by decide)

/-- Cardinality of `A₅` is `60`, proved directly from `2 * |A₅| = |S₅| = 120`. -/
theorem card_A5_eq_sixty : Fintype.card (alternatingGroup (Fin 5)) = 60 := by
  have h : 2 * Fintype.card (alternatingGroup (Fin 5)) = Fintype.card (Equiv.Perm (Fin 5)) :=
    two_mul_card_alternatingGroup
  rw [Fintype.card_perm, Fintype.card_fin] at h
  have h120 : Nat.factorial 5 = 120 := by decide
  rw [h120] at h
  omega

/-- **Group-Theoretic No-Go Theorem (`Δ⁺(2,4,5) ⧸↠ A₅`):**
For **every** presentation homomorphism `φ : VonDyck245Hom (alternatingGroup (Fin 5))`, the image
subgroup `φ.imageSubgroup` is strictly smaller than `A₅` (`φ.imageSubgroup ≠ ⊤`), because
`b⁴ = 1 ⟹ b² = 1` in `A₅` collapses the image into a dihedral quotient of size at most `10 < 60`. -/
theorem no_vonDyck245_surjection_to_A5
    (φ : VonDyck245Hom (alternatingGroup (Fin 5))) :
    φ.imageSubgroup ≠ ⊤ := by
  intro htop
  have hb2 : φ.b ^ 2 = 1 := no_order_four_in_A5 φ.b φ.hb
  have hsub := φ.imageSubgroup_subset_dihedralTen hb2
  have hsurj : Function.Surjective φ.dihedralTenMap := by
    intro g
    have hg : g ∈ (φ.imageSubgroup : Set (alternatingGroup (Fin 5))) := by
      rw [htop]
      trivial
    exact hsub hg
  have hle : Fintype.card (alternatingGroup (Fin 5)) ≤ Fintype.card (Fin 5 ⊕ Fin 5) :=
    Fintype.card_le_of_surjective φ.dihedralTenMap hsurj
  have h10 : Fintype.card (Fin 5 ⊕ Fin 5) = 10 := by decide
  rw [card_A5_eq_sixty, h10] at hle
  omega

end BringUnitTangentAndTriangleNoGo

/-! ## §3. Faddeev Modular Double `ModularDoubleQWeylTetrahedron` & Cleared `[C_q, C_{q̃}] = 0` -/

section FaddeevModularDouble

/-- **Faddeev Modular Double of the Tetrahedral `q`-Weyl Algebra (`𝒲_q(Δ) ⊗ 𝒲_{q̃}(Δ)`):**
Extends `QWeylTetrahedron R A qHalf` by a dual `qTildeHalf`-tetrahedron whose primary edge pairs
`(z, zp)` and `(dual.z, dual.zp)` commute across the modular sectors. -/
structure ModularDoubleQWeylTetrahedron (R : Type*) [CommRing R]
    (A : Type*) [Ring A] [Algebra R A] (qHalf qTildeHalf : Rˣ)
    extends QWeylTetrahedron R A qHalf where
  /-- Dual S-transformed tetrahedral `q̃`-Weyl datum. -/
  dual : QWeylTetrahedron R A qTildeHalf
  /-- Cross-sector commutativity of `(z, zp)` with `(dual.z, dual.zp)`. -/
  cross_comm_z_tz : (z : A) * dual.z = (dual.z : A) * z
  cross_comm_z_tzp : (z : A) * dual.zp = (dual.zp : A) * z
  cross_comm_zp_tz : (zp : A) * dual.z = (dual.z : A) * zp
  cross_comm_zp_tzp : (zp : A) * dual.zp = (dual.zp : A) * zp

namespace ModularDoubleQWeylTetrahedron

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {qHalf qTildeHalf : Rˣ}

/-- Two units in `Aˣ` that commute with `x : A` also commute via their inverses. -/
theorem unit_inv_comm {u : Aˣ} {x : A} (h : (u : A) * x = x * u) :
    (↑u⁻¹ : A) * x = x * ↑u⁻¹ := by
  calc (↑u⁻¹ : A) * x
      = ↑u⁻¹ * x * ((u : A) * ↑u⁻¹) := by rw [Units.mul_inv, mul_one]
    _ = ↑u⁻¹ * (x * u) * ↑u⁻¹ := by simp only [mul_assoc]
    _ = ↑u⁻¹ * ((u : A) * x) * ↑u⁻¹ := by rw [← h]
    _ = (↑u⁻¹ * (u : A)) * x * ↑u⁻¹ := by simp only [mul_assoc]
    _ = x * ↑u⁻¹ := by rw [Units.inv_mul, one_mul]

/-- Explicit solved formula `zpp = (-qHalf) • (zp⁻¹ * z⁻¹)` from `z * zp * zpp = -qHalf • 1`. -/
theorem zpp_eq_neg_qHalf_zpinv_zinv (T : QWeylTetrahedron R A qHalf) :
    (T.zpp : A) = - ((qHalf : R) • ((↑T.zp⁻¹ : A) * ↑T.z⁻¹)) := by
  calc (T.zpp : A)
      = (↑T.zp⁻¹ : A) * ((T.zp : A) * T.zpp) := by
          rw [← mul_assoc, Units.inv_mul, one_mul]
    _ = (↑T.zp⁻¹ : A) * (((↑T.z⁻¹ : A) * (T.z : A)) * ((T.zp : A) * T.zpp)) := by
          rw [Units.inv_mul, one_mul]
    _ = (↑T.zp⁻¹ : A) * ↑T.z⁻¹ * ((T.z : A) * T.zp * T.zpp) := by simp only [mul_assoc]
    _ = (↑T.zp⁻¹ : A) * ↑T.z⁻¹ * (- ((qHalf : R) • (1 : A))) := by rw [T.prod_cyclic]
    _ = - ((qHalf : R) • ((↑T.zp⁻¹ : A) * ↑T.z⁻¹)) := by
          rw [mul_neg, Algebra.mul_smul_comm, mul_one]

/-- **Derived Cross-Sector Commutativity of `zpp` and `dual.zpp` (`cross_comm_zpp`):**
Without assuming any relation on the third edges `zpp` or `dual.zpp`, `prod_cyclic` forces `zpp` to
commute with `dual.z`, `dual.zp`, and `dual.zpp`, and symmetrically `dual.zpp` to commute with `z`
and `zp`. -/
theorem cross_comm_zpp (M : ModularDoubleQWeylTetrahedron R A qHalf qTildeHalf) :
    (M.zpp : A) * M.dual.z = (M.dual.z : A) * M.zpp ∧
    (M.zpp : A) * M.dual.zp = (M.dual.zp : A) * M.zpp ∧
    (M.z : A) * M.dual.zpp = (M.dual.zpp : A) * M.z ∧
    (M.zp : A) * M.dual.zpp = (M.dual.zpp : A) * M.zp ∧
    (M.zpp : A) * M.dual.zpp = (M.dual.zpp : A) * M.zpp := by
  have hz_tz : (↑M.z⁻¹ : A) * M.dual.z = (M.dual.z : A) * ↑M.z⁻¹ :=
    unit_inv_comm M.cross_comm_z_tz
  have hzp_tz : (↑M.zp⁻¹ : A) * M.dual.z = (M.dual.z : A) * ↑M.zp⁻¹ :=
    unit_inv_comm M.cross_comm_zp_tz
  have hz_tzp : (↑M.z⁻¹ : A) * M.dual.zp = (M.dual.zp : A) * ↑M.z⁻¹ :=
    unit_inv_comm M.cross_comm_z_tzp
  have hzp_tzp : (↑M.zp⁻¹ : A) * M.dual.zp = (M.dual.zp : A) * ↑M.zp⁻¹ :=
    unit_inv_comm M.cross_comm_zp_tzp
  have htz_z : (↑M.dual.z⁻¹ : A) * M.z = (M.z : A) * ↑M.dual.z⁻¹ :=
    unit_inv_comm M.cross_comm_z_tz.symm
  have htzp_z : (↑M.dual.zp⁻¹ : A) * M.z = (M.z : A) * ↑M.dual.zp⁻¹ :=
    unit_inv_comm M.cross_comm_z_tzp.symm
  have htz_zp : (↑M.dual.z⁻¹ : A) * M.zp = (M.zp : A) * ↑M.dual.z⁻¹ :=
    unit_inv_comm M.cross_comm_zp_tz.symm
  have htzp_zp : (↑M.dual.zp⁻¹ : A) * M.zp = (M.zp : A) * ↑M.dual.zp⁻¹ :=
    unit_inv_comm M.cross_comm_zp_tzp.symm
  have hc1 : (M.zpp : A) * M.dual.z = (M.dual.z : A) * M.zpp := by
    rw [zpp_eq_neg_qHalf_zpinv_zinv M.toQWeylTetrahedron, neg_mul, mul_neg,
      Algebra.smul_mul_assoc, Algebra.mul_smul_comm, mul_assoc, hz_tz, ← mul_assoc, hzp_tz,
      mul_assoc]
  have hc2 : (M.zpp : A) * M.dual.zp = (M.dual.zp : A) * M.zpp := by
    rw [zpp_eq_neg_qHalf_zpinv_zinv M.toQWeylTetrahedron, neg_mul, mul_neg,
      Algebra.smul_mul_assoc, Algebra.mul_smul_comm, mul_assoc, hz_tzp, ← mul_assoc, hzp_tzp,
      mul_assoc]
  have hc3 : (M.z : A) * M.dual.zpp = (M.dual.zpp : A) * M.z := by
    rw [zpp_eq_neg_qHalf_zpinv_zinv M.dual, mul_neg, neg_mul,
      Algebra.mul_smul_comm, Algebra.smul_mul_assoc, ← mul_assoc, htzp_z.symm, mul_assoc,
      htz_z.symm, ← mul_assoc]
  have hc4 : (M.zp : A) * M.dual.zpp = (M.dual.zpp : A) * M.zp := by
    rw [zpp_eq_neg_qHalf_zpinv_zinv M.dual, mul_neg, neg_mul,
      Algebra.mul_smul_comm, Algebra.smul_mul_assoc, ← mul_assoc, htzp_zp.symm, mul_assoc,
      htz_zp.symm, ← mul_assoc]
  have hc5 : (M.zpp : A) * M.dual.zpp = (M.dual.zpp : A) * M.zpp := by
    have htz_zpp : (↑M.dual.z⁻¹ : A) * M.zpp = (M.zpp : A) * ↑M.dual.z⁻¹ :=
      unit_inv_comm hc1.symm
    have htzp_zpp : (↑M.dual.zp⁻¹ : A) * M.zpp = (M.zpp : A) * ↑M.dual.zp⁻¹ :=
      unit_inv_comm hc2.symm
    rw [zpp_eq_neg_qHalf_zpinv_zinv M.dual, mul_neg, neg_mul,
      Algebra.mul_smul_comm, Algebra.smul_mul_assoc, ← mul_assoc, htzp_zpp.symm, mul_assoc,
      htz_zpp.symm, ← mul_assoc]
  exact ⟨hc1, hc2, hc3, hc4, hc5⟩

/-- Involutive S-duality swap exchanging the `qHalf` and `qTildeHalf` tetrahedral Weyl sectors. -/
def swap (M : ModularDoubleQWeylTetrahedron R A qHalf qTildeHalf) :
    ModularDoubleQWeylTetrahedron R A qTildeHalf qHalf :=
  { M.dual with
    dual := M.toQWeylTetrahedron
    cross_comm_z_tz := M.cross_comm_z_tz.symm
    cross_comm_z_tzp := M.cross_comm_zp_tz.symm
    cross_comm_zp_tz := M.cross_comm_z_tzp.symm
    cross_comm_zp_tzp := M.cross_comm_zp_tzp.symm }

@[simp] theorem swap_swap (M : ModularDoubleQWeylTetrahedron R A qHalf qTildeHalf) :
    M.swap.swap = M := by
  cases M; rfl

/-- **Modular S-Swap Equivalence (`modularSwapEquiv`):** exact equivalence exchanging `qHalf` and
`qTildeHalf`. -/
def modularSwapEquiv :
    ModularDoubleQWeylTetrahedron R A qHalf qTildeHalf ≃
      ModularDoubleQWeylTetrahedron R A qTildeHalf qHalf where
  toFun := swap
  invFun := swap
  left_inv := swap_swap
  right_inv := swap_swap

/-- The primary boundary `Â`-operator `ahatOp` and its modular dual `dual.ahatOp` commute. -/
theorem ahatOp_comm_dual_ahatOp (M : ModularDoubleQWeylTetrahedron R A qHalf qTildeHalf) :
    M.toQWeylTetrahedron.ahatOp * M.dual.ahatOp =
      M.dual.ahatOp * M.toQWeylTetrahedron.ahatOp := by
  obtain ⟨hc1, _, hc3, _, hc5⟩ := M.cross_comm_zpp
  have hz_tz : (↑M.z⁻¹ : A) * M.dual.z = (M.dual.z : A) * ↑M.z⁻¹ :=
    unit_inv_comm M.cross_comm_z_tz
  have hzinv_tzpp : (↑M.z⁻¹ : A) * M.dual.zpp = (M.dual.zpp : A) * ↑M.z⁻¹ :=
    unit_inv_comm hc3
  have htzinv_zpp : (↑M.dual.z⁻¹ : A) * M.zpp = (M.zpp : A) * ↑M.dual.z⁻¹ :=
    unit_inv_comm hc1.symm
  have hzinv_tzinv : (↑M.z⁻¹ : A) * ↑M.dual.z⁻¹ = (↑M.dual.z⁻¹ : A) * ↑M.z⁻¹ :=
    (unit_inv_comm hz_tz.symm).symm
  unfold QWeylTetrahedron.ahatOp
  simp only [sub_eq_add_neg, add_mul, mul_add, neg_mul, mul_neg, one_mul, mul_one]
  rw [hc5, htzinv_zpp.symm, hzinv_tzpp, hzinv_tzinv]
  abel

end ModularDoubleQWeylTetrahedron

/-- First-factor shift operator `(Z₁ ψ)(j, k) = ψ(j + 1, k)` on `(ℤ × ℤ) → R`. -/
def biShiftUnit₁ (R : Type*) [CommRing R] : (Module.End R ((ℤ × ℤ) → R))ˣ where
  val :=
    { toFun := fun ψ p => ψ (p.1 + 1, p.2)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  inv :=
    { toFun := fun ψ p => ψ (p.1 - 1, p.2)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  val_inv := by ext ψ ⟨j, k⟩; change ψ (j + 1 - 1, k) = ψ (j, k); rw [add_sub_cancel_right]
  inv_val := by ext ψ ⟨j, k⟩; change ψ (j - 1 + 1, k) = ψ (j, k); rw [sub_add_cancel]

/-- Second-factor shift operator `(Z₂ ψ)(j, k) = ψ(j, k + 1)` on `(ℤ × ℤ) → R`. -/
def biShiftUnit₂ (R : Type*) [CommRing R] : (Module.End R ((ℤ × ℤ) → R))ˣ where
  val :=
    { toFun := fun ψ p => ψ (p.1, p.2 + 1)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  inv :=
    { toFun := fun ψ p => ψ (p.1, p.2 - 1)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  val_inv := by ext ψ ⟨j, k⟩; change ψ (j, k + 1 - 1) = ψ (j, k); rw [add_sub_cancel_right]
  inv_val := by ext ψ ⟨j, k⟩; change ψ (j, k - 1 + 1) = ψ (j, k); rw [sub_add_cancel]

/-- First-factor clock operator `(Zp₁ ψ)(j, k) = (q ^ j) * ψ(j, k)` on `(ℤ × ℤ) → R`. -/
def biClockUnit₁ {R : Type*} [CommRing R] (q : Rˣ) : (Module.End R ((ℤ × ℤ) → R))ˣ where
  val :=
    { toFun := fun ψ p => ((q ^ p.1 : Rˣ) : R) * ψ p
      map_add' := fun _ _ => by ext p; simp [mul_add]
      map_smul' := fun _ _ => by ext p; simp [smul_eq_mul, mul_left_comm] }
  inv :=
    { toFun := fun ψ p => ((q ^ (-p.1) : Rˣ) : R) * ψ p
      map_add' := fun _ _ => by ext p; simp [mul_add]
      map_smul' := fun _ _ => by ext p; simp [smul_eq_mul, mul_left_comm] }
  val_inv := by
    ext ψ ⟨j, k⟩
    change ((q ^ j : Rˣ) : R) * (((q ^ (-j) : Rˣ) : R) * ψ (j, k)) = ψ (j, k)
    have h : ((q ^ j : Rˣ) : R) * ((q ^ (-j) : Rˣ) : R) = 1 := by
      have hu : q ^ j * q ^ (-j) = 1 := by rw [← zpow_add, add_neg_cancel, zpow_zero]
      rw [← Units.val_mul, hu, Units.val_one]
    rw [← mul_assoc, h, one_mul]
  inv_val := by
    ext ψ ⟨j, k⟩
    change ((q ^ (-j) : Rˣ) : R) * (((q ^ j : Rˣ) : R) * ψ (j, k)) = ψ (j, k)
    have h : ((q ^ (-j) : Rˣ) : R) * ((q ^ j : Rˣ) : R) = 1 := by
      have hu : q ^ (-j) * q ^ j = 1 := by rw [← zpow_add, neg_add_cancel, zpow_zero]
      rw [← Units.val_mul, hu, Units.val_one]
    rw [← mul_assoc, h, one_mul]

/-- Second-factor clock operator `(Zp₂ ψ)(j, k) = (q̃ ^ k) * ψ(j, k)` on `(ℤ × ℤ) → R`. -/
def biClockUnit₂ {R : Type*} [CommRing R] (qt : Rˣ) : (Module.End R ((ℤ × ℤ) → R))ˣ where
  val :=
    { toFun := fun ψ p => ((qt ^ p.2 : Rˣ) : R) * ψ p
      map_add' := fun _ _ => by ext p; simp [mul_add]
      map_smul' := fun _ _ => by ext p; simp [smul_eq_mul, mul_left_comm] }
  inv :=
    { toFun := fun ψ p => ((qt ^ (-p.2) : Rˣ) : R) * ψ p
      map_add' := fun _ _ => by ext p; simp [mul_add]
      map_smul' := fun _ _ => by ext p; simp [smul_eq_mul, mul_left_comm] }
  val_inv := by
    ext ψ ⟨j, k⟩
    change ((qt ^ k : Rˣ) : R) * (((qt ^ (-k) : Rˣ) : R) * ψ (j, k)) = ψ (j, k)
    have h : ((qt ^ k : Rˣ) : R) * ((qt ^ (-k) : Rˣ) : R) = 1 := by
      have hu : qt ^ k * qt ^ (-k) = 1 := by rw [← zpow_add, add_neg_cancel, zpow_zero]
      rw [← Units.val_mul, hu, Units.val_one]
    rw [← mul_assoc, h, one_mul]
  inv_val := by
    ext ψ ⟨j, k⟩
    change ((qt ^ (-k) : Rˣ) : R) * (((qt ^ k : Rˣ) : R) * ψ (j, k)) = ψ (j, k)
    have h : ((qt ^ (-k) : Rˣ) : R) * ((qt ^ k : Rˣ) : R) = 1 := by
      have hu : qt ^ (-k) * qt ^ k = 1 := by rw [← zpow_add, neg_add_cancel, zpow_zero]
      rw [← Units.val_mul, hu, Units.val_one]
    rw [← mul_assoc, h, one_mul]

/-- Scalar unit `c • 1` in `Module.End R ((ℤ × ℤ) → R)`. -/
def biScalarUnit {R : Type*} [CommRing R] (c : Rˣ) : (Module.End R ((ℤ × ℤ) → R))ˣ where
  val :=
    { toFun := fun ψ p => (c : R) * ψ p
      map_add' := fun _ _ => by ext p; simp [mul_add]
      map_smul' := fun _ _ => by ext p; simp [smul_eq_mul, mul_left_comm] }
  inv :=
    { toFun := fun ψ p => ((c⁻¹ : Rˣ) : R) * ψ p
      map_add' := fun _ _ => by ext p; simp [mul_add]
      map_smul' := fun _ _ => by ext p; simp [smul_eq_mul, mul_left_comm] }
  val_inv := by ext ψ p; change (c : R) * (((c⁻¹ : Rˣ) : R) * ψ p) = ψ p; rw [← mul_assoc, Units.mul_inv, one_mul]
  inv_val := by ext ψ p; change ((c⁻¹ : Rˣ) : R) * ((c : R) * ψ p) = ψ p; rw [← mul_assoc, Units.inv_mul, one_mul]

/-- **Constructive Non-Vacuity Witness (`standardBishiftModularDouble`):**
For **every** `[CommRing R]` and `qHalf, qTildeHalf : Rˣ`, `ModularDoubleQWeylTetrahedron` is
constructively inhabited on `Module.End R ((ℤ × ℤ) → R)`. -/
def standardBishiftModularDouble (R : Type*) [CommRing R] (qHalf qTildeHalf : Rˣ) :
    ModularDoubleQWeylTetrahedron R (Module.End R ((ℤ × ℤ) → R)) qHalf qTildeHalf where
  z := biShiftUnit₁ R
  zp := biClockUnit₁ (qHalf ^ 2)
  zpp := biScalarUnit (-qHalf) * (biClockUnit₁ (qHalf ^ 2))⁻¹ * (biShiftUnit₁ R)⁻¹
  comm_z_zp := by
    ext ψ ⟨j, k⟩
    change (((qHalf ^ 2) ^ (j + 1) : Rˣ) : R) * ψ (j + 1, k) =
      ((qHalf ^ 2 : Rˣ) : R) * ((((qHalf ^ 2) ^ j : Rˣ) : R) * ψ (j + 1, k))
    have hpow : (((qHalf ^ 2) ^ (j + 1) : Rˣ) : R) =
        ((qHalf ^ 2 : Rˣ) : R) * (((qHalf ^ 2) ^ j : Rˣ) : R) := by
      have hu : (qHalf ^ 2) ^ (j + 1) = (qHalf ^ 2) * (qHalf ^ 2) ^ j := by
        rw [zpow_add_one, mul_comm]
      exact_mod_cast hu
    rw [hpow, mul_assoc]
  comm_zp_zpp := by
    ext ψ ⟨j, k⟩
    change (((qHalf ^ 2) ^ j : Rˣ) : R) *
        (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-j) : Rˣ) : R) * ψ (j - 1, k))) =
      ((qHalf ^ 2 : Rˣ) : R) *
        (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-j) : Rˣ) : R) *
          ((((qHalf ^ 2) ^ (j - 1) : Rˣ) : R) * ψ (j - 1, k))))
    have h1 : (((qHalf ^ 2) ^ j : Rˣ) : R) * (((qHalf ^ 2) ^ (-j) : Rˣ) : R) = 1 := by
      have hu : (qHalf ^ 2) ^ j * (qHalf ^ 2) ^ (-j) = 1 := by
        rw [← zpow_add, add_neg_cancel, zpow_zero]
      rw [← Units.val_mul, hu, Units.val_one]
    have h2 : ((qHalf ^ 2 : Rˣ) : R) * ((((qHalf ^ 2) ^ (-j) : Rˣ) : R) *
        (((qHalf ^ 2) ^ (j - 1) : Rˣ) : R)) = 1 := by
      have hu : (qHalf ^ 2) * ((qHalf ^ 2) ^ (-j) * (qHalf ^ 2) ^ (j - 1)) = 1 := by
        rw [← zpow_add, ← zpow_one_add]
        have hexp : 1 + (-j + (j - 1)) = 0 := by ring
        rw [hexp, zpow_zero]
      rw [← Units.val_mul, ← Units.val_mul, hu, Units.val_one]
    calc (((qHalf ^ 2) ^ j : Rˣ) : R) *
          (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-j) : Rˣ) : R) * ψ (j - 1, k)))
        = (((-qHalf : Rˣ) : R) * ψ (j - 1, k)) *
            ((((qHalf ^ 2) ^ j : Rˣ) : R) * (((qHalf ^ 2) ^ (-j) : Rˣ) : R)) := by ring
      _ = ((-qHalf : Rˣ) : R) * ψ (j - 1, k) := by rw [h1, mul_one]
      _ = (((-qHalf : Rˣ) : R) * ψ (j - 1, k)) *
            (((qHalf ^ 2 : Rˣ) : R) * ((((qHalf ^ 2) ^ (-j) : Rˣ) : R) *
              (((qHalf ^ 2) ^ (j - 1) : Rˣ) : R))) := by rw [h2, mul_one]
      _ = ((qHalf ^ 2 : Rˣ) : R) *
            (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-j) : Rˣ) : R) *
              ((((qHalf ^ 2) ^ (j - 1) : Rˣ) : R) * ψ (j - 1, k)))) := by ring
  comm_zpp_z := by
    ext ψ ⟨j, k⟩
    change ((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-j) : Rˣ) : R) * ψ (j - 1 + 1, k)) =
      ((qHalf ^ 2 : Rˣ) : R) *
        (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-(j + 1)) : Rˣ) : R) * ψ (j + 1 - 1, k)))
    rw [sub_add_cancel, add_sub_cancel_right]
    have hpow : ((qHalf ^ 2 : Rˣ) : R) * (((qHalf ^ 2) ^ (-(j + 1)) : Rˣ) : R) =
        (((qHalf ^ 2) ^ (-j) : Rˣ) : R) := by
      have hu : (qHalf ^ 2) * (qHalf ^ 2) ^ (-(j + 1)) = (qHalf ^ 2) ^ (-j) := by
        rw [← zpow_one_add]
        have hexp : 1 + -(j + 1) = -j := by ring
        rw [hexp]
      exact_mod_cast hu
    calc ((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-j) : Rˣ) : R) * ψ (j, k))
        = ((-qHalf : Rˣ) : R) *
            ((((qHalf ^ 2 : Rˣ) : R) * (((qHalf ^ 2) ^ (-(j + 1)) : Rˣ) : R)) * ψ (j, k)) := by
              rw [hpow]
      _ = ((qHalf ^ 2 : Rˣ) : R) *
            (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-(j + 1)) : Rˣ) : R) * ψ (j, k))) := by ring
  prod_cyclic := by
    ext ψ ⟨j, k⟩
    change (((qHalf ^ 2) ^ (j + 1) : Rˣ) : R) *
        (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-(j + 1)) : Rˣ) : R) * ψ (j + 1 - 1, k))) =
      -((qHalf : R) * ψ (j, k))
    rw [add_sub_cancel_right, Units.val_neg]
    have h1 : (((qHalf ^ 2) ^ (j + 1) : Rˣ) : R) * (((qHalf ^ 2) ^ (-(j + 1)) : Rˣ) : R) = 1 := by
      have hu : (qHalf ^ 2) ^ (j + 1) * (qHalf ^ 2) ^ (-(j + 1)) = 1 := by
        rw [← zpow_add, add_neg_cancel, zpow_zero]
      rw [← Units.val_mul, hu, Units.val_one]
    calc (((qHalf ^ 2) ^ (j + 1) : Rˣ) : R) *
          (-(qHalf : R) * ((((qHalf ^ 2) ^ (-(j + 1)) : Rˣ) : R) * ψ (j, k)))
        = ((((qHalf ^ 2) ^ (j + 1) : Rˣ) : R) * (((qHalf ^ 2) ^ (-(j + 1)) : Rˣ) : R)) *
            (-((qHalf : R) * ψ (j, k))) := by ring
      _ = -((qHalf : R) * ψ (j, k)) := by rw [h1, one_mul]
  dual :=
    { z := biShiftUnit₂ R
      zp := biClockUnit₂ (qTildeHalf ^ 2)
      zpp := biScalarUnit (-qTildeHalf) * (biClockUnit₂ (qTildeHalf ^ 2))⁻¹ * (biShiftUnit₂ R)⁻¹
      comm_z_zp := by
        ext ψ ⟨j, k⟩
        change (((qTildeHalf ^ 2) ^ (k + 1) : Rˣ) : R) * ψ (j, k + 1) =
          ((qTildeHalf ^ 2 : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ k : Rˣ) : R) * ψ (j, k + 1))
        have hpow : (((qTildeHalf ^ 2) ^ (k + 1) : Rˣ) : R) =
            ((qTildeHalf ^ 2 : Rˣ) : R) * (((qTildeHalf ^ 2) ^ k : Rˣ) : R) := by
          have hu : (qTildeHalf ^ 2) ^ (k + 1) = (qTildeHalf ^ 2) * (qTildeHalf ^ 2) ^ k := by
            rw [zpow_add_one, mul_comm]
          exact_mod_cast hu
        rw [hpow, mul_assoc]
      comm_zp_zpp := by
        ext ψ ⟨j, k⟩
        change (((qTildeHalf ^ 2) ^ k : Rˣ) : R) *
            (((-qTildeHalf : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R) * ψ (j, k - 1))) =
          ((qTildeHalf ^ 2 : Rˣ) : R) *
            (((-qTildeHalf : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R) *
              ((((qTildeHalf ^ 2) ^ (k - 1) : Rˣ) : R) * ψ (j, k - 1))))
        have h1 : (((qTildeHalf ^ 2) ^ k : Rˣ) : R) * (((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R) = 1 := by
          have hu : (qTildeHalf ^ 2) ^ k * (qTildeHalf ^ 2) ^ (-k) = 1 := by
            rw [← zpow_add, add_neg_cancel, zpow_zero]
          rw [← Units.val_mul, hu, Units.val_one]
        have h2 : ((qTildeHalf ^ 2 : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R) *
            (((qTildeHalf ^ 2) ^ (k - 1) : Rˣ) : R)) = 1 := by
          have hu : (qTildeHalf ^ 2) * ((qTildeHalf ^ 2) ^ (-k) * (qTildeHalf ^ 2) ^ (k - 1)) = 1 := by
            rw [← zpow_add, ← zpow_one_add]
            have hexp : 1 + (-k + (k - 1)) = 0 := by ring
            rw [hexp, zpow_zero]
          rw [← Units.val_mul, ← Units.val_mul, hu, Units.val_one]
        calc (((qTildeHalf ^ 2) ^ k : Rˣ) : R) *
              (((-qTildeHalf : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R) * ψ (j, k - 1)))
            = (((-qTildeHalf : Rˣ) : R) * ψ (j, k - 1)) *
                ((((qTildeHalf ^ 2) ^ k : Rˣ) : R) * (((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R)) := by ring
          _ = ((-qTildeHalf : Rˣ) : R) * ψ (j, k - 1) := by rw [h1, mul_one]
          _ = (((-qTildeHalf : Rˣ) : R) * ψ (j, k - 1)) *
                (((qTildeHalf ^ 2 : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R) *
                  (((qTildeHalf ^ 2) ^ (k - 1) : Rˣ) : R))) := by rw [h2, mul_one]
          _ = ((qTildeHalf ^ 2 : Rˣ) : R) *
                (((-qTildeHalf : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R) *
                  ((((qTildeHalf ^ 2) ^ (k - 1) : Rˣ) : R) * ψ (j, k - 1)))) := by ring
      comm_zpp_z := by
        ext ψ ⟨j, k⟩
        change ((-qTildeHalf : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R) * ψ (j, k - 1 + 1)) =
          ((qTildeHalf ^ 2 : Rˣ) : R) *
            (((-qTildeHalf : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) * ψ (j, k + 1 - 1)))
        rw [sub_add_cancel, add_sub_cancel_right]
        have hpow : ((qTildeHalf ^ 2 : Rˣ) : R) * (((qTildeHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) =
            (((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R) := by
          have hu : (qTildeHalf ^ 2) * (qTildeHalf ^ 2) ^ (-(k + 1)) = (qTildeHalf ^ 2) ^ (-k) := by
            rw [← zpow_one_add]
            have hexp : 1 + -(k + 1) = -k := by ring
            rw [hexp]
          exact_mod_cast hu
        calc ((-qTildeHalf : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-k) : Rˣ) : R) * ψ (j, k))
            = ((-qTildeHalf : Rˣ) : R) *
                ((((qTildeHalf ^ 2 : Rˣ) : R) * (((qTildeHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R)) * ψ (j, k)) := by
                  rw [hpow]
          _ = ((qTildeHalf ^ 2 : Rˣ) : R) *
                (((-qTildeHalf : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) * ψ (j, k))) := by ring
      prod_cyclic := by
        ext ψ ⟨j, k⟩
        change (((qTildeHalf ^ 2) ^ (k + 1) : Rˣ) : R) *
            (((-qTildeHalf : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) * ψ (j, k + 1 - 1))) =
          -((qTildeHalf : R) * ψ (j, k))
        rw [add_sub_cancel_right, Units.val_neg]
        have h1 : (((qTildeHalf ^ 2) ^ (k + 1) : Rˣ) : R) * (((qTildeHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) = 1 := by
          have hu : (qTildeHalf ^ 2) ^ (k + 1) * (qTildeHalf ^ 2) ^ (-(k + 1)) = 1 := by
            rw [← zpow_add, add_neg_cancel, zpow_zero]
          rw [← Units.val_mul, hu, Units.val_one]
        calc (((qTildeHalf ^ 2) ^ (k + 1) : Rˣ) : R) *
              (-(qTildeHalf : R) * ((((qTildeHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) * ψ (j, k)))
            = ((((qTildeHalf ^ 2) ^ (k + 1) : Rˣ) : R) * (((qTildeHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R)) *
                (-((qTildeHalf : R) * ψ (j, k))) := by ring
          _ = -((qTildeHalf : R) * ψ (j, k)) := by rw [h1, one_mul] }
  cross_comm_z_tz := by ext ψ ⟨j, k⟩; rfl
  cross_comm_z_tzp := by ext ψ ⟨j, k⟩; rfl
  cross_comm_zp_tz := by ext ψ ⟨j, k⟩; rfl
  cross_comm_zp_tzp := by
    ext ψ ⟨j, k⟩
    change (((qHalf ^ 2) ^ j : Rˣ) : R) * ((((qTildeHalf ^ 2) ^ k : Rˣ) : R) * ψ (j, k)) =
      (((qTildeHalf ^ 2) ^ k : Rˣ) : R) * ((((qHalf ^ 2) ^ j : Rˣ) : R) * ψ (j, k))
    ring

/-- Non-emptiness certificate for `ModularDoubleQWeylTetrahedron`. -/
theorem modularDoubleQWeyl_nonempty (R : Type*) [CommRing R] (qHalf qTildeHalf : Rˣ) :
    Nonempty (ModularDoubleQWeylTetrahedron R (Module.End R ((ℤ × ℤ) → R)) qHalf qTildeHalf) :=
  ⟨standardBishiftModularDouble R qHalf qTildeHalf⟩

/-- Division-free cleared quadratic Casimir of `U_q(𝔰𝔩₂)` in an `R`-algebra `B`:
`C_q = (q - q⁻¹)² F E + q K + q⁻¹ K⁻¹` (requiring zero division by `q - q⁻¹`). -/
def clearedUqCasimir {R : Type*} [CommRing R] {B : Type*} [Ring B] [Algebra R B]
    (q : Rˣ) (E F : B) (K : Bˣ) : B :=
  (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2) • (F * E) +
    (q : R) • (K : B) + ((q⁻¹ : Rˣ) : R) • (↑K⁻¹ : B)

/-- Helper: if `x, y : B` commute in an `R`-algebra `B`, then `(r • x) * (s • y) = (s • y) * (r • x)`. -/
private theorem smul_mul_smul_comm_of_comm {R : Type*} [CommRing R]
    {B : Type*} [Ring B] [Algebra R B] (r s : R) {x y : B} (hxy : x * y = y * x) :
    (r • x) * (s • y) = (s • y) * (r • x) := by
  rw [Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul, hxy,
    Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul, mul_comm r s]

/-- **Cleared `U_q(𝔰𝔩₂) ⊗ U_{q̃}(𝔰𝔩₂)` Modular-Double Casimir Commutativity (`[C_q, C_{q̃}] = 0`):**
Over any `[CommRing R]`, whenever the `U_q(𝔰𝔩₂)` generators `(E, F, K)` commute elementwise with
the dual `U_{q̃}(𝔰𝔩₂)` generators `(Et, Ft, Kt)`, their cleared quadratic Casimirs commute
identically: `C_q * C_{q̃} = C_{q̃} * C_q`. -/
theorem cleared_modular_double_casimir_comm {R : Type*} [CommRing R]
    {B : Type*} [Ring B] [Algebra R B] (q qt : Rˣ)
    (E F Et Ft : B) (K Kt : Bˣ)
    (hE_Et : E * Et = Et * E) (hE_Ft : E * Ft = Ft * E) (hE_Kt : (Kt : B) * E = E * Kt)
    (hF_Et : F * Et = Et * F) (hF_Ft : F * Ft = Ft * F) (hF_Kt : (Kt : B) * F = F * Kt)
    (hK_Et : (K : B) * Et = Et * K) (hK_Ft : (K : B) * Ft = Ft * K)
    (hK_Kt : (K : B) * Kt = (Kt : B) * K) :
    clearedUqCasimir q E F K * clearedUqCasimir qt Et Ft Kt =
      clearedUqCasimir qt Et Ft Kt * clearedUqCasimir q E F K := by
  have inv_comm := @ModularDoubleQWeylTetrahedron.unit_inv_comm B _
  have hKi_Et : (↑K⁻¹ : B) * Et = Et * ↑K⁻¹ := inv_comm hK_Et
  have hKi_Ft : (↑K⁻¹ : B) * Ft = Ft * ↑K⁻¹ := inv_comm hK_Ft
  have hKi_Kt : (↑K⁻¹ : B) * Kt = (Kt : B) * ↑K⁻¹ := inv_comm hK_Kt
  have hKti_E : (↑Kt⁻¹ : B) * E = E * ↑Kt⁻¹ := inv_comm hE_Kt
  have hKti_F : (↑Kt⁻¹ : B) * F = F * ↑Kt⁻¹ := inv_comm hF_Kt
  have hKti_K : (↑Kt⁻¹ : B) * K = (K : B) * ↑Kt⁻¹ := inv_comm hK_Kt.symm
  have hKti_Ki : (↑Kt⁻¹ : B) * ↑K⁻¹ = (↑K⁻¹ : B) * ↑Kt⁻¹ := inv_comm hKi_Kt.symm
  have hFE_FtEt : (F * E) * (Ft * Et) = (Ft * Et) * (F * E) := by
    calc (F * E) * (Ft * Et)
        = F * (E * Ft) * Et := by simp only [mul_assoc]
      _ = (F * Ft) * (E * Et) := by rw [hE_Ft]; simp only [mul_assoc]
      _ = Ft * (F * Et) * E := by rw [hF_Ft, hE_Et]; simp only [mul_assoc]
      _ = (Ft * Et) * (F * E) := by rw [hF_Et]; simp only [mul_assoc]
  have hFE_Kt : (F * E) * (Kt : B) = (Kt : B) * (F * E) := by
    rw [mul_assoc, hE_Kt.symm, ← mul_assoc, hF_Kt.symm, mul_assoc]
  have hFE_Kti : (F * E) * (↑Kt⁻¹ : B) = (↑Kt⁻¹ : B) * (F * E) := by
    rw [mul_assoc, hKti_E.symm, ← mul_assoc, hKti_F.symm, mul_assoc]
  have hK_FtEt : (K : B) * (Ft * Et) = (Ft * Et) * (K : B) := by
    rw [← mul_assoc, hK_Ft, mul_assoc, hK_Et, ← mul_assoc]
  have hKi_FtEt : (↑K⁻¹ : B) * (Ft * Et) = (Ft * Et) * (↑K⁻¹ : B) := by
    rw [← mul_assoc, hKi_Ft, mul_assoc, hKi_Et, ← mul_assoc]
  unfold clearedUqCasimir
  simp only [add_mul, mul_add]
  rw [smul_mul_smul_comm_of_comm _ _ hFE_FtEt,
    smul_mul_smul_comm_of_comm _ _ hFE_Kt,
    smul_mul_smul_comm_of_comm _ _ hFE_Kti,
    smul_mul_smul_comm_of_comm _ _ hK_FtEt,
    smul_mul_smul_comm_of_comm _ _ hK_Kt,
    smul_mul_smul_comm_of_comm _ _ hKti_K.symm,
    smul_mul_smul_comm_of_comm _ _ hKi_FtEt,
    smul_mul_smul_comm_of_comm _ _ hKi_Kt,
    smul_mul_smul_comm_of_comm _ _ hKti_Ki.symm]
  abel

end FaddeevModularDouble

/-! ## §4. Hitchin Split Higgs Bundles, Goldman `13 = 7 + 6` Strata, Shatz Jump, & Verlinde `136` -/

section HitchinMilnorWoodAndVerlinde

/-- **Semistable Split `SL(2, ℂ)` Higgs Bundle Degree Datum (`E = L ⊕ L⁻¹`, `Φ = [[0, β], [γ, 0]]`)**
on a smooth projective curve of genus `g ≥ 2`:
- `d = deg L : ℤ` gives topological Euler number `e = 2 d` of the associated real `PSL(2, ℝ)` bundle;
- `β ≠ 0 ⟹ deg(K ⊗ L²) = 2g - 2 + 2d ≥ 0`;
- `γ ≠ 0 ⟹ deg(K ⊗ L⁻²) = 2g - 2 - 2d ≥ 0`;
- Hitchin slope semistability: `L` (`Φ`-invariant iff `γ = 0`) requires `deg L ≤ 0`, and `L⁻¹`
  (`Φ`-invariant iff `β = 0`) requires `deg(L⁻¹) = -d ≤ 0`. -/
structure SplitHiggsBundleDatum (g : ℕ) where
  hg : 2 ≤ g
  /-- Line-subbundle degree `d = deg L ∈ ℤ`. -/
  d : ℤ
  /-- Non-vanishing indicators of the Higgs components `β ∈ H⁰(K ⊗ L²)` and `γ ∈ H⁰(K ⊗ L⁻²)`. -/
  betaNonzero : Bool
  gammaNonzero : Bool
  /-- Effective divisor bound when `β ≠ 0`. -/
  holo_beta : betaNonzero = true → 0 ≤ (2 * (g : ℤ) - 2) + 2 * d
  /-- Effective divisor bound when `γ ≠ 0`. -/
  holo_gamma : gammaNonzero = true → 0 ≤ (2 * (g : ℤ) - 2) - 2 * d
  /-- Hitchin semistability against `L` (`γ = 0` makes `L` a `Φ`-invariant subbundle). -/
  semistable_L : gammaNonzero = false → d ≤ 0
  /-- Hitchin semistability against `L⁻¹` (`β = 0` makes `L⁻¹` a `Φ`-invariant subbundle). -/
  semistable_Linv : betaNonzero = false → -d ≤ 0

/-- Euler number `e = 2 d` of the `PSL(2, ℝ)` flat bundle corresponding to `E = L ⊕ L⁻¹`. -/
def SplitHiggsBundleDatum.eulerNumber {g : ℕ} (H : SplitHiggsBundleDatum g) : ℤ :=
  2 * H.d

/-- **Algebraic Milnor–Wood Inequality on Split Higgs Bundles (`algebraic_milnor_wood_splitHiggs`):**
Every semistable split `SL(2, ℂ)` Higgs bundle on a curve of genus `g ≥ 2` satisfies
`-(2g - 2) ≤ 2 d ≤ 2g - 2` (`|e| ≤ 2g - 2`, hence `|d| ≤ g - 1`). -/
theorem algebraic_milnor_wood_splitHiggs {g : ℕ} (H : SplitHiggsBundleDatum g) :
    -(2 * (g : ℤ) - 2) ≤ H.eulerNumber ∧
    H.eulerNumber ≤ 2 * (g : ℤ) - 2 ∧
    -(g : ℤ) + 1 ≤ H.d ∧
    H.d ≤ (g : ℤ) - 1 := by
  unfold SplitHiggsBundleDatum.eulerNumber
  have hupper : 2 * H.d ≤ 2 * (g : ℤ) - 2 := by
    cases hγ : H.gammaNonzero
    · have hd0 : H.d ≤ 0 := H.semistable_L hγ
      have hg2 : (2 : ℤ) ≤ (g : ℤ) := Nat.ofNat_le_cast.mpr H.hg
      linarith
    · have hdeg := H.holo_gamma hγ
      linarith
  have hlower : -(2 * (g : ℤ) - 2) ≤ 2 * H.d := by
    cases hβ : H.betaNonzero
    · have hd0 : -H.d ≤ 0 := H.semistable_Linv hβ
      have hg2 : (2 : ℤ) ≤ (g : ℤ) := Nat.ofNat_le_cast.mpr H.hg
      linarith
    · have hdeg := H.holo_beta hβ
      linarith
  refine ⟨hlower, hupper, by linarith, by linarith⟩

/-- Constructive Hitchin / Teichmüller Fuchsian section witness `E = K^{1/2} ⊕ K^{-1/2}` (`d = g - 1`,
`γ = 1 ≠ 0`, `β = q₂`), saturating `eulerNumber = 2g - 2` (`= 6` at `g = 4`). -/
def hitchinFuchsianDatum (g : ℕ) (hg : 2 ≤ g) : SplitHiggsBundleDatum g where
  hg := hg
  d := (g : ℤ) - 1
  betaNonzero := false
  gammaNonzero := true
  holo_beta := fun h => by cases h
  holo_gamma := fun _ => by linarith
  semistable_L := fun h => by cases h
  semistable_Linv := fun _ => by
    have : (2 : ℤ) ≤ (g : ℤ) := Nat.ofNat_le_cast.mpr hg
    linarith

/-- Extremal saturation at Bring genus `g = 4`: `d = 3`, `eulerNumber = 6 = 2g - 2`, and Harder–Narasimhan
Shatz jump `(0, 0) → (3, -3)` of underlying vector-bundle splitting type `(deg L, deg L⁻¹)`. -/
theorem bring_fuchsian_saturation_and_shatz_jump :
    (hitchinFuchsianDatum 4 (by decide)).d = 3 ∧
    (hitchinFuchsianDatum 4 (by decide)).eulerNumber = 6 ∧
    ((hitchinFuchsianDatum 4 (by decide)).d, -(hitchinFuchsianDatum 4 (by decide)).d) = (3, -3) ∧
    (0 : ℤ) < (hitchinFuchsianDatum 4 (by decide)).d ∧
    3 * 4 - 3 = 9 := by
  simp [hitchinFuchsianDatum, SplitHiggsBundleDatum.eulerNumber]

/-- All `4g - 3` integer Euler numbers `e ∈ [-(2g - 2), 2g - 2]` classifying Goldman's connected
components of `ℳ_flat(Σ_g, PSL(2, ℝ))`. -/
def goldmanEulerStrata (g : ℕ) : Finset ℤ :=
  Finset.Icc (-(2 * (g : ℤ) - 2)) (2 * (g : ℤ) - 2)

/-- Unobstructed even Goldman strata (`w₂ = e mod 2 = 0`, lifting to `SL(2, ℝ)` via spin bundles). -/
def goldmanEvenStrata (g : ℕ) : Finset ℤ :=
  (goldmanEulerStrata g).filter (fun e => e % 2 = 0)

/-- Obstructed odd Goldman strata (`w₂ = e mod 2 ≠ 0`, non-liftable to `SL(2, ℝ)`). -/
def goldmanOddStrata (g : ℕ) : Finset ℤ :=
  (goldmanEulerStrata g).filter (fun e => e % 2 ≠ 0)

/-- **Goldman `13 = 7 + 6` Component Decomposition at Bring Genus `g = 4`:**
`ℳ_flat(B, PSL(2, ℝ))` has `13` connected components (`e ∈ [-6, 6]`), partitioning disjointly into
`7` unobstructed even `w₂ = 0` strata (`{-6, -4, -2, 0, 2, 4, 6}`, including the two extremal
Fuchsian Teichmüller components `e = ±6`) and `6` obstructed odd `w₂ = 1` strata. -/
theorem goldman_strata_partition_g4 :
    (goldmanEulerStrata 4).card = 13 ∧
    (goldmanEvenStrata 4).card = 7 ∧
    (goldmanOddStrata 4).card = 6 ∧
    Disjoint (goldmanEvenStrata 4) (goldmanOddStrata 4) ∧
    goldmanEvenStrata 4 ∪ goldmanOddStrata 4 = goldmanEulerStrata 4 ∧
    (6 : ℤ) ∈ goldmanEvenStrata 4 ∧
    (-6 : ℤ) ∈ goldmanEvenStrata 4 := by
  decide

/-- Number of even theta characteristics (spin bundles `K^{1/2}` with `h⁰(K^{1/2}) ≡ 0 mod 2`):
`2^{g - 1} (2^g + 1)`. -/
def evenSpinCount (g : ℕ) : ℕ := 2 ^ (g - 1) * (2 ^ g + 1)

/-- Number of odd theta characteristics (`h⁰(K^{1/2}) ≡ 1 mod 2`): `2^{g - 1} (2^g - 1)`. -/
def oddSpinCount (g : ℕ) : ℕ := 2 ^ (g - 1) * (2 ^ g - 1)

/-- `SU(2)_1` Verlinde conformal-block dimension `2^g`. -/
def verlindeSU2K1 (g : ℕ) : ℕ := 2 ^ g

/-- `SU(2)_2` Verlinde conformal-block dimension `2^{g - 1} (2^g + 1)` (= `evenSpinCount g`). -/
def verlindeSU2K2 (g : ℕ) : ℕ := evenSpinCount g

/-- Integer Fibonacci–Lucas sequence `L₅(m) = ((5 + √5)/2)^m + ((5 - √5)/2)^m` governing `SU(2)_3`
Verlinde dimensions (`L₅(0) = 2`, `L₅(1) = 5`, `L₅(m + 2) = 5 L₅(m + 1) - 5 L₅(m)`). -/
def lucasFive : ℕ → ℕ
  | 0 => 2
  | 1 => 5
  | m + 2 => 5 * lucasFive (m + 1) - 5 * lucasFive m

/-- `SU(2)_3` Verlinde conformal-block dimension `2^g · L₅(g - 1)`. -/
def verlindeSU2K3 (g : ℕ) : ℕ := 2 ^ g * lucasFive (g - 1)

/-- `SU(2)_4` Verlinde conformal-block dimension `2 · 12^{g - 1} + 2 · 4^{g - 1} + 3^{g - 1}`. -/
def verlindeSU2K4 (g : ℕ) : ℕ := 2 * 12 ^ (g - 1) + 2 * 4 ^ (g - 1) + 3 ^ (g - 1)

/-- **Bring Genus-`4` Spin-Structure & `SU(2)_k` Verlinde Certificate (`16, 136, 800, 3611`):**
At `g = 4`:
1. `evenSpinCount 4 = 136` (`k = 2` Verlinde / Hitchin Teichmüller `H¹(B, ℤ/2ℤ)` spin-lift count),
   `oddSpinCount 4 = 120 = |S₅|`, and `evenSpinCount 4 + oddSpinCount 4 = 256 = 2^{2·4}`.
2. `SU(2)_k` Verlinde dimensions for `k = 1, 2, 3, 4` are `(16, 136, 800, 3611)`. -/
theorem bring_spin_and_verlinde_counts :
    evenSpinCount 4 = 136 ∧
    oddSpinCount 4 = 120 ∧
    evenSpinCount 4 + oddSpinCount 4 = 2 ^ (2 * 4) ∧
    verlindeSU2K1 4 = 16 ∧
    verlindeSU2K2 4 = 136 ∧
    verlindeSU2K3 4 = 800 ∧
    verlindeSU2K4 4 = 3611 := by
  decide

/-- **The spin counts are Arf-invariant counts.** For `g ≥ 1`, `evenSpinCount g` and `oddSpinCount g`
are the numbers of quadratic refinements of the standard symplectic form on `F₂^{2g}` with Arf
invariant `0` and `1` (`QOU.BringsSurface.ThetaArfCount`, by the product decomposition into `g`
hyperbolic planes). At `g = 4` these are `136` and `120` refinements of the form on `F₂⁸`. -/
theorem spinCounts_eq_arf_counts (g : ℕ) (hg : 1 ≤ g) :
    Nat.card {q : ThetaArfCount.V g → ZMod 2 //
        ThetaArfCount.IsRefinement q ∧ ThetaArfCount.arf q = 0} = evenSpinCount g ∧
      Nat.card {q : ThetaArfCount.V g → ZMod 2 //
        ThetaArfCount.IsRefinement q ∧ ThetaArfCount.arf q = 1} = oddSpinCount g :=
  ThetaArfCount.card_arf_refinements_closed g hg

end HitchinMilnorWoodAndVerlinde


/-! ## The statement of `prop:complexified-cartan-modular-double-hitchin`

What the block states after the result-completeness drain (2026-12-11): items 1 and 3 in full,
the `A₅` obstruction of item 2, and the algebraic Milnor–Wood bound with the Fuchsian datum and
the parity count of item 4. The unit-tangent homology `BringUnitTangentH1` above is a model type,
not a computation, and the Verlinde identification is a definition; both are in
`rem:complexified-cartan-hitchin-context`, not here. -/

section Statement

open ModularDoubleQWeylTetrahedron in
/-- **`prop:complexified-cartan-modular-double-hitchin`, as stated.** -/
theorem complexified_cartan_statement :
    -- (1) the Cartan torus and the polar split
    (∀ {R : Type} [CommRing R] (z w : Rˣ), (cartanDiag z).det = 1 ∧
      cartanDiag z * cartanDiag w = cartanDiag (z * w) ∧
      (cartanDiag z).trace = (z : R) + ((z⁻¹ : Rˣ) : R) ∧
      cartanAdjoint z (sl2E (R := R)) = ((z : R) ^ 2) • sl2E ∧
      cartanAdjoint z (sl2F (R := R)) = (((z⁻¹ : Rˣ) : R) ^ 2) • sl2F ∧
      cartanAdjoint z (sl2H (R := R)) = (1 : R) • sl2H)
    ∧ (∀ {R : Type} [CommRing R] (L : LoxodromicPolarSplit R),
      cartanDiag L.z = cartanDiag L.r * cartanDiag L.u ∧
      cartanDiag L.r * cartanDiag L.u = cartanDiag L.u * cartanDiag L.r ∧
      L.bar L.z = L.r * L.u⁻¹ ∧ L.z * L.bar L.z = L.r ^ 2 ∧ L.z * (L.bar L.z)⁻¹ = L.u ^ 2)
    -- (2) no surjection of the (2,4,5) triangle group onto A₅
    ∧ (∀ φ : VonDyck245Hom (alternatingGroup (Fin 5)), φ.imageSubgroup ≠ ⊤)
    -- (3) the modular double
    ∧ (∀ {R : Type} [CommRing R] {A : Type} [Ring A] [Algebra R A] {qHalf qTildeHalf : Rˣ}
        (M : ModularDoubleQWeylTetrahedron R A qHalf qTildeHalf),
        ((M.zpp : A) * M.dual.z = (M.dual.z : A) * M.zpp ∧
          (M.zpp : A) * M.dual.zp = (M.dual.zp : A) * M.zpp ∧
          (M.z : A) * M.dual.zpp = (M.dual.zpp : A) * M.z ∧
          (M.zp : A) * M.dual.zpp = (M.dual.zpp : A) * M.zp ∧
          (M.zpp : A) * M.dual.zpp = (M.dual.zpp : A) * M.zpp) ∧
        M.toQWeylTetrahedron.ahatOp * M.dual.ahatOp =
          M.dual.ahatOp * M.toQWeylTetrahedron.ahatOp ∧
        M.swap.swap = M)
    ∧ (∀ {R : Type} [CommRing R] (qHalf qTildeHalf : Rˣ),
        Nonempty (ModularDoubleQWeylTetrahedron R (Module.End R ((ℤ × ℤ) → R)) qHalf qTildeHalf))
    ∧ (∀ {R : Type} [CommRing R] {B : Type} [Ring B] [Algebra R B] (q qt : Rˣ)
        (E F Et Ft : B) (K Kt : Bˣ),
        E * Et = Et * E → E * Ft = Ft * E → (Kt : B) * E = E * Kt →
        F * Et = Et * F → F * Ft = Ft * F → (Kt : B) * F = F * Kt →
        (K : B) * Et = Et * K → (K : B) * Ft = Ft * K → (K : B) * Kt = (Kt : B) * K →
        clearedUqCasimir q E F K * clearedUqCasimir qt Et Ft Kt =
          clearedUqCasimir qt Et Ft Kt * clearedUqCasimir q E F K)
    -- (4) algebraic Milnor–Wood, the Fuchsian datum, the parity count
    ∧ (∀ {g : ℕ} (H : SplitHiggsBundleDatum g),
        -(2 * (g : ℤ) - 2) ≤ H.eulerNumber ∧ H.eulerNumber ≤ 2 * (g : ℤ) - 2)
    ∧ ((hitchinFuchsianDatum 4 (by decide)).d = 3 ∧
        (hitchinFuchsianDatum 4 (by decide)).eulerNumber = 6)
    ∧ ((goldmanEulerStrata 4).card = 13 ∧ (goldmanEvenStrata 4).card = 7 ∧
        (goldmanOddStrata 4).card = 6)
    ∧ (evenSpinCount 4 = 136 ∧ oddSpinCount 4 = 120)
    -- (4, theta count) the parity counts as Arf-invariant counts on `F₂^{2g}`
    ∧ (∀ g : ℕ, 1 ≤ g →
        Nat.card {q : ThetaArfCount.V g → ZMod 2 //
            ThetaArfCount.IsRefinement q ∧ ThetaArfCount.arf q = 0} = evenSpinCount g ∧
          Nat.card {q : ThetaArfCount.V g → ZMod 2 //
            ThetaArfCount.IsRefinement q ∧ ThetaArfCount.arf q = 1} = oddSpinCount g) := by
  refine ⟨fun z w => ⟨cartanDiag_det z, cartanDiag_mul z w, cartanDiag_trace z,
      cartanAdjoint_root_scaling z⟩,
    fun L => L.polar_identities, no_vonDyck245_surjection_to_A5,
    fun M => ⟨M.cross_comm_zpp, M.ahatOp_comm_dual_ahatOp, M.swap_swap⟩,
    fun qHalf qTildeHalf => modularDoubleQWeyl_nonempty _ qHalf qTildeHalf,
    fun q qt E F Et Ft K Kt h1 h2 h3 h4 h5 h6 h7 h8 h9 =>
      cleared_modular_double_casimir_comm q qt E F Et Ft K Kt h1 h2 h3 h4 h5 h6 h7 h8 h9,
    fun H => ⟨(algebraic_milnor_wood_splitHiggs H).1, (algebraic_milnor_wood_splitHiggs H).2.1⟩,
    ⟨bring_fuchsian_saturation_and_shatz_jump.1, bring_fuchsian_saturation_and_shatz_jump.2.1⟩,
    ⟨goldman_strata_partition_g4.1, goldman_strata_partition_g4.2.1,
      goldman_strata_partition_g4.2.2.1⟩, ⟨by decide, by decide⟩, spinCounts_eq_arf_counts⟩

end Statement

end QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge
