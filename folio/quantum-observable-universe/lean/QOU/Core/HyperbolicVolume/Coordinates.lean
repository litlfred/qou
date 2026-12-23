import QOU.Core.HyperbolicVolume.LorentzForm
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Alternating.Uncurry.Fin
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.FinCases
import Mathlib.Data.Complex.BigOperators
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

set_option autoImplicit false

/-!
# Coordinates on Hermitian `2 × 2` matrices and four-vector determinants

`V = ℝ × ℂ × ℝ` is a real vector space of dimension four, with coordinates
`rowV (a, w, c) = (a, Re w, Im w, c)`. The orientation is the alternating form `det4`, the
determinant in the basis these coordinates define. It gives:

* `plucker`: five vectors satisfy `Σⱼ (−1)ʲ det4 (X ∘ δⱼ) • Xⱼ = 0`, because the alternating
  `5`-form `Σⱼ (−1)ʲ φ(Xⱼ) det4 (X ∘ δⱼ)` vanishes on a four-dimensional space;
* a family with `det4 ≠ 0` is a basis (`eq_zero_of_det4_ne_zero`,
  `exists_coords_of_det4_ne_zero`), and one with `det4 = 0` is killed by a nonzero functional
  (`exists_lin_kill`).
-/

namespace QOU.HyperbolicVolume

/-- The linear functional `(a, w, c) ↦ x₀ a + x₁ Re w + x₂ Im w + x₃ c`. -/
def lin (x : Fin 4 → ℝ) (X : ℝ × ℂ × ℝ) : ℝ :=
  x 0 * X.1 + x 1 * X.2.1.re + x 2 * X.2.1.im + x 3 * X.2.2

theorem lin_add (x : Fin 4 → ℝ) (X Y : ℝ × ℂ × ℝ) : lin x (X + Y) = lin x X + lin x Y := by
  simp only [lin, Prod.fst_add, Prod.snd_add, Complex.add_re, Complex.add_im]; ring

theorem lin_smul (x : Fin 4 → ℝ) (s : ℝ) (X : ℝ × ℂ × ℝ) : lin x (s • X) = s * lin x X := by
  simp only [lin, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
  ring

theorem lin_zero (x : Fin 4 → ℝ) : lin x 0 = 0 := by simp [lin]

theorem lin_fsum {ι : Type*} (x : Fin 4 → ℝ) (s : Finset ι) (c : ι → ℝ) (X : ι → ℝ × ℂ × ℝ) :
    lin x (∑ i ∈ s, c i • X i) = ∑ i ∈ s, c i * lin x (X i) := by
  induction s using Finset.cons_induction with
  | empty => simp [lin_zero]
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, lin_add, lin_smul, ih]

theorem lin_sum (x : Fin 4 → ℝ) (μ : Fin 4 → ℝ) (Y : Fin 4 → ℝ × ℂ × ℝ) :
    lin x (∑ i, μ i • Y i) = ∑ i, μ i * lin x (Y i) := lin_fsum x _ μ Y

/-- The coordinates of `(a, w, c)` in `ℝ⁴`. -/
def rowV (X : ℝ × ℂ × ℝ) : Fin 4 → ℝ := ![X.1, X.2.1.re, X.2.1.im, X.2.2]

theorem rowV_fsum {ι : Type*} (s : Finset ι) (c : ι → ℝ) (X : ι → ℝ × ℂ × ℝ) (r : Fin 4) :
    rowV (∑ i ∈ s, c i • X i) r = ∑ i ∈ s, c i * rowV (X i) r := by
  fin_cases r <;>
    simp [rowV, Prod.fst_sum, Prod.snd_sum, Complex.re_sum, Complex.im_sum]

theorem rowV_smul (r : ℝ) (X : ℝ × ℂ × ℝ) (s : Fin 4) : rowV (r • X) s = r * rowV X s := by
  fin_cases s <;> simp [rowV]

theorem rowV_inj {X Y : ℝ × ℂ × ℝ} (h : ∀ r, rowV X r = rowV Y r) : X = Y := by
  obtain ⟨a, w, c⟩ := X; obtain ⟨a', w', c'⟩ := Y
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
  simp [rowV] at h0 h1 h2 h3
  exact Prod.ext h0 (Prod.ext (Complex.ext h1 h2) h3)

