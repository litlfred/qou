import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsUnitPsiAt
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolCommute

/-!
# Change of base point

Changing the base point inside the ordered chamber multiplies all `psiAt z π` by one unit on the left: the
transport along the segment between the base points.

Archimedean step: T3 `exists_psiAt_eq_mul`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {N : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

variable {P : Equiv.Perm (Fin N) →* A} {Ω : Fin N → Fin N → A}

/-- **Change of base point** in the ordered chamber. -/
theorem exists_psiAt_eq_mul (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω) (κ : ℂ)
    {z₀ z₁ : Fin N → ℂ} (h₀ : Chamber z₀) (h₁ : Chamber z₁) :
    ∃ T : Aˣ, (∀ π, psiAt P Ω κ z₁ π = T * psiAt P Ω κ z₀ π) ∧
      ∀ Y : A, (∀ a b, Commute Y (Ω a b)) → Commute Y (T : A) := by
  have hflat := (kzFormOf_isFlatOn hΩ κ).mono (kzRegion_subset_injective N)
  set γ : ℝ → Fin N → ℂ := fun t => z₀ + t • (z₁ - z₀) with hγ
  have hch : ∀ t ∈ Icc (0 : ℝ) 1, Chamber (γ t) := fun t ht x y hxy => by
    have a₀ : (z₀ x).re < (z₀ y).re := h₀ hxy
    have a₁ : (z₁ x).re < (z₁ y).re := h₁ hxy
    simp only [hγ, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, Complex.real_smul, Complex.add_re,
      Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, Complex.sub_re]
    rcases eq_or_lt_of_le ht.2 with rfl | h
    · linarith
    · nlinarith [ht.1, mul_nonneg ht.1 (sub_nonneg.2 a₁.le), mul_pos (sub_pos.2 h) (sub_pos.2 a₀)]
  have hmem : ∀ (π : Equiv.Perm (Fin N)), ∀ t ∈ Icc (0 : ℝ) 1, γ t ∘ π ∈ kzRegion N := fun π t ht =>
    slitRegion_of_strictMono (hch t ht) (fun x => (γ t (π x)).im) π
  have hd : ∀ t, HasDerivAt γ (z₁ - z₀) t := fun t =>
    (((hasDerivAt_id t).smul_const (z₁ - z₀)).const_add z₀).congr_deriv (one_smul _ _)
  have hcoef : ContinuousOn (fun t => kzFormOf Ω κ (γ t) (z₁ - z₀)) (Icc 0 1) :=
    continuousOn_transportCoeff (γ' := fun _ => z₁ - z₀)
      (fun t ht => (hflat.hasFDerivAt _
        (hmem 1 t ht)).continuousAt)
      (fun t _ => (hd t).continuousAt.continuousWithinAt) continuousOn_const
  obtain ⟨U, hU⟩ := exists_isFundSol hcoef
  have hUu : IsUnit (U 1) := hU.isUnit hcoef 1 ⟨zero_le_one, le_rfl⟩
  refine ⟨hUu.unit, fun π => ?_, fun Y hY => IsFundSol.commute hcoef hU (fun t _ => ?_) 1 ⟨zero_le_one, le_rfl⟩⟩
  swap
  · rw [kzFormOf_apply]
    exact (Commute.sum_right _ _ _ fun a _ => Commute.sum_right _ _ _ fun b _ => (hY a b).smul_right _).smul_right κ
  have hV := IsTransport.comp_permOf (γ := γ) (γ' := fun _ => z₁ - z₀) hP π hU
  have key := flat_transport_eq (isOpen_kzRegion N) (starConvex_kzRegion N)
    hflat (fun t ht => hmem π t ht)
    (fun t _ => (hasDerivAt_pi.2 fun x => hasDerivAt_pi.1 (hd t) (π x)).hasDerivWithinAt)
    continuousOn_const hV
  have e0 : γ 0 = z₀ := by simp [hγ]
  have e1 : γ 1 = z₁ := by simp [hγ]
  rw [e0, e1] at key
  have hPP : P π * P π⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  unfold psiAt
  rw [← key, IsUnit.unit_spec]
  simp only [← mul_assoc, hPP, one_mul]

end KZHolonomy.Cabling
