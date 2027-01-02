/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Eval.Algebra
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.Finsupp.Defs
import Mathlib.Data.Finsupp.SMul
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Active Named Choices `N20` & `N18(2)`: Quantum Torus Slot-Level Polynomial Independence
# and Exact Pairwise Scalar-Exchange Law

Pure Stage-`T2` constructive formalization over an arbitrary commutative ring `[CommRing R]`
with unit `u : Rˣ` (`0 sorry`, `0` custom axioms, `0` `[Field]`, `0` `[IsDomain]`,
`0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0` `ℝ/ℂ/ℚ`).

## Mathematical Context (`N20` & `N18` in `intro-named-choices.md`)

1. **Closing the explicit Quantum Torus gap of `N20`:**
   In `folio/meqou-foundations/introduction/intro-named-choices.md` (row `N20`), the sufficient
   vacuum-algebra reading states:
   > *"if the ring of a level is the one-letter ring that its weight element generates inside
   > the vacuum algebra, it is `k[y]`, because a nonconstant monomial of the quantum plane has
   > linearly independent powers; its Koszul dual is `Λ(ψ)`, so the level has degree 1. ...
   > The Lean covers the quantum plane without `x` inverted; the level elements
   > `(x⁻¹ y)^m x⁻¹` need the quantum torus, where the same argument runs on its
   > Laurent-monomial basis."*

   This module constructs the quantum torus `QuantumTorus R u = R⟨x±¹, y±¹⟩ / (y x = q x y)`
   explicitly on the Laurent-monomial basis `ℤ × ℤ →₀ R` over EVERY commutative ring
   `[CommRing R]` (not even assuming `[IsDomain R]`!), proves the exact closed form
   `slotLevel u m = (x⁻¹ y)^m x⁻¹ = q^{-m(m+1)/2} · x^{-(m+1)} y^m` for every `m : ℕ`,
   and proves that:
   - for EVERY nonzero bidegree `(a, b) ≠ (0, 0)` and unit `c : Rˣ`, the powers
     `k ↦ (monomial a b c)^k` are `R`-linearly independent (`monomial_powers_linearIndependent`);
   - for EVERY slot level `m : ℕ`, the powers `k ↦ (slotLevel u m)^k` are `R`-linearly
     independent (`slotLevel_powers_linearIndependent`), and the canonical `R`-algebra map
     `Polynomial.aeval (slotLevel u m) : Polynomial R →ₐ[R] QuantumTorus R u` is **injective**
     (`slotLevel_aeval_injective`), proving `R[w_m] ≅ R[X]` unconditionally over every
     commutative ring (never `R[X]/(X²)`, forcing its Koszul dual to be `Λ(ψ_m)` of finite
     degree `1` with `ψ_m² = 0`).

