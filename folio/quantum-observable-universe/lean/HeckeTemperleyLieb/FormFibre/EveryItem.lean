/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.FormFibre.Existence
import HeckeTemperleyLieb.TLRectBraided
import MathlibExt.FibreCoendAntipode
import MathlibExt.FibreCoendFunctor
import Mathlib.LinearAlgebra.TensorProduct.Basis

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Fibre functors of the Temperley–Lieb category and forms: every item in one statement

Let `T` be a linear monoidal functor from the Temperley–Lieb category with loop value `δ` to the `K`-modules, and let one strand go to
a free module with a basis `b`. The image of the cap is a form `E` on this module, and the image of the cup is an element with
coefficients `X`. The two zigzag identities say that `X` is the inverse of `E`, and the loop says that `∑ X a b * E a b = δ`
(`form_of_functor`). So the bound of `card_sq_le_normSq_loop` holds for every functor whose cup is a multiple of the adjoint of its cap
(`rank_bound_of_functor`). `fibre_functors_from_forms_every_item` states every item of `prop:fibre-functors-from-forms`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.FormFibre

open CategoryTheory MonoidalCategory RTL TLRect TensorProduct MathlibExt.FibreCoend
open TLRectFibre (coeff)

universe u

variable {K : Type u} [CommRing K] {δ : K}

section OfFunctor

variable (T : TLCat K δ ⥤ ModuleCat.{u} K) [T.Monoidal] {ι : Type} [Fintype ι] [DecidableEq ι]
  (b : Module.Basis ι K (T.obj (obj δ 1)))

/-- The form of `T` in the basis `b`: the value of `T(∩)` on `b a ⊗ b c`, read through the unit isomorphism. -/
noncomputable def formOf (a c : ι) : K :=
  (Functor.Monoidal.εIso T).toLinearEquiv.symm
    ((T.map (ε_ (obj δ 1) (obj δ 1))).hom ((Functor.Monoidal.μIso T (obj δ 1) (obj δ 1)).toLinearEquiv (b a ⊗ₜ[K] b c)))

/-- The coform of `T` in the basis `b`: the coefficients of `T(∪)(1)`. -/
noncomputable def coformOf (a c : ι) : K :=
  (b.tensorProduct b).repr ((Functor.Monoidal.μIso T (obj δ 1) (obj δ 1)).toLinearEquiv.symm
    ((T.map (η_ (obj δ 1) (obj δ 1))).hom ((Functor.Monoidal.εIso T).toLinearEquiv 1))) (a, c)

omit [DecidableEq ι] in
include b in
/-- Every object goes to a finite free module. -/
theorem finite_free (S : TLCat K δ) : Module.Finite K (T.obj S) ∧ Module.Free K (T.obj S) := by
  obtain ⟨n⟩ := S
  induction n with
  | zero =>
    let e : K ≃ₗ[K] T.obj (obj δ 0) := (Functor.Monoidal.εIso T).toLinearEquiv
    exact ⟨Module.Finite.equiv e, Module.Free.of_equiv e⟩
  | succ n ih =>
    haveI := ih.1
    haveI := ih.2
    haveI := Module.Finite.of_basis b
    haveI := Module.Free.of_basis b
    let e : T.obj (obj δ n) ⊗[K] T.obj (obj δ 1) ≃ₗ[K] T.obj (obj δ (n + 1)) :=
      (Functor.Monoidal.μIso T (obj δ n) (obj δ 1)).toLinearEquiv
    exact ⟨Module.Finite.equiv e, Module.Free.of_equiv e⟩

