import QOU.StandardModel.CubicalNeighbourhoods
import QOU.Transcendental.Confinement.HeatBathLimit
import QOU.Transcendental.Confinement.SU3Coupling

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# `SU(3)` lattice gauge theory in infinite volume at strong coupling

On the infinite four-dimensional cubic lattice `(ℤ × ℤ) × T`, with `T` countable (for example
`T = ℤ × ℤ`), put the Wilson weight `exp ((β / 3) Re tr U_q)` on the plaquettes of a finite set `Λ`.
For `0 ≤ β < 1 / 5` the mean of every continuous observable that depends on finitely many links
converges as `Λ` grows to the whole lattice (`su3_infinite_volume`). After `n` steps the error is at
most `2 #S₀ ‖F‖ (5 β) ^ n / (1 - 5 β)`.

A link lies in at most `6` plaquettes and each has at most `3` other links. Each of these `18` has an
influence of at most `5 β / 18` (`SU3Coupling`), so the total influence on a link is at most `5 β`.
The transverse shifts `ε` have to be nonzero, so that the four links of a plaquette are different.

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

/-- **Infinite volume at strong coupling**, for `0 ≤ β < 1 / 5`. -/
theorem su3_infinite_volume (h3 : Module.finrank ℂ V = 3) {T : Type*} [AddCommGroup T]
    [DecidableEq T] [Countable T] {ε : Fin 2 → T} (hε : ∀ k, ε k ≠ 0) {β : ℝ}
    (hβ : 0 ≤ β) (hβ' : β < 1 / 5)
    (F : C(Edge T (Fin 2) → SU V, ℝ)) (S₀ : Finset (Edge T (Fin 2)))
    (hF : ∀ U U', (∀ j ∈ S₀, U j = U' j) → F U = F U') :
    ∃ L, Tendsto (wilsonMean ε β F) atTop (𝓝 L) ∧
      ∀ n Λ, (grow (around ε) (links ε) S₀ n).biUnion (around ε) ⊆ Λ →
        |wilsonMean ε β F Λ - L| ≤
          S₀.card * (2 * ‖F‖) * ((5 * β) ^ n / (1 - 5 * β)) := by
  have hα : 5 * β / 18 * ((6 : ℕ) * (3 : ℕ)) = 5 * β := by push_cast; ring
  obtain ⟨L, h1, h2⟩ := infinite_volume_limit (linkAverage (Edge T (Fin 2)) (SU V))
    (mem_around ε) (m := 6) (fun k => (card_around_le ε k).trans (by simp)) (card_links_le ε)
    (wilsonCoupling h3 hε hβ hβ'.le) (by rw [hα]; linarith)
    (F := F) (S₀ := S₀) (D := 2 * ‖F‖) (by positivity) hF fun k U U' _ => by
      have a := F.norm_coe_le_norm U
      have b := F.norm_coe_le_norm U'
      have := abs_sub (F U) (F U')
      rw [Real.norm_eq_abs] at a b
      linarith
  rw [hα] at h2
  exact ⟨L, h1, h2⟩

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