/-- The coordinates as a linear equivalence `V ≃ ℝ⁴`. -/
noncomputable def eqvV : (ℝ × ℂ × ℝ) ≃ₗ[ℝ] (Fin 4 → ℝ) where
  toFun := rowV
  invFun v := (v 0, ⟨v 1, v 2⟩, v 3)
  map_add' X Y := by funext r; fin_cases r <;> simp [rowV]
  map_smul' s X := by funext r; fin_cases r <;> simp [rowV]
  left_inv X := by obtain ⟨a, w, c⟩ := X; simp [rowV]
  right_inv v := by funext r; fin_cases r <;> simp [rowV]

/-- The basis these coordinates define. -/
noncomputable def bV : Module.Basis (Fin 4) ℝ (ℝ × ℂ × ℝ) := Module.Basis.ofEquivFun eqvV

/-- The orientation of four Hermitian matrices: their determinant in the basis `bV`. -/
noncomputable def det4 : (ℝ × ℂ × ℝ) [⋀^Fin 4]→ₗ[ℝ] ℝ := bV.det

theorem finrank_V : Module.finrank ℝ (ℝ × ℂ × ℝ) = 4 := by
  rw [eqvV.finrank_eq, Module.finrank_fin_fun]

/-- **The Plücker relation**: `Σⱼ (−1)ʲ det4 (X ∘ δⱼ) • Xⱼ = 0` for five vectors. -/
theorem plucker (X : Fin 5 → ℝ × ℂ × ℝ) :
    ∑ j : Fin 5, ((-1 : ℝ) ^ (j : ℕ) * det4 (X ∘ j.succAbove)) • X j = 0 := by
  have hφ : ∀ φ : Module.Dual ℝ (ℝ × ℂ × ℝ),
      φ (∑ j : Fin 5, ((-1 : ℝ) ^ (j : ℕ) * det4 (X ∘ j.succAbove)) • X j) = 0 := by
    intro φ
    have h0 : AlternatingMap.alternatizeUncurryFin (LinearMap.smulRight φ det4) X = 0 := by
      refine AlternatingMap.map_linearDependent _ X fun hli => ?_
      have := hli.fintype_card_le_finrank
      rw [finrank_V, Fintype.card_fin] at this
      omega
    rw [AlternatingMap.alternatizeUncurryFin_apply] at h0
    rw [← h0, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [map_smul, LinearMap.smulRight_apply, AlternatingMap.smul_apply, smul_eq_mul]
    have hr : j.removeNth X = X ∘ j.succAbove := rfl
    rw [hr]
    simp only [zsmul_eq_mul, Int.cast_pow, Int.cast_neg, Int.cast_one]; ring
  have := hφ
  refine eqvV.injective (funext fun r => ?_)
  rw [map_zero]
  exact hφ ((LinearMap.proj r).comp eqvV.toLinearMap)

theorem isUnit_det4_iff {X : Fin 4 → ℝ × ℂ × ℝ} :
    IsUnit (det4 X) ↔ LinearIndependent ℝ X ∧ Submodule.span ℝ (Set.range X) = ⊤ :=
  (bV.is_basis_iff_det).symm

/-- A family with nonzero determinant is independent. -/
theorem eq_zero_of_det4_ne_zero {X : Fin 4 → ℝ × ℂ × ℝ} (hD : det4 X ≠ 0) {c : Fin 4 → ℝ}
    (hc : ∑ i, c i • X i = 0) : c = 0 :=
  funext fun i => Fintype.linearIndependent_iff.1 (isUnit_det4_iff.1 (isUnit_iff_ne_zero.2 hD)).1
    c hc i

/-- A family with nonzero determinant spans. -/
theorem exists_coords_of_det4_ne_zero {X : Fin 4 → ℝ × ℂ × ℝ} (hD : det4 X ≠ 0)
    (Y : ℝ × ℂ × ℝ) : ∃ c : Fin 4 → ℝ, ∑ i, c i • X i = Y := by
  have hs := (isUnit_det4_iff.1 (isUnit_iff_ne_zero.2 hD)).2
  have hY : Y ∈ Submodule.span ℝ (Set.range X) := by rw [hs]; trivial
  exact (Submodule.mem_span_range_iff_exists_fun ℝ).1 hY

/-- A relation among five vectors that vanishes at an index whose facet is independent is `0`. -/
theorem relation_eq_zero {X : Fin 5 → ℝ × ℂ × ℝ} {j : Fin 5}
    (hD : det4 (X ∘ j.succAbove) ≠ 0) {ρ : Fin 5 → ℝ} (hρ : ∑ k, ρ k • X k = 0) (hj : ρ j = 0) :
    ρ = 0 := by
  have h := eq_zero_of_det4_ne_zero hD (c := ρ ∘ j.succAbove) (by
    rw [Fin.sum_univ_succAbove _ j, hj, zero_smul, zero_add] at hρ; simpa using hρ)
  funext k
  by_cases hk : k = j
  · rw [hk, hj]; rfl
  · obtain ⟨a, rfl⟩ := Fin.exists_succAbove_eq hk
    exact congr_fun h a

/-- The standard basis of `V` in the coordinates `rowV`. -/
def eV : Fin 4 → ℝ × ℂ × ℝ := ![(1, 0, 0), (0, 1, 0), (0, Complex.I, 0), (0, 0, 1)]

theorem rowV_eV (s r : Fin 4) : rowV (eV s) r = if r = s then 1 else 0 := by
  fin_cases s <;> fin_cases r <;> simp [eV, rowV]

theorem eq_sum_eV (X : ℝ × ℂ × ℝ) : X = ∑ s, rowV X s • eV s := by
  refine rowV_inj fun r => ?_
  rw [rowV_fsum]
  simp [rowV_eV]

theorem lin_eq_dual (φ : Module.Dual ℝ (ℝ × ℂ × ℝ)) (Y : ℝ × ℂ × ℝ) :
    lin (fun i => φ (eV i)) Y = φ Y := by
  conv_rhs => rw [eq_sum_eV Y]
  rw [map_sum]
  simp only [map_smul, smul_eq_mul, Fin.sum_univ_four, lin, rowV]
  simp; ring

/-- **Four vectors with zero determinant are all killed by one nonzero functional.** -/
theorem exists_lin_kill {Y : Fin 4 → ℝ × ℂ × ℝ} (h : det4 Y = 0) :
    ∃ x : Fin 4 → ℝ, x ≠ 0 ∧ ∀ i, lin x (Y i) = 0 := by
  set W := Submodule.span ℝ (Set.range Y)
  have hW : W < ⊤ := by
    refine lt_top_iff_ne_top.2 fun hW => ?_
    have hli : LinearIndependent ℝ Y :=
      linearIndependent_of_top_le_span_of_card_eq_finrank hW.ge (by simp)
    have := isUnit_det4_iff.2 ⟨hli, hW⟩
    rw [h] at this; exact not_isUnit_zero this
  obtain ⟨φ, hφ0, hφW⟩ := Submodule.exists_dual_map_eq_bot_of_lt_top hW inferInstance
  refine ⟨fun i => φ (eV i), fun hx => hφ0 ?_, fun i => ?_⟩
  · refine LinearMap.ext fun Y' => ?_
    rw [← lin_eq_dual, hx]; simp [lin]
  · rw [lin_eq_dual]
    have hmem : φ (Y i) ∈ W.map φ := Submodule.mem_map_of_mem (Submodule.subset_span ⟨i, rfl⟩)
    rw [hφW] at hmem; exact (Submodule.mem_bot ℝ).1 hmem

/-- Any three of five vectors are killed by one nonzero functional. -/
theorem exists_lin_kill_three (X : Fin 5 → ℝ × ℂ × ℝ) {i j : Fin 5} (hij : i ≠ j) :
    ∃ x : Fin 4 → ℝ, x ≠ 0 ∧ ∀ k, k ≠ i → k ≠ j → lin x (X k) = 0 := by
  obtain ⟨k0, hk0i, hk0j⟩ : ∃ k, k ≠ i ∧ k ≠ j := by revert i j; decide
  obtain ⟨a, ha⟩ := Fin.exists_succAbove_eq (Ne.symm hij)
  obtain ⟨b, hb⟩ := Fin.exists_succAbove_eq hk0i
  have hab : a ≠ b := by rintro rfl; exact hk0j (hb.symm.trans ha)
  set Y : Fin 4 → ℝ × ℂ × ℝ := fun c => if c = a then X k0 else X (i.succAbove c)
  have hY : det4 Y = 0 := det4.map_eq_zero_of_eq Y (i := a) (j := b) (by simp [Y, hab.symm, hb]) hab
  obtain ⟨x, hx, hk⟩ := exists_lin_kill hY
  refine ⟨x, hx, fun k hki hkj => ?_⟩
  obtain ⟨c, rfl⟩ := Fin.exists_succAbove_eq hki
  have hca : c ≠ a := by rintro rfl; exact hkj ha
  have := hk c
  simpa [Y, hca] using this

theorem det4_smul (r : Fin 4 → ℝ) (X : Fin 4 → ℝ × ℂ × ℝ) :
    det4 (fun i => r i • X i) = (∏ i, r i) * det4 X := by
  exact (det4.map_smul_univ r X).trans (smul_eq_mul _ _)

end QOU.HyperbolicVolume
