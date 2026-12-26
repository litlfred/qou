/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.IntervalCases

set_option autoImplicit false

/-!
# Cancelling one free summand

Over any commutative ring `R`:

* `Module.subsingleton_of_prod_equiv`: `P × R ≃ R` forces `P = 0`;
* `Module.nonempty_equiv_of_prod_equiv`: `P × R ≃ R × R` forces `P ≃ R`. The summand is the kernel
  of a unimodular row `(a, b)`, which `(-b, a)` generates;
* `Module.nonempty_equiv_fin_of_prod_equiv`: both, for functions on `Fin`.

-- Ref: [lam2006] Lam, Serre's Problem on Projective Modules, Springer 2006, I.4
-/

namespace Module

variable {R P : Type*} [CommRing R] [AddCommGroup P] [Module R P]

theorem subsingleton_of_prod_equiv (e : (P × R) ≃ₗ[R] R) : Subsingleton P := by
  have h1 : e (0, 1) * (e.symm 1).2 = 1 := by
    have : e (0, 1) • e.symm 1 = (0, 1) := by
      rw [← map_smul, smul_eq_mul, mul_one, e.symm_apply_apply]
    simpa using congrArg Prod.snd this
  refine subsingleton_of_forall_eq 0 fun p => ?_
  have h2 : e (p, 0) * (e.symm 1).2 = 0 := by
    have : e (p, 0) • e.symm 1 = (p, 0) := by
      rw [← map_smul, smul_eq_mul, mul_one, e.symm_apply_apply]
    simpa using congrArg Prod.snd this
  have h3 : e (p, 0) = 0 := by linear_combination e (0, 1) * h2 - e (p, 0) * h1
  exact congrArg Prod.fst ((map_eq_zero_iff e e.injective).1 h3)

theorem nonempty_equiv_of_prod_equiv (e : (P × R) ≃ₗ[R] R × R) : Nonempty (P ≃ₗ[R] R) := by
  set a := (e.symm (1, 0)).2 with ha
  set b := (e.symm (0, 1)).2 with hb
  have hφ : ∀ z : R × R, (e.symm z).2 = z.1 * a + z.2 * b := fun z => by
    have : z = z.1 • (1, 0) + z.2 • (0, 1) := by ext <;> simp
    conv_lhs => rw [this, map_add, map_smul, map_smul]
    simp [ha, hb]
  set u := (e (0, 1)).1 with hu
  set v := (e (0, 1)).2 with hv
  have h1 : u * a + v * b = 1 := by
    have := hφ (e (0, 1)); rw [e.symm_apply_apply] at this; exact this.symm
  refine ⟨LinearEquiv.ofLinear
    ((u • LinearMap.snd R R R - v • LinearMap.fst R R R) ∘ₗ e.toLinearMap ∘ₗ LinearMap.inl R P R)
    (LinearMap.fst R P R ∘ₗ e.symm.toLinearMap ∘ₗ LinearMap.toSpanSingleton R (R × R) (-b, a))
    ?_ ?_⟩
  · refine LinearMap.ext_ring ?_
    have h2 : (e.symm (-b, a)).2 = 0 := by rw [hφ]; ring
    have h3 : e ((e.symm (-b, a)).1, 0) = (-b, a) := by
      rw [← h2, Prod.mk.eta, e.apply_symm_apply]
    simp only [LinearMap.comp_apply, LinearMap.toSpanSingleton_apply, one_smul, LinearMap.id_apply,
      LinearEquiv.coe_coe, LinearMap.fst_apply, LinearMap.inl_apply, h3, LinearMap.sub_apply,
      LinearMap.smul_apply, LinearMap.snd_apply, smul_eq_mul]
    linear_combination h1
  · ext p
    have h2 := hφ (e (p, 0))
    rw [e.symm_apply_apply] at h2
    set z := e (p, 0) with hz
    have h3 : (u * z.2 - v * z.1) • ((-b, a) : R × R) = z := by
      ext
      · simp only [Prod.smul_mk, smul_eq_mul]; linear_combination z.1 * h1 + u * h2
      · simp only [Prod.smul_mk, smul_eq_mul]; linear_combination z.2 * h1 + v * h2
    simp only [LinearMap.comp_apply, LinearMap.toSpanSingleton_apply, LinearMap.id_apply,
      LinearEquiv.coe_coe, LinearMap.fst_apply, LinearMap.inl_apply, LinearMap.sub_apply,
      LinearMap.smul_apply, LinearMap.snd_apply, smul_eq_mul, ← hz, h3]
    rw [hz, e.symm_apply_apply]

/-- If `P × R^m ≃ R^a × R^b` with `m ≤ 1` and `p + m = a + b`, `p ≤ 1`, then `P ≃ R^p`. -/
theorem nonempty_equiv_fin_of_prod_equiv {m a b p : ℕ} (hm : m ≤ 1) (hp : p ≤ 1)
    (h : p + m = a + b) (e : (P × (Fin m → R)) ≃ₗ[R] (Fin a → R) × (Fin b → R)) :
    Nonempty (P ≃ₗ[R] (Fin p → R)) := by
  have e' : (P × (Fin m → R)) ≃ₗ[R] (Fin (p + m) → R) :=
    e ≪≫ₗ (LinearEquiv.sumArrowLequivProdArrow (Fin a) (Fin b) R R).symm ≪≫ₗ
      LinearEquiv.funCongrLeft R R ((finCongr h).trans finSumFinEquiv.symm)
  interval_cases m
  · exact ⟨(LinearEquiv.prodUnique (R := R) (M := P) (M₂ := Fin 0 → R)).symm ≪≫ₗ e'⟩
  · let s : (P × R) ≃ₗ[R] (Fin (p + 1) → R) :=
      (LinearEquiv.prodCongr (LinearEquiv.refl R P) (LinearEquiv.funUnique (Fin 1) R R).symm) ≪≫ₗ e'
    interval_cases p
    · haveI := subsingleton_of_prod_equiv (s ≪≫ₗ LinearEquiv.funUnique (Fin 1) R R)
      exact ⟨LinearEquiv.ofSubsingleton P _⟩
    · obtain ⟨f⟩ := nonempty_equiv_of_prod_equiv (s ≪≫ₗ LinearEquiv.finTwoArrow R R)
      exact ⟨f ≪≫ₗ (LinearEquiv.funUnique (Fin 1) R R).symm⟩

end Module
