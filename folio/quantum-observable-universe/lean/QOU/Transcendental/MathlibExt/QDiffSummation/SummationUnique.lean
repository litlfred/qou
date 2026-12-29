import QOU.Transcendental.MathlibExt.QDiffSummation.ToHolomorphic
import QOU.Transcendental.MathlibExt.QDiffSummation.TriangularUnique
import QOU.Transcendental.MathlibExt.QDiffSummation.ExistsTheta

/-!
# Uniqueness of the summation

Archimedean step: T2 IsSummation.unique
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Finset MathlibExt.QBorelLevel

variable {k : ℕ} {V : Fin k → Type*} [∀ i, NormedAddCommGroup (V i)] [∀ i, NormedSpace ℂ (V i)]
  [∀ i, CompleteSpace (V i)]

theorem IsSummation.unique {q c : ℂ} (hq : 1 < ‖q‖) (hc : c ≠ 0) {μ : Fin k → ℤ}
    (hμ : StrictMono μ) {A : ∀ i, (V i →L[ℂ] V i)ˣ}
    (hA : ∀ i j, i < j → ∀ n : ℤ, IsUnit (q ^ n • (1 : (V j →L[ℂ] V i) →L[ℂ] (V j →L[ℂ] V i)) -
      conjOp (scaled hc μ A i) (scaled hc μ A j)))
    {U : ∀ i l, ℂ → V l →L[ℂ] V i} (hU : ∀ i l, i < l → DifferentiableOn ℂ (U i l) {0}ᶜ)
    {F F' : ∀ i j, ℂ → V j →L[ℂ] V i} (hF : IsSummation q c μ A U F)
    (hF' : IsSummation q c μ A U F') (i j : Fin k) {z : ℂ} (hz : z ≠ 0) (ho : OffSpiral q c z) :
    F i j z = F' i j z := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  obtain ⟨Θ, hΘ, hΘq, hΘ0, hΘ1⟩ := exists_theta hq hc
  obtain ⟨G, hG, hGF, hG0, hGe⟩ := hF.exists_solution hq0 hc hμ hU hΘ hΘq hΘ0 hΘ1 j
  obtain ⟨G', hG', hGF', hG0', hGe'⟩ := hF'.exists_solution hq0 hc hμ hU hΘ hΘq hΘ0 hΘ1 j
  have h := triangular_unique hq0 j _ (fun i hi => hA i j hi) _ hG hG' (fun i hi w _ => by
    rw [hG0 i hi, hG0' i hi]
    rcases (not_lt.1 hi).lt_or_eq with h | rfl
    · rw [hF.lower i j h, hF'.lower i j h]
    · rw [hF.diag, hF'.diag]) hGe hGe' i z hz
  rw [hGF i z hz ho, hGF' i z hz ho] at h
  exact smul_right_injective _ (zpow_ne_zero _ (hΘ0 z hz ho)) h

end MathlibExt.QDiffSummation
