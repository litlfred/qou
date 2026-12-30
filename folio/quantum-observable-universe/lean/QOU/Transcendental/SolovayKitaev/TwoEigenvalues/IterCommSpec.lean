import QOU.Transcendental.SolovayKitaev.TwoEigenvalues.CommutatorNotCommute

/-!
# iterComm spec

The iterated commutators never commute with `u`, and they converge to the identity.

One step of `TwoEigenvalues.lean`.

Archimedean step: T3 `iterComm_spec`
-/

namespace QOU.InformationTheory

open Filter Topology
open scoped commutatorElement

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡]

section Pair

variable {P : 𝓡} (hP : P * P = P) (hs : star P = P) {c d : ℂ} (hcd : c ≠ d) {u : unitary 𝓡}
  (hu : (u : 𝓡) = c • 1 + (d - c) • P)

/-- The iterated commutators with `u`. -/
def iterComm (u x : unitary 𝓡) : ℕ → unitary 𝓡
  | 0 => x
  | j + 1 => ⁅iterComm u x j, u⁆

include hP hs hcd hu in
/-- The iterated commutators never commute with `u`, and they converge to the identity. -/
theorem iterComm_spec (hdc : ‖d - c‖ < 1) {x : unitary 𝓡} {μ : ℂ} (hx : ‖(x : 𝓡) - μ • 1‖ < 1)
    (h : (x : 𝓡) * u ≠ u * x) (j : ℕ) :
    (iterComm u x j : 𝓡) * u ≠ u * (iterComm u x j) ∧
      ‖(iterComm u x (j + 1) : 𝓡) - 1‖ ≤ ‖d - c‖ ^ (j + 1) := by
  have key : ∀ j, (iterComm u x j : 𝓡) * u ≠ u * (iterComm u x j) ∧
      ∃ μ : ℂ, ‖(iterComm u x j : 𝓡) - μ • 1‖ < 1 ∧
        ‖(iterComm u x j : 𝓡) - μ • 1‖ ≤ ‖d - c‖ ^ j := by
    intro j
    induction j with
    | zero => exact ⟨h, μ, hx, by rw [pow_zero]; exact hx.le⟩
    | succ j ih =>
      obtain ⟨h1, μ, h2, h3⟩ := ih
      have h4 := norm_commutator_sub_one_le hP hs hu (iterComm u x j) μ
      refine ⟨commutator_not_commute hP hs hcd hu h2 h1, 1, ?_, ?_⟩
      · rw [one_smul]
        refine h4.trans_lt ?_
        nlinarith [norm_nonneg (d - c), norm_nonneg ((iterComm u x j : 𝓡) - μ • 1)]
      · rw [one_smul, pow_succ']
        exact h4.trans (by gcongr)
  refine ⟨(key j).1, ?_⟩
  obtain ⟨-, μ, -, h3⟩ := key j
  rw [pow_succ']
  exact (norm_commutator_sub_one_le hP hs hu (iterComm u x j) μ).trans (by gcongr)

end Pair

end QOU.InformationTheory
