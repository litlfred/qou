import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.CoordZeroOutsideFace
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `tauFn_cob_on_face`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

/-- **Key Exact Cancellation Lemma:** on every oriented face `f = (fA f, fB f, fC f)` and every
point `x ∈ U4 (fA f) ⊓ U4 (fB f) ⊓ U4 (fC f)`,
`tauFn (fA f) (fB f) x.1 + tauFn (fB f) (fC f) x.1 - tauFn (fA f) (fC f) x.1 = faceChernInt f`. -/
theorem tauFn_cob_on_face (f : Fin 50) (x : Surf)
    (ha : x ∈ U4 (fA f)) (hb : x ∈ U4 (fB f)) (hc : x ∈ U4 (fC f)) :
    tauFn (fA f) (fB f) x.1 + tauFn (fB f) (fC f) x.1 - tauFn (fA f) (fC f) x.1 =
      (faceChernInt f : ℝ) := by
  obtain ⟨dab, dbc, dac⟩ := face_distinct f
  obtain ⟨hadj_ab, hadj_bc, hadj_ac, hopp_ab, hopp_ba, hopp_bc, hopp_cb, hopp_ca, hopp_ac⟩ :=
    face_opp_props f
  obtain ⟨hout, hsum⟩ := coord_zero_outside_face f x ha hb hc
  have hna : 1 - x.1 (fA f) ≠ 0 := one_sub_coord_ne_zero dab x ha hb
  have hnb : 1 - x.1 (fB f) ≠ 0 := one_sub_coord_ne_zero dbc x hb hc
  have hnc : 1 - x.1 (fC f) ≠ 0 := one_sub_coord_ne_zero dac.symm x hc ha
  have hba0 : x.1 (oppPos (fB f) (fA f)) = 0 := hout _ hopp_ba
  have hcb0 : x.1 (oppPos (fC f) (fB f)) = 0 := hout _ hopp_cb
  have hac0 : x.1 (oppPos (fA f) (fC f)) = 0 := hout _ hopp_ac
  have hgb := congrArg (fun z : ℤ => (z : ℝ) / 90) (face_gauss_bonnet_90 f)
  push_cast at hgb
  have hgb' :
      ((edgeBase90 (fA f) (fB f) : ℝ) / 90 + (edgeBase90 (fB f) (fC f) : ℝ) / 90 -
        (edgeBase90 (fA f) (fC f) : ℝ) / 90) +
      (coneDefect90 (fA f) : ℝ) / 90 + (coneDefect90 (fB f) : ℝ) / 90 +
        (coneDefect90 (fC f) : ℝ) / 90 = (faceChernInt f : ℝ) := by
    linarith [hgb]
  unfold tauFn
  rw [if_pos hadj_ab, if_pos hadj_bc, if_pos hadj_ac,
    hopp_ab, hba0, hopp_bc, hcb0, hac0, hopp_ca]
  have hbc_sum : x.1 (fC f) + x.1 (fB f) = 1 - x.1 (fA f) := by linarith [hsum]
  have hca_sum : x.1 (fC f) + x.1 (fA f) = 1 - x.1 (fB f) := by linarith [hsum]
  have hab_sum : x.1 (fA f) + x.1 (fB f) = 1 - x.1 (fC f) := by linarith [hsum]
  calc ((edgeBase90 (fA f) (fB f) : ℝ) / 90 +
          (x.1 (fC f) - 0) *
            (((coneDefect90 (fA f) : ℝ) / 90) / (1 - x.1 (fA f)) +
              ((coneDefect90 (fB f) : ℝ) / 90) / (1 - x.1 (fB f)))) +
        ((edgeBase90 (fB f) (fC f) : ℝ) / 90 +
          (x.1 (fA f) - 0) *
            (((coneDefect90 (fB f) : ℝ) / 90) / (1 - x.1 (fB f)) +
              ((coneDefect90 (fC f) : ℝ) / 90) / (1 - x.1 (fC f)))) -
        ((edgeBase90 (fA f) (fC f) : ℝ) / 90 +
          (0 - x.1 (fB f)) *
            (((coneDefect90 (fA f) : ℝ) / 90) / (1 - x.1 (fA f)) +
              ((coneDefect90 (fC f) : ℝ) / 90) / (1 - x.1 (fC f))))
      = ((edgeBase90 (fA f) (fB f) : ℝ) / 90 + (edgeBase90 (fB f) (fC f) : ℝ) / 90 -
          (edgeBase90 (fA f) (fC f) : ℝ) / 90) +
        ((coneDefect90 (fA f) : ℝ) / 90) * ((x.1 (fC f) + x.1 (fB f)) / (1 - x.1 (fA f))) +
        ((coneDefect90 (fB f) : ℝ) / 90) * ((x.1 (fC f) + x.1 (fA f)) / (1 - x.1 (fB f))) +
        ((coneDefect90 (fC f) : ℝ) / 90) * ((x.1 (fA f) + x.1 (fB f)) / (1 - x.1 (fC f))) := by
          ring
    _ = ((edgeBase90 (fA f) (fB f) : ℝ) / 90 + (edgeBase90 (fB f) (fC f) : ℝ) / 90 -
          (edgeBase90 (fA f) (fC f) : ℝ) / 90) +
        (coneDefect90 (fA f) : ℝ) / 90 + (coneDefect90 (fB f) : ℝ) / 90 +
          (coneDefect90 (fC f) : ℝ) / 90 := by
          rw [hbc_sum, div_self hna, mul_one, hca_sum, div_self hnb, mul_one,
            hab_sum, div_self hnc, mul_one]
    _ = (faceChernInt f : ℝ) := hgb'

end CentralExtension.Cech.Genus4
