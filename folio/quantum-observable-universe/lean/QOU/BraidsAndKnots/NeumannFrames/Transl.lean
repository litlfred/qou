import QOU.BraidsAndKnots.NeumannFrames.ExistsHomToSL2C
import QOU.BraidsAndKnots.NeumannFrames.SameFrameMulRight
import QOU.Core.HyperbolicVolume.SL2Commute
import QOU.Core.SlTwoEntries

/-!
# Translations in `SL(2, ℂ)`

The parabolic elements `transl b` with the entries `1, b, 0, 1`, and the map `toSL2C` between the two forms of the group.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume QOU.Core.SlTwoEntries
open Mat2 SLtwo

/-- The translation by `b`. -/
def transl (b : ℂ) : SL2C := slMk 1 b 0 1 (by simp)

theorem transl_entries (b : ℂ) : transl b 0 0 = 1 ∧ transl b 0 1 = b ∧ transl b 1 0 = 0 ∧ transl b 1 1 = 1 := slMk_entries _ _ _ _ _

theorem transl_add (b c : ℂ) : transl (b + c) = transl b * transl c := by
  obtain ⟨h0, h1, h2, h3⟩ := transl_entries b
  obtain ⟨k0, k1, k2, k3⟩ := transl_entries c
  obtain ⟨m0, m1, m2, m3⟩ := transl_entries (b + c)
  refine sl_ext fun i j => ?_
  rw [mul_entry]
  fin_cases i <;> fin_cases j <;> simp only [Fin.mk_one, Fin.zero_eta, h0, h1, h2, h3, k0, k1, k2, k3, m0, m1, m2, m3] <;> ring

theorem transl_zero : transl 0 = 1 := by
  refine sl_ext fun i j => ?_
  obtain ⟨h0, h1, h2, h3⟩ := transl_entries 0
  fin_cases i <;> fin_cases j
  exacts [h0, h1, h2, h3]

theorem transl_neg (b : ℂ) : transl (-b) = (transl b)⁻¹ :=
  eq_inv_of_mul_eq_one_left (by rw [← transl_add, neg_add_cancel, transl_zero])

theorem toSL2C_injective : Function.Injective toSL2C := fun g g' e => by
  have e' := fun i j => congrFun (congrFun (congrArg Subtype.val e) i) j
  exact Subtype.ext (Mat2.ext (e' 0 0) (e' 0 1) (e' 1 0) (e' 1 1))

theorem toSL2C_inv (g : SL2) : toSL2C g⁻¹ = (toSL2C g)⁻¹ :=
  eq_inv_of_mul_eq_one_left (by rw [← toSL2C_mul, inv_mul_cancel]; exact sl_ext fun i j => by fin_cases i <;> fin_cases j <;> rfl)

/-- A conjugate of a translation is upper triangular only if the conjugating matrix is. -/
theorem e10_conj_Tm (M : SL2) (b : ℂ) : e10 (ent (M⁻¹ * Tm b * M)) = -b * e10 (ent M) ^ 2 := by
  have h := congrArg e10 (ent_conj_Tm M⁻¹ b)
  rw [inv_inv] at h
  have h1 : e10 (ent M⁻¹) = -e10 (ent M) := by rw [ent_inv]; rfl
  rw [h, e10_ofE, h1, neg_sq]; ring

end QOU.HyperbolicVolume.Neumann
