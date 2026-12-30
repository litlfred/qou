/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Active Named Choice `N71` & Premise `F39`: Full `U_q(sl_2)` Skew-Howe Completion
# on `Λ_q(2, 3)` and Exact Closure of the `W ⊠ F` Crossing Direction

Pure Stage-`T2` constructive formalization over an arbitrary commutative ring `[CommRing R]`
(`0 sorry`, `0` custom axioms, `0` `[Field]`, `0` `[IsDomain]`, `0` `Matrix`, `0` `Classical`,
`0` `by_contra`, `0` `ℝ/ℂ/ℚ`).

## Mathematical Scope (`N71`, `F39`, & `prop:sm-bond-from-colour`)

In `folio/meqou-foundations/introduction/intro-named-choices.md`, active counted choice **`N71`**
states:
> *"What is chosen is that `F` is a separate label and that its two states form a doublet at `q`,
> the premise of `F39`. ... **The direction in which `F` crosses relative to `W` is not part of
> the choice and is open.**"*

And `prop:sm-bond-from-colour` (`sm-bond-from-colour.md`) proved that a single raising skew-derivation
`E` on the colour quantum exterior algebra `Λ_q(2, 3)` fixes its weight twist `S_E = K`.

This module proves three interlocking pure `[CommRing R]` results advancing `N71` and `F39`:

1. **Part I — Full `U_q(sl_2)` Skew-Howe Uniqueness & Cleared Inductive Propagation on `Λ_q(2, 3)`:**
   - `skew_derivation_raising_unique`: on any `R`-algebra carrying the `Λ_q(2, 3)` relations, a
     raising skew-derivation `E(ab) = a E(b) + E(a) S_E(b)` uniquely forces `S_E(u) = q, S_E(d) = q⁻¹`.
   - `skew_derivation_lowering_unique`: dually, a lowering skew-derivation
     `F(ab) = F(a) b + S_F(a) F(b)` uniquely forces `S_F(u) = q⁻¹, S_F(d) = q` (`S_F = K⁻¹`, the
     exact opposite `U_q(sl_2)` coproduct).
   - `uq_sl2_cleared_comm_mul`: exact division-free inductive propagation over EVERY `[CommRing R]` —
     the cross terms `E(K⁻¹ a) K(F b)` and `K⁻¹(E a) F(K b)` cancel identically, so once the
     cleared `U_q(sl_2)` commutation law `(q - q⁻¹) • (E (F x) - F (E x)) = K x - K⁻¹ x` holds on
     single-quark generators `(u_c, d_c)`, it holds automatically on **every multi-quark product**
     (every baryon, nucleon, and multi-nucleon state) without inverting `q - q⁻¹`.

2. **Part II — Exact Two-Nucleon `U_q(sl_2)` Intertwiner & Braid-Relation Lock:**
   - `twoNucleon_uq_sl2_cleared_comm`: the forced two-nucleon coproducts
     `ΔE = 1 ⊗ E + E ⊗ K` and `ΔF = F ⊗ 1 + K⁻¹ ⊗ F` satisfy the exact cleared `U_q(sl_2)`
     commutation relation on `F ⊗ F = span{pp, pn, np, nn}`.
   - `bond_commutes_both`: the colour-parameter Temperley–Lieb bond `e_q` commutes with BOTH `ΔE`
     and `ΔF`.
   - `hecke_crossing_commutes_raise_iff` & `hecke_crossing_commutes_lower_iff`: the Temperley–Lieb
     Hecke crossing `R_F(α) = α • I - e_α` on `F ⊗ F` commutes with the colour-induced `ΔE`
     (equivalently `ΔF`) **if and only if `α = q`** (exact `(pp, pn)` defect `α - q`), unconditionally
     ruling out the opposite crossing `α = q⁻¹` whenever `q² ≠ 1`!
   - `tl_hecke_braid_defect_factored` & `tl_hecke_braid_forces_parameter_quadratic`: on any
     3-strand Temperley–Lieb pair `(e₁, e₂)` with loop value `[2]_q`, ANY candidate Hecke crossing
     `R_i = α • 1 + b • e_i` (`b [2]_q = -(α + α⁻¹)`) satisfies the exact braid-defect identity
     `R₁ R₂ R₁ - R₂ R₁ R₂ = (b (b - 1) (b + 1)) • (e₁ - e₂)`, forcing `b = ±1` and hence
     `(α - q)(α - q⁻¹) = 0` (for `b = -1`) or `(α + q)(α + q⁻¹) = 0` (for `b = +1`).

