import QOU.Transcendental.QCalculus.FiveTwoResurgence.LfConj
import QOU.Transcendental.MathlibExt.CauchyHeine.SectorsConj

/-!
# Sectorial functions of the mirror image

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 lf_sectors
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.CauchyHeine (Sectors) in
/-- **From a knot to its mirror image**: complex conjugation of the three sectorial functions. -/
theorem lf_sectors {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {G G' : ℂ → ℂ → ℂ} (hG : IsPower A D G)
    (hG' : IsPower D A G') (m : ℤ) (w : ℂ) {r δ a : ℝ} {U V : ℂ → ℂ} (r1 : r < 1) (S : Sectors r δ a (lf G' (-m) w) U V) :
    Sectors r δ a (lf G m ((starRingEnd ℂ) w)) (fun τ => (starRingEnd ℂ) (V ((starRingEnd ℂ) τ)))
      (fun τ => (starRingEnd ℂ) (U ((starRingEnd ℂ) τ))) ∧
      ∀ τ : ℂ, τ ≠ 0 → τ.re ≤ 0 → ‖τ‖ < 1 →
        lf G m ((starRingEnd ℂ) w) τ = (starRingEnd ℂ) (lf G' (-m) w ((starRingEnd ℂ) τ)) := by
  have cj : ∀ τ : ℂ, τ ≠ 0 → τ.re ≤ 0 → ‖τ‖ < 1 →
      lf G m ((starRingEnd ℂ) w) τ = (starRingEnd ℂ) (lf G' (-m) w ((starRingEnd ℂ) τ)) := fun τ h0 hr hn => by
    have := (lf_conj (by rw [add_comm]; exact hAD) hD hA hG' hG (-m) w h0 hr hn).2
    rw [this, conj_conj, neg_neg]
  refine ⟨?_, cj⟩
  have S₀ := Complex.CauchyHeine.sectors_conj S (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)
  obtain ⟨K, C, T⟩ := S₀.tempered
  obtain ⟨C₁, b⟩ := S₀.bounded
  obtain ⟨C₂, j1⟩ := S₀.jumpI
  obtain ⟨C₃, j2⟩ := S₀.jumpNegI
  have nI : ∀ t ∈ Ioc 0 r, (t * I : ℂ) ≠ 0 ∧ ‖(t * I : ℂ)‖ < 1 := fun t ht => by
    rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.1.le]
    exact ⟨mul_ne_zero (by exact_mod_cast ht.1.ne') I_ne_zero, by linarith [ht.2]⟩
  exact { S₀ with
    diffL := fun τ h0 hn hr => (lf_conj hAD hA hD hG hG' m ((starRingEnd ℂ) w) h0 hr (by linarith)).1
    tempered := ⟨K, C, fun τ h0 hn => ⟨fun hr => by rw [cj τ h0 hr (by linarith)]; exact (T τ h0 hn).1 hr, (T τ h0 hn).2⟩⟩
    bounded := ⟨C₁, fun t ht => by
      rw [cj _ (neg_ne_zero.2 (by exact_mod_cast ht.1.ne')) (by simpa using ht.1.le)
        (by rw [norm_neg, norm_real, Real.norm_of_nonneg ht.1.le]; linarith [ht.2])]
      exact b t ht⟩
    jumpI := ⟨C₂, fun t ht => by
      rw [cj _ (nI t ht).1 (by simp) (nI t ht).2]; exact j1 t ht⟩
    jumpNegI := ⟨C₃, fun t ht => by
      rw [cj _ (neg_ne_zero.2 (nI t ht).1) (by simp) (by rw [norm_neg]; exact (nI t ht).2)]; exact j2 t ht⟩ }

end QOU.QCalculus.FiveTwoResurgence
