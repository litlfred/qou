/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.QuantumLanglands.BettiTorus

/-!
# The torus case of q-geometric Langlands: the normalisation does not fix the equivalence

Page: `prop:q-gl-torus-case`.

For a torus the correspondence `MathlibExt.BettiTorus.spectral` is an equivalence for every unit `q`
and takes the shift of the degree to the tensor product with a character. This file adds what the
normalisation of property 1 can and cannot do.

* `twist`: a character `χ` of `L` gives an automorphism `X_v ↦ χ v • X_v` of the quantum torus. It
  fixes the scalars, so it keeps the condition `IsSpectral` in every degree, and it commutes with
  the shift of the degree. Composing the correspondence with it gives another equivalence with the
  same Hecke property, and it sends the structure sheaf to a module isomorphic to it (`twist` is
  itself that isomorphism).
* `char_eq_of_commute`: over a domain, if a nonzero `u` satisfies `χ v • X_v u = u X_v` for all `v`,
  then `χ v = q ^ (c w v - c v w)` for some `w`. Such a `u` is what an isomorphism between the
  twisted equivalence and the original one gives at the structure sheaf.
* `commute_basis`: conversely, for `χ v = q ^ (c w v - c v w)` the monomial `X_w` is such a `u`.
* `sign_char_not_inner`: if `q` is not a root of unity and `2 ≠ 0`, the sign character
  `v ↦ (-1) ^ f v` of a linear form with `f v₀ = 1` is not of that form.
* `char_eq_one_of_commute_one`: at `q = 1` only the trivial character is of that form.
-/

set_option autoImplicit false

open MathlibExt.Cluster.QuantumMutation

namespace QOU.QGeometricLanglands.TorusCase

variable {R : Type*} [CommRing R] {L : Type*} [AddCommGroup L] {q : Rˣ} {c : L →+ L →+ ℤ}

/-- A character `χ` of `L` with values in the units. -/
structure IsChar (χ : L → Rˣ) : Prop where
  zero : χ 0 = 1
  add : ∀ v w, χ (v + w) = χ v * χ w

theorem twist_isTorus {χ : L → Rˣ} (hχ : IsChar χ) :
    IsTorus q c fun v => ((χ v : Rˣ) : R) • QTorus.basis q c v where
  zero := by rw [hχ.zero, Units.val_one, one_smul, (QTorus.isTorus q c).zero]
  mul v w := by
    rw [smul_mul_smul_comm, (QTorus.isTorus q c).mul, smul_smul, smul_smul, hχ.add, Units.val_mul]
    ring_nf

/-- The automorphism `X_v ↦ χ v • X_v` of the quantum torus. -/
noncomputable def twist {χ : L → Rˣ} (hχ : IsChar χ) : QTorus q c →ₐ[R] QTorus q c :=
  MathlibExt.Cluster.QuantumTorusField.torusHom (twist_isTorus (q := q) (c := c) hχ)

theorem twist_basis {χ : L → Rˣ} (hχ : IsChar χ) (v : L) :
    twist (q := q) (c := c) hχ (QTorus.basis q c v) = ((χ v : Rˣ) : R) • QTorus.basis q c v :=
  MathlibExt.Cluster.QuantumTorusField.torusHom_basis _ v

/-- Two algebra maps out of the quantum torus that agree on the basis are equal. -/
theorem algHom_ext {A : Type*} [Ring A] [Algebra R A] {φ ψ : QTorus q c →ₐ[R] A}
    (h : ∀ v, φ (QTorus.basis q c v) = ψ (QTorus.basis q c v)) : φ = ψ :=
  AlgHom.toLinearMap_injective ((QTorus.basis q c).ext h)

theorem IsChar.inv {χ : L → Rˣ} (hχ : IsChar χ) : IsChar fun v => (χ v)⁻¹ where
  zero := by rw [hχ.zero, inv_one]
  add v w := by rw [hχ.add, mul_inv]

