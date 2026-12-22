import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing

/-!
# QOU.TauDecay — 𝒬_q-value of τ decay, with W* as a virtual subword

LaTeX label: `def:tau-decay-q-value`.

The τ decay `τ⁻ → ν_τ + ℓ⁻ + ν̄_ℓ` is assigned the categorical action difference of the
parent word and the three final words, exactly as `def:Q-value-transition` does for β decay.
The intermediate `W⁻*` has no word of its own. It enters only as a virtual subword
(`def:virtual-subword`): a conjugating loop `y · τ · y⁻¹`, which changes no observable.
So it contributes nothing to `𝒬_q` (`qValue_conj_invariant`). Classical energy
conservation is not assumed.

Generic over a group `G` (braid group or units of `H_n(q)`) and a commutative ring `R`
(AGENTS.md §7c). No archimedean input.

## References
- [leitner2026] §6/q-value-transition
-/

namespace QOU.TauDecay

set_option linter.unusedSectionVars false

variable {G R : Type*} [Group G] [CommRing R]

/-- An action functional is an observable when it is a class function. -/
def IsObservable (S : G → R) : Prop := ∀ x y : G, S (x * y) = S (y * x)

/-- The words of a leptonic τ decay: parent `τ`, charged lepton `ℓ`, and the two neutrinos. -/
structure Words (G : Type*) where
  tau : G
  lepton : G
  nuTau : G
  nuBar : G

/-- The 𝒬_q-value: parent action minus the final-state actions. -/
def qValue (S : G → R) (d : Words G) : R :=
  S d.tau - S d.lepton - S d.nuTau - S d.nuBar

/-- An observable is unchanged by a conjugating loop `y · w · y⁻¹`. -/
theorem observable_conj (S : G → R) (hS : IsObservable S) (y w : G) :
    S (y * w * y⁻¹) = S w := by
  have h := hS y (w * y⁻¹)
  rw [← mul_assoc] at h
  rw [h]
  simp [mul_assoc]

/-- A virtual `W*` loop around the parent leaves `𝒬_q` unchanged. -/
theorem qValue_conj_invariant (S : G → R) (hS : IsObservable S) (d : Words G) (y : G) :
    qValue S { d with tau := y * d.tau * y⁻¹ } = qValue S d := by
  simp only [qValue, observable_conj S hS]

/-- With both neutrinos unknots (zero action), `𝒬_q` is the parent minus the charged lepton. -/
theorem qValue_of_unknot_neutrinos (S : G → R) (d : Words G)
    (h1 : S d.nuTau = 0) (h2 : S d.nuBar = 0) :
    qValue S d = S d.tau - S d.lepton := by
  simp [qValue, h1, h2]

/-! ## Gröbner–Shirshov reading: a virtual pair is "adding zero"

In `H_n(q)` the rewriting rules are `σ⁻¹ → σ - h` and `σσ → 1 + hσ`, with `h = q - q⁻¹`
central. Insert the virtual pair `σσ⁻¹` between `u` and `v`. Rewriting `σ⁻¹` gives
`uσσv - h·uσv`. Rewriting `σσ` gives `uv + h·uσv`. The term `+h·uσv` from the second
reduction and the term `-h·uσv` from the first are absorbed into each other, and the normal
form is `uv`: the inserted zero splits into a positive and a negative piece carried by two
different terms of the reduction. -/

section GS

variable {A : Type*} [Ring A]

/-- The two pieces of the reduction of `u·σ·σ⁻¹·v`, written out before they cancel. -/
theorem virtualPair_reduction (u v s si h : A)
    (hsq : s * s = 1 + h * s) (hsi : si = s - h) :
    u * (s * si) * v = u * v + (u * (h * s) * v - u * (s * h) * v) := by
  subst hsi
  rw [mul_sub, hsq]
  noncomm_ring

/-- The two pieces cancel, so the virtual pair reduces to the normal form `u·v`. -/
theorem virtualPair_normalForm (u v s si h : A) (hc : h * s = s * h)
    (hsq : s * s = 1 + h * s) (hsi : si = s - h) :
    u * (s * si) * v = u * v := by
  rw [virtualPair_reduction u v s si h hsq hsi, hc, sub_self, add_zero]

end GS

end QOU.TauDecay
