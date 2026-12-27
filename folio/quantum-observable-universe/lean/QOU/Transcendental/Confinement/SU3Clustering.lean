import QOU.Transcendental.Confinement.HeatBathClustering
import QOU.Transcendental.Confinement.SU3InfiniteVolume

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Correlations in `SU(3)` lattice gauge theory decay exponentially at strong coupling

For `0 ≤ β < 2 / 27`, on every finite set `Λ` of plaquettes of the four-dimensional cubic lattice,
let `F` depend only on the links in `S₀`, and let `K` ignore all links within `n` steps of `S₀`.
Then

  `|⟨F K⟩_Λ - ⟨F⟩_Λ ⟨K⟩_Λ| ≤ 6 #S₀ ‖F‖ (‖K‖ + 1) (27 β / 2) ^ n / (1 - 27 β / 2)`

(`su3_clustering`). The constants do not depend on `Λ`, so the bound also holds for the limits of
`SU3InfiniteVolume`. This is a mass gap in lattice units: the correlation length is at most
`1 / log (2 / (27 β))` steps. It says nothing about weak coupling or the continuum limit.

Archimedean step: T3 `su3_clustering`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset InfluenceComparison
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.HeatBath

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **Exponential decay of correlations for `SU(3)`**, for `0 ≤ β < 2 / 27`. -/
theorem su3_clustering (h3 : Module.finrank ℂ V = 3) {T : Type*} [AddCommGroup T]
    [DecidableEq T] [Countable T] (ε : Fin 2 → T) {β : ℝ} (hβ : 0 ≤ β) (hβ' : β < 2 / 27)
    (F K : C(Edge T (Fin 2) → SU V, ℝ)) (S₀ : Finset (Edge T (Fin 2)))
    (hF : ∀ U U', (∀ j ∈ S₀, U j = U' j) → F U = F U') (n : ℕ)
    (hK : ∀ l ∈ grow (around ε) (links ε) S₀ n, ∀ U U', (∀ j, j ≠ l → U j = U' j) → K U = K U')
    (Λ : Finset (Cell T (Fin 2))) :
    |wilsonMean ε β (F * K) Λ - wilsonMean ε β F Λ * wilsonMean ε β K Λ| ≤
      3 * (‖K‖ + 1) * (S₀.card * (2 * ‖F‖) * ((27 * β / 2) ^ n / (1 - 27 * β / 2))) := by
  obtain ⟨hr, ht⟩ := wilson_ratio (V := V) h3 hβ (by linarith)
  have hr1 : Real.exp (-(3 * β / 2)) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
  have hα : (1 - Real.exp (-(3 * β / 2))) / (1 + Real.exp (-(3 * β / 2))) *
      ((6 : ℕ) * (3 : ℕ)) ≤ 27 * β / 2 := by
    push_cast; linarith
  have hα0 : 0 ≤ (1 - Real.exp (-(3 * β / 2))) / (1 + Real.exp (-(3 * β / 2))) *
      ((6 : ℕ) * (3 : ℕ)) :=
    mul_nonneg (div_nonneg (by linarith) (by positivity)) (by positivity)
  refine (clustering (linkAverage (Edge T (Fin 2)) (SU V))
    (mem_around ε) (m := 6) (fun k => (card_around_le ε k).trans (by simp)) (card_links_le ε)
    (hol := fun p U => PeelingAreaBound.hol (pword ε p.1) U) (fun p U U' h => hol_congr h)
    (f := wilson V β) (fun a => Real.exp_pos _) (Real.exp_pos _) hr1 hr
    (hα.trans_lt (by linarith)) (w := fun p => ofHol (wilson V β) (pword ε p.1)) (fun _ _ => rfl)
    (F := F) (S₀ := S₀) (D := 2 * ‖F‖) (by positivity) hF (fun k U U' _ => by
      have a := F.norm_coe_le_norm U
      have b := F.norm_coe_le_norm U'
      have := abs_sub (F U) (F U')
      rw [Real.norm_eq_abs] at a b
      linarith) n Λ (K := K) (b := ‖K‖ + 1) (by positivity) (fun U => by
      have := K.norm_coe_le_norm U
      rw [Real.norm_eq_abs] at this
      linarith) hK).trans ?_
  refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ?_ (by positivity)) (by positivity)
  exact div_le_div₀ (pow_nonneg (by positivity) n) (pow_le_pow_left₀ hα0 hα n) (by linarith)
    (by linarith)

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