/-- The twist is an automorphism: its inverse is the twist by `χ⁻¹`. -/
theorem twist_inv_comp {χ : L → Rˣ} (hχ : IsChar χ) :
    (twist (q := q) (c := c) hχ.inv).comp (twist hχ) = AlgHom.id R _ :=
  algHom_ext fun v => by
    rw [AlgHom.comp_apply, twist_basis, map_smul, twist_basis, smul_smul, ← Units.val_mul,
      mul_inv_cancel, Units.val_one, one_smul, AlgHom.id_apply]

theorem twist_comp_inv {χ : L → Rˣ} (hχ : IsChar χ) :
    (twist (q := q) (c := c) hχ).comp (twist hχ.inv) = AlgHom.id R _ :=
  algHom_ext fun v => by
    rw [AlgHom.comp_apply, twist_basis, map_smul, twist_basis, smul_smul, ← Units.val_mul,
      inv_mul_cancel, Units.val_one, one_smul, AlgHom.id_apply]

/-- The twist fixes the scalars; so in degree `l` the scalar `q ^ κ l m` acts on the twisted module
as on the original one, and `IsSpectral` is kept. -/
theorem twist_algebraMap {χ : L → Rˣ} (hχ : IsChar χ) (r : R) :
    twist (q := q) (c := c) hχ (algebraMap R _ r) = algebraMap R _ r :=
  (twist hχ).commutes r

/-! ### Coefficients of a product with a basis element -/

