import HeckeTemperleyLieb.TLRectBalanced
import HeckeTemperleyLieb.TLRectFibreIndependent
import MathlibExt.StrandCategory

/-!
# The Temperley–Lieb category is a strand category

For a unit `a` of a commutative ring `R` the Temperley–Lieb category with loop value `-(a² + a⁻²)` is a strand category
(`strandTL`): one strand has a cup and a cap, its module is free of rank two, and its twist is `a³`. The two crossings of the
strand differ if `a² ≠ 1` (`braiding_ne_inv`), and they agree if `a² = 1` (`braiding_eq_inv`).
-/

set_option autoImplicit false

universe w

namespace QOU.HeckeTemperleyLieb.TLRect

open CategoryTheory MonoidalCategory TLRectFibre RTL
open _root_.MathlibExt _root_.MathlibExt.LinTensor

variable {R : Type w} [CommRing R]

theorem scalarUnit_TL (δ : R) : ScalarUnit R (TLCat R δ) := by
  have hd : ∀ d : TLDiagram 0 0, d = TLDiagram.id 0 := fun d =>
    TLDiagram.ext' ((List.length_eq_zero_iff.1 d.len).trans (List.length_eq_zero_iff.1 (TLDiagram.id 0).len).symm)
  have h1 : ∀ r : R, (r • 𝟙 (𝟙_ (TLCat R δ)) : TLDiagram 0 0 → R) (TLDiagram.id 0) = r := fun r =>
    (congrArg (r * ·) (if_pos rfl : (if TLDiagram.id 0 = TLDiagram.id 0 then (1 : R) else 0) = 1)).trans (mul_one r)
  refine ⟨fun r r' h => (h1 r).symm.trans ((congrFun h _).trans (h1 r')), fun f => ⟨(f : TLDiagram 0 0 → R) (TLDiagram.id 0), ?_⟩⟩
  funext d
  rw [hd d]
  exact h1 _

/-- **The Temperley–Lieb category is a strand category**, for the loop value `-(a² + a⁻²)` of a unit `a`. -/
noncomputable def strandTL (a : Rˣ) : StrandCategory.{0, w, w} R :=
  let δ : R := -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)
  letI := kaufBraided a (δ := δ) rfl
  letI := kaufBalanced a (δ := δ) rfl
  { C := TLCat R δ
    fibre := strandFibre a rfl
    independent := strandFibre_independent a rfl
    scalarUnit := scalarUnit_TL δ
    V := obj δ 1
    cup := cupH 0
    cap := capH 0
    snake_left := by
      have h := ExactPairing.evaluation_coevaluation (obj δ 1) (obj δ 1)
      rw [Iso.inv_comp_eq, Category.comp_id, ← Category.assoc, ← Category.assoc, ← Iso.eq_comp_inv, Category.assoc]
      exact h
    snake_right := by
      have h := ExactPairing.coevaluation_evaluation (obj δ 1) (obj δ 1)
      rw [Iso.inv_comp_eq, Category.comp_id, ← Category.assoc, ← Category.assoc, ← Iso.eq_comp_inv, Category.assoc]
      exact h
    s := (a : R) ^ 3
    sInv := ((a⁻¹ : Rˣ) : R) ^ 3
    s_mul := by rw [← mul_pow, a.mul_inv, one_pow]
    twist_V := tw_one a rfl
    braiding_cap := TLRect.braiding_cap a rfl
    rank := 2
    basis := strandBasis a rfl
    rank_pos := two_pos
    rank_le := le_rfl }