/-- **The form of a functor is invertible, with the coform as its inverse, and its loop is `δ`.** -/
theorem form_of_functor [T.Linear K] :
    (∀ u c, ∑ a, formOf T b u a * coformOf T b a c = if u = c then 1 else 0) ∧
      (∀ a w, ∑ c, coformOf T b a c * formOf T b c w = if a = w then 1 else 0) ∧
      ∑ a, ∑ c, coformOf T b a c * formOf T b a c = δ := by
  haveI : ∀ S, Module.Finite K (T.obj S) := fun S => (finite_free T b S).1
  haveI : ∀ S, Module.Free K (T.obj S) := fun S => (finite_free T b S).2
  haveI : ∀ S, Module.Projective K (T.obj S) := fun S => Module.Projective.of_free
  let V := obj δ 1
  let p := pair (F := ofFunctor T) V V
  let c₀ : T.obj V ⊗[K] T.obj V := cop (F := ofFunctor T) V V
  have hE : ∀ a c, p (b a) (b c) = formOf T b a c := fun a c => rfl
  have hc : c₀ = ∑ a, ∑ c, coformOf T b a c • (b a ⊗ₜ[K] b c) := by
    rw [← (b.tensorProduct b).sum_repr c₀, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => ?_
    rw [Module.Basis.tensorProduct_apply]
    rfl
  refine ⟨fun u c => ?_, fun a w => ?_, ?_⟩
  · have h := zigzag_right (F := ofFunctor T) V V (b u)
    change TensorProduct.lid K _ ((p (b u)).rTensor (T.obj V) c₀) = b u at h
    rw [hc] at h
    simp only [map_sum, map_smul, LinearMap.rTensor_tmul, TensorProduct.lid_tmul, hE] at h
    have h1 := congrArg (fun v => b.repr v c) h
    simpa [Finsupp.single_apply, mul_comm] using h1
  · have h := zigzag_left (F := ofFunctor T) V V (b w)
    change TensorProduct.rid K _ ((p.flip (b w)).lTensor (T.obj V) c₀) = b w at h
    rw [hc] at h
    simp only [map_sum, map_smul, LinearMap.lTensor_tmul, TensorProduct.rid_tmul, LinearMap.flip_apply, hE] at h
    have h1 := congrArg (fun v => b.repr v a) h
    simpa [Finsupp.single_apply, mul_comm, eq_comm] using h1
  · have hl : (η_ V V) ≫ (ε_ V V) = δ • 𝟙 (𝟙_ (TLCat K δ)) := cupH_capH 0
    have h1 : TensorProduct.lift p c₀ = δ := by
      have h2 : ∀ k : T.obj V ⊗[K] T.obj V, TensorProduct.lift p k = (Functor.Monoidal.εIso T).toLinearEquiv.symm
          ((T.map (ε_ V V)).hom ((Functor.Monoidal.μIso T V V).toLinearEquiv k)) := fun k => by
        induction k with
        | add x y hx hy => rw [map_add, hx, hy, map_add, map_add, map_add]
        | tmul x y => rfl
      rw [h2]
      have h3 : (Functor.Monoidal.μIso T V V).toLinearEquiv c₀ =
          (T.map (η_ V V)).hom ((Functor.Monoidal.εIso T).toLinearEquiv 1) := mu_cop (F := ofFunctor T) V V
      rw [h3, ← LinearMap.comp_apply, ← ModuleCat.hom_comp, ← T.map_comp, hl, T.map_smul, T.map_id]
      change (Functor.Monoidal.εIso T).toLinearEquiv.symm (δ • (Functor.Monoidal.εIso T).toLinearEquiv (1 : K)) = δ
      rw [map_smul, LinearEquiv.symm_apply_apply, smul_eq_mul, mul_one]
    rw [hc] at h1
    simpa only [map_sum, map_smul, TensorProduct.lift.tmul, hE, smul_eq_mul] using h1

end OfFunctor

/-- **The rank of a unitary functor.** If the cup of a linear monoidal functor over `ℂ` is a multiple of the adjoint of its cap in a
basis with `n` elements, then `n² ≤ |δ|²`. -/
theorem rank_bound_of_functor {δ : ℂ} (T : TLCat ℂ δ ⥤ ModuleCat.{0} ℂ) [T.Monoidal] [T.Linear ℂ] {ι : Type} [Fintype ι]
    [DecidableEq ι] (b : Module.Basis ι ℂ (T.obj (obj δ 1))) (ε : ℂ) (h : ∀ a c, coformOf T b a c = ε * star (formOf T b a c)) :
    (Fintype.card ι : ℝ) ^ 2 ≤ Complex.normSq δ :=
  card_sq_le_normSq_loop (form_of_functor T b).1 (form_of_functor T b).2.2 h

section OfForm

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Inhabited ι] {E X : ι → ι → K}

/-- The standard basis of the image of one strand under the functor of a form. -/
noncomputable def stdBasis (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0)
    (h2 : ∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0) (hδ : ∑ a, ∑ b, X a b * E a b = δ) :
    Module.Basis ι K ((formFunctor h1 h2 hδ).obj (obj δ 1)) :=
  (Pi.basisFun K (Fin 1 → ι)).reindex (Equiv.funUnique (Fin 1) ι)

theorem stdBasis_apply (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0)
    (h2 : ∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0) (hδ : ∑ a, ∑ b, X a b * E a b = δ) (a : ι) (x : Fin 1 → ι) :
    (show (Fin 1 → ι) → K from stdBasis h1 h2 hδ a) x = if x 0 = a then 1 else 0 := by
  have e : (Equiv.funUnique (Fin 1) ι).symm a = fun _ => a := rfl
  refine (congrFun (Module.Basis.reindex_apply (Pi.basisFun K (Fin 1 → ι)) (Equiv.funUnique (Fin 1) ι) a) x).trans ?_
  rw [Pi.basisFun_apply, e, Pi.single_apply]
  exact if_congr ⟨fun h => congrFun h 0, fun h => funext fun i => by rw [Subsingleton.elim i 0]; exact h⟩ rfl rfl

