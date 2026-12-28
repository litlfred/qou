import QOU.Transcendental.MathlibExt.QAlien.TensorExists.ExistsIsTensorPure

/-!
# Tensor products of `q`-difference modules exist

Archimedean step: T1 exists_isTensor
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes

namespace QModule

open scoped TensorProduct

/-- **Tensor products exist**: every two modules have a tensor product. -/
theorem exists_isTensor (A B : QModule) :
    ∃ (C : QModule) (b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E), IsTensor A B C b := by
  obtain ⟨C, b, hb⟩ := exists_isTensor_pure A B
  obtain ⟨L, hL, hLd, hLm⟩ := hb.exists_map
  have hgh : ∀ A : QModule, DifferentiableOn ℂ A.gr {0}ᶜ := fun A =>
    ((Joint.w (D := {1}) A.σ (Joint.ofRight differentiableOn_id) fun _ _ _ h => h).right 1
      rfl).mul_const _
  have hgm : ∀ A : QModule, MeromorphicAt A.gr 0 := fun A => by
    refine meromorphicAt_mul (f := A.σ.w) ?_ (MeromorphicAt.const _ _)
    exact meromorphicAt_sum fun μ _ => ((MeromorphicAt.id (0 : ℂ)).zpow μ).smul
      (MeromorphicAt.const (A.σ.P μ) 0)
  let D : QModule :=
    { E := C.E
      σ := C.σ
      G := C.G
      G_comm := C.G_comm
      U := fun z => L (A.gr z) (B.U z) + L (A.U z) (B.mat z)
      U_holo := (hLd _ _ _ (hgh A) B.U_holo).add (hLd _ _ _ A.U_holo ((hgh B).add B.U_holo))
      U_mero := (hLm _ _ _ (hgm A) B.U_mero).add (hLm _ _ _ A.U_mero ((hgm B).add B.U_mero))
      U_up := fun z => by
        have hg : ∀ A : QModule, Up A.σ A.σ 0 (A.gr z) := fun A μ ν hν x => by
          rw [gr_apply_P, P_apply, if_neg (by omega), map_zero]
        have h1 := hb.up (hL (A.gr z) (B.U z)) (hg A) (B.U_up z)
        have h2 := hb.up (hL (A.U z) (B.mat z)) (A.U_up z)
          ((hg B).add ((B.U_up z).mono (by norm_num)))
        rw [zero_add] at h1
        rw [add_zero] at h2
        exact h1.add h2 }
  refine ⟨D, b, hb.isTensor, hb.slope, hb.const, fun z hz x y => ?_⟩
  have h1 : C.gr z (b x y) = b (A.gr z x) (B.gr z y) := hb.gr_apply z hz x y
  change C.gr z (b x y) + (L (A.gr z) (B.U z) (b x y) + L (A.U z) (B.mat z) (b x y)) = _
  have h2 : L (A.gr z) (B.U z) (b x y) = b (A.gr z x) (B.U z y) := hL _ _ _ _
  have h3 : L (A.U z) (B.mat z) (b x y) = b (A.U z x) (B.mat z y) := hL _ _ _ _
  rw [h1, h2, h3]
  simp only [mat, ContinuousLinearMap.add_apply, map_add, LinearMap.add_apply]
  abel

end QModule

end MathlibExt.QAlien
