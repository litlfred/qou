import QOU.Transcendental.MathlibExt.QAlien.Tensor


/-!
# Tensor products of `q`-difference modules exist: `exists_isTensor_pure`

A step of `TensorExists`.

Archimedean step: T1 exists_isTensor_pure
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes

namespace QModule

open scoped TensorProduct

/-- The graded module of `A`. -/
def pureOf (A : QModule) : QModule where
  E := A.E
  σ := A.σ
  G := A.G
  G_comm := A.G_comm
  U := fun _ => 0
  U_holo := differentiableOn_const _
  U_mero := MeromorphicAt.const _ _
  U_up := fun _ => Up.zero _

/-- The tensor product of two graded modules. -/
theorem exists_isTensor_pure (A B : QModule) :
    ∃ (C : QModule) (b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E), IsTensor A.pureOf B.pureOf C b := by
  let e := (Module.finBasis ℂ (A.E ⊗[ℂ] B.E)).equivFun
  letI i₁ : NormedAddCommGroup (A.E ⊗[ℂ] B.E) := NormedAddCommGroup.induced _ _ e e.injective
  letI i₂ : NormedSpace ℂ (A.E ⊗[ℂ] B.E) := NormedSpace.induced ℂ _ _ e
  let m : (A.E →L[ℂ] A.E) → (B.E →L[ℂ] B.E) → (A.E ⊗[ℂ] B.E →L[ℂ] A.E ⊗[ℂ] B.E) := fun f g =>
    LinearMap.toContinuousLinearMap (TensorProduct.map f.toLinearMap g.toLinearMap)
  have hm : ∀ f g x y, m f g (x ⊗ₜ y) = f x ⊗ₜ g y := fun f g x y => rfl
  have hext : ∀ {X Y : A.E ⊗[ℂ] B.E →L[ℂ] A.E ⊗[ℂ] B.E},
      (∀ x y, X (x ⊗ₜ y) = Y (x ⊗ₜ y)) → X = Y := fun h =>
    ContinuousLinearMap.coe_injective (TensorProduct.ext' h)
  have hs : ∀ (Z : ℤ → A.E ⊗[ℂ] B.E →L[ℂ] A.E ⊗[ℂ] B.E) (s : Finset ℤ) (x : A.E ⊗[ℂ] B.E),
      (∑ i ∈ s, Z i) x = ∑ i ∈ s, Z i x := fun Z s x => ContinuousLinearMap.sum_apply _ _ _
  let P : ℤ → A.E ⊗[ℂ] B.E →L[ℂ] A.E ⊗[ℂ] B.E := fun κ => ∑ μ ∈ A.σ.s, m (A.σ.P μ) (B.σ.P (κ - μ))
  have hP : ∀ κ μ ν x y, P κ (A.σ.P μ x ⊗ₜ B.σ.P ν y) =
      if κ = μ + ν then A.σ.P μ x ⊗ₜ B.σ.P ν y else 0 := fun κ μ ν x y => by
    simp only [P, hs, hm, P_apply]
    by_cases hμ : μ ∈ A.σ.s
    · rw [Finset.sum_eq_single_of_mem μ hμ fun i _ hi => by rw [if_neg hi, TensorProduct.zero_tmul],
        if_pos rfl]
      by_cases h : κ = μ + ν
      · rw [if_pos (by omega), if_pos h, show κ - μ = ν by omega]
      · rw [if_neg (by omega), if_neg h, TensorProduct.tmul_zero]
    · rw [A.σ.P_eq_zero hμ]
      simp only [ContinuousLinearMap.zero_apply, TensorProduct.zero_tmul, ite_self]
      refine Finset.sum_eq_zero fun i hi => ?_
      rw [if_neg (show ¬ i = μ from fun h => hμ (h ▸ hi)), TensorProduct.zero_tmul]
  have hdec : ∀ {X Y : A.E ⊗[ℂ] B.E →L[ℂ] A.E ⊗[ℂ] B.E}, (∀ μ ν x y,
      X (A.σ.P μ x ⊗ₜ B.σ.P ν y) = Y (A.σ.P μ x ⊗ₜ B.σ.P ν y)) → X = Y := fun {X Y} h =>
    hext fun x y => by
      rw [← A.σ.sum_apply x, ← B.σ.sum_apply y]
      simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum]
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => h _ _ _ _
  let σ : Slopes ℂ (A.E ⊗[ℂ] B.E) :=
    { s := (A.σ.s ×ˢ B.σ.s).image fun p => p.1 + p.2
      P := P
      P_mul := fun κ l => hdec fun μ ν x y => by
        rw [ContinuousLinearMap.mul_apply, hP]
        by_cases h1 : κ = l
        · subst h1
          rw [if_pos rfl]
          split_ifs with h2
          · rfl
          · rw [map_zero, hP, if_neg h2]
        · rw [if_neg h1, ContinuousLinearMap.zero_apply]
          split_ifs with h2
          · rw [hP, if_neg (by omega)]
          · rw [map_zero]
      P_sum := hdec fun μ ν x y => by
        rw [hs]
        simp only [hP]
        by_cases h : μ ∈ A.σ.s ∧ ν ∈ B.σ.s
        · rw [Finset.sum_ite_eq', if_pos (Finset.mem_image.2 ⟨(μ, ν), Finset.mem_product.2 h, rfl⟩)]
          rfl
        · have h0 : A.σ.P μ x ⊗ₜ[ℂ] B.σ.P ν y = 0 := by
            rcases not_and_or.1 h with h | h
            · rw [A.σ.P_eq_zero h, ContinuousLinearMap.zero_apply, TensorProduct.zero_tmul]
            · rw [B.σ.P_eq_zero h, ContinuousLinearMap.zero_apply, TensorProduct.tmul_zero]
          simp only [h0, ite_self, Finset.sum_const_zero, map_zero] }
  let G : (A.E ⊗[ℂ] B.E →L[ℂ] A.E ⊗[ℂ] B.E)ˣ :=
    ⟨m A.G.1 B.G.1, m (A.G⁻¹ : (A.E →L[ℂ] A.E)ˣ).1 (B.G⁻¹ : (B.E →L[ℂ] B.E)ˣ).1,
      hext fun x y => congrArg₂ (· ⊗ₜ[ℂ] ·) (DFunLike.congr_fun A.G.mul_inv x)
        (DFunLike.congr_fun B.G.mul_inv y),
      hext fun x y => congrArg₂ (· ⊗ₜ[ℂ] ·) (DFunLike.congr_fun A.G.inv_mul x)
        (DFunLike.congr_fun B.G.inv_mul y)⟩
  let C : QModule :=
    { E := A.E ⊗[ℂ] B.E
      normed := i₁
      space := i₂
      σ := σ
      G := G
      G_comm := fun κ c => by
        refine DFunLike.congr_fun (hdec (X := P κ * G.1) (Y := G.1 * P κ) fun μ ν x y => ?_) c
        rw [ContinuousLinearMap.mul_apply, ContinuousLinearMap.mul_apply, hP]
        change P κ (A.G.1 (A.σ.P μ x) ⊗ₜ B.G.1 (B.σ.P ν y)) = _
        rw [← A.G_comm, ← B.G_comm, hP, A.G_comm, B.G_comm]
        split_ifs
        · rfl
        · rw [map_zero]
      U := fun _ => 0
      U_holo := differentiableOn_const _
      U_mero := MeromorphicAt.const _ _
      U_up := fun _ => Up.zero _ }
  have hslope : ∀ μ ν x y, σ.P (μ + ν) (TensorProduct.mk ℂ A.E B.E (A.σ.P μ x) (B.σ.P ν y)) =
      TensorProduct.mk ℂ A.E B.E (A.σ.P μ x) (B.σ.P ν y) := fun μ ν x y =>
    (hP _ μ ν x y).trans (if_pos rfl)
  refine ⟨C, TensorProduct.mk ℂ A.E B.E, TensorProduct.isTensorProduct ℂ A.E B.E, hslope,
    fun x y => rfl, fun z hz x y => ?_⟩
  have h1 : ∀ D : QModule, (∀ z, D.U z = 0) → ∀ x, D.mat z x = D.σ.w z (D.G.1 x) := fun D h x => by
    rw [mat, h, add_zero]; rfl
  rw [h1 C fun _ => rfl, h1 A.pureOf fun _ => rfl, h1 B.pureOf fun _ => rfl]
  exact dg_bilinear (TensorProduct.mk ℂ A.E B.E) hslope (zpow_add₀ hz) (A.G.1 x) (B.G.1 y)

end QModule

end MathlibExt.QAlien