theorem repr_basis_mul (v w : L) (x : QTorus q c) :
    (QTorus.basis q c).repr (QTorus.basis q c v * x) (v + w) =
      ((q ^ c v w : Rˣ) : R) * (QTorus.basis q c).repr x w := by
  have : ((Finsupp.lapply (v + w)).comp ((QTorus.basis q c).repr.toLinearMap.comp
      (LinearMap.mulLeft R (QTorus.basis q c v))) : QTorus q c →ₗ[R] R) =
      ((q ^ c v w : Rˣ) : R) • ((Finsupp.lapply w).comp (QTorus.basis q c).repr.toLinearMap) := by
    refine (QTorus.basis q c).ext fun u => ?_
    simp only [LinearMap.comp_apply, LinearMap.mulLeft_apply, LinearEquiv.coe_coe,
      Finsupp.lapply_apply, LinearMap.smul_apply, (QTorus.isTorus q c).mul, map_smul,
      Module.Basis.repr_self, smul_eq_mul]
    by_cases h : u = w
    · subst h; simp
    · have h' : v + u ≠ v + w := fun e => h (add_left_cancel e)
      classical
      rw [Finsupp.single_apply, if_neg h', Finsupp.single_apply, if_neg h, mul_zero, mul_zero]
  exact LinearMap.congr_fun this x

theorem repr_mul_basis (v w : L) (x : QTorus q c) :
    (QTorus.basis q c).repr (x * QTorus.basis q c v) (w + v) =
      ((q ^ c w v : Rˣ) : R) * (QTorus.basis q c).repr x w := by
  have : ((Finsupp.lapply (w + v)).comp ((QTorus.basis q c).repr.toLinearMap.comp
      (LinearMap.mulRight R (QTorus.basis q c v))) : QTorus q c →ₗ[R] R) =
      ((q ^ c w v : Rˣ) : R) • ((Finsupp.lapply w).comp (QTorus.basis q c).repr.toLinearMap) := by
    refine (QTorus.basis q c).ext fun u => ?_
    simp only [LinearMap.comp_apply, LinearMap.mulRight_apply, LinearEquiv.coe_coe,
      Finsupp.lapply_apply, LinearMap.smul_apply, (QTorus.isTorus q c).mul, map_smul,
      Module.Basis.repr_self, smul_eq_mul]
    by_cases h : u = w
    · subst h; simp
    · have h' : u + v ≠ w + v := fun e => h (add_right_cancel e)
      classical
      rw [Finsupp.single_apply, if_neg h', Finsupp.single_apply, if_neg h, mul_zero, mul_zero]
  exact LinearMap.congr_fun this x

/-! ### Which twists are isomorphic to the identity -/

/-- **Only inner characters.** Over a domain, if a nonzero `u` satisfies `χ v • X_v u = u X_v` for
all `v`, then `χ` is `v ↦ q ^ (c w v - c v w)` for some `w`. -/
theorem char_eq_of_commute [IsDomain R] {χ : L → Rˣ} {u : QTorus q c} (hu : u ≠ 0)
    (h : ∀ v, ((χ v : Rˣ) : R) • (QTorus.basis q c v * u) = u * QTorus.basis q c v) :
    ∃ w, ∀ v, χ v = q ^ (c w v - c v w) := by
  obtain ⟨w, hw⟩ : ∃ w, (QTorus.basis q c).repr u w ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hu ((QTorus.basis q c).repr.injective (by ext w; simpa using hall w))
  refine ⟨w, fun v => ?_⟩
  have e := congrArg (fun x => (QTorus.basis q c).repr x (v + w)) (h v)
  simp only [map_smul, Finsupp.smul_apply, smul_eq_mul] at e
  rw [repr_basis_mul, add_comm v w, repr_mul_basis, ← mul_assoc] at e
  have e2 := mul_right_cancel₀ hw e
  apply Units.ext
  rw [zpow_sub, Units.val_mul, ← e2, mul_assoc, ← Units.val_mul, mul_inv_cancel,
    Units.val_one, mul_one]

/-- Conversely, for `χ v = q ^ (c w v - c v w)` the monomial `X_w` commutes in this way. -/
theorem commute_basis (w v : L) :
    ((q ^ (c w v - c v w) : Rˣ) : R) • (QTorus.basis q c v * QTorus.basis q c w) =
      QTorus.basis q c w * QTorus.basis q c v := by
  rw [(QTorus.isTorus q c).mul, (QTorus.isTorus q c).mul, smul_smul, ← Units.val_mul, ← zpow_add,
    add_comm v w]
  congr 3
  ring

/-- **A character that is not inner.** If `q` is not a root of unity and `2 ≠ 0` in the domain `R`,
the sign character `v ↦ (-1) ^ f v` of a linear form `f` with `f v₀ = 1` is not of the form
`v ↦ q ^ (c w v - c v w)`. -/
theorem sign_char_not_inner [IsDomain R] (hq : ∀ n : ℤ, q ^ n = 1 → n = 0) (h2 : (2 : R) ≠ 0)
    (f : L →+ ℤ) {v₀ : L} (hf : f v₀ = 1) (w : L) :
    ¬ ∀ v, ((-1 : Rˣ) ^ f v) = q ^ (c w v - c v w) := by
  intro h
  have e := h v₀
  rw [hf, zpow_one] at e
  have e2 : q ^ (2 * (c w v₀ - c v₀ w)) = 1 := by
    rw [mul_comm, zpow_mul, ← e]; simp
  have hn := hq _ e2
  have h0 : c w v₀ - c v₀ w = 0 := by omega
  rw [h0, zpow_zero] at e
  apply h2
  have := congrArg (fun u : Rˣ => (u : R)) e
  simp only [Units.val_neg, Units.val_one] at this
  linear_combination -this

/-- At `q = 1` the only inner character is the trivial one. -/
theorem char_eq_one_of_commute_one [IsDomain R] {c : L →+ L →+ ℤ} {χ : L → Rˣ}
    {u : QTorus (1 : Rˣ) c} (hu : u ≠ 0)
    (h : ∀ v, ((χ v : Rˣ) : R) • (QTorus.basis 1 c v * u) = u * QTorus.basis 1 c v) (v : L) :
    χ v = 1 := by
  obtain ⟨w, hw⟩ := char_eq_of_commute hu h
  rw [hw, one_zpow]

end QOU.QGeometricLanglands.TorusCase
