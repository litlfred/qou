import QOU.Transcendental.Confinement.HeatBathGibbsExists
import QOU.Transcendental.Confinement.SU3InfiniteVolume

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The infinite-volume state of `SU(3)` lattice gauge theory at strong coupling

A Gibbs state of the infinite four-dimensional lattice is a normalised positive functional on the
continuous observables that is in equilibrium at every link, for the Wilson weight of the
plaquettes around that link. For `0 ≤ β < 2 / 27` one exists, and on observables that depend on
finitely many links every Gibbs state equals the limit of the finite-volume means
(`su3_gibbs_state`). So the limit of `SU3InfiniteVolume` does not depend on boundary conditions.

Archimedean step: T3 `su3_gibbs_state`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset Filter Topology
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.HeatBath

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- In equilibrium at every link, for the Wilson weight. -/
def IsWilsonGibbs {T : Type*} [AddCommGroup T] [DecidableEq T] [Countable T] (ε : Fin 2 → T) (β : ℝ)
    (ν : State (Edge T (Fin 2)) (SU V)) : Prop :=
  ν.IsGibbs (linkAverage (Edge T (Fin 2)) (SU V)) (around ε)
    fun p => ofHol (wilson V β) (pword ε p.1)

/-- **Existence and uniqueness of the infinite-volume state**, for `0 ≤ β < 2 / 27`. -/
theorem su3_gibbs_state (h3 : Module.finrank ℂ V = 3) {T : Type*} [AddCommGroup T]
    [DecidableEq T] [Countable T] (ε : Fin 2 → T) {β : ℝ} (hβ : 0 ≤ β) (hβ' : β < 2 / 27) :
    (∃ ν : State (Edge T (Fin 2)) (SU V), IsWilsonGibbs ε β ν) ∧
      ∀ ν : State (Edge T (Fin 2)) (SU V), IsWilsonGibbs ε β ν →
        ∀ (F : C(Edge T (Fin 2) → SU V, ℝ)) (S₀ : Finset (Edge T (Fin 2))),
          (∀ U U', (∀ j ∈ S₀, U j = U' j) → F U = F U') →
            Tendsto (wilsonMean ε β F) atTop (𝓝 (ν.φ F)) := by
  obtain ⟨hr, ht⟩ := wilson_ratio (V := V) h3 hβ (by linarith)
  have hr1 : Real.exp (-(3 * β / 2)) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
  have hα : (1 - Real.exp (-(3 * β / 2))) / (1 + Real.exp (-(3 * β / 2))) *
      ((6 : ℕ) * (3 : ℕ)) < 1 := by
    push_cast; linarith
  refine ⟨exists_gibbs _ (mem_around ε) (fun _ _ => Real.exp_pos _) fun p U U' h =>
    congrArg (wilson V β) (hol_congr h), fun ν hν F S₀ hF => ?_⟩
  exact gibbs_unique (linkAverage (Edge T (Fin 2)) (SU V))
    (mem_around ε) (m := 6) (fun k => (card_around_le ε k).trans (by simp)) (card_links_le ε)
    (hol := fun p U => PeelingAreaBound.hol (pword ε p.1) U) (fun p U U' h => hol_congr h)
    (f := wilson V β) (fun a => Real.exp_pos _) (Real.exp_pos _) hr1 hr
    hα (w := fun p => ofHol (wilson V β) (pword ε p.1)) (fun _ _ => rfl)
    (F := F) (S₀ := S₀) (D := 2 * ‖F‖) (by positivity) hF (fun k U U' _ => by
      have a := F.norm_coe_le_norm U
      have b := F.norm_coe_le_norm U'
      have := abs_sub (F U) (F U')
      rw [Real.norm_eq_abs] at a b
      linarith) ν hν

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
