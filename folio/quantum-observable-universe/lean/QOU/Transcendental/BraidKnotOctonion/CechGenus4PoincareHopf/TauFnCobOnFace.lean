import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.CoordZeroOutsideFace
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `tauFn_cob_on_face`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-- **Key Exact Cancellation Lemma:** on every oriented face `f = (S.fA f, S.fB f, S.fC f)` and every
point `x ∈ S.openStar (S.fA f) ⊓ S.openStar (S.fB f) ⊓ S.openStar (S.fC f)`,
`S.tauFn (S.fA f) (S.fB f) x.1 + S.tauFn (S.fB f) (S.fC f) x.1 - S.tauFn (S.fA f) (S.fC f) x.1 = S.faceChernInt f`. -/
theorem tauFn_cob_on_face (f : Fin nF) (x : S.Surf)
    (ha : x ∈ S.openStar (S.fA f)) (hb : x ∈ S.openStar (S.fB f)) (hc : x ∈ S.openStar (S.fC f)) :
    S.tauFn (S.fA f) (S.fB f) x.1 + S.tauFn (S.fB f) (S.fC f) x.1 - S.tauFn (S.fA f) (S.fC f) x.1 =
      (S.faceChernInt f : ℝ) := by
  obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
  obtain ⟨hadj_ab, hadj_bc, hadj_ac, hopp_ab, hopp_ba, hopp_bc, hopp_cb, hopp_ca, hopp_ac⟩ :=
    hS.face_opp_props f
  obtain ⟨hout, hsum⟩ := S.coord_zero_outside_face f x ha hb hc
  have hna : 1 - x.1 (S.fA f) ≠ 0 := S.one_sub_coord_ne_zero dab x ha hb
  have hnb : 1 - x.1 (S.fB f) ≠ 0 := S.one_sub_coord_ne_zero dbc x hb hc
  have hnc : 1 - x.1 (S.fC f) ≠ 0 := S.one_sub_coord_ne_zero dac.symm x hc ha
  have hba0 : x.1 (S.oppPos (S.fB f) (S.fA f)) = 0 := hout _ hopp_ba
  have hcb0 : x.1 (S.oppPos (S.fC f) (S.fB f)) = 0 := hout _ hopp_cb
  have hac0 : x.1 (S.oppPos (S.fA f) (S.fC f)) = 0 := hout _ hopp_ac
  have hgb := congrArg (fun z : ℤ => (z : ℝ) / S.scale) (hS.face_gauss_bonnet f)
  have hs : (S.scale : ℝ) ≠ 0 := Int.cast_ne_zero.2 hS.scale_ne_zero
  push_cast at hgb
  rw [mul_div_cancel_left₀ _ hs] at hgb
  have hgb' :
      ((S.scaledEdgeBase (S.fA f) (S.fB f) : ℝ) / S.scale + (S.scaledEdgeBase (S.fB f) (S.fC f) : ℝ) / S.scale -
        (S.scaledEdgeBase (S.fA f) (S.fC f) : ℝ) / S.scale) +
      (S.scaledConeDefect (S.fA f) : ℝ) / S.scale + (S.scaledConeDefect (S.fB f) : ℝ) / S.scale +
        (S.scaledConeDefect (S.fC f) : ℝ) / S.scale = (S.faceChernInt f : ℝ) := by
    rw [← hgb]; ring
  unfold TriSurface.tauFn
  rw [if_pos hadj_ab, if_pos hadj_bc, if_pos hadj_ac,
    hopp_ab, hba0, hopp_bc, hcb0, hac0, hopp_ca]
  have hbc_sum : x.1 (S.fC f) + x.1 (S.fB f) = 1 - x.1 (S.fA f) := by linarith [hsum]
  have hca_sum : x.1 (S.fC f) + x.1 (S.fA f) = 1 - x.1 (S.fB f) := by linarith [hsum]
  have hab_sum : x.1 (S.fA f) + x.1 (S.fB f) = 1 - x.1 (S.fC f) := by linarith [hsum]
  calc ((S.scaledEdgeBase (S.fA f) (S.fB f) : ℝ) / S.scale +
          (x.1 (S.fC f) - 0) *
            (((S.scaledConeDefect (S.fA f) : ℝ) / S.scale) / (1 - x.1 (S.fA f)) +
              ((S.scaledConeDefect (S.fB f) : ℝ) / S.scale) / (1 - x.1 (S.fB f)))) +
        ((S.scaledEdgeBase (S.fB f) (S.fC f) : ℝ) / S.scale +
          (x.1 (S.fA f) - 0) *
            (((S.scaledConeDefect (S.fB f) : ℝ) / S.scale) / (1 - x.1 (S.fB f)) +
              ((S.scaledConeDefect (S.fC f) : ℝ) / S.scale) / (1 - x.1 (S.fC f)))) -
        ((S.scaledEdgeBase (S.fA f) (S.fC f) : ℝ) / S.scale +
          (0 - x.1 (S.fB f)) *
            (((S.scaledConeDefect (S.fA f) : ℝ) / S.scale) / (1 - x.1 (S.fA f)) +
              ((S.scaledConeDefect (S.fC f) : ℝ) / S.scale) / (1 - x.1 (S.fC f))))
      = ((S.scaledEdgeBase (S.fA f) (S.fB f) : ℝ) / S.scale + (S.scaledEdgeBase (S.fB f) (S.fC f) : ℝ) / S.scale -
          (S.scaledEdgeBase (S.fA f) (S.fC f) : ℝ) / S.scale) +
        ((S.scaledConeDefect (S.fA f) : ℝ) / S.scale) * ((x.1 (S.fC f) + x.1 (S.fB f)) / (1 - x.1 (S.fA f))) +
        ((S.scaledConeDefect (S.fB f) : ℝ) / S.scale) * ((x.1 (S.fC f) + x.1 (S.fA f)) / (1 - x.1 (S.fB f))) +
        ((S.scaledConeDefect (S.fC f) : ℝ) / S.scale) * ((x.1 (S.fA f) + x.1 (S.fB f)) / (1 - x.1 (S.fC f))) := by
          ring
    _ = ((S.scaledEdgeBase (S.fA f) (S.fB f) : ℝ) / S.scale + (S.scaledEdgeBase (S.fB f) (S.fC f) : ℝ) / S.scale -
          (S.scaledEdgeBase (S.fA f) (S.fC f) : ℝ) / S.scale) +
        (S.scaledConeDefect (S.fA f) : ℝ) / S.scale + (S.scaledConeDefect (S.fB f) : ℝ) / S.scale +
          (S.scaledConeDefect (S.fC f) : ℝ) / S.scale := by
          rw [hbc_sum, div_self hna, mul_one, hca_sum, div_self hnb, mul_one,
            hab_sum, div_self hnc, mul_one]
    _ = (S.faceChernInt f : ℝ) := hgb'

end CentralExtension.Cech.TriSurface