theorem braiding_ne_inv (a : Rˣ) {δ : R} (hδ : δ = -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)) (ha : (a : R) ^ 2 ≠ 1) :
    letI := kaufBraided a hδ
    (β_ (obj δ 1) (obj δ 1)).hom ≠ (β_ (obj δ 1) (obj δ 1)).inv := by
  letI := kaufBraided a hδ
  intro h
  have h1 : kauf δ a ≫ kauf δ a = 𝟙 _ := by
    have h2 := (β_ (obj δ 1) (obj δ 1)).hom_inv_id
    rw [← h] at h2
    erw [kaufBraided_one_one] at h2
    exact h2
  have h3 : kauf δ a = kauf δ a⁻¹ := by
    have h4 := congrArg (· ≫ kauf δ a⁻¹) h1
    simp only [Category.assoc, kauf_comp_kauf_inv a hδ, Category.comp_id, Category.id_comp] at h4
    exact h4
  have hc : ∀ b : Rˣ, (kauf δ b : TLDiagram 2 2 → R) (TLDiagram.id 2) = b := fun b => by
    have hU : (Uh (δ := δ) 2 0 (by omega) : TLDiagram 2 2 → R) (TLDiagram.id 2) = 0 := by
      have hd : TLDiagram.id 2 ≠ U 2 0 (by decide) := by decide
      exact if_neg hd
    have hI : (𝟙 (obj δ 2) : TLDiagram 2 2 → R) (TLDiagram.id 2) = 1 := by rw [id_eq_dg, dg_apply, if_pos rfl]
    change (b : R) * (𝟙 (obj δ 2) : TLDiagram 2 2 → R) (TLDiagram.id 2) +
      ((b⁻¹ : Rˣ) : R) * (Uh (δ := δ) 2 0 (by omega) : TLDiagram 2 2 → R) (TLDiagram.id 2) = b
    rw [hU, hI, mul_one, mul_zero, add_zero]
  have h5 : (a : R) = ((a⁻¹ : Rˣ) : R) := (hc a).symm.trans ((congrFun h3 _).trans (hc a⁻¹))
  exact ha (by rw [sq]; nth_rw 2 [h5]; exact a.mul_inv)

theorem braiding_eq_inv (a : Rˣ) {δ : R} (hδ : δ = -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)) (ha : (a : R) ^ 2 = 1) :
    letI := kaufBraided a hδ
    (β_ (obj δ 1) (obj δ 1)).hom = (β_ (obj δ 1) (obj δ 1)).inv := by
  letI := kaufBraided a hδ
  have ha' : a⁻¹ = a := inv_eq_of_mul_eq_one_left (Units.ext (by rw [Units.val_mul, Units.val_one, ← sq, ha]))
  have h := kauf_comp_kauf_inv a hδ
  rw [ha'] at h
  have h2 : (β_ (obj δ 1) (obj δ 1)).hom ≫ (β_ (obj δ 1) (obj δ 1)).hom = 𝟙 _ := by
    erw [kaufBraided_one_one]
    exact h
  rw [← cancel_epi (β_ (obj δ 1) (obj δ 1)).hom, Iso.hom_inv_id, h2]

/-- The square of the loop value minus four is a unit times the square of `a⁴ - 1`. -/
theorem loop_sq_sub_four (a : Rˣ) :
    (-((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)) ^ 2 - 4 = ((a⁻¹ : Rˣ) : R) ^ 4 * ((a : R) ^ 4 - 1) ^ 2 := by
  have h := a.mul_inv
  have h1 : ((a⁻¹ : Rˣ) : R) ^ 4 * ((a : R) ^ 4 - 1) ^ 2 =
      ((a : R) ^ 2 * ((a : R) * ((a⁻¹ : Rˣ) : R)) ^ 2 - ((a⁻¹ : Rˣ) : R) ^ 2) ^ 2 := by ring
  have h2 : (-((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)) ^ 2 - 4 =
      ((a : R) ^ 2 - ((a⁻¹ : Rˣ) : R) ^ 2) ^ 2 + 4 * (((a : R) * ((a⁻¹ : Rˣ) : R)) ^ 2 - 1) := by ring
  rw [h1, h2, h]
  ring

theorem loop_nonZeroDivisor_iff (a : Rˣ) : (-((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)) ^ 2 - 4 ∈ nonZeroDivisors R ↔
    (a : R) ^ 4 - 1 ∈ nonZeroDivisors R := by
  rw [loop_sq_sub_four, mul_mem_nonZeroDivisors, sq, mul_mem_nonZeroDivisors, and_self]
  exact and_iff_right ((a⁻¹).isUnit.pow 4).mem_nonZeroDivisors

end QOU.HeckeTemperleyLieb.TLRect
