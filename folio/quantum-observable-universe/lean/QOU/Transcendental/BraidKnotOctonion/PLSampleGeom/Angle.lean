import QOU.Transcendental.BraidKnotOctonion.PLSampleGeom.Sep
import QOU.Core.PLSampleTimes
import QOU.Core.PLSampleGeneric
import QOU.Transcendental.BraidKnotOctonion.PLParamBiLip
import QOU.Transcendental.BraidKnotOctonion.PLParamBiLip.IsSimpleExistsParamSep
import BraidKnotOctonion.PLInscribed

/-!
# `PLSampleGeom`, step 3 of 3: `angle`

Split from `QOU.Transcendental.BraidKnotOctonion.PLSampleGeom` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 angle
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set QOU.Core.PLParamGeneric
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace Polygon


namespace IsSample

variable {Q : Polygon ℝ E} {m : ℕ} {σ : Fin (m + 1) → ℝ} {γ Γ : ℝ} (hS : Q.IsSample σ γ Γ)
include hS


/-- **A uniform angle bound at every sampled vertex.** -/
lemma angle (hm : 2 ≤ m) {c Lm : ℝ} (hc0 : 0 < c) (hLm : 0 < Lm)
    (hc : ∀ γ s t : ℝ, 0 ≤ γ → γ ≤ t - s → t - s ≤ 1 - γ → c * γ ≤ ‖Q.param s - Q.param t‖)
    (hL : ∀ i, ‖Q.v (Q.next i) - Q.v i‖ ≤ Lm) (hΓ : Γ ≤ 1 / 4) (k : Fin (m + 1))
    (α β : ℝ) (hα : 0 ≤ α) (hβ : 0 ≤ β) :
    c / ((Q.n + 1) * Lm) * (α * ‖(Q.sampled hm σ).v k - (Q.sampled hm σ).v
        ((Q.sampled hm σ).next k)‖ + β * ‖(Q.sampled hm σ).v ((Q.sampled hm σ).next
        ((Q.sampled hm σ).next k)) - (Q.sampled hm σ).v ((Q.sampled hm σ).next k)‖) ≤
      ‖α • ((Q.sampled hm σ).v k - (Q.sampled hm σ).v ((Q.sampled hm σ).next k)) -
        β • ((Q.sampled hm σ).v ((Q.sampled hm σ).next ((Q.sampled hm σ).next k)) -
          (Q.sampled hm σ).v ((Q.sampled hm σ).next k))‖ := by
  set P := Q.sampled hm σ with hP
  set k' := P.next k with hk'
  set k'' := P.next k' with hk''
  have hN : (0 : ℝ) < Q.n + 1 := by positivity
  set K := (Q.n + 1) * Lm with hK
  have hK0 : 0 < K := by positivity
  set g := snext σ k - σ k with hgdef
  set g' := snext σ k' - σ k' with hg'def
  have hg0 : 0 ≤ g := (sub_pos.mpr (hS.lt_snext k)).le
  have hg'0 : 0 ≤ g' := (sub_pos.mpr (hS.lt_snext k')).le
  have hgΓ : g ≤ Γ := hS.gap_le k
  have hg'Γ : g' ≤ Γ := hS.gap_le k'
  have hu : ‖P.v k - P.v k'‖ ≤ K * g := by
    rw [norm_sub_rev]; exact hS.edge_len hm hL k
  have hw : ‖P.v k'' - P.v k'‖ ≤ K * g' := hS.edge_len hm hL k'
  by_cases hz : max α β = 0
  · have hα0 : α = 0 := le_antisymm (hz ▸ le_max_left α β) hα
    have hβ0 : β = 0 := le_antisymm (hz ▸ le_max_right α β) hβ
    simp [hα0, hβ0]
  have hlam : 0 < max α β := lt_of_le_of_ne (le_max_of_le_left hα) (Ne.symm hz)
  set lam := max α β with hlamdef
  set α' := α / lam
  set β' := β / lam
  have hα'0 : 0 ≤ α' := div_nonneg hα hlam.le
  have hβ'0 : 0 ≤ β' := div_nonneg hβ hlam.le
  have hα'1 : α' ≤ 1 := (div_le_one hlam).mpr (le_max_left _ _)
  have hβ'1 : β' ≤ 1 := (div_le_one hlam).mpr (le_max_right _ _)
  have hαe : α = lam * α' := by simp only [α']; field_simp
  have hβe : β = lam * β' := by simp only [β']; field_simp
  have hp : P.v k + (1 - α') • (P.v (P.next k) - P.v k) =
      Q.param (σ k + (1 - α') * (snext σ k - σ k)) :=
    edge_param Q hS hm k (r := 1 - α') (by linarith) (by linarith)
  have hq : P.v k' + β' • (P.v (P.next k') - P.v k') =
      Q.param (σ k' + β' * (snext σ k' - σ k')) :=
    edge_param Q hS hm k' (r := β') hβ'0 hβ'1
  set x := σ k + (1 - α') * g
  set y := σ k' + β' * g'
  set j : ℝ := if k = Fin.last m then 1 else 0 with hj
  have hsj : snext σ k = σ k' + j := rfl
  have hpx : Q.param (x - j) = Q.param x := by
    by_cases hkl : k = Fin.last m
    · simp only [hj, hkl, if_true]
      have := Q.param_add_one (x - 1); rw [sub_add_cancel] at this; exact this.symm
    · simp only [hj, hkl, if_false, sub_zero]
  set T := α' * g + β' * g'
  have hT : y - (x - j) = T := by simp only [y, x, T, hgdef]; rw [hsj]; ring
  have hT0 : 0 ≤ T := by positivity
  have hT1 : T ≤ 1 / 2 := by
    have : α' * g ≤ Γ := (mul_le_of_le_one_left hg0 hα'1).trans hgΓ
    have : β' * g' ≤ Γ := (mul_le_of_le_one_left hg'0 hβ'1).trans hg'Γ
    simp only [T]; linarith
  have hnear : c * T ≤ ‖Q.param (x - j) - Q.param y‖ :=
    hc T (x - j) y hT0 hT.ge (by rw [hT]; linarith)
  rw [hpx, ← hp, ← hq] at hnear
  have hrhs : α • (P.v k - P.v k') - β • (P.v k'' - P.v k') =
      lam • ((P.v k + (1 - α') • (P.v k' - P.v k)) - (P.v k' + β' • (P.v k'' - P.v k'))) := by
    rw [hαe, hβe]; module
  rw [hrhs, norm_smul, Real.norm_eq_abs, abs_of_pos hlam]
  calc c / K * (α * ‖P.v k - P.v k'‖ + β * ‖P.v k'' - P.v k'‖)
      ≤ c / K * (α * (K * g) + β * (K * g')) := by
        gcongr
    _ = lam * (c * T) := by simp only [T]; rw [hαe, hβe]; field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left hnear hlam.le


end IsSample
end Polygon
end QOU.MathlibExt.PL
