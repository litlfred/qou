import QOU.Core.ReebLengthTimeAndLightConeEntropy
import Mathlib.Combinatorics.Enumerative.Catalan

/-!
# What the light-cone horizon conjecture does and does not assert

Bean `qou-slfm`. `LCQHorizonPunctureAreaConjecture` asks for three functions of the puncture number
`N`: an entropy `S`, a boost energy `B` and an area `A`, with
`S(N) = N s`, `S(N) = (w/ħ) B(N)` and `A(N) = (4wG/c³) B(N)`, where `w` is the modular period.

* `horizon_laws_iff`: over any commutative ring with `w, ħ, c` units these laws hold for exactly one
  triple, `S = N s`, `B = ħ w⁻¹ N s`, `A = 4Għc⁻³ N s`. The laws define `A` and `B` from `s`; they
  do not restrict `s`. So the conjecture has content only for an area that is defined
  independently of these laws.
* `lcq_of_puncture_entropy`: in particular the class as stated in the corpus is satisfied for every
  value of `s` and `G`.
* `exact_extensivity_fails`: the law `S(N) = N s` says that the number of states is `cᵐ` for a fixed
  `c`. The singlet count of `2m` punctures is the Catalan number (`tlSingletDim_even`), and no
  element `c` of any nontrivial commutative ring has `Cₘ = cᵐ` for all `m`. The law can only hold
  asymptotically, which is what `catalan_two_sided_exponential_bounds` proves.

Ref: [leitner2026] `rem:spacetime-length-distance-layers`.
-/

set_option autoImplicit false

namespace QOU.GravitySpacetime.HorizonLockContent

open QOU.GravitySpacetime.ReebLengthTimeAndLightConeEntropy

/-- **The three horizon laws have exactly one solution**, for every puncture entropy `s`. -/
theorem horizon_laws_iff {R : Type*} [CommRing R] (w hbar c : Rˣ) (G s : R) (S A B : R → R) :
    ((∀ N, S N = N * s) ∧ (∀ N, S N = w * ↑hbar⁻¹ * B N) ∧
        ∀ N, A N = 4 * w * G * ↑(c⁻¹ ^ 3) * B N) ↔
      (∀ N, S N = N * s) ∧ (∀ N, B N = hbar * ↑w⁻¹ * (N * s)) ∧
        ∀ N, A N = 4 * G * hbar * ↑(c⁻¹ ^ 3) * (N * s) := by
  have hw : (w : R) * ↑w⁻¹ = 1 := w.mul_inv
  have hh : (hbar : R) * ↑hbar⁻¹ = 1 := hbar.mul_inv
  refine and_congr_right fun h1 => ?_
  have key : (∀ N, S N = w * ↑hbar⁻¹ * B N) ↔ ∀ N, B N = hbar * ↑w⁻¹ * (N * s) := by
    refine forall_congr' fun N => ?_
    rw [h1 N]
    constructor <;> intro e
    · linear_combination (-(hbar : R) * ↑w⁻¹) * e - (B N * (hbar * ↑hbar⁻¹)) * hw - B N * hh
    · rw [e]
      linear_combination (-(N * s) * (w * ↑w⁻¹)) * hh - (N * s) * hw
  rw [key]
  refine and_congr_right fun h2 => forall_congr' fun N => ?_
  rw [h2 N]
  have e : 4 * (w : R) * G * ↑(c⁻¹ ^ 3) * (hbar * ↑w⁻¹ * (N * s))
      = 4 * G * hbar * ↑(c⁻¹ ^ 3) * (N * s) := by
    linear_combination (4 * G * hbar * ↑(c⁻¹ ^ 3) * (N * s)) * hw
  rw [e]

/-- **The class holds for every puncture entropy `s`**, with area and boost energy defined by the
laws themselves. -/
theorem lcq_of_puncture_entropy {K : Type*} [Field K] {w hbar : K} (c G s : K) (hw : w ≠ 0)
    (hh : hbar ≠ 0) :
    LCQHorizonPunctureAreaConjecture w hbar c G s (fun N => N * s)
      (fun N => 4 * w * G / c ^ 3 * (hbar / w * (N * s))) (fun N => hbar / w * (N * s)) where
  microscopic_channel_entropy _ := rfl
  modular_boost_entropy N := by field_simp
  raychaudhuri_null_focusing _ := rfl

/-- **The singlet count is not exactly exponential**: no `c` has `Cₘ = cᵐ` for all `m`. -/
theorem exact_extensivity_fails {R : Type*} [CommRing R] [Nontrivial R] :
    ¬ ∃ c : R, ∀ m : ℕ, ((tlSingletDim (2 * m) : ℕ) : R) = c ^ m := by
  rintro ⟨c, hc⟩
  have h1 := hc 1
  have h2 := hc 2
  rw [tlSingletDim_even, catalan_one, Nat.cast_one, pow_one] at h1
  rw [tlSingletDim_even, catalan_two, ← h1, one_pow] at h2
  exact one_ne_zero (α := R) (by linear_combination h2)

end QOU.GravitySpacetime.HorizonLockContent
