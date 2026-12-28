/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.UnitParticlePrincipalPart

/-!
# The Reeb residue and the quantisation of the topological charge

Forms `f(t) dt` on the punctured formal disc at `z = 1`, with `t = z - 1`, are Laurent series `f`.
The weight of `tⁿ dt` is `n + 1`, so that `dt / t` has weight `0`.

* `reebStep u`: the Reeb step of a unit `u` on forms, `tⁿ dt ↦ u ^ (n + 1) tⁿ dt`, and
  `reebDeriv u = reebStep u - id`, the Reeb derivation.
* `IsThermal u`: `u ^ m - 1` is a unit for every `m ≠ 0` (no root of unity; the thermal step).
* `res`: the Reeb residue, `f ↦ f₋₁ t⁻¹`. For a thermal `u` it is the only operator whose
  values are killed by the Reeb derivation and which changes a form only by a Reeb derivative
  (`res_unique`). In particular the identity is not a Reeb residue (`id_ne_res`).
* `IsObserverTrace u Φ`: `Φ` is `R`-linear, kills Reeb derivatives, and gives `dt / t` the charge
  `1`. The residue coefficient is one (`isObserverTrace_residueTrace`).
* `ChargeQuantisation u h`: every observer trace gives `dz / log_q z` the charge `1`.
  `chargeQuantisation`: this holds for every thermal `u` and every `h`, and
  `Φ ω = Φ (res ω) = ω₋₁` for every observer trace and every form (`observerTrace_eq`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.ReebResidue

variable {R : Type*} [CommRing R]

/-- The Reeb step of `u` on forms: `tⁿ dt ↦ u ^ (n + 1) tⁿ dt`. -/
def reebStep (u : Rˣ) (f : LaurentSeries R) : LaurentSeries R where
  coeff n := ((u ^ (n + 1) : Rˣ) : R) * f.coeff n
  isPWO_support' := f.isPWO_support.mono fun n hn => by
    simp only [Function.mem_support] at hn ⊢
    intro h0; exact hn (by rw [h0, mul_zero])

/-- The Reeb derivation `ξ_u = φ_u - id` on forms. -/
def reebDeriv (u : Rˣ) (f : LaurentSeries R) : LaurentSeries R := reebStep u f - f

theorem coeff_reebDeriv (u : Rˣ) (f : LaurentSeries R) (n : ℤ) :
    (reebDeriv u f).coeff n = (((u ^ (n + 1) : Rˣ) : R) - 1) * f.coeff n := by
  rw [reebDeriv, HahnSeries.coeff_sub, sub_mul, one_mul]; rfl

theorem coeff_reebDeriv_neg_one (u : Rˣ) (f : LaurentSeries R) :
    (reebDeriv u f).coeff (-1) = 0 := by
  rw [coeff_reebDeriv, show (-1 : ℤ) + 1 = 0 by norm_num, zpow_zero, Units.val_one, sub_self,
    zero_mul]

/-- The thermal step: `u ^ m - 1` is a unit for every `m ≠ 0`. -/
def IsThermal (u : Rˣ) : Prop := ∀ m : ℤ, m ≠ 0 → IsUnit (((u ^ m : Rˣ) : R) - 1)

/-- **The Reeb residue**: `f ↦ f₋₁ t⁻¹`, the part of weight `0`. -/
def res (f : LaurentSeries R) : LaurentSeries R := HahnSeries.single (-1) (f.coeff (-1))

theorem reebDeriv_res (u : Rˣ) (f : LaurentSeries R) : reebDeriv u (res f) = 0 := by
  ext n
  rw [coeff_reebDeriv, HahnSeries.coeff_zero, res]
  by_cases hn : n = -1
  · rw [hn, show (-1 : ℤ) + 1 = 0 by norm_num, zpow_zero, Units.val_one, sub_self, zero_mul]
  · rw [HahnSeries.coeff_single_of_ne hn, mul_zero]

/-- A form killed by the Reeb derivation of a thermal step is a multiple of `dt / t`. -/
theorem eq_res_of_reebDeriv_eq_zero {u : Rˣ} (hu : IsThermal u) {f : LaurentSeries R}
    (hf : reebDeriv u f = 0) : f = res f := by
  ext n
  rw [res]
  by_cases hn : n = -1
  · rw [hn, HahnSeries.coeff_single_same]
  · rw [HahnSeries.coeff_single_of_ne hn]
    have h1 := congrArg (fun g : LaurentSeries R => g.coeff n) hf
    simp only [coeff_reebDeriv, HahnSeries.coeff_zero] at h1
    exact (hu (n + 1) (by omega)).mul_right_eq_zero.1 h1

/-- For a thermal step, every form differs from its residue by a Reeb derivative. -/
theorem exists_reebDeriv_eq_sub_res {u : Rˣ} (hu : IsThermal u) (f : LaurentSeries R) :
    ∃ g : LaurentSeries R, reebDeriv u g = f - res f := by
  let c : ℤ → R := fun n =>
    if hn : n = -1 then 0 else (((hu (n + 1) (by omega)).unit⁻¹ : Rˣ) : R) * f.coeff n
  have hc : Function.support c ⊆ Function.support f.coeff := fun n hn => by
    simp only [Function.mem_support, c] at hn ⊢
    intro h0; apply hn; split_ifs <;> simp [h0]
  refine ⟨⟨c, f.isPWO_support.mono hc⟩, ?_⟩
  ext n
  rw [coeff_reebDeriv, HahnSeries.coeff_sub, res]
  by_cases hn : n = -1
  · subst hn
    rw [HahnSeries.coeff_single_same, sub_self, show (-1 : ℤ) + 1 = 0 by norm_num, zpow_zero,
      Units.val_one, sub_self, zero_mul]
  · rw [HahnSeries.coeff_single_of_ne hn, sub_zero]
    show _ * c n = _
    simp only [c, dif_neg hn, ← mul_assoc]
    rw [IsUnit.mul_val_inv, one_mul]

/-- **The Reeb residue is determined by the Reeb derivation.** For a thermal step, an operator
whose values are killed by `ξ_u`, and which changes each form by a value of `ξ_u`, is `res`. -/
theorem res_unique {u : Rˣ} (hu : IsThermal u) (P : LaurentSeries R → LaurentSeries R)
    (h1 : ∀ f, reebDeriv u (P f) = 0) (h2 : ∀ f, ∃ g, reebDeriv u g = f - P f)
    (f : LaurentSeries R) :
    P f = res f := by
  obtain ⟨g, hg⟩ := h2 f
  have hc := congrArg (fun x : LaurentSeries R => x.coeff (-1)) hg
  simp only [coeff_reebDeriv_neg_one, HahnSeries.coeff_sub] at hc
  rw [eq_res_of_reebDeriv_eq_zero hu (h1 f), res, res, (sub_eq_zero.1 hc.symm).symm]

/-- **The identity is not a Reeb residue**: the form `dt` is not killed by the Reeb derivation. -/
theorem id_ne_res [Nontrivial R] {u : Rˣ} (hu : IsThermal u) :
    ¬ ∀ f : LaurentSeries R, reebDeriv u f = 0 := by
  intro h
  have h1 := congrArg (fun x : LaurentSeries R => x.coeff 0) (h (HahnSeries.single 0 1))
  simp only [coeff_reebDeriv, HahnSeries.coeff_single_same, mul_one, HahnSeries.coeff_zero,
    zero_add] at h1
  exact (hu 1 one_ne_zero).ne_zero h1

/-- **An observer trace on forms**: `R`-linear, killing Reeb derivatives, with `Φ (dt / t) = 1`. -/
structure IsObserverTrace (u : Rˣ) (Φ : LaurentSeries R →ₗ[R] R) : Prop where
  reeb : ∀ g, Φ (reebDeriv u g) = 0
  norm : Φ (HahnSeries.single (-1) 1) = 1

/-- The residue coefficient `f ↦ f₋₁`. -/
def residueTrace : LaurentSeries R →ₗ[R] R where
  toFun f := f.coeff (-1)
  map_add' _ _ := HahnSeries.coeff_add
  map_smul' _ _ := HahnSeries.coeff_smul

theorem isObserverTrace_residueTrace (u : Rˣ) : IsObserverTrace u (residueTrace (R := R)) :=
  ⟨fun g => coeff_reebDeriv_neg_one u g, HahnSeries.coeff_single_same _ _⟩

/-- Every observer trace reads off the residue: `Φ ω = Φ (res ω) = ω₋₁`. -/
theorem observerTrace_eq {u : Rˣ} (hu : IsThermal u) {Φ : LaurentSeries R →ₗ[R] R}
    (hΦ : IsObserverTrace u Φ) (f : LaurentSeries R) :
    Φ f = Φ (res f) ∧ Φ (res f) = f.coeff (-1) := by
  obtain ⟨g, hg⟩ := exists_reebDeriv_eq_sub_res hu f
  have h1 : Φ (f - res f) = 0 := by rw [← hg]; exact hΦ.reeb g
  refine ⟨sub_eq_zero.1 ((map_sub Φ f (res f)).symm.trans h1), ?_⟩
  rw [res, show (HahnSeries.single (-1) (f.coeff (-1)) : LaurentSeries R) =
    f.coeff (-1) • HahnSeries.single (-1) 1 by
      ext n
      rw [HahnSeries.coeff_smul, HahnSeries.coeff_single, HahnSeries.coeff_single]
      split_ifs <;> simp,
    map_smul, hΦ.norm, smul_eq_mul, mul_one]

variable [Algebra ℚ R]

/-- **The quantisation of the topological charge**: every observer trace gives the unit form
`dz / log_q z` the charge `1`. -/
def ChargeQuantisation (u : Rˣ) (h : R) : Prop :=
  ∀ Φ : LaurentSeries R →ₗ[R] R, IsObserverTrace u Φ →
    Φ (UnitParticlePrincipalPart.unitForm h) = 1 ∧
      Φ (res (UnitParticlePrincipalPart.unitForm h)) = 1

/-- **The topological charge is quantised**, for every thermal Reeb step and every `h`. -/
theorem chargeQuantisation {u : Rˣ} (hu : IsThermal u) (h : R) : ChargeQuantisation u h := by
  intro Φ hΦ
  obtain ⟨e1, e2⟩ := observerTrace_eq hu hΦ (UnitParticlePrincipalPart.unitForm h)
  rw [UnitParticlePrincipalPart.coeff_unitForm_neg_one] at e2
  exact ⟨e1.trans e2, e2⟩

/-- A thermal step exists: `u = 2` over `ℚ`. -/
theorem isThermal_two : IsThermal (Units.mk0 (2 : ℚ) two_ne_zero) := by
  intro m hm
  rw [Units.val_zpow_eq_zpow_val, Units.val_mk0]
  refine Ne.isUnit (sub_ne_zero.2 ?_)
  rw [Ne, zpow_eq_one_iff_right₀ (by norm_num) (by norm_num)]
  exact hm

end MathlibExt.ReebResidue