/-- **The functor of a form has this form and this coform**, read through its tensor structure in the standard basis:
`F(∩)(e_a ⊗ e_c) = E a c` and `F(∪)(1) = ∑ X a c • e_a ⊗ e_c`. -/
theorem formOf_formFunctor (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0)
    (h2 : ∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0) (hδ : ∑ a, ∑ b, X a b * E a b = δ) (a c : ι) :
    formOf (formFunctor h1 h2 hδ) (stdBasis h1 h2 hδ) a c = E a c ∧
      coformOf (formFunctor h1 h2 hδ) (stdBasis h1 h2 hδ) a c = X a c := by
  let B := stdBasis h1 h2 hδ
  have hw : ∀ (a c : ι) (x : Fin 2 → ι), wordTensor K ι 1 1 (B a ⊗ₜ B c) x = if x 0 = a ∧ x 1 = c then 1 else 0 := fun a c x => by
    refine (wordTensor_tmul (a := 1) (b := 1) _ _ x).trans ?_
    refine (congrArg₂ (· * ·) (stdBasis_apply h1 h2 hδ a _) (stdBasis_apply h1 h2 hδ c _)).trans ?_
    change (if x 0 = a then (1 : K) else 0) * (if x 1 = c then 1 else 0) = _
    split_ifs <;> simp_all
  constructor
  · change ((formFunctor h1 h2 hδ).map (dg (TLRect.Cap 0))).hom (wordTensor K ι 1 1 (B a ⊗ₜ B c)) ![] = E a c
    refine (TLRectFibre.apply_eq_sum ((formFunctor h1 h2 hδ).map (dg (TLRect.Cap 0))).hom _ ![]).trans ?_
    refine (Fintype.sum_eq_single (![a, c] : Fin 2 → ι) fun y hy => ?_).trans ?_
    · refine (congrArg (_ * ·) ((hw a c y).trans (if_neg fun h => hy ?_))).trans (mul_zero _)
      funext i; fin_cases i <;> simp [h.1, h.2]
    · refine (congrArg₂ (· * ·) (formFunctor_cap_cup h1 h2 hδ a c).1 ((hw a c _).trans (if_pos ⟨rfl, rfl⟩))).trans (mul_one _)
  · have h : (wordTensor K ι 1 1).symm (((formFunctor h1 h2 hδ).map (dg (TLRect.Cup 0))).hom (wordUnit K ι 1))
        = ∑ a, ∑ c, X a c • (B a ⊗ₜ[K] B c) := by
      rw [LinearEquiv.symm_apply_eq]
      funext x
      have hx : x = ![x 0, x 1] := by funext i; fin_cases i <;> rfl
      have l : ((formFunctor h1 h2 hδ).map (dg (TLRect.Cup 0))).hom (wordUnit K ι 1) x = X (x 0) (x 1) := by
        refine (TLRectFibre.apply_eq_sum ((formFunctor h1 h2 hδ).map (dg (TLRect.Cup 0))).hom _ x).trans ?_
        refine (Fintype.sum_eq_single (![] : Fin 0 → ι) fun y hy => absurd (Subsingleton.elim y _) hy).trans ?_
        rw [hx]
        exact (congrArg (· * (1 : K)) (formFunctor_cap_cup h1 h2 hδ (x 0) (x 1)).2).trans (mul_one _)
      refine l.trans ?_
      simp only [map_sum, map_smul]
      rw [Finset.sum_apply]
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
      refine Eq.symm (((Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => congrArg (X a c * ·) (hw a c x))).trans ?_)
      simp [ite_and]
    change (B.tensorProduct B).repr ((wordTensor K ι 1 1).symm
      (((formFunctor h1 h2 hδ).map (dg (TLRect.Cup 0))).hom (wordUnit K ι 1))) (a, c) = X a c
    rw [h]
    simp [Finsupp.single_apply]

end OfForm