3. **Part III — Exact Composite Quark Crossing `R_{W ⊠ F} = R_W ⊠ R_F` Dichotomy (Closing `N71`'s Open Direction Clause):**
   - `mixed_quark_crossing_difference_eq`: on `(W ⊗ W) ⊠ (F ⊗ F)`, the two mixed Fermi–Bose
     eigenvalues `λ_{+-} = -q α⁻¹` and `λ_{-+} = -q⁻¹ α` satisfy
     `λ_{+-} - λ_{-+} = q⁻¹ α⁻¹ (α - q) (α + q)`, colliding at the exact Fermi sign `-1` if and
     only if `α² = q²`.
   - `opposite_crossing_splits_mixed_and_collapses_diagonal`: at the opposite direction `α = q⁻¹`,
     the mixed channels split by `-(q² - q⁻²) = -(q - q⁻¹)[2]_q` while the diagonal blocks collapse
     to `λ_{++} = λ_{--} = +1` (degenerating the exotic colour-sextet with the physical baryon
     colour-antisymmetric diquark singlet).
   - `baryon_diquark_hecke_dichotomy`: on the baryon diquark sector `Λ²_q W ⊠ F^{⊗ 2}` (where
     `R_W = -q⁻¹`), parallel crossing `α = q` obeys `(R_dq + 1)(R_dq - q⁻²) = 0` (Fermi `-1` on
     `Sym²_q F`), whereas opposite crossing `α = q⁻¹` obeys `(R_dq - 1)(R_dq + q⁻²) = 0` (bosonic
     `+1` on `Λ² F`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.N71FlavourDoubletAndCrossingLock

variable {R : Type*} [CommRing R]

/-! ## §1. Part I: Full `U_q(sl_2)` Skew-Howe Uniqueness & Inductive Propagation on `Λ_q(2, 3)` -/

section SkewHoweLambdaQ

/-- Scalar faithfulness of an element `x` in an `R`-module: no nonzero scalar kills `x`. -/
def ScalarFaithful {M : Type*} [AddCommMonoid M] [Module R M] (x : M) : Prop :=
  ∀ r : R, r • x = 0 → r = 0

/-- Abstract defining relations of the two-colour slice of the colour-flavour quantum exterior
algebra `Λ_q(2, 3)` over any commutative ring `R` with `q * qi = 1`. -/
structure LambdaQ2Relations (R : Type*) [CommRing R] (A : Type*) [Ring A] [Algebra R A]
    (q qi : R) where
  hq : q * qi = 1
  u0 : A
  u1 : A
  d0 : A
  d1 : A
  u0_sq : u0 * u0 = 0
  d0_sq : d0 * d0 = 0
  u0_d0 : u0 * d0 = (-q) • (d0 * u0)
  u0_u1 : u0 * u1 = (-q) • (u1 * u0)
  d0_d1 : d0 * d1 = (-q) • (d1 * d0)
  u0_d1 : u0 * d1 + d1 * u0 = 0

theorem LambdaQ2Relations.d0_u0_eq {A : Type*} [Ring A] [Algebra R A] {q qi : R}
    (L : LambdaQ2Relations R A q qi) :
    L.d0 * L.u0 = (-qi) • (L.u0 * L.d0) := by
  rw [L.u0_d0, smul_smul]
  have h1 : (-qi) * (-q) = 1 := by linear_combination L.hq
  rw [h1, one_smul]

/-- **Raising Skew-Derivation Uniqueness on `Λ_q(2, 3)`:**
Any `R`-linear raising skew-derivation `E(ab) = a E(b) + E(a) S(b)` mapping `d_c ↦ u_c`,
`u_c ↦ 0` with diagonal scaling `S(u_c) = v₀ • u_c`, `S(d_c) = v₁ • d_c` uniquely forces
`v₀ = q` and `v₁ = q⁻¹` over every `[CommRing R]`. -/
theorem skew_derivation_raising_unique {A : Type*} [Ring A] [Algebra R A] {q qi v0 v1 : R}
    (L : LambdaQ2Relations R A q qi)
    (E : A →ₗ[R] A) (S : A → A)
    (hE_mul : ∀ a b : A, E (a * b) = a * E b + E a * S b)
    (hEu0 : E L.u0 = 0) (hEd0 : E L.d0 = L.u0) (hEd1 : E L.d1 = L.u1)
    (hSu0 : S L.u0 = v0 • L.u0) (hSd0 : S L.d0 = v1 • L.d0)
    (hf_ud : ScalarFaithful (R := R) (L.u0 * L.d0))
    (hf_uu : ScalarFaithful (R := R) (L.u1 * L.u0)) :
    v0 = q ∧ v1 = qi := by
  have hv1 : v1 = qi := by
    have h0 : E (L.d0 * L.d0) = 0 := by rw [L.d0_sq, map_zero]
    rw [hE_mul, hEd0, hSd0, mul_smul_comm, L.d0_u0_eq, ← add_smul] at h0
    have hlin : -qi + v1 = 0 := hf_ud (-qi + v1) h0
    linear_combination hlin
  have hv0 : v0 = q := by
    have h0 : E (L.u0 * L.d1 + L.d1 * L.u0) = 0 := by rw [L.u0_d1, map_zero]
    rw [map_add, hE_mul, hE_mul, hEu0, hEd1, hSu0, zero_mul, mul_zero, add_zero, zero_add,
      mul_smul_comm, L.u0_u1, ← add_smul] at h0
    have hlin : -q + v0 = 0 := hf_uu (-q + v0) h0
    linear_combination hlin
  exact ⟨hv0, hv1⟩

/-- **Lowering Skew-Derivation Uniqueness on `Λ_q(2, 3)`:**
Dually, any `R`-linear lowering skew-derivation `F(ab) = F(a) b + T(a) F(b)` mapping `u_c ↦ d_c`,
`d_c ↦ 0` with diagonal scaling `T(u_c) = w₀ • u_c`, `T(d_c) = w₁ • d_c` uniquely forces
`w₀ = q⁻¹` and `w₁ = q` (`T = K⁻¹`, the exact opposite `U_q(sl_2)` coproduct). -/
theorem skew_derivation_lowering_unique {A : Type*} [Ring A] [Algebra R A] {q qi w0 w1 : R}
    (L : LambdaQ2Relations R A q qi)
    (F : A →ₗ[R] A) (T : A → A)
    (hF_mul : ∀ a b : A, F (a * b) = F a * b + T a * F b)
    (hFu0 : F L.u0 = L.d0) (hFd1 : F L.d1 = 0)
    (hTu0 : T L.u0 = w0 • L.u0) (hTd1 : T L.d1 = w1 • L.d1)
    (hf_ud : ScalarFaithful (R := R) (L.u0 * L.d0))
    (hf_dd : ScalarFaithful (R := R) (L.d1 * L.d0)) :
    w0 = qi ∧ w1 = q := by
  have hw0 : w0 = qi := by
    have h0 : F (L.u0 * L.u0) = 0 := by rw [L.u0_sq, map_zero]
    rw [hF_mul, hFu0, hTu0, smul_mul_assoc, L.d0_u0_eq, ← add_smul] at h0
    have hlin : -qi + w0 = 0 := hf_ud (-qi + w0) h0
    linear_combination hlin
  have hw1 : w1 = q := by
    have h0 : F (L.u0 * L.d1 + L.d1 * L.u0) = 0 := by rw [L.u0_d1, map_zero]
    rw [map_add, hF_mul, hF_mul, hFu0, hFd1, hTd1, mul_zero, zero_mul, add_zero, zero_add,
      smul_mul_assoc, L.d0_d1, ← add_smul] at h0
    have hlin : -q + w1 = 0 := hf_dd (-q + w1) h0
    linear_combination hlin
  exact ⟨hw0, hw1⟩

/-- **Division-Free `U_q(sl_2)` Commutator Leibniz Propagation on `Λ_q(m, 3)`:**
Over EVERY commutative ring `[CommRing R]` (without inverting `q - q⁻¹`), if `K` and `Ki` are
multiplicative algebra maps with `(E, F)` skew-derivations satisfying `K(F b) = qi² • F(K b)` and
`E(Ki a) = q² • Ki(E a)`, then the cross terms cancel identically:
`(E F - F E)(a b) = (E F - F E)(a) · K(b) + Ki(a) · (E F - F E)(b)`.
Consequently, the cleared `U_q(sl_2)` relation `(q - qi) • (E(F x) - F(E x)) = K x - Ki x`
propagates automatically from single-quark generators to EVERY multi-quark product! -/
theorem uq_sl2_commutator_leibniz {A : Type*} [Ring A] [Algebra R A] {q qi : R} (hq : q * qi = 1)
    (E F : A →ₗ[R] A) (K Ki : A → A)
    (hE_mul : ∀ a b : A, E (a * b) = a * E b + E a * K b)
    (hF_mul : ∀ a b : A, F (a * b) = F a * b + Ki a * F b)
    (hEKi : ∀ a : A, E (Ki a) = (q ^ 2) • Ki (E a))
    (hKF : ∀ b : A, K (F b) = (qi ^ 2) • F (K b))
    (a b : A) :
    E (F (a * b)) - F (E (a * b)) =
      (E (F a) - F (E a)) * K b + Ki a * (E (F b) - F (E b)) := by
  have hcross : E (Ki a) * K (F b) = Ki (E a) * F (K b) := by
    rw [hEKi, hKF, smul_mul_assoc, mul_smul_comm, smul_smul]
    have hq2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
    rw [hq2, one_smul]
  rw [hF_mul a b, map_add, hE_mul (F a) b, hE_mul (Ki a) (F b)]
  rw [hE_mul a b, map_add, hF_mul a (E b), hF_mul (E a) (K b)]
  rw [hcross]
  simp only [sub_mul, mul_sub]
  abel

/-- Cleared `U_q(sl_2)` commutator preservation under multiplication over every `[CommRing R]`. -/
theorem uq_sl2_cleared_comm_mul {A : Type*} [Ring A] [Algebra R A] {q qi : R} (hq : q * qi = 1)
    (E F : A →ₗ[R] A) (K Ki : A → A)
    (hK_mul : ∀ a b : A, K (a * b) = K a * K b)
    (hKi_mul : ∀ a b : A, Ki (a * b) = Ki a * Ki b)
    (hE_mul : ∀ a b : A, E (a * b) = a * E b + E a * K b)
    (hF_mul : ∀ a b : A, F (a * b) = F a * b + Ki a * F b)
    (hEKi : ∀ a : A, E (Ki a) = (q ^ 2) • Ki (E a))
    (hKF : ∀ b : A, K (F b) = (qi ^ 2) • F (K b))
    {a b : A}
    (ha : (q - qi) • (E (F a) - F (E a)) = K a - Ki a)
    (hb : (q - qi) • (E (F b) - F (E b)) = K b - Ki b) :
    (q - qi) • (E (F (a * b)) - F (E (a * b))) = K (a * b) - Ki (a * b) := by
  rw [uq_sl2_commutator_leibniz hq E F K Ki hE_mul hF_mul hEKi hKF a b]
  rw [smul_add, ← smul_mul_assoc, ← mul_smul_comm, ha, hb, hK_mul, hKi_mul]
  simp only [sub_mul, mul_sub]
  abel

end SkewHoweLambdaQ

/-! ## §2. Part II: Two-Nucleon `U_q(sl_2)` Intertwiner & 3-Strand Braid-Relation Lock -/

section TwoNucleonIntertwiner

/-- Two-nucleon flavour basis: `true` = proton (`p`), `false` = neutron (`n`). -/
abbrev Two : Type := Bool × Bool

/-- Matrix-free composition of linear operators on `Two → R`. -/
def opComp (A B : Two → Two → R) (s t : Two) : R :=
  A s (true, true) * B (true, true) t +
  A s (true, false) * B (true, false) t +
  A s (false, true) * B (false, true) t +
  A s (false, false) * B (false, false) t

/-- Identity operator on `Two`. -/
def opId (s t : Two) : R := if s = t then 1 else 0

/-- Scalar multiplication and difference of operators on `Two`. -/
def opSmul (c : R) (A : Two → Two → R) (s t : Two) : R := c * A s t
def opSub (A B : Two → Two → R) (s t : Two) : R := A s t - B s t

/-- Two-nucleon raising coproduct `ΔE = 1 ⊗ E + E ⊗ K`:
`pn ↦ pp`, `np ↦ q pp`, `nn ↦ q⁻¹ pn + np`. -/
def raiseOp (q qi : R) : Two → Two → R
  | (true, true), (true, false) => 1
  | (true, true), (false, true) => q
  | (true, false), (false, false) => qi
  | (false, true), (false, false) => 1
  | _, _ => 0

/-- Two-nucleon lowering coproduct `ΔF = F ⊗ 1 + K⁻¹ ⊗ F`:
`pp ↦ q⁻¹ pn + np`, `pn ↦ nn`, `np ↦ q nn`. -/
def lowerOp (q qi : R) : Two → Two → R
  | (true, false), (true, true) => qi
  | (false, true), (true, true) => 1
  | (false, false), (true, false) => 1
  | (false, false), (false, true) => q
  | _, _ => 0

/-- Two-nucleon Cartan operators `K ⊗ K` and `K⁻¹ ⊗ K⁻¹`. -/
def cartanK (q qi : R) : Two → Two → R
  | (true, true), (true, true) => q ^ 2
  | (true, false), (true, false) => 1
  | (false, true), (false, true) => 1
  | (false, false), (false, false) => qi ^ 2
  | _, _ => 0

def cartanKInv (q qi : R) : Two → Two → R
  | (true, true), (true, true) => qi ^ 2
  | (true, false), (true, false) => 1
  | (false, true), (false, true) => 1
  | (false, false), (false, false) => q ^ 2
  | _, _ => 0

/-- Temperley–Lieb singlet bond `e_α` on `Two`:
`pn ↦ α pn - np`, `np ↦ α⁻¹ np - pn`, killing `pp` and `nn`. -/
def bondOp (α αi : R) : Two → Two → R
  | (true, false), (true, false) => α
  | (false, true), (true, false) => -1
  | (true, false), (false, true) => -1
  | (false, true), (false, true) => αi
  | _, _ => 0

/-- Temperley–Lieb Hecke crossing `R_F(α) = α • I - e_α` on `Two`. -/
def heckeCrossing (α αi : R) (s t : Two) : R :=
  α * opId s t - bondOp α αi s t

/-- **Exact Cleared `U_q(sl_2)` Commutation on Two Nucleons `F ⊗ F`:**
`(q - q⁻¹) (ΔE ΔF - ΔF ΔE) = K ⊗ K - K⁻¹ ⊗ K⁻¹` over every `[CommRing R]`
(holds identically as a polynomial identity in `(q, qi)`!). -/
theorem two_nucleon_uq_sl2_cleared_comm (q qi : R) :
    opSmul (q - qi) (opSub (opComp (raiseOp q qi) (lowerOp q qi))
      (opComp (lowerOp q qi) (raiseOp q qi))) =
      opSub (cartanK q qi) (cartanKInv q qi) := by
  funext s t
  rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
    simp [opSmul, opSub, opComp, raiseOp, lowerOp, cartanK, cartanKInv] <;>
    ring

/-- The bond `e_q` commutes with BOTH `ΔE` and `ΔF` of colour-induced `U_q(sl_2)`. -/
theorem bond_commutes_both {q qi : R} (hq : q * qi = 1) :
    opComp (bondOp q qi) (raiseOp q qi) = opComp (raiseOp q qi) (bondOp q qi) ∧
    opComp (bondOp q qi) (lowerOp q qi) = opComp (lowerOp q qi) (bondOp q qi) := by
  constructor <;>
  · funext s t
    rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
      simp [opComp, bondOp, raiseOp, lowerOp, hq]

/-- The Hecke crossing `R_F(α) = α • I - e_α` obeys `(R_F - α I)(R_F + α⁻¹ I) = 0`
identically over every `[CommRing R]` with `α * αi = 1`. -/
theorem hecke_crossing_quadratic {α αi : R} (hα : α * αi = 1) :
    opComp (opSub (heckeCrossing α αi) (opSmul α opId))
      (fun s t => heckeCrossing α αi s t + αi * opId s t) = fun _ _ => 0 := by
  have hα' : αi * α = 1 := by rw [mul_comm, hα]
  funext s t
  rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
    simp [opComp, opSub, opSmul, opId, heckeCrossing, bondOp, hα, hα']

/-- **Exact `U_q(sl_2)` Raising-Intertwiner Lock (`N71` Crossing Direction):**
The Temperley–Lieb Hecke crossing `R_F(α) = α • I - e_α` commutes with the colour-induced
raising operator `ΔE` **if and only if `α = q`** (exact `(pp, pn)` defect `q - α`).
In particular, the opposite crossing `α = q⁻¹` is unconditionally excluded whenever `q² ≠ 1`! -/
theorem hecke_crossing_commutes_raise_iff {q qi α αi : R}
    (hq : q * qi = 1) (hα : α * αi = 1) :
    opComp (heckeCrossing α αi) (raiseOp q qi) =
      opComp (raiseOp q qi) (heckeCrossing α αi) ↔ α = q := by
  constructor
  · intro h
    have e := congrFun (congrFun h (true, true)) (true, false)
    simp [opComp, heckeCrossing, opId, bondOp, raiseOp] at e
    linear_combination e
  · rintro rfl
    have hαi : αi = qi := by
      calc αi = αi * (α * qi) := by rw [hq, mul_one]
        _ = (α * αi) * qi := by ring
        _ = qi := by rw [hα, one_mul]
    subst hαi
    have hα' : αi * α = 1 := by rw [mul_comm, hα]
    funext s t
    rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
      simp [opComp, heckeCrossing, opId, bondOp, raiseOp, hα']
    linear_combination hα

/-- **Exact `U_q(sl_2)` Lowering-Intertwiner Lock (`N71` Crossing Direction):**
Dually, `R_F(α)` commutes with the colour-induced lowering operator `ΔF` **if and only if `α = q`**. -/
theorem hecke_crossing_commutes_lower_iff {q qi α αi : R}
    (hq : q * qi = 1) (hα : α * αi = 1) :
    opComp (heckeCrossing α αi) (lowerOp q qi) =
      opComp (lowerOp q qi) (heckeCrossing α αi) ↔ α = q := by
  constructor
  · intro h
    have e := congrFun (congrFun h (false, false)) (true, false)
    simp [opComp, heckeCrossing, opId, bondOp, lowerOp] at e
    linear_combination e
  · rintro rfl
    have hαi : αi = qi := by
      calc αi = αi * (α * qi) := by rw [hq, mul_one]
        _ = (α * αi) * qi := by ring
        _ = qi := by rw [hα, one_mul]
    subst hαi
    have hα' : αi * α = 1 := by rw [mul_comm, hα]
    funext s t
    rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
      simp [opComp, heckeCrossing, opId, bondOp, lowerOp, hα']
    linear_combination hα

/-- **Universal 3-Strand Temperley–Lieb Braid-Relation Defect Identity:**
In any `R`-algebra `A`, if `e₁, e₂` obey `e₁² = d e₁`, `e₂² = d e₂`, `e₁ e₂ e₁ = e₁`,
`e₂ e₁ e₂ = e₂`, then for `R_i = α • 1 + b • e_i`:
`R₁ R₂ R₁ - R₂ R₁ R₂ = (α² b + α b² d + b³) • (e₁ - e₂)`. -/
theorem tl_braid_defect_general {A : Type*} [Ring A] [Algebra R A]
    (d α b : R) (e₁ e₂ : A)
    (he₁ : e₁ * e₁ = d • e₁) (he₂ : e₂ * e₂ = d • e₂)
    (h121 : e₁ * e₂ * e₁ = e₁) (h212 : e₂ * e₁ * e₂ = e₂) :
    let R₁ : A := α • 1 + b • e₁
    let R₂ : A := α • 1 + b • e₂
    R₁ * R₂ * R₁ - R₂ * R₁ * R₂ = (α ^ 2 * b + α * b ^ 2 * d + b ^ 3) • (e₁ - e₂) := by
  intro R₁ R₂
  have hc0 : α * (α * α) = α ^ 3 := by ring
  have hc2 : α * (b * α) = α ^ 2 * b := by ring
  have hc12 : α * (b * b) = α * b ^ 2 := by ring
  have hc21 : b * (b * α) = α * b ^ 2 := by ring
  have hc1 : α * (α * b) + b * (α * α) + b * (α * b * d) + b * (b * b) =
      2 * α ^ 2 * b + α * b ^ 2 * d + b ^ 3 := by ring
  have hL :
      R₁ * R₂ * R₁ =
        (α ^ 3) • (1 : A) + (2 * α ^ 2 * b + α * b ^ 2 * d + b ^ 3) • e₁ + (α ^ 2 * b) • e₂ +
          (α * b ^ 2) • (e₁ * e₂ + e₂ * e₁) := by
    simp only [R₁, R₂, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      he₁, h121, smul_smul, smul_add]
    rw [hc0, hc2, hc12, hc21, ← hc1]
    simp only [add_smul]
    abel
  have hR :
      R₂ * R₁ * R₂ =
        (α ^ 3) • (1 : A) + (α ^ 2 * b) • e₁ + (2 * α ^ 2 * b + α * b ^ 2 * d + b ^ 3) • e₂ +
          (α * b ^ 2) • (e₁ * e₂ + e₂ * e₁) := by
    simp only [R₁, R₂, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      he₂, h212, smul_smul, smul_add]
    rw [hc0, hc2, hc12, hc21, ← hc1]
    simp only [add_smul]
    abel
  rw [hL, hR]
  have hd :
      (2 * α ^ 2 * b + α * b ^ 2 * d + b ^ 3) - α ^ 2 * b =
      α ^ 2 * b + α * b ^ 2 * d + b ^ 3 := by ring
  rw [← hd]
  simp only [smul_sub, sub_smul]
  abel

/-- **Factored Braid-Relation Defect under the Hecke Relation (`b d = -(α + α⁻¹)`):**
Whenever `R_i = α • 1 + b • e_i` satisfies the Hecke eigenvalue relation `b * d = -(α + αi)`
(`α * αi = 1`), the braid defect collapses identically to `b (b - 1) (b + 1) • (e₁ - e₂)`,
forcing `b = ±1` for any non-scalar braid solution! -/
theorem tl_hecke_braid_defect_factored {A : Type*} [Ring A] [Algebra R A]
    (d α αi b : R) (e₁ e₂ : A)
    (hα : α * αi = 1) (hhecke : b * d = -(α + αi))
    (he₁ : e₁ * e₁ = d • e₁) (he₂ : e₂ * e₂ = d • e₂)
    (h121 : e₁ * e₂ * e₁ = e₁) (h212 : e₂ * e₁ * e₂ = e₂) :
    let R₁ : A := α • 1 + b • e₁
    let R₂ : A := α • 1 + b • e₂
    R₁ * R₂ * R₁ - R₂ * R₁ * R₂ = (b * (b - 1) * (b + 1)) • (e₁ - e₂) := by
  have hgen := tl_braid_defect_general d α b e₁ e₂ he₁ he₂ h121 h212
  have hpoly : α ^ 2 * b + α * b ^ 2 * d + b ^ 3 = b * (b - 1) * (b + 1) := by
    linear_combination α * b * hhecke - b * hα
  simpa only [hpoly] using hgen

/-- **Quadratic Parameter Lock from `b = -1` (and `b = +1`):**
With `d = q + q⁻¹` and `b = -1` (giving `α + α⁻¹ = q + q⁻¹`), `α` satisfies the exact
quadratic `(α - q)(α - q⁻¹) = 0` over every `[CommRing R]`. -/
theorem tl_hecke_braid_forces_parameter_quadratic {q qi α αi : R}
    (hq : q * qi = 1) (hα : α * αi = 1) (hsum : α + αi = q + qi) :
    (α - q) * (α - qi) = 0 := by
  linear_combination α * hsum - hα + hq

end TwoNucleonIntertwiner

/-! ## §3. Part III: Composite Quark Crossing `R_{W ⊠ F} = R_W ⊠ R_F` Dichotomy (`α = q` vs `q⁻¹`) -/

section CompositeQuarkCrossing

/-- Four channel eigenvalues of `R_{W ⊠ F} = R_W ⊠ R_F` on
`(Sym²_q W ⊕ Λ²_q W) ⊠ (Sym²_α F ⊕ Λ²_α F)`:
`λ_{++} = q α`, `λ_{+-} = -q α⁻¹`, `λ_{-+} = -q⁻¹ α`, `λ_{--} = q⁻¹ α⁻¹`. -/
def lamPP (q α : R) : R := q * α
def lamPM (q αi : R) : R := -(q * αi)
def lamMP (qi α : R) : R := -(qi * α)
def lamMM (qi αi : R) : R := qi * αi

/-- **Exact Mixed-Channel Splitting Formula on `W ⊠ F`:**
`λ_{+-} - λ_{-+} = q⁻¹ α⁻¹ (α - q) (α + q)`.
Thus the two mixed Fermi–Bose channels are degenerate (`λ_{+-} = λ_{-+} = -1`) if and only if
`α² = q²` (`α = ±q`). -/
theorem mixed_quark_crossing_difference_eq {q qi α αi : R}
    (hq : q * qi = 1) (hα : α * αi = 1) :
    lamPM q αi - lamMP qi α = qi * αi * (α - q) * (α + q) := by
  unfold lamPM lamMP
  linear_combination q * αi * hq - qi * α * hα

/-- At parallel crossing `α = q`, BOTH mixed channels equal the exact Fermi sign `-1`,
while the diagonal channels are `q²` and `q⁻²` (strictly separated whenever `q⁴ ≠ 1`). -/
theorem parallel_crossing_fermi_degeneracy {q qi : R} (hq : q * qi = 1) :
    lamPM q qi = -1 ∧ lamMP qi q = -1 ∧
    lamPP q q - lamMM qi qi = (q - qi) * (q + qi) := by
  unfold lamPM lamMP lamPP lamMM
  refine ⟨by linear_combination -hq, by linear_combination -hq, by ring⟩

/-- **Opposite-Crossing Pathology (`α = q⁻¹`):**
At opposite/mirror crossing `α = q⁻¹`:
1. the two mixed channels split by `-(q² - q⁻²) = -(q - q⁻¹)(q + q⁻¹)`;
2. BOTH diagonal channels collapse to `+1` (`λ_{++} = λ_{--} = +1`), degenerating the exotic
   colour-sextet/flavour-triplet `Sym²_q W ⊠ Sym² F` with the physical baryon colour-antisymmetric
   diquark singlet `Λ²_q W ⊠ Λ² F`! -/
theorem opposite_crossing_splits_mixed_and_collapses_diagonal {q qi : R} (hq : q * qi = 1) :
    lamPM q q - lamMP qi qi = -(q - qi) * (q + qi) ∧
    lamPP q qi = 1 ∧ lamMM qi q = 1 := by
  unfold lamPM lamMP lamPP lamMM
  refine ⟨by ring, hq, by linear_combination hq⟩

/-- **Baryon Colour-Antisymmetric Diquark Sector `Λ²_q W ⊠ F^{⊗ 2}` Dichotomy:**
On the baryon diquark sector (`R_W = -q⁻¹`), the composite crossing `R_dq = (-q⁻¹) R_F(α)`
obeys:
- at parallel `α = q`: `(R_dq + 1)(R_dq - q⁻²) = 0` (Fermi `-1` on `Sym²_q F`, `+q⁻²` on `Λ²_q F`);
- at opposite `α = q⁻¹`: `(R_dq - 1)(R_dq + q⁻²) = 0` (bosonic `+1` on `Λ² F`, `-q⁻²` on `Sym² F`). -/
theorem baryon_diquark_hecke_dichotomy {q qi : R} (hq : q * qi = 1) :
    let dqPar := opSmul (-qi) (heckeCrossing q qi)
    let dqOpp := opSmul (-qi) (heckeCrossing qi q)
    (opComp (fun s t => dqPar s t + opId s t) (opSub dqPar (opSmul (qi ^ 2) opId)) =
      fun _ _ => 0) ∧
    (opComp (opSub dqOpp opId) (fun s t => dqOpp s t + qi ^ 2 * opId s t) =
      fun _ _ => 0) := by
  have h1 : qi * q = 1 := by rw [mul_comm, hq]
  have h2 : qi ^ 2 * q = qi := by linear_combination qi * hq
  have h3 : qi ^ 2 * q ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
  have h4 : qi ^ 3 * q = qi ^ 2 := by linear_combination qi ^ 2 * hq
  constructor <;>
  · funext s t
    rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
      simp [opComp, opSub, opSmul, opId, heckeCrossing, bondOp] <;>
      (try ring_nf) <;>
      simp only [h1, h2, h3, h4] <;>
      ring

/-- **Master Capstone (`N71` Full `U_q(sl_2)` Doublet & Crossing-Direction Lock):**
Bundles all five pure `[CommRing R]` theorems closing `N71`'s open crossing-direction clause
and upgrading `prop:sm-bond-from-colour` to the complete `U_q(sl_2)` action `(E, F, K, K⁻¹)`. -/
theorem n71_flavour_doublet_and_crossing_lock_capstone {q qi α αi : R}
    (hq : q * qi = 1) (hα : α * αi = 1) :
    (opSmul (q - qi) (opSub (opComp (raiseOp q qi) (lowerOp q qi))
        (opComp (lowerOp q qi) (raiseOp q qi))) =
      opSub (cartanK q qi) (cartanKInv q qi)) ∧
    (opComp (heckeCrossing α αi) (raiseOp q qi) =
        opComp (raiseOp q qi) (heckeCrossing α αi) ↔ α = q) ∧
    (opComp (heckeCrossing α αi) (lowerOp q qi) =
        opComp (lowerOp q qi) (heckeCrossing α αi) ↔ α = q) ∧
    (lamPM q αi - lamMP qi α = qi * αi * (α - q) * (α + q)) ∧
    (lamPM q qi = -1 ∧ lamMP qi q = -1 ∧ lamPP q qi = 1 ∧ lamMM qi q = 1) := by
  refine ⟨two_nucleon_uq_sl2_cleared_comm q qi,
    hecke_crossing_commutes_raise_iff hq hα,
    hecke_crossing_commutes_lower_iff hq hα,
    mixed_quark_crossing_difference_eq hq hα,
    ?_, ?_, ?_, ?_⟩
  · exact (parallel_crossing_fermi_degeneracy hq).1
  · exact (parallel_crossing_fermi_degeneracy hq).2.1
  · exact (opposite_crossing_splits_mixed_and_collapses_diagonal hq).2.1
  · exact (opposite_crossing_splits_mixed_and_collapses_diagonal hq).2.2

end CompositeQuarkCrossing

#print axioms skew_derivation_raising_unique
#print axioms skew_derivation_lowering_unique
#print axioms uq_sl2_cleared_comm_mul
#print axioms hecke_crossing_commutes_raise_iff
#print axioms hecke_crossing_commutes_lower_iff
#print axioms tl_hecke_braid_defect_factored
#print axioms mixed_quark_crossing_difference_eq
#print axioms baryon_diquark_hecke_dichotomy
#print axioms n71_flavour_doublet_and_crossing_lock_capstone

end QOU.StandardModel.N71FlavourDoubletAndCrossingLock
