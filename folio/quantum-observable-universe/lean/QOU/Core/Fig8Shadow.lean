import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
import Mathlib.Tactic

/-!
# Relative transfer of algebraicity along the rational proton-pin lock: the algebraic part

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.Fig8Shadow`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7e). The declaration keeps its old name and
namespace. Over any characteristic-zero field `K` and intermediate field `ℚ ⊆ F ⊆ K`, `V`
algebraic over `F` forces `q₀` algebraic over `F`.
-/

namespace QOU.Transcendental.MassTheory.Fig8Shadow

open Polynomial IntermediateField

section Relative

variable {K : Type*} [Field K] [CharZero K]

/-- **Relative transfer.** Along the rational proton-pin lock, `V` algebraic over an
intermediate field `F` forces `q₀` algebraic over `F`. -/
theorem isAlgebraic_q0_over_of_isAlgebraic_vol_over (F : IntermediateField ℚ K)
    {r_p : ℚ} {P Q : Polynomial ℚ} {q₀ V : K}
    (hq0_ne0 : q₀ ≠ 0) (hq0_ne1 : q₀ ≠ 1)
    (hQ : Polynomial.aeval q₀ Q ≠ 0)
    (hnondeg :
      Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
        Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) ≠ 0)
    (hpin : algebraMap ℚ K r_p =
      2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12)
    (hV : IsAlgebraic F V) :
    IsAlgebraic F q₀ := by
  let E : IntermediateField F K := F⟮V⟯
  haveI : Algebra.IsAlgebraic F E := isAlgebraic_adjoin_simple hV.isIntegral
  let vE : E := ⟨V, mem_adjoin_simple_self F V⟩
  have hratE : ∀ c : ℚ, ((algebraMap ℚ E c : E) : K) = algebraMap ℚ K c := by
    intro c; simp
  let Ψ : Polynomial E :=
    Polynomial.C (algebraMap ℚ E (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ E) -
      Polynomial.C (2 * vE) * X ^ 2 * P.map (algebraMap ℚ E)
  have hcomp : (E.val.toRingHom).comp (algebraMap ℚ E) = algebraMap ℚ K :=
    RingHom.ext_rat _ _
  have hmap_Ψ : Ψ.map E.val.toRingHom =
      Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
        Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) := by
    have hmapP : (P.map (algebraMap ℚ E)).map E.val.toRingHom = P.map (algebraMap ℚ K) := by
      rw [Polynomial.map_map, hcomp]
    have hmapQ : (Q.map (algebraMap ℚ E)).map E.val.toRingHom = Q.map (algebraMap ℚ K) := by
      rw [Polynomial.map_map, hcomp]
    have hmapC1 : E.val.toRingHom (algebraMap ℚ E (r_p + 12)) = algebraMap ℚ K (r_p + 12) := by
      rw [← RingHom.comp_apply, hcomp]
    have hmapC2 : E.val.toRingHom (2 * vE) = 2 * V := by
      rw [map_mul, map_ofNat]; rfl
    simp only [Ψ, Polynomial.map_sub, Polynomial.map_mul, Polynomial.map_pow,
      Polynomial.map_C, Polynomial.map_X, Polynomial.map_one, hmapP, hmapQ, hmapC1, hmapC2]
  have hΨ_ne : Ψ ≠ 0 := by
    intro h0
    apply hnondeg
    rw [← hmap_Ψ, h0, Polynomial.map_zero]
  have hq0_sub1_ne : (q₀ - 1 : K) ≠ 0 := sub_ne_zero.mpr hq0_ne1
  have h1sub_ne : (1 - q₀⁻¹ : K) ≠ 0 := by
    intro hsub
    exact hq0_ne1 (inv_eq_one.mp (sub_eq_zero.mp hsub).symm)
  have hsq_ne : ((1 - q₀⁻¹ : K) ^ 2) ≠ 0 := pow_ne_zero 2 h1sub_ne
  have hΨ_eval : Polynomial.aeval q₀ Ψ = 0 := by
    have haeval_eq : Polynomial.aeval q₀ Ψ = Polynomial.eval q₀ (Ψ.map E.val.toRingHom) := by
      rw [Polynomial.aeval_def, Polynomial.eval_map]
      rfl
    rw [haeval_eq, hmap_Ψ]
    simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_pow,
      Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_one]
    have hevalP : Polynomial.eval q₀ (P.map (algebraMap ℚ K)) = Polynomial.aeval q₀ P := by
      rw [Polynomial.eval_map, ← Polynomial.aeval_def]
    have hevalQ : Polynomial.eval q₀ (Q.map (algebraMap ℚ K)) = Polynomial.aeval q₀ Q := by
      rw [Polynomial.eval_map, ← Polynomial.aeval_def]
    rw [hevalP, hevalQ, map_add, map_ofNat (algebraMap ℚ K) 12]
    have hpin' : algebraMap ℚ K r_p + 12 =
        2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) := by
      linear_combination hpin
    rw [hpin']
    simp only [div_eq_mul_inv]
    linear_combination (-2*((aeval q₀) Q)⁻¹*(aeval q₀) P*(aeval q₀) Q*V*((1 - q₀⁻¹) ^ 2)⁻¹*(q₀*q₀⁻¹ - 2*q₀ + 1)) * mul_inv_cancel₀ hq0_ne0 + (2*((aeval q₀) Q)⁻¹*(aeval q₀) P*(aeval q₀) Q*V*q₀^2) * mul_inv_cancel₀ hsq_ne + (2*(aeval q₀) P*V*q₀^2) * mul_inv_cancel₀ hQ
  have hq0_E : IsAlgebraic E q₀ := ⟨Ψ, hΨ_ne, hΨ_eval⟩
  exact hq0_E.restrictScalars F

end Relative

end QOU.Transcendental.MassTheory.Fig8Shadow