/-- **Every item of `prop:fibre-functors-from-forms`.** (1) An invertible form `E` with inverse `X` and `Tr(X Eᵀ) = δ` gives a linear
monoidal functor that sends one strand to a free module with a basis in which its form is `E` and its coform is `X`. (2) Every rank `n + 3`
occurs, over every commutative ring and for every `δ`. (3) Every rank `n + 2` occurs with a faithful functor if
`q² + (δ - n) q + 1 = 0` has a solution; over `ℂ` it always has one, and over `ℝ` it has one for `δ ≤ n - 2`, which holds for
`δ = -(q + q⁻¹)` with `q > 0`. (4) Let `T` be a linear monoidal functor and `b` a basis of the image of one strand. The values of `T` on
the cap and the cup are an invertible form and its inverse, with loop `δ`; and if over `ℂ` the cup is a multiple of the adjoint of the
cap, the square of the rank is at most `|δ|²`. -/
theorem fibre_functors_from_forms_every_item :
    (∀ {K : Type u} [CommRing K] {δ : K} {ι : Type} [Fintype ι] [DecidableEq ι] [Inhabited ι] {E X : ι → ι → K},
      (∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0) → (∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0) →
      ∑ a, ∑ b, X a b * E a b = δ →
      ∃ (F : TLCat K δ ⥤ ModuleCat.{u} K) (_ : F.Monoidal), F.Additive ∧ F.Linear K ∧
        ∃ b : Module.Basis ι K (F.obj (obj δ 1)), ∀ a c, formOf F b a c = E a c ∧ coformOf F b a c = X a c) ∧
    (∀ {K : Type u} [CommRing K] (δ : K) (n : ℕ), ∃ F : TLCat K δ ⥤ ModuleCat.{u} K, Nonempty F.Monoidal ∧ F.Additive ∧ F.Linear K ∧
      Nonempty (Module.Basis (Fin (n + 3)) K (F.obj (obj δ 1)))) ∧
    ((∀ {K : Type u} [CommRing K] {q δ : K} (n : ℕ), q ^ 2 + (δ - n) * q + 1 = 0 →
        ∃ F : TLCat K δ ⥤ ModuleCat.{u} K, Nonempty F.Monoidal ∧ F.Additive ∧ F.Linear K ∧ F.Faithful ∧
          Nonempty (Module.Basis (Fin (n + 2)) K (F.obj (obj δ 1)))) ∧
      (∀ (δ : ℂ) (n : ℕ), ∃ F : TLCat ℂ δ ⥤ ModuleCat.{0} ℂ, Nonempty F.Monoidal ∧ F.Additive ∧ F.Linear ℂ ∧ F.Faithful ∧
        Nonempty (Module.Basis (Fin (n + 2)) ℂ (F.obj (obj δ 1)))) ∧
      (∀ {δ : ℝ} {n : ℕ}, δ ≤ n - 2 → ∃ F : TLCat ℝ δ ⥤ ModuleCat.{0} ℝ, Nonempty F.Monoidal ∧ F.Additive ∧ F.Linear ℝ ∧ F.Faithful ∧
        Nonempty (Module.Basis (Fin (n + 2)) ℝ (F.obj (obj δ 1)))) ∧
      ∀ (q : ℝ) (n : ℕ), 0 < q → -(q + q⁻¹) ≤ n - 2) ∧
    (∀ {K : Type u} [CommRing K] {δ : K} (T : TLCat K δ ⥤ ModuleCat.{u} K) [T.Monoidal] [T.Linear K] {ι : Type} [Fintype ι]
      [DecidableEq ι] (b : Module.Basis ι K (T.obj (obj δ 1))),
      (∀ u c, ∑ a, formOf T b u a * coformOf T b a c = if u = c then 1 else 0) ∧
        (∀ a w, ∑ c, coformOf T b a c * formOf T b c w = if a = w then 1 else 0) ∧
        ∑ a, ∑ c, coformOf T b a c * formOf T b a c = δ) ∧
    ∀ {δ : ℂ} (T : TLCat ℂ δ ⥤ ModuleCat.{0} ℂ) [T.Monoidal] [T.Linear ℂ] {ι : Type} [Fintype ι] [DecidableEq ι]
      (b : Module.Basis ι ℂ (T.obj (obj δ 1))) (ε : ℂ), (∀ a c, coformOf T b a c = ε * star (formOf T b a c)) →
      (Fintype.card ι : ℝ) ^ 2 ≤ Complex.normSq δ := by
  refine ⟨fun h1 h2 hδ => ⟨formFunctor h1 h2 hδ, inferInstance, inferInstance, inferInstance, stdBasis h1 h2 hδ,
      formOf_formFunctor h1 h2 hδ⟩, fun δ n => exists_fibre_three_le δ n,
    ⟨fun n h => exists_fibre_of_root n h, exists_fibre_complex, fun h => exists_fibre_real h, fun q n hq => ?_⟩,
    fun T _ _ _ _ _ b => form_of_functor T b, fun T _ _ _ _ _ b ε h => rank_bound_of_functor T b ε h⟩
  have h1 : 0 ≤ q⁻¹ * (q - 1) ^ 2 := mul_nonneg (inv_nonneg.2 hq.le) (sq_nonneg _)
  have h2 : q⁻¹ * (q - 1) ^ 2 = q + q⁻¹ - 2 := by linear_combination (q - 2) * mul_inv_cancel₀ hq.ne'
  have h3 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  linarith

end QOU.HeckeTemperleyLieb.FormFibre
