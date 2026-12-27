import QOU.Core.VectorAction
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# The logarithm of a linear form on the frame near a point

Archimedean step: T3 pointLog_props
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume

attribute [local instance] mobiusAction

/-- The square of the linear form `x` on the second column of the frame. -/
noncomputable def formSq (u : (Fin 3 → ℝ) → SL2C) (x : Fin 2 → ℂ) (p : Fin 3 → ℝ) : ℂ := columnForm x u p ^ 2

/-- The set of points of `W` where the square of the form has a positive real part, relative to its value at `p₀`. -/
def pointNbhd (u : (Fin 3 → ℝ) → SL2C) (W : Set (Fin 3 → ℝ)) (x : Fin 2 → ℂ) (p₀ : Fin 3 → ℝ) : Set (Fin 3 → ℝ) :=
  {p | p ∈ W ∧ 0 < (formSq u x p / formSq u x p₀).re}

/-- The logarithm of the form, normalised at `p₀`. -/
noncomputable def pointLog (u : (Fin 3 → ℝ) → SL2C) (x : Fin 2 → ℂ) (p₀ p : Fin 3 → ℝ) : ℂ :=
  (Complex.log (formSq u x p₀) + Complex.log (formSq u x p / formSq u x p₀)) / 2

/-- **The logarithm near a point.** Let `u` be smooth up to sign on the open set `W`, and let the form be nonzero at `p₀ ∈ W`. The logarithm is
defined and smooth on an open set that contains `p₀`. It is natural for every map that preserves the square of the form. -/
theorem pointLog_props {u : (Fin 3 → ℝ) → SL2C} {W : Set (Fin 3 → ℝ)} (hW : ∀ p ∈ W, ∃ U β, p ∈ U ∧ U ⊆ W ∧ IsSheet u U β) {x : Fin 2 → ℂ} {p₀ : Fin 3 → ℝ}
    (h0 : p₀ ∈ W) (hx : columnForm x u p₀ ≠ 0) :
    IsOpen (pointNbhd u W x p₀) ∧ p₀ ∈ pointNbhd u W x p₀ ∧ ContDiffOn ℝ 2 (pointLog u x p₀) (pointNbhd u W x p₀) ∧
      (∀ p ∈ pointNbhd u W x p₀, ∀ β, SameFrame (u p) (β p) → columnForm x β p ≠ 0 ∧ Complex.exp (2 * pointLog u x p₀ p) = columnForm x β p ^ 2) := by
  have hs : ∀ {β : (Fin 3 → ℝ) → SL2C} {p}, SameFrame (u p) (β p) → formSq u x p = columnForm x β p ^ 2 := fun {β p} h => by
    unfold formSq columnForm
    rcases h with h | h
    · rw [h]
    · rw [h]; simp only [QOU.Core.VectorAction.entry_neg]; ring
  have hs0 : formSq u x p₀ ≠ 0 := pow_ne_zero 2 hx
  have hd : ∀ p ∈ W, ContDiffAt ℝ 2 (fun q => formSq u x q / formSq u x p₀) p := fun p hp => by
    obtain ⟨U, β, hpU, -, h⟩ := hW p hp
    have h1 : ContDiffAt ℝ 2 (fun q => columnForm x β q ^ 2 / formSq u x p₀) p := by
      have hc : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p := fun i j => (h.smooth i j).contDiffAt (h.isOpen.mem_nhds hpU)
      unfold columnForm
      exact (((contDiffAt_const.mul (hc 0 1)).add (contDiffAt_const.mul (hc 1 1))).pow 2).div_const _
    refine h1.congr_of_eventuallyEq ?_
    filter_upwards [h.isOpen.mem_nhds hpU] with q hq
    rw [hs (h.same q hq)]
  have hne : ∀ p ∈ pointNbhd u W x p₀, formSq u x p ≠ 0 := fun p hp h => by
    have := hp.2; rw [h, zero_div, Complex.zero_re] at this; exact lt_irrefl _ this
  refine ⟨isOpen_iff_mem_nhds.2 fun p hp => ?_, ⟨h0, by rw [div_self hs0]; exact one_pos⟩, fun p hp => ?_, fun p hp β h => ⟨fun h1 => hne p hp ?_, ?_⟩⟩
  · obtain ⟨U, β, hpU, hUW, h⟩ := hW p hp.1
    filter_upwards [h.isOpen.mem_nhds hpU, (Complex.continuous_re.continuousAt.comp (hd p hp.1).continuousAt).eventually (lt_mem_nhds hp.2)] with q h1 h2
      using ⟨hUW h1, h2⟩
  · have hl : ContDiffAt ℝ 2 Complex.log (formSq u x p / formSq u x p₀) := (Complex.contDiffAt_log (n := 2) (Or.inl hp.2)).restrict_scalars ℝ
    have h1 : ContDiffAt ℝ 2 (Complex.log ∘ fun q => formSq u x q / formSq u x p₀) p := ContDiffAt.comp p hl (hd p hp.1)
    exact ((contDiffAt_const.add h1).div_const 2).contDiffWithinAt
  · rw [hs h, h1]; ring
  · rw [pointLog, mul_div_cancel₀ _ two_ne_zero, Complex.exp_add, Complex.exp_log hs0, Complex.exp_log (div_ne_zero (hne p hp) hs0), mul_div_cancel₀ _ hs0, hs h]

end QOU.HyperbolicVolume.Neumann
