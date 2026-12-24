import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.Defs

/-!
# Milnor's invariant of a three-component link exists and is unique: `exists_based_smooth`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap`.

Archimedean step: T2 `exists_based_smooth`

-- Ref: J. Milnor, *Link groups*, §5; [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple
open scoped Quaternion

namespace QOU.TripleLinking

/-- **Every loop of the complement is homotopic to one that runs through a smooth closed curve.** -/
theorem exists_based_smooth {X Y : ℝ → S3} (h : CurvePair X Y) {a : Off X Y} (γ : Path a a) :
    ∃ (C : ℝ → S3) (hC : BaseLoop X Y a C), (ContDiff ℝ 1 fun s => (C s).v) ∧ γ.Homotopic (pathOf hC) := by
  have bl := baseLoop_pLoop γ
  obtain ⟨C, sC, pC, uC⟩ := bl.per.exists_smooth
  obtain ⟨ε, hε, hn⟩ := exists_near_htp h bl.per bl.off
  obtain ⟨n, n1⟩ := (uC (ε / 2) (half_pos hε)).exists
  let u : ℍ[ℝ] := qF (a : S3).v * star (qF (C n 0).v)
  have nq : ∀ x : S3, ‖qF x.v‖ = 1 := fun x => by rw [norm_qF, x.norm_v]
  have nu : ‖u‖ = 1 := by simp only [u]; rw [norm_mul, norm_star, nq, nq, one_mul]
  let C' : ℝ → S3 := fun s => ptS (u * qF (C n s).v) (by rw [norm_mul, nu, nq, one_mul])
  have sC' : ContDiff ℝ 1 fun s => (C' s).v := coL.contDiff.comp (contDiff_const.mul (qF.contDiff.comp (sC n)))
  have pC' : PerCurve C' := ⟨isEmbedding_v.continuous_iff.2 sC'.continuous, fun s => by simp only [C', (pC n).per]⟩
  have q0 : u * qF (C n 0).v = qF (a : S3).v := by simp only [u]; rw [mul_assoc, star_mul_self_of_norm (nq _), mul_one]
  have C0 : C' 0 = a := S3.ext (coL.symm.injective q0)
  have near : ∀ s, ‖(C' s).v - (pLoop γ s).v‖ ≤ ε := fun s => by
    have e1 : ‖u - 1‖ ≤ ε / 2 := by
      have : u - 1 = -(qF (C n 0).v - qF (a : S3).v) * star (qF (C n 0).v) := by
        simp only [u]; rw [neg_sub, sub_mul, mul_star_self_of_norm (nq _)]
      rw [this, norm_mul, norm_star, nq, mul_one, norm_neg, ← map_sub, norm_qF, ← bl.base]
      exact n1 0
    have e2 : qF ((C' s).v - (pLoop γ s).v) = (u - 1) * qF (C n s).v + qF ((C n s).v - (pLoop γ s).v) := by
      rw [map_sub, map_sub, qF_ptS]; noncomm_ring
    rw [← norm_qF, e2]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, nq, mul_one, norm_qF]
    linarith [n1 s]
  obtain ⟨H, cH, pH, oH, H0, H1, H2⟩ := hn C' pC' near
  have o' : ∀ s, C' s ∈ Off X Y := fun s => H1 s ▸ oH _
  refine ⟨C', ⟨pC', o', C0⟩, sC', ⟨⟨⟨⟨fun x => ⟨H (x.1, x.2), oH _⟩, ?_⟩, fun x => ?_, fun x => ?_⟩, fun t x hx => ?_⟩⟩⟩
  · exact (cH.comp ((continuous_subtype_val.comp continuous_fst).prodMk (continuous_subtype_val.comp continuous_snd))).subtype_mk _
  · refine Subtype.ext ((H0 _).trans ?_)
    rw [pLoop_eq _ x.2]; exact congrArg Subtype.val (γ.extend_extends' x)
  · exact Subtype.ext (H1 _)
  · have b1 : pLoop γ (x : ℝ) = a := by rcases hx with rfl | hx; exacts [bl.base, by rw [mem_singleton_iff.1 hx]; exact bl.one]
    have b2 : C' (x : ℝ) = a := by
      rcases hx with rfl | hx
      exacts [C0, by rw [mem_singleton_iff.1 hx]; exact (by simpa using pC'.per 0 : C' 1 = C' 0).trans C0]
    refine Subtype.ext ((H2 _ (b2.trans b1.symm) _).trans ?_)
    rw [pLoop_eq _ x.2]; exact congrArg Subtype.val (γ.extend_extends' x)

end QOU.TripleLinking
