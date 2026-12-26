import QOU.StandardModel.CubicalNeighbourhoods
import QOU.Transcendental.Confinement.HeatBathLimit
import QOU.Transcendental.Confinement.SU3WilsonRatio

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# `SU(3)` lattice gauge theory in infinite volume at strong coupling

On the infinite four-dimensional cubic lattice `(ℤ × ℤ) × T`, with `T` countable (for example
`T = ℤ × ℤ`), put the Wilson weight `exp ((β / 3) Re tr U_q)` on the plaquettes of a finite set `Λ`.
For `0 ≤ β < 2 / 27` the mean of every continuous observable that depends on finitely many links
converges as `Λ` grows to the whole lattice (`su3_infinite_volume`). After `n` steps the error is at
most `2 #S₀ ‖F‖ (27 β / 2) ^ n / (1 - 27 β / 2)`.

A link lies in at most `6` plaquettes and each has at most `3` other links, so the total influence
on a link is at most `18 tanh (3 β / 4) ≤ 27 β / 2`.

Archimedean step: T3 `su3_infinite_volume`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset Filter Topology InfluenceComparison
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.HeatBath

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- The mean of an observable with the Wilson weight on the plaquettes of `Λ`. -/
noncomputable def wilsonMean {T : Type*} [AddCommGroup T] [DecidableEq T] (ε : Fin 2 → T) (β : ℝ)
    (F : C(Edge T (Fin 2) → SU V, ℝ)) (Λ : Finset (Cell T (Fin 2))) : ℝ :=
  linkIntegral (Edge T (Fin 2)) (SU V) ((∏ q ∈ Λ, ofHol (wilson V β) (pword ε q.1)) * F) /
    linkIntegral (Edge T (Fin 2)) (SU V) (∏ q ∈ Λ, ofHol (wilson V β) (pword ε q.1))

/-- **Infinite volume at strong coupling**, for `0 ≤ β < 2 / 27`. -/
theorem su3_infinite_volume (h3 : Module.finrank ℂ V = 3) {T : Type*} [AddCommGroup T]
    [DecidableEq T] [Countable T] (ε : Fin 2 → T) {β : ℝ} (hβ : 0 ≤ β) (hβ' : β < 2 / 27)
    (F : C(Edge T (Fin 2) → SU V, ℝ)) (S₀ : Finset (Edge T (Fin 2)))
    (hF : ∀ U U', (∀ j ∈ S₀, U j = U' j) → F U = F U') :
    ∃ L, Tendsto (wilsonMean ε β F) atTop (𝓝 L) ∧
      ∀ n Λ, (grow (around ε) (links ε) S₀ n).biUnion (around ε) ⊆ Λ →
        |wilsonMean ε β F Λ - L| ≤
          S₀.card * (2 * ‖F‖) * ((27 * β / 2) ^ n / (1 - 27 * β / 2)) := by
  obtain ⟨hr, ht⟩ := wilson_ratio (V := V) h3 hβ (by linarith)
  have hr1 : Real.exp (-(3 * β / 2)) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
  have hα : (1 - Real.exp (-(3 * β / 2))) / (1 + Real.exp (-(3 * β / 2))) *
      ((6 : ℕ) * (3 : ℕ)) ≤ 27 * β / 2 := by
    push_cast; linarith
  have hα0 : 0 ≤ (1 - Real.exp (-(3 * β / 2))) / (1 + Real.exp (-(3 * β / 2))) *
      ((6 : ℕ) * (3 : ℕ)) :=
    mul_nonneg (div_nonneg (by linarith) (by positivity)) (by positivity)
  obtain ⟨L, h1, h2⟩ := infinite_volume_limit (linkAverage (Edge T (Fin 2)) (SU V))
    (mem_around ε) (m := 6) (fun k => (card_around_le ε k).trans (by simp)) (card_links_le ε)
    (hol := fun p U => PeelingAreaBound.hol (pword ε p.1) U) (fun p U U' h => hol_congr h)
    (f := wilson V β) (fun a => Real.exp_pos _) (Real.exp_pos _) hr1 hr
    (hα.trans_lt (by linarith)) (w := fun p => ofHol (wilson V β) (pword ε p.1)) (fun _ _ => rfl)
    (F := F) (S₀ := S₀) (D := 2 * ‖F‖) (by positivity) hF fun k U U' _ => by
      have a := F.norm_coe_le_norm U
      have b := F.norm_coe_le_norm U'
      have := abs_sub (F U) (F U')
      rw [Real.norm_eq_abs] at a b
      linarith
  refine ⟨L, h1, fun n Λ hΛ => (h2 n Λ hΛ).trans (mul_le_mul_of_nonneg_left ?_ (by positivity))⟩
  exact div_le_div₀ (pow_nonneg (by positivity) n) (pow_le_pow_left₀ hα0 hα n) (by linarith)
    (by linarith)

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
