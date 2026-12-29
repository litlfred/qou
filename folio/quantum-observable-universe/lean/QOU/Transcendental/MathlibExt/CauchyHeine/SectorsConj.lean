import QOU.Transcendental.MathlibExt.CauchyHeine.Defs
import Mathlib.Analysis.Calculus.Deriv.Star

/-!
# Complex conjugation of sectorial functions

One step of the chain in `SeveralSaddles.lean`.

Archimedean step: T3 sectors_conj
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **Complex conjugation** takes sectorial functions to sectorial functions, and exchanges `U` and `D`. -/
theorem sectors_conj {r A a : ℝ} {L U D L' U' D' : ℂ → ℂ} (S : Sectors r A a L U D)
    (hL : ∀ τ, L' τ = (starRingEnd ℂ) (L ((starRingEnd ℂ) τ))) (hU : ∀ τ, U' τ = (starRingEnd ℂ) (D ((starRingEnd ℂ) τ)))
    (hD : ∀ τ, D' τ = (starRingEnd ℂ) (U ((starRingEnd ℂ) τ))) : Sectors r A a L' U' D' := by
  obtain rfl : L' = _ := funext hL
  obtain rfl : U' = _ := funext hU
  obtain rfl : D' = _ := funext hD
  have d : ∀ {f : ℂ → ℂ} {τ : ℂ}, DifferentiableAt ℂ f ((starRingEnd ℂ) τ) →
      DifferentiableAt ℂ (fun z => (starRingEnd ℂ) (f ((starRingEnd ℂ) z))) τ := fun {f τ} h => by
    have := h.conj_conj
    rwa [conj_conj] at this
  have ne : ∀ {τ : ℂ}, τ ≠ 0 → (starRingEnd ℂ) τ ≠ 0 := fun h => (map_ne_zero _).2 h
  have nn : ∀ {τ : ℂ}, ‖τ‖ ≤ r → ‖(starRingEnd ℂ) τ‖ ≤ r := fun h => by rwa [norm_conj]
  have cI : ∀ t : ℝ, (starRingEnd ℂ) (t * I) = -(t * I) := fun t => by simp
  have cI' : ∀ t : ℝ, (starRingEnd ℂ) (-(t * I)) = t * I := fun t => by simp
  have cn : ∀ t : ℝ, (starRingEnd ℂ) (-(t : ℂ)) = -(t : ℂ) := fun t => by simp
  have pw : ∀ (f : ℂ → ℂ) (τ : ℂ) (K : ℕ), ‖τ ^ K * (starRingEnd ℂ) (f ((starRingEnd ℂ) τ))‖ =
      ‖(starRingEnd ℂ) τ ^ K * f ((starRingEnd ℂ) τ)‖ := fun f τ K => by
    rw [norm_mul, norm_mul, norm_pow, norm_pow, norm_conj, norm_conj]
  obtain ⟨K, C, t⟩ := S.tempered
  obtain ⟨C₁, b⟩ := S.bounded
  obtain ⟨C₂, j1⟩ := S.jumpI
  obtain ⟨C₃, j2⟩ := S.jumpNegI
  obtain ⟨C₄, j3⟩ := S.jumpPos
  exact
    { r_pos := S.r_pos
      A_pos := S.A_pos
      a_pos := S.a_pos
      diffL := fun τ h0 hn hr => d (S.diffL _ (ne h0) (nn hn) (by simpa using hr))
      diffU := fun τ h0 hn hr hi => d (S.diffD _ (ne h0) (nn hn) (by simpa using hr) (by simpa using hi))
      diffD := fun τ h0 hn hr hi => d (S.diffU _ (ne h0) (nn hn) (by simpa using hr) (by simpa using hi))
      tempered := ⟨K, C, fun τ h0 hn => ⟨fun hr => (pw L τ K).le.trans ((t _ (ne h0) (nn hn)).1 (by simpa using hr)),
        fun hr hi => (pw D τ K).le.trans ((t _ (ne h0) (nn hn)).2.2 (by simpa using hr) (by simpa using hi)),
        fun hr hi => (pw U τ K).le.trans ((t _ (ne h0) (nn hn)).2.1 (by simpa using hr) (by simpa using hi))⟩⟩
      bounded := ⟨C₁, fun t ht => by simpa only [cn, norm_conj] using b t ht⟩
      jumpI := ⟨C₃, fun t ht => by
        have := j2 t ht
        rwa [← norm_conj, ← norm_neg, map_sub, neg_sub, ← cI] at this⟩
      jumpNegI := ⟨C₂, fun t ht => by
        have := j1 t ht
        rwa [← norm_conj, ← norm_neg, map_sub, neg_sub, ← cI'] at this⟩
      jumpPos := ⟨C₄, fun t ht => by
        have := j3 t ht
        rw [← norm_conj, ← norm_neg, map_sub, neg_sub] at this
        simpa only [conj_ofReal] using this⟩ }

end Complex.CauchyHeine
