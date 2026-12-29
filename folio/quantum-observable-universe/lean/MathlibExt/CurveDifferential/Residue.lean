/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.RingTheory.LaurentSeries

/-!
# The residue of a differential along a Laurent expansion

Let `B` be a commutative `R`-algebra and `φ : B → R((t))` an algebra map, the expansion of the
functions of `B` at a point in a local parameter `t`. The residue of `f dg` is the coefficient of
`t⁻¹` in `φ f · (φ g)'`. This defines one `R`-linear functional on the Kähler differentials of
`B` (`existsUnique_residue`), and it vanishes on every exact differential (`residue_D`).
-/

set_option autoImplicit false

open KaehlerDifferential HahnSeries

namespace MathlibExt.CurveDifferential

variable {R : Type*} [CommRing R]

theorem coeff_derivative (f : LaurentSeries R) (n : ℤ) :
    (LaurentSeries.derivative R f).coeff n = (n + 1 : ℤ) • f.coeff (n + 1) := by
  simp [LaurentSeries.derivative_apply]

/-- The operator `t d/dt`. -/
def euler (f : LaurentSeries R) : LaurentSeries R where
  coeff n := (n : ℤ) • f.coeff n
  isPWO_support' := f.isPWO_support.mono fun n hn => by
    simp only [Function.mem_support] at hn ⊢
    intro h0; exact hn (by rw [h0, smul_zero])

theorem support_euler (f : LaurentSeries R) : (euler f).support ⊆ f.support := fun n hn => by
  simp only [mem_support, euler] at hn ⊢
  intro h0; exact hn (by rw [h0, smul_zero])

/-- `t d/dt` satisfies the product rule. -/
theorem euler_mul (f g : LaurentSeries R) : euler (f * g) = f * euler g + euler f * g := by
  ext n
  rw [coeff_add, coeff_mul_right' g.isPWO_support (support_euler g),
    coeff_mul_left' f.isPWO_support (support_euler f), ← Finset.sum_add_distrib]
  change (n : ℤ) • (f * g).coeff n = _
  rw [coeff_mul, Finset.smul_sum]
  refine Finset.sum_congr rfl fun ij hij => ?_
  have h : ij.1 + ij.2 = n := (Finset.mem_addAntidiagonal.1 hij).2.2
  change n • _ = f.coeff ij.1 * (ij.2 • g.coeff ij.2) + (ij.1 • f.coeff ij.1) * g.coeff ij.2
  rw [← h]
  simp only [zsmul_eq_mul]
  push_cast
  ring

theorem derivative_eq (f : LaurentSeries R) :
    LaurentSeries.derivative R f = single (-1) 1 * euler f := by
  ext n
  have h := coeff_single_mul_add (r := (1 : R)) (x := euler f) (a := n + 1) (b := -1)
  rw [show n + 1 + -1 = n by ring, one_mul] at h
  rw [coeff_derivative, h]
  rfl

/-- The product rule for the derivative of Laurent series. -/
theorem derivative_mul (f g : LaurentSeries R) : LaurentSeries.derivative R (f * g) =
    f * LaurentSeries.derivative R g + g * LaurentSeries.derivative R f := by
  simp only [derivative_eq, euler_mul]
  ring

/-- The derivative of a Laurent series has no term in `t⁻¹`. -/
theorem coeff_neg_one_derivative (f : LaurentSeries R) :
    (LaurentSeries.derivative R f).coeff (-1) = 0 := by
  rw [coeff_derivative]; simp

variable {B : Type*} [CommRing B] [Algebra R B]

theorem map_smul_expansion (φ : B →ₐ[R] LaurentSeries R) (a : R) (b : B) : φ (a • b) = a • φ b := by
  rw [Algebra.smul_def, map_mul, φ.commutes, HahnSeries.algebraMap_apply', PowerSeries.algebraMap_apply,
    ofPowerSeries_C, Algebra.algebraMap_self_apply, C_mul_eq_smul]

/-- **The residue.** There is exactly one linear functional on the differentials of `B` that sends
`f dg` to the coefficient of `t⁻¹` in `φ f · (φ g)'`. -/
theorem existsUnique_residue (φ : B →ₐ[R] LaurentSeries R) :
    ∃! res : Ω[B⁄R] →ₗ[R] R, ∀ f g : B,
      res (f • D R B g) = (φ f * LaurentSeries.derivative R (φ g)).coeff (-1) := by
  letI : Module B (LaurentSeries R) := Module.compHom _ φ.toRingHom
  have hsm : ∀ (b : B) (c : LaurentSeries R), b • c = φ b * c := fun _ _ => rfl
  haveI : IsScalarTower R B (LaurentSeries R) :=
    ⟨fun a b c => by
      rw [hsm, hsm, map_smul_expansion, ← C_mul_eq_smul, ← C_mul_eq_smul, mul_assoc]⟩
  let d : Derivation R B (LaurentSeries R) :=
    { toFun := fun g => LaurentSeries.derivative R (φ g)
      map_add' := fun g h => by rw [map_add, map_add]
      map_smul' := fun c g => by rw [map_smul_expansion, map_smul, RingHom.id_apply]
      map_one_eq_zero' := by
        have h := derivative_mul (1 : LaurentSeries R) 1
        rw [one_mul, one_mul] at h
        change LaurentSeries.derivative R (φ 1) = 0
        rw [map_one]
        exact left_eq_add.1 h
      leibniz' := fun g h => by
        change LaurentSeries.derivative R (φ (g * h)) = φ g * _ + φ h * _
        rw [map_mul, derivative_mul]
        rfl }
  let c : LaurentSeries R →ₗ[R] R :=
    { toFun := fun f => f.coeff (-1), map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  have hd : ∀ f g : B, d.liftKaehlerDifferential (f • D R B g)
      = φ f * LaurentSeries.derivative R (φ g) := fun f g => by
    rw [map_smul, Derivation.liftKaehlerDifferential_comp_D]; rfl
  refine ⟨c.comp (d.liftKaehlerDifferential.restrictScalars R), fun f g => ?_, fun res h => ?_⟩
  · change (d.liftKaehlerDifferential (f • D R B g)).coeff (-1) = _
    rw [hd]
  · refine LinearMap.ext fun w => ?_
    have key : ∀ b : B, res (b • w) = (d.liftKaehlerDifferential (b • w)).coeff (-1) := by
      have hw : w ∈ Submodule.span B (Set.range (D R B)) := by
        rw [span_range_derivation]; trivial
      induction hw using Submodule.span_induction with
      | mem x hx =>
        obtain ⟨g, rfl⟩ := hx
        intro b
        rw [h, hd]
      | zero => intro b; rw [smul_zero, map_zero, map_zero, coeff_zero]
      | add x y _ _ hx hy =>
        intro b
        rw [smul_add, map_add, map_add, coeff_add, hx, hy]
      | smul a x _ hx => intro b; rw [smul_smul]; exact hx _
    have h1 := key 1
    rwa [one_smul] at h1

/-- **An exact differential has residue zero** at every point. -/
theorem residue_D (φ : B →ₐ[R] LaurentSeries R) (res : Ω[B⁄R] →ₗ[R] R)
    (h : ∀ f g : B, res (f • D R B g) = (φ f * LaurentSeries.derivative R (φ g)).coeff (-1))
    (g : B) : res (D R B g) = 0 := by
  have h1 := h 1 g
  rwa [one_smul, map_one, one_mul, coeff_neg_one_derivative] at h1

end MathlibExt.CurveDifferential
