import BraidKnotOctonion.BrauerResidues
import HeckeTemperleyLieb.BraidHeckeFactor
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDLoopParameter
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDScalarEventually
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDStandardGen
import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.ExistsConjSubalgebra
import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.SubalgebraMem
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.EventuallyNonResonant

/-!
# Near zero coupling the three-strand KZ monodromy is conjugate to the standard form

Let `P, E` be a representation of the Brauer algebra on three strands with `N ≠ 0`, in a complete
normed algebra, with values in a closed subalgebra `S` in which `E x E` is a multiple of `E`. For
`κ ≠ 0` near `0` the monodromy `t_j = θ_κ(σ_j)` and the elements `e_j` defined by the skein relation
satisfy the relations of single generators, `e₀ x e₀` is a multiple of `e₀` for `x ∈ S`, and
`t₁`, `e₁` are simultaneously conjugate to the standard braid generator and its tangle generator.

Archimedean step: T2 `eventually_threeStrand`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

open Filter Topology KZHolonomy KZHolonomy.General KZHolonomy.LocalMonodromyOf
open BrauerSpectral QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

variable {P : Equiv.Perm (Fin (1 + 2)) →* A} {E : A} {ε nN : ℂ}

/-- **The relations of single generators, and the scalars `e₀ x e₀`.** -/
theorem eventually_threeStrand (h : IsBrauer P E ε nN) (hN : nN ≠ 0) {S : Subalgebra ℂ A}
    (hS : IsClosed (S : Set A)) (hPS : ∀ π, P π ∈ S) (hES : E ∈ S)
    (hE : ∀ y ∈ S, ∃ a : ℂ, E * y * E = a • E) :
    ∀ᶠ κ in 𝓝[≠] (0 : ℂ), ∀ t : Fin 2 → A,
      (∀ j, t j = kzBraidRepOf (h.brauerRes_fourT (2 : ℂ)⁻¹) κ (h.brauerRes_equivariant _) (σ j)) →
      ThreeStrand (zPar κ) (rPar ε nN κ) (rPar ε nN κ)⁻¹ (loopPar ε nN κ) (t 0) (t 1)
        (tangle (zPar κ) (rPar ε nN κ) (t 0)) (tangle (zPar κ) (rPar ε nN κ) (t 1)) ∧
      (∀ x ∈ S, ∃ a : ℂ, tangle (zPar κ) (rPar ε nN κ) (t 0) * x *
        tangle (zPar κ) (rPar ε nN κ) (t 0) = a • tangle (zPar κ) (rPar ε nN κ) (t 0)) ∧
      ∃ g : Aˣ, t 1 = g * braidGen (P (Equiv.swap 0 1)) E ε (2 : ℂ)⁻¹ nN⁻¹ (qPar κ) (qPar κ)⁻¹
          (rPar ε nN κ) * (g⁻¹ : Aˣ) ∧
        tangle (zPar κ) (rPar ε nN κ) (t 1) =
          g * (loopPar ε nN κ • e0 E nN⁻¹) * (g⁻¹ : Aˣ) := by
  letI : CompleteSpace S := hS.completeSpace_coe
  have hε0 : ε ≠ 0 := left_ne_zero_of_mul_eq_one h.εε
  have hB : BrauerPair (P (Equiv.swap 0 1)) E ε nN (2 : ℂ)⁻¹ nN⁻¹ :=
    ⟨by rw [← map_mul, Equiv.swap_mul_self, map_one], h.ee, h.pe, h.ep, h.εε, by norm_num,
      mul_inv_cancel₀ hN⟩
  have hK : ∀ a b, pairOp P E a b ∈ S := fun a b => by
    rw [pairOp]
    split_ifs
    · exact S.zero_mem
    · exact S.mul_mem (S.mul_mem (hPS _) hES) (hPS _)
  have hΩS : ∀ a b, brauerRes P E (2 : ℂ)⁻¹ a b ∈ S := fun a b =>
    S.smul_mem (S.sub_mem (hPS _) (hK a b)) _
  have h01 : brauerRes P E (2 : ℂ)⁻¹ 0 1 = (2 : ℂ)⁻¹ • (P (Equiv.swap 0 1) - E) := by
    rw [brauerRes, h.pairOp_zero_one]
  have hnr := (Cabling.eventually_nonResonant ((2 : ℂ) • resS S hΩS 0 1)).filter_mono
    (nhdsWithin_le_nhds (s := {0}ᶜ))
  filter_upwards [hnr, (tendsto_loopPar (nN := nN) h.εε).2] with κ hnr hz t ht
  obtain ⟨G, hG, hG', hσ⟩ := exists_conj_subalgebra hS hΩS hPS (h.brauerRes_fourT (2 : ℂ)⁻¹)
    (h.brauerRes_equivariant _) κ (by
      have e : Mc (resS S hΩS) κ 0 = κ • (2 : ℂ) • resS S hΩS 0 1 := by
        rw [smul_smul, mul_comm]; rfl
      rw [e]; exact hnr)
  rw [h01, mul_exp_eq_braidGen hB κ] at hσ
  change _ = G * braidGen (P (Equiv.swap 0 1)) E ε (2 : ℂ)⁻¹ nN⁻¹ (qPar κ) (qPar κ)⁻¹
    (rPar ε nN κ) * (G⁻¹ : Aˣ) at hσ
  have hr0 : rPar ε nN κ ≠ 0 := mul_ne_zero hε0 (Complex.exp_ne_zero _)
  have hzr : zPar κ * rPar ε nN κ ≠ 0 := mul_ne_zero hz hr0
  let D := kzBraidRepOf (h.brauerRes_fourT (2 : ℂ)⁻¹) κ (h.brauerRes_equivariant _)
    (σ (0 : Fin 2) * σ 1)
  have br : (σ (0 : Fin 2) * σ 1 * σ 0 : BraidGroup 2) = σ 1 * σ 0 * σ 1 :=
    σ_braid_rel (m := 2) 0 (by norm_num)
  have hbr : t 0 * t 1 * t 0 = t 1 * t 0 * t 1 := by
    simp only [ht, ← Units.val_mul, ← map_mul, br]
  have ht₂ : t 1 = D * t 0 * (D⁻¹ : Aˣ) := by
    rw [Units.eq_mul_inv_iff_mul_eq]
    simp only [D, ht, ← Units.val_mul, ← map_mul]
    rw [← mul_assoc, br]
  have key := threeStrand_of_conj hB (q := qPar κ) (q' := (qPar κ)⁻¹) (r := rPar ε nN κ)
    (r' := (rPar ε nN κ)⁻¹) (z := zPar κ) (δ := loopPar ε nN κ)
    (mul_inv_cancel₀ (Complex.exp_ne_zero _)) (mul_inv_cancel₀ hr0) rfl
    (by rw [loopPar]; field_simp; ring) (isUnit_iff_ne_zero.2 hzr) G D ((ht 0).trans hσ) ht₂ hbr
  have tg {x e : A} (hx : x * x = 1 + zPar κ • x - (zPar κ * rPar ε nN κ) • e) :
      tangle (zPar κ) (rPar ε nN κ) x = e := by
    rw [tangle, hx, sub_sub_cancel, smul_smul, inv_mul_cancel₀ hzr, one_smul]
  have t0 := tg key.skein₁
  rw [t0, tg key.skein₂]
  refine ⟨key, fun x hx => ?_, D * G, ?_, ?_⟩
  rotate_left
  · rw [ht₂, (ht 0).trans hσ, mul_inv_rev, Units.val_mul, Units.val_mul]
    simp only [mul_assoc]
  · rw [mul_inv_rev, Units.val_mul, Units.val_mul]
    simp only [mul_assoc]
  refine exists_scalar_of_conj hE hG hG' (u := loopPar ε nN κ * nN⁻¹) ?_ hx
  rw [e0, smul_smul, mul_smul_comm, smul_mul_assoc]

end QOU.KohnoBCD