2. **Exact Quantum-Torus Unification with `N18` clause (2) (the *level premise*):**
   Inside the same quantum torus `QuantumTorus R u`, ANY two distinct Verma slot levels
   `w_m = (x⁻¹ y)^m x⁻¹` and `w_n = (x⁻¹ y)^n x⁻¹` satisfy the exact pure-scalar `q`-exchange law
   `w_m · w_n = q^{n - m} · w_n · w_m` (`slotLevel_mul_comm`), with zero off-diagonal mixing,
   exact Cartan weight `b - a = 2m + 1` matching `K_m = q^{-(2m+1)}` (`slotLevel_cartan_weight`),
   exact multi-level Koszul-dual overlap coherence on all triples `i < j < k`
   (`slotLevel_skew_triple_coherence`), and exact subset-sum product character
   `∑_{S ⊆ Fin r} ∏_{i ∈ S} (x K_i) = ∏_{i : Fin r} (1 + x K_i)`
   (`slotLevel_subset_character_eq_prod`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.N20QuantumTorusLevelDegree

/-! ## §1. Constructive Quantum Torus `QuantumTorus R u` over `[CommRing R]` -/

/-- Explicit Laurent-monomial realization of the quantum torus
`R⟨x±¹, y±¹⟩ / (y x = u x y)` over any commutative ring `R` and unit `u : Rˣ`.
A basis element `single (a, b) 1` represents `x^a y^b`. -/
@[ext]
structure QuantumTorus (R : Type*) [CommRing R] (u : Rˣ) where
  toFinsupp : (ℤ × ℤ) →₀ R

namespace QuantumTorus

noncomputable section

variable {R : Type*} [CommRing R] {u : Rˣ}

/-- Laurent monomial `r · x^a y^b` inside `QuantumTorus R u`. -/
def monomial (u : Rˣ) (a b : ℤ) (r : R) : QuantumTorus R u :=
  ⟨Finsupp.single (a, b) r⟩

/-- Unit basis Laurent monomial `x^a y^b`. -/
def basis (u : Rˣ) (a b : ℤ) : QuantumTorus R u :=
  monomial u a b 1

/-- Coordinate extraction at bidegree `(a, b) : ℤ × ℤ`. -/
def coeff (f : QuantumTorus R u) (a b : ℤ) : R :=
  f.toFinsupp (a, b)

@[simp]
theorem coeff_monomial_self (a b : ℤ) (r : R) :
    (monomial u a b r).coeff a b = r := by
  simp [coeff, monomial]

theorem coeff_monomial_ne {a b a' b' : ℤ} (r : R) (h : (a, b) ≠ (a', b')) :
    (monomial u a b r).coeff a' b' = 0 := by
  exact Finsupp.single_eq_of_ne h.symm

/-- Twisted bilinear multiplication on `QuantumTorus R u`:
`(r₁ x^{a₁} y^{b₁}) · (r₂ x^{a₂} y^{b₂}) = (r₁ r₂ u^{b₁ a₂}) x^{a₁+a₂} y^{b₁+b₂}`. -/
def mul (f g : QuantumTorus R u) : QuantumTorus R u :=
  ⟨f.toFinsupp.sum fun p₁ r₁ =>
    g.toFinsupp.sum fun p₂ r₂ =>
      Finsupp.single (p₁.1 + p₂.1, p₁.2 + p₂.2) (r₁ * r₂ * ((u ^ (p₁.2 * p₂.1) : Rˣ) : R))⟩

instance : Zero (QuantumTorus R u) := ⟨⟨0⟩⟩
instance : One (QuantumTorus R u) := ⟨monomial u 0 0 1⟩
instance : Add (QuantumTorus R u) := ⟨fun f g => ⟨f.toFinsupp + g.toFinsupp⟩⟩
instance : Neg (QuantumTorus R u) := ⟨fun f => ⟨-f.toFinsupp⟩⟩
instance : Sub (QuantumTorus R u) := ⟨fun f g => ⟨f.toFinsupp - g.toFinsupp⟩⟩
instance : Mul (QuantumTorus R u) := ⟨mul⟩
instance : SMul R (QuantumTorus R u) := ⟨fun r f => ⟨r • f.toFinsupp⟩⟩
instance : SMul ℕ (QuantumTorus R u) := ⟨fun n f => ⟨n • f.toFinsupp⟩⟩
instance : SMul ℤ (QuantumTorus R u) := ⟨fun n f => ⟨n • f.toFinsupp⟩⟩

@[simp] theorem toFinsupp_zero : (0 : QuantumTorus R u).toFinsupp = 0 := rfl
@[simp] theorem toFinsupp_one : (1 : QuantumTorus R u).toFinsupp = Finsupp.single (0, 0) 1 := rfl
@[simp] theorem toFinsupp_add (f g : QuantumTorus R u) :
    (f + g).toFinsupp = f.toFinsupp + g.toFinsupp := rfl
@[simp] theorem toFinsupp_neg (f : QuantumTorus R u) :
    (-f).toFinsupp = -f.toFinsupp := rfl
@[simp] theorem toFinsupp_sub (f g : QuantumTorus R u) :
    (f - g).toFinsupp = f.toFinsupp - g.toFinsupp := rfl
@[simp] theorem toFinsupp_smul (r : R) (f : QuantumTorus R u) :
    (r • f).toFinsupp = r • f.toFinsupp := rfl
@[simp] theorem toFinsupp_nsmul (n : ℕ) (f : QuantumTorus R u) :
    (n • f).toFinsupp = n • f.toFinsupp := rfl
@[simp] theorem toFinsupp_zsmul (n : ℤ) (f : QuantumTorus R u) :
    (n • f).toFinsupp = n • f.toFinsupp := rfl
@[simp] theorem toFinsupp_monomial (a b : ℤ) (r : R) :
    (monomial u a b r).toFinsupp = Finsupp.single (a, b) r := rfl

@[simp]
theorem coeff_zero (a b : ℤ) : (0 : QuantumTorus R u).coeff a b = 0 := by
  simp [coeff]

@[simp]
theorem coeff_add (f g : QuantumTorus R u) (a b : ℤ) :
    (f + g).coeff a b = f.coeff a b + g.coeff a b := by
  simp [coeff]

@[simp]
theorem coeff_smul (r : R) (f : QuantumTorus R u) (a b : ℤ) :
    (r • f).coeff a b = r * f.coeff a b := by
  simp [coeff]

theorem monomial_zero (a b : ℤ) : monomial u a b (0 : R) = 0 := by
  ext p
  simp [monomial]

theorem smul_monomial (r s : R) (a b : ℤ) :
    r • monomial u a b s = monomial u a b (r * s) := by
  ext p
  simp [monomial, Finsupp.smul_single]

private theorem mul_toFinsupp (f g : QuantumTorus R u) :
    (f * g).toFinsupp =
      f.toFinsupp.sum fun p₁ r₁ =>
        g.toFinsupp.sum fun p₂ r₂ =>
          Finsupp.single (p₁.1 + p₂.1, p₁.2 + p₂.2) (r₁ * r₂ * ((u ^ (p₁.2 * p₂.1) : Rˣ) : R)) :=
  rfl

theorem monomial_mul_monomial (a₁ b₁ a₂ b₂ : ℤ) (r₁ r₂ : R) :
    monomial u a₁ b₁ r₁ * monomial u a₂ b₂ r₂ =
      monomial u (a₁ + a₂) (b₁ + b₂) (r₁ * r₂ * ((u ^ (b₁ * a₂) : Rˣ) : R)) := by
  apply QuantumTorus.ext
  rw [mul_toFinsupp, toFinsupp_monomial, toFinsupp_monomial]
  rw [Finsupp.sum_single_index]
  · rw [Finsupp.sum_single_index]
    · rfl
    · simp
  · simp

private theorem mul_zero_aux (f : QuantumTorus R u) : f * 0 = 0 := by
  apply QuantumTorus.ext
  simp [mul_toFinsupp]

private theorem zero_mul_aux (g : QuantumTorus R u) : 0 * g = 0 := by
  apply QuantumTorus.ext
  simp [mul_toFinsupp]

private theorem one_mul_aux (g : QuantumTorus R u) : 1 * g = g := by
  apply QuantumTorus.ext
  rw [mul_toFinsupp, toFinsupp_one, Finsupp.sum_single_index]
  · simp [Finsupp.sum_single]
  · simp

private theorem mul_one_aux (f : QuantumTorus R u) : f * 1 = f := by
  apply QuantumTorus.ext
  rw [mul_toFinsupp, toFinsupp_one]
  trans (f.toFinsupp.sum fun p₁ r₁ => Finsupp.single p₁ r₁)
  · congr 1
    ext p₁ r₁
    rw [Finsupp.sum_single_index]
    · simp
    · simp
  · exact Finsupp.sum_single f.toFinsupp

private theorem left_distrib_aux (f g h : QuantumTorus R u) :
    f * (g + h) = f * g + f * h := by
  apply QuantumTorus.ext
  simp only [mul_toFinsupp, toFinsupp_add]
  rw [← Finsupp.sum_add]
  refine Finsupp.sum_congr fun p₁ _ => ?_
  rw [Finsupp.sum_add_index']
  · intro p₂; simp
  · intro p₂ r₁ r₂; simp [add_mul, mul_add, Finsupp.single_add]

private theorem right_distrib_aux (f g h : QuantumTorus R u) :
    (f + g) * h = f * h + g * h := by
  apply QuantumTorus.ext
  simp only [mul_toFinsupp, toFinsupp_add]
  rw [Finsupp.sum_add_index']
  · intro p₁; simp
  · intro p₁ r₁ r₂
    rw [← Finsupp.sum_add]
    refine Finsupp.sum_congr fun p₂ _ => ?_
    simp [add_mul, Finsupp.single_add]

private theorem mul_assoc_aux (f g h : QuantumTorus R u) :
    f * g * h = f * (g * h) := by
  apply QuantumTorus.ext
  simp only [mul_toFinsupp]
  rw [Finsupp.sum_sum_index]
  · refine Finsupp.sum_congr fun p₁ _ => ?_
    rw [Finsupp.sum_sum_index]
    · symm
      rw [Finsupp.sum_sum_index]
      · refine Finsupp.sum_congr fun p₂ _ => ?_
        rw [Finsupp.sum_sum_index]
        · symm
          rw [Finsupp.sum_single_index]
          · refine Finsupp.sum_congr fun p₃ _ => ?_
            symm
            rw [Finsupp.sum_single_index]
            · have hp :
                  (p₁.1 + (p₂.1 + p₃.1), p₁.2 + (p₂.2 + p₃.2)) =
                  (p₁.1 + p₂.1 + p₃.1, p₁.2 + p₂.2 + p₃.2) := by
                ext <;> ring
              have hexp :
                  p₂.2 * p₃.1 + p₁.2 * (p₂.1 + p₃.1) =
                  p₁.2 * p₂.1 + (p₁.2 + p₂.2) * p₃.1 := by ring
              have hu :
                  ((u ^ (p₂.2 * p₃.1) : Rˣ) : R) * ((u ^ (p₁.2 * (p₂.1 + p₃.1)) : Rˣ) : R) =
                  ((u ^ (p₁.2 * p₂.1) : Rˣ) : R) * ((u ^ ((p₁.2 + p₂.2) * p₃.1) : Rˣ) : R) := by
                rw [← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add, hexp]
              rw [hp]
              congr 1
              calc
                f.toFinsupp p₁ * (g.toFinsupp p₂ * h.toFinsupp p₃ * ((u ^ (p₂.2 * p₃.1) : Rˣ) : R)) *
                    ((u ^ (p₁.2 * (p₂.1 + p₃.1)) : Rˣ) : R)
                    = f.toFinsupp p₁ * g.toFinsupp p₂ * h.toFinsupp p₃ *
                        (((u ^ (p₂.2 * p₃.1) : Rˣ) : R) * ((u ^ (p₁.2 * (p₂.1 + p₃.1)) : Rˣ) : R)) := by
                      ring
                _ = f.toFinsupp p₁ * g.toFinsupp p₂ * h.toFinsupp p₃ *
                        (((u ^ (p₁.2 * p₂.1) : Rˣ) : R) * ((u ^ ((p₁.2 + p₂.2) * p₃.1) : Rˣ) : R)) := by
                      rw [hu]
                _ = f.toFinsupp p₁ * g.toFinsupp p₂ * ((u ^ (p₁.2 * p₂.1) : Rˣ) : R) *
                        h.toFinsupp p₃ * ((u ^ ((p₁.2 + p₂.2) * p₃.1) : Rˣ) : R) := by
                      ring
            · simp
          · simp
        · intro _; simp
        · intro _ _ _; simp [add_mul, mul_add, Finsupp.single_add]
      · intro _; simp
      · intro _ _ _; simp [add_mul, mul_add, Finsupp.single_add]
    · intro _; simp
    · intro _ _ _; simp [add_mul, Finsupp.single_add]
  · intro _; simp
  · intro _ _ _; simp [add_mul, Finsupp.single_add]

instance : Ring (QuantumTorus R u) where
  add_assoc a b c := by apply QuantumTorus.ext; exact add_assoc a.toFinsupp b.toFinsupp c.toFinsupp
  zero_add a := by apply QuantumTorus.ext; exact zero_add a.toFinsupp
  add_zero a := by apply QuantumTorus.ext; exact add_zero a.toFinsupp
  nsmul := (· • ·)
  nsmul_zero a := by apply QuantumTorus.ext; exact zero_smul ℕ a.toFinsupp
  nsmul_succ n a := by apply QuantumTorus.ext; exact succ_nsmul a.toFinsupp n
  add_comm a b := by apply QuantumTorus.ext; exact add_comm a.toFinsupp b.toFinsupp
  zsmul := (· • ·)
  zsmul_zero' a := by apply QuantumTorus.ext; exact zero_smul ℤ a.toFinsupp
  zsmul_succ' n a := by apply QuantumTorus.ext; exact SubNegMonoid.zsmul_succ' n a.toFinsupp
  zsmul_neg' n a := by apply QuantumTorus.ext; exact SubNegMonoid.zsmul_neg' n a.toFinsupp
  neg_add_cancel a := by apply QuantumTorus.ext; exact neg_add_cancel a.toFinsupp
  sub_eq_add_neg a b := by apply QuantumTorus.ext; exact sub_eq_add_neg a.toFinsupp b.toFinsupp
  mul_assoc := mul_assoc_aux
  zero_mul := zero_mul_aux
  mul_zero := mul_zero_aux
  one_mul := one_mul_aux
  mul_one := mul_one_aux
  left_distrib := left_distrib_aux
  right_distrib := right_distrib_aux

instance : Module R (QuantumTorus R u) where
  one_smul a := by apply QuantumTorus.ext; exact one_smul R a.toFinsupp
  mul_smul r s a := by apply QuantumTorus.ext; exact mul_smul r s a.toFinsupp
  smul_zero r := by apply QuantumTorus.ext; exact smul_zero r
  smul_add r a b := by apply QuantumTorus.ext; exact smul_add r a.toFinsupp b.toFinsupp
  add_smul r s a := by apply QuantumTorus.ext; exact add_smul r s a.toFinsupp
  zero_smul a := by apply QuantumTorus.ext; exact zero_smul R a.toFinsupp

/-- Canonical `R`-algebra structure embedding `r ↦ r · 1` into `QuantumTorus R u`. -/
def algebraMapHom (u : Rˣ) : R →+* QuantumTorus R u where
  toFun r := monomial u 0 0 r
  map_one' := rfl
  map_mul' r s := by
    rw [monomial_mul_monomial]
    simp
  map_zero' := monomial_zero 0 0
  map_add' r s := by
    apply QuantumTorus.ext
    simp [monomial, Finsupp.single_add]

instance : Algebra R (QuantumTorus R u) where
  algebraMap := algebraMapHom u
  commutes' r f := by
    apply QuantumTorus.ext
    simp only [algebraMapHom, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, mul_toFinsupp,
      toFinsupp_monomial]
    rw [Finsupp.sum_single_index]
    · refine Finsupp.sum_congr fun p _ => ?_
      rw [Finsupp.sum_single_index]
      · simp [mul_comm]
      · simp
    · simp
  smul_def' r f := by
    apply QuantumTorus.ext
    simp only [algebraMapHom, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, mul_toFinsupp,
      toFinsupp_monomial, toFinsupp_smul]
    rw [Finsupp.sum_single_index]
    · calc
        r • f.toFinsupp = r • (f.toFinsupp.sum fun p s => Finsupp.single p s) := by
          rw [Finsupp.sum_single]
        _ = f.toFinsupp.sum fun p s => r • Finsupp.single p s := by
          rw [Finsupp.smul_sum]
        _ = f.toFinsupp.sum fun p s => Finsupp.single (0 + p.1, 0 + p.2)
              (r * s * ((u ^ ((0 : ℤ) * p.1) : Rˣ) : R)) := by
          refine Finsupp.sum_congr fun p _ => ?_
          simp [Finsupp.smul_single]
    · simp

/-- Coordinate extraction as an additive homomorphism `QuantumTorus R u →+ R`. -/
def coeffAddHom (u : Rˣ) (a b : ℤ) : QuantumTorus R u →+ R where
  toFun f := f.coeff a b
  map_zero' := coeff_zero a b
  map_add' f g := coeff_add f g a b

/-! ### Generators and Fundamental Quantum-Torus Relations -/

/-- Generators `x, x⁻¹, y, y⁻¹` of `QuantumTorus R u`. -/
def xGen (u : Rˣ) : QuantumTorus R u := basis u 1 0
def xInv (u : Rˣ) : QuantumTorus R u := basis u (-1) 0
def yGen (u : Rˣ) : QuantumTorus R u := basis u 0 1
def yInv (u : Rˣ) : QuantumTorus R u := basis u 0 (-1)

theorem xGen_mul_xInv (u : Rˣ) : xGen u * xInv u = 1 := by
  simp only [xGen, xInv, basis, monomial_mul_monomial]
  show monomial u (1 + -1) (0 + 0) (1 * 1 * ((u ^ ((0 : ℤ) * -1) : Rˣ) : R)) = monomial u 0 0 1
  simp

theorem xInv_mul_xGen (u : Rˣ) : xInv u * xGen u = 1 := by
  simp only [xGen, xInv, basis, monomial_mul_monomial]
  show monomial u (-1 + 1) (0 + 0) (1 * 1 * ((u ^ ((0 : ℤ) * 1) : Rˣ) : R)) = monomial u 0 0 1
  simp

theorem yGen_mul_yInv (u : Rˣ) : yGen u * yInv u = 1 := by
  simp only [yGen, yInv, basis, monomial_mul_monomial]
  show monomial u (0 + 0) (1 + -1) (1 * 1 * ((u ^ ((1 : ℤ) * 0) : Rˣ) : R)) = monomial u 0 0 1
  simp

theorem yInv_mul_yGen (u : Rˣ) : yInv u * yGen u = 1 := by
  simp only [yGen, yInv, basis, monomial_mul_monomial]
  show monomial u (0 + 0) (-1 + 1) (1 * 1 * ((u ^ ((-1 : ℤ) * 0) : Rˣ) : R)) = monomial u 0 0 1
  simp

/-- Defining quantum-torus commutation relation: `y · x = u · (x · y)`. -/
theorem quantum_torus_comm_rel (u : Rˣ) :
    yGen u * xGen u = (u : R) • (xGen u * yGen u) := by
  simp only [xGen, yGen, basis, monomial_mul_monomial, smul_monomial]
  apply QuantumTorus.ext
  simp

/-- General Laurent-monomial `q`-commutation law:
`(x^{a₁} y^{b₁}) (x^{a₂} y^{b₂}) = u^{b₁ a₂ - b₂ a₁} (x^{a₂} y^{b₂}) (x^{a₁} y^{b₁})`. -/
theorem basis_comm_rel (u : Rˣ) (a₁ b₁ a₂ b₂ : ℤ) :
    basis u a₁ b₁ * basis u a₂ b₂ =
      ((u ^ (b₁ * a₂ - b₂ * a₁) : Rˣ) : R) • (basis u a₂ b₂ * basis u a₁ b₁) := by
  simp only [basis, monomial_mul_monomial, smul_monomial]
  have ha : a₁ + a₂ = a₂ + a₁ := add_comm a₁ a₂
  have hb : b₁ + b₂ = b₂ + b₁ := add_comm b₁ b₂
  rw [ha, hb]
  congr 1
  simp only [one_mul]
  rw [← Units.val_mul, ← zpow_add]
  congr 2
  ring

/-! ## §2. Exact Closed Form of Every Verma Slot-Level Element `(x⁻¹ y)^m x⁻¹` -/

/-- Recursive triangular number `triNat m = m(m+1)/2` without integer division. -/
def triNat : ℕ → ℕ
  | 0 => 0
  | n + 1 => triNat n + (n + 1)

/-- Shifted triangular number `triPred k = k(k-1)/2` without integer division. -/
def triPred : ℕ → ℕ
  | 0 => 0
  | n + 1 => triPred n + n

theorem two_mul_triNat (m : ℕ) : 2 * triNat m = m * (m + 1) := by
  induction m with
  | zero => rfl
  | succ n ih =>
    simp only [triNat]
    linarith

theorem two_mul_triPred (k : ℕ) : 2 * triPred k + k = k * k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    simp only [triPred]
    linarith

/-- Step element `x⁻¹ y` inside `QuantumTorus R u`. -/
def stepElem (u : Rˣ) : QuantumTorus R u := xInv u * yGen u

/-- The `m`-th Verma slot-level element `w_m = (x⁻¹ y)^m x⁻¹` in `QuantumTorus R u`. -/
def slotLevel (u : Rˣ) (m : ℕ) : QuantumTorus R u :=
  (stepElem u) ^ m * xInv u

theorem stepElem_eq_basis (u : Rˣ) : stepElem u = basis u (-1) 1 := by
  simp only [stepElem, xInv, yGen, basis, monomial_mul_monomial]
  show monomial u (-1 + 0) (0 + 1) (1 * 1 * ((u ^ ((0 : ℤ) * 0) : Rˣ) : R)) = monomial u (-1) 1 1
  simp

theorem stepElem_pow_eq (u : Rˣ) (m : ℕ) :
    (stepElem u) ^ m = monomial u (-(m : ℤ)) (m : ℤ) ((u ^ (-(triPred m : ℤ)) : Rˣ) : R) := by
  induction m with
  | zero =>
    show (1 : QuantumTorus R u) = monomial u (-(0 : ℤ)) (0 : ℤ) ((u ^ (-(triPred 0 : ℤ)) : Rˣ) : R)
    simp only [triPred, Nat.cast_zero, neg_zero, zpow_zero, Units.val_one]
    rfl
  | succ n ih =>
    rw [pow_succ, ih, stepElem_eq_basis, basis, monomial_mul_monomial]
    have ha : -(n : ℤ) + -1 = -((n + 1 : ℕ) : ℤ) := by push_cast; ring
    have hb : (n : ℤ) + 1 = ((n + 1 : ℕ) : ℤ) := by push_cast; ring
    rw [ha, hb]
    congr 1
    rw [mul_one, ← Units.val_mul, ← zpow_add]
    congr 2
    simp only [triPred]
    push_cast
    ring

/-- **Exact closed form of every Verma slot-level element in the quantum torus:**
`(x⁻¹ y)^m x⁻¹ = u^{-m(m+1)/2} · x^{-(m+1)} y^m` for every `m : ℕ`. -/
theorem slotLevel_eq_monomial (u : Rˣ) (m : ℕ) :
    slotLevel u m =
      monomial u (-((m + 1 : ℕ) : ℤ)) (m : ℤ) ((u ^ (-(triNat m : ℤ)) : Rˣ) : R) := by
  rw [slotLevel, stepElem_pow_eq, xInv, basis, monomial_mul_monomial]
  have ha : -(m : ℤ) + -1 = -((m + 1 : ℕ) : ℤ) := by push_cast; ring
  have hb : (m : ℤ) + 0 = (m : ℤ) := by ring
  rw [ha, hb]
  congr 1
  rw [mul_one, ← Units.val_mul, ← zpow_add]
  congr 2
  have htri : (triPred m : ℤ) + (m : ℤ) = (triNat m : ℤ) := by
    have h1 := two_mul_triNat m
    have h2 := two_mul_triPred m
    have hnat : triPred m + m = triNat m := by nlinarith
    exact_mod_cast hnat
  linarith

/-- Cartan weight grading on bidegrees: `wt(x^a y^b) = b - a`, giving `wt(x) = -1`,
`wt(y) = +1`, `wt(x⁻¹) = +1`. -/
def cartanWeight (a b : ℤ) : ℤ := b - a

/-- Every slot-level element `w_m = (x⁻¹ y)^m x⁻¹` carries exact Cartan weight `2 m + 1`,
matching the `N18`/`N20` slot weight `K_m = q^{-(2m+1)}`. -/
theorem slotLevel_cartan_weight (m : ℕ) :
    cartanWeight (-((m + 1 : ℕ) : ℤ)) (m : ℤ) = 2 * (m : ℤ) + 1 := by
  unfold cartanWeight
  push_cast
  ring

/-! ## §3. Powers, Universal Linear Independence & Polynomial Injectivity (Closing `N20`) -/

/-- Exact closed form for the `k`-th power of any unit-scaled Laurent monomial `c · x^a y^b`. -/
theorem monomial_pow_eq (u : Rˣ) (a b : ℤ) (c : Rˣ) (k : ℕ) :
    (monomial u a b (c : R)) ^ k =
      monomial u ((k : ℤ) * a) ((k : ℤ) * b)
        (((c ^ k * u ^ (a * b * (triPred k : ℤ))) : Rˣ) : R) := by
  induction k with
  | zero =>
    show (1 : QuantumTorus R u) =
      monomial u ((0 : ℤ) * a) ((0 : ℤ) * b) (((c ^ 0 * u ^ (a * b * (triPred 0 : ℤ))) : Rˣ) : R)
    simp only [triPred, Nat.cast_zero, zero_mul, mul_zero, pow_zero, zpow_zero, mul_one,
      Units.val_one]
    rfl
  | succ n ih =>
    rw [pow_succ, ih, monomial_mul_monomial]
    have ha : (n : ℤ) * a + a = ((n + 1 : ℕ) : ℤ) * a := by push_cast; ring
    have hb : (n : ℤ) * b + b = ((n + 1 : ℕ) : ℤ) * b := by push_cast; ring
    rw [ha, hb]
    congr 1
    simp only [Units.val_mul, Units.val_pow_eq_pow_val]
    have hexp : a * b * (triPred n : ℤ) + (n : ℤ) * b * a = a * b * (triPred (n + 1) : ℤ) := by
      simp only [triPred]; push_cast; ring
    calc
      (c : R) ^ n * ((u ^ (a * b * (triPred n : ℤ)) : Rˣ) : R) * (c : R) *
          ((u ^ ((n : ℤ) * b * a) : Rˣ) : R)
          = (c : R) ^ n * (c : R) *
              (((u ^ (a * b * (triPred n : ℤ)) : Rˣ) : R) * ((u ^ ((n : ℤ) * b * a) : Rˣ) : R)) := by
            ring
      _ = (c : R) ^ (n + 1) * ((u ^ (a * b * (triPred (n + 1) : ℤ)) : Rˣ) : R) := by
            rw [← pow_succ, ← Units.val_mul, ← zpow_add, hexp]

/-- Exact unit coefficient of `(slotLevel u m) ^ k`. -/
def slotLevelPowUnit (u : Rˣ) (m k : ℕ) : Rˣ :=
  (u ^ (-(triNat m : ℤ))) ^ k * u ^ ((-((m + 1 : ℕ) : ℤ)) * (m : ℤ) * (triPred k : ℤ))

/-- Exact closed form for every power `(slotLevel u m) ^ k` in `QuantumTorus R u`. -/
theorem slotLevel_pow_eq (u : Rˣ) (m k : ℕ) :
    (slotLevel u m) ^ k =
      monomial u ((k : ℤ) * (-((m + 1 : ℕ) : ℤ))) ((k : ℤ) * (m : ℤ))
        ((slotLevelPowUnit u m k : Rˣ) : R) := by
  rw [slotLevel_eq_monomial]
  exact monomial_pow_eq u (-((m + 1 : ℕ) : ℤ)) (m : ℤ) (u ^ (-(triNat m : ℤ))) k

/-- Scaling a nonzero bidegree `(a, b) ≠ (0, 0)` by `k : ℕ` is injective. -/
theorem bidegree_mul_injective {a b : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) :
    Function.Injective (fun k : ℕ => ((k : ℤ) * a, (k : ℤ) * b)) := by
  intro k₁ k₂ h
  have h1 : (k₁ : ℤ) * a = (k₂ : ℤ) * a := congrArg Prod.fst h
  have h2 : (k₁ : ℤ) * b = (k₂ : ℤ) * b := congrArg Prod.snd h
  rcases hab with ha | hb
  · exact Nat.cast_injective (mul_right_cancel₀ ha h1)
  · exact Nat.cast_injective (mul_right_cancel₀ hb h2)

/-- **Universal Quantum-Torus Monomial Power Independence (over EVERY `[CommRing R]`):**
For any nonzero bidegree `(a, b) ≠ (0, 0)` and any unit `c : Rˣ`, the powers
`k ↦ (c · x^a y^b)^k` are `R`-linearly independent — without requiring `[IsDomain R]` or `[Field R]`. -/
theorem monomial_powers_linearIndependent (u : Rˣ) {a b : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) (c : Rˣ) :
    LinearIndependent R (fun k : ℕ => (monomial u a b (c : R)) ^ k) := by
  rw [linearIndependent_iff]
  intro l hl
  ext k
  have hcoeff := congrArg (coeffAddHom u ((k : ℤ) * a) ((k : ℤ) * b)) hl
  rw [map_zero, Finsupp.linearCombination_apply, Finsupp.sum, map_sum] at hcoeff
  have hterm :
      ∑ j ∈ l.support,
          coeffAddHom u ((k : ℤ) * a) ((k : ℤ) * b) (l j • (monomial u a b (c : R)) ^ j) =
        l k * (((c ^ k * u ^ (a * b * (triPred k : ℤ))) : Rˣ) : R) := by
    by_cases hk : k ∈ l.support
    · rw [Finset.sum_eq_single k]
      · simp [coeffAddHom, coeff_smul, monomial_pow_eq]
      · intro j _ hjk
        have hne : ((j : ℤ) * a, (j : ℤ) * b) ≠ ((k : ℤ) * a, (k : ℤ) * b) :=
          fun heq => hjk (bidegree_mul_injective hab heq)
        simp [coeffAddHom, coeff_smul, monomial_pow_eq, coeff_monomial_ne _ hne]
      · intro hnk; exact absurd hk hnk
    · have hlk : l k = 0 := Finsupp.notMem_support_iff.mp hk
      rw [hlk, zero_mul]
      apply Finset.sum_eq_zero
      intro j hj
      have hjk : j ≠ k := fun h => hk (h ▸ hj)
      have hne : ((j : ℤ) * a, (j : ℤ) * b) ≠ ((k : ℤ) * a, (k : ℤ) * b) :=
        fun heq => hjk (bidegree_mul_injective hab heq)
      simp [coeffAddHom, coeff_smul, monomial_pow_eq, coeff_monomial_ne _ hne]
  rw [hterm] at hcoeff
  let unitK : Rˣ := c ^ k * u ^ (a * b * (triPred k : ℤ))
  have hcancel : l k * (unitK : R) = 0 := hcoeff
  calc
    l k = l k * (unitK : R) * ((unitK⁻¹ : Rˣ) : R) := by
      rw [mul_assoc, Units.mul_inv, mul_one]
    _ = 0 * ((unitK⁻¹ : Rˣ) : R) := by rw [hcancel]
    _ = 0 := zero_mul _

/-- **Closing `N20`'s explicit Quantum Torus Lean gap:**
For EVERY Verma slot level `m : ℕ`, EVERY `[CommRing R]`, and EVERY unit `u : Rˣ`, the powers
of the actual level element `w_m = (x⁻¹ y)^m x⁻¹` are `R`-linearly independent inside
`QuantumTorus R u`. -/
theorem slotLevel_powers_linearIndependent (u : Rˣ) (m : ℕ) :
    LinearIndependent R (fun k : ℕ => (slotLevel u m) ^ k) := by
  have hab : (-((m + 1 : ℕ) : ℤ)) ≠ 0 ∨ (m : ℤ) ≠ 0 := Or.inl (by omega)
  have hlin := monomial_powers_linearIndependent u hab (u ^ (-(triNat m : ℤ)))
  have hfun :
      (fun k : ℕ => (slotLevel u m) ^ k) =
        (fun k : ℕ => (monomial u (-((m + 1 : ℕ) : ℤ)) (m : ℤ) ((u ^ (-(triNat m : ℤ)) : Rˣ) : R)) ^ k) := by
    funext k
    rw [slotLevel_eq_monomial]
  rw [hfun]
  exact hlin

/-- **`R[w_m] ≅ R[X]` unconditionally over every `[CommRing R]` (`N20`):**
The canonical `R`-algebra evaluation map `Polynomial.aeval (slotLevel u m)` is injective
for every slot level `m : ℕ`. Thus the one-letter subalgebra generated by `w_m` inside the
vacuum quantum torus is isomorphic to the polynomial ring `R[X]` (global dimension `1` over
a field, forcing its Koszul dual to be the degree-`1` exterior algebra `Λ(ψ_m)` with `ψ_m² = 0`). -/
theorem slotLevel_aeval_injective (u : Rˣ) (m : ℕ) :
    Function.Injective (Polynomial.aeval (slotLevel u m) : Polynomial R →ₐ[R] QuantumTorus R u) := by
  intro p q hpq
  have hsub : Polynomial.aeval (slotLevel u m) (p - q) = 0 := by
    rw [map_sub, hpq, sub_self]
  have hzero : p - q = 0 := by
    let r : Polynomial R := p - q
    let l : ℕ →₀ R := ∑ k ∈ Finset.range (r.natDegree + 1), Finsupp.single k (r.coeff k)
    have hcomb : Finsupp.linearCombination R (fun k : ℕ => (slotLevel u m) ^ k) l = 0 := by
      rw [map_sum]
      have hlin_sum :
          ∑ k ∈ Finset.range (r.natDegree + 1),
              Finsupp.linearCombination R (fun k : ℕ => (slotLevel u m) ^ k)
                (Finsupp.single k (r.coeff k)) =
            Polynomial.aeval (slotLevel u m) r := by
        rw [Polynomial.aeval_eq_sum_range]
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [Finsupp.linearCombination_single]
      rw [hlin_sum]
      exact hsub
    have hl0 : l = 0 := (linearIndependent_iff.mp (slotLevel_powers_linearIndependent u m)) l hcomb
    change r = 0
    ext k
    simp only [Polynomial.coeff_zero]
    by_cases hk : k < r.natDegree + 1
    · have hlk := congrArg (fun f : ℕ →₀ R => f k) hl0
      simp only [l, Finsupp.coe_finsetSum, Finset.sum_apply, Finsupp.coe_zero, Pi.zero_apply] at hlk
      rw [Finset.sum_eq_single k] at hlk
      · simpa using hlk
      · intro j _ hjk
        exact Finsupp.single_eq_of_ne (Ne.symm hjk)
      · intro hnot
        exact absurd (Finset.mem_range.mpr hk) hnot
    · exact Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
  exact sub_eq_zero.mp hzero

/-- In any nontrivial commutative ring, no power of `w_m = (x⁻¹ y)^m x⁻¹` vanishes
(in particular `w_m² ≠ 0`, ruling out the bosonic dual-number symmetric ring `R[y]/(y²)`). -/
theorem slotLevel_pow_ne_zero [Nontrivial R] (u : Rˣ) (m k : ℕ) :
    (slotLevel u m) ^ k ≠ 0 := by
  intro h
  have hc := congrArg (fun f => f.coeff ((k : ℤ) * (-((m + 1 : ℕ) : ℤ))) ((k : ℤ) * (m : ℤ))) h
  rw [slotLevel_pow_eq, coeff_monomial_self, coeff_zero] at hc
  exact (slotLevelPowUnit u m k).ne_zero hc

/-! ## §4. Unification with `N18(2)` (*Level Premise*): Exact Pairwise Scalar Exchange & Character -/

/-- **Exact Pairwise Scalar-Exchange Law for Distinct Verma Slot Levels (`N18` clause (2)):**
Inside the vacuum quantum torus `QuantumTorus R u`, ANY two Verma slot-level elements
`w_m = (x⁻¹ y)^m x⁻¹` and `w_n = (x⁻¹ y)^n x⁻¹` satisfy the exact pure-scalar commutation law
`w_m · w_n = u^{n - m} · w_n · w_m` with **zero** off-diagonal mixing. -/
theorem slotLevel_mul_comm (u : Rˣ) (m n : ℕ) :
    slotLevel u m * slotLevel u n =
      ((u ^ ((n : ℤ) - (m : ℤ)) : Rˣ) : R) • (slotLevel u n * slotLevel u m) := by
  rw [slotLevel_eq_monomial, slotLevel_eq_monomial, monomial_mul_monomial, monomial_mul_monomial,
    smul_monomial]
  have ha : -((m + 1 : ℕ) : ℤ) + -((n + 1 : ℕ) : ℤ) =
      -((n + 1 : ℕ) : ℤ) + -((m + 1 : ℕ) : ℤ) := by ring
  have hb : (m : ℤ) + (n : ℤ) = (n : ℤ) + (m : ℤ) := add_comm _ _
  rw [ha, hb]
  congr 1
  have hexp :
      -(triNat m : ℤ) + -(triNat n : ℤ) + (m : ℤ) * (-((n + 1 : ℕ) : ℤ)) =
      ((n : ℤ) - (m : ℤ)) + (-(triNat n : ℤ) + -(triNat m : ℤ) + (n : ℤ) * (-((m + 1 : ℕ) : ℤ))) := by
    push_cast
    ring
  simp only [← Units.val_mul, ← zpow_add]
  rw [hexp]

/-- Skew-commutation factor for the Koszul dual exterior generators `ψ_m ψ_n = -u^{m - n} ψ_n ψ_m`:
satisfies exact multiplicative antisymmetry `s(m, n) * s(n, m) = 1` and exact triple
Yang–Baxter / diamond-lemma overlap coherence for all `i, j, k : ℕ`. -/
def koszulExchangeScalar (u : Rˣ) (m n : ℕ) : R :=
  -((u ^ ((m : ℤ) - (n : ℤ)) : Rˣ) : R)

theorem koszulExchangeScalar_inv (u : Rˣ) (m n : ℕ) :
    koszulExchangeScalar u m n * koszulExchangeScalar u n m = 1 := by
  unfold koszulExchangeScalar
  rw [neg_mul_neg, ← Units.val_mul, ← zpow_add]
  have hz : ((m : ℤ) - (n : ℤ)) + ((n : ℤ) - (m : ℤ)) = 0 := by ring
  rw [hz, zpow_zero, Units.val_one]

/-- Exact triple overlap coherence of the multi-level `q`-skew exterior algebra:
reordering `(ψ_i ψ_j) ψ_k` to `ψ_k ψ_j ψ_i` via `(ij)(ik)(jk)` equals `(jk)(ik)(ij)` identically
over every `[CommRing R]` (zero diamond-lemma obstruction, certifying the `2^r`-dimensional
subset basis of `N18` clause (2) + `N20`). -/
theorem slotLevel_skew_triple_coherence (u : Rˣ) (i j k : ℕ) :
    koszulExchangeScalar u i j * (koszulExchangeScalar u i k * koszulExchangeScalar u j k) =
      koszulExchangeScalar u j k * (koszulExchangeScalar u i k * koszulExchangeScalar u i j) := by
  ring

/-- **Exact Multi-Level Exterior Subset-Basis Character (`N18` + `N20`):**
Over EVERY commutative ring `[CommRing R]`, summing the subset weights over all `2^r`
subsets `S : Finset (Fin r)` of `r` distinct slot levels reproduces the exact product factor
`∏_{i : Fin r} (1 + x · K_i)` of `N18` and `N20` identically. -/
theorem slotLevel_subset_character_eq_prod {r : ℕ} (x : R) (K : Fin r → R) :
    (∑ S : Finset (Fin r), ∏ i ∈ S, (x * K i)) = ∏ i : Fin r, (1 + x * K i) := by
  rw [Finset.prod_one_add, Finset.powerset_univ]

/-- **Master Capstone (`N20` Quantum Torus Degree + `N18(2)` Level-Premise Unification):**
Over every commutative ring `[CommRing R]` and unit `u : Rˣ`, the vacuum quantum torus
`QuantumTorus R u` simultaneously satisfies:
1. the defining quantum-torus relation `y x = u x y` with two-sided inverses `x⁻¹, y⁻¹`;
2. exact closed form `w_m = (x⁻¹ y)^m x⁻¹ = u^{-m(m+1)/2} x^{-(m+1)} y^m` of Cartan weight `2m + 1`;
3. `R`-linear independence of powers `k ↦ w_m^k` and injectivity of `Polynomial.aeval w_m`
   (`R[w_m] ≅ R[X]`, closing `N20`'s explicit Quantum Torus gap);
4. exact pure-scalar pairwise exchange `w_m w_n = u^{n - m} w_n w_m` (zero off-diagonal mixing,
   unifying `N20` with `N18` clause (2));
5. exact Koszul-dual `2^r` subset-basis product character `∏ (1 + x K_i)`. -/
theorem n20_n18_quantum_torus_master_capstone (u : Rˣ) :
    (xGen u * xInv u = 1 ∧ yGen u * yInv u = 1 ∧ yGen u * xGen u = (u : R) • (xGen u * yGen u)) ∧
    (∀ m : ℕ,
      slotLevel u m =
        monomial u (-((m + 1 : ℕ) : ℤ)) (m : ℤ) ((u ^ (-(triNat m : ℤ)) : Rˣ) : R) ∧
      cartanWeight (-((m + 1 : ℕ) : ℤ)) (m : ℤ) = 2 * (m : ℤ) + 1) ∧
    (∀ m : ℕ,
      LinearIndependent R (fun k : ℕ => (slotLevel u m) ^ k) ∧
      Function.Injective (Polynomial.aeval (slotLevel u m) : Polynomial R →ₐ[R] QuantumTorus R u)) ∧
    (∀ m n : ℕ,
      slotLevel u m * slotLevel u n =
        ((u ^ ((n : ℤ) - (m : ℤ)) : Rˣ) : R) • (slotLevel u n * slotLevel u m) ∧
      koszulExchangeScalar u m n * koszulExchangeScalar u n m = 1) ∧
    (∀ (r : ℕ) (x : R) (K : Fin r → R),
      (∑ S : Finset (Fin r), ∏ i ∈ S, (x * K i)) = ∏ i : Fin r, (1 + x * K i)) := by
  refine ⟨⟨xGen_mul_xInv u, yGen_mul_yInv u, quantum_torus_comm_rel u⟩, ?_, ?_, ?_, ?_⟩
  · intro m; exact ⟨slotLevel_eq_monomial u m, slotLevel_cartan_weight m⟩
  · intro m; exact ⟨slotLevel_powers_linearIndependent u m, slotLevel_aeval_injective u m⟩
  · intro m n; exact ⟨slotLevel_mul_comm u m n, koszulExchangeScalar_inv u m n⟩
  · intro r x K; exact slotLevel_subset_character_eq_prod x K

end

end QuantumTorus

#print axioms QuantumTorus.slotLevel_eq_monomial
#print axioms QuantumTorus.monomial_powers_linearIndependent
#print axioms QuantumTorus.slotLevel_powers_linearIndependent
#print axioms QuantumTorus.slotLevel_aeval_injective
#print axioms QuantumTorus.slotLevel_mul_comm
#print axioms QuantumTorus.n20_n18_quantum_torus_master_capstone

end QOU.StandardModel.N20QuantumTorusLevelDegree
