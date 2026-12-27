import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Ring

/-!
# α formation on a daughter with a hole pair (bean `qou-o6v0`)

In ²¹⁰Po the two neutrons of the α come out of a filled shell, so the daughter has two holes. The norm
operator of "α + daughter" then differs from the closed-shell one of `AlphaPauliWeight`.

* `addPair_eq_zero`: two particles added to a two-hole state give a multiple of the filled shell and
  nothing else, for every pair wave function `χ`, every two-hole state `D` and every sign rule `ε`.
* `hole_pair_share`: so the hole pair cancels from the normalised formation probability. With proton
  amplitudes `u` (parent) and `w` (α), `⟨parent|channel⟩² ⟨w|w⟩ = ⟨u|w⟩² ⟨channel|channel⟩`: the factor `c`
  of the neutrons, hence every pairing force among them, drops out.

States are coefficient functions on sets of occupied orbitals. Commutative rings; no measured value.
-/

namespace QOU.Nuclear.AlphaHolePair

open Finset

variable {R σ ι : Type*} [CommRing R] [Fintype σ] [DecidableEq σ] [Fintype ι]

/-- Add the pair `∑ χ a b a†_a a†_b`, with signs `ε`, to the state `D`. -/
def addPair (ε : σ → σ → Finset σ → R) (χ : σ → σ → R) (D : Finset σ → R) (S : Finset σ) : R :=
  ∑ a ∈ S, ∑ b ∈ S.erase a, ε a b S * χ a b * D ((S.erase a).erase b)

/-- A pair added to a two-hole state leaves only the filled shell. -/
theorem addPair_eq_zero (ε : σ → σ → Finset σ → R) (χ : σ → σ → R) {D : Finset σ → R}
    (hD : ∀ T : Finset σ, T.card + 2 ≠ Fintype.card σ → D T = 0) {S : Finset σ} (hS : S ≠ univ) :
    addPair ε χ D S = 0 := by
  have hlt : S.card < Fintype.card σ := card_lt_univ_of_notMem
    (by simpa [eq_univ_iff_forall] using hS : ∃ x, x ∉ S).choose_spec
  refine sum_eq_zero fun a ha => sum_eq_zero fun b hb => ?_
  have h1 := card_erase_add_one ha
  have h2 := card_erase_add_one hb
  rw [hD _ (by omega), mul_zero]

/-- The amplitude `c` of a spectator that has only one allowed state cancels from the share. -/
theorem hole_pair_share (u w : ι → R) (c : R) :
    (∑ i, u i * (w i * c)) ^ 2 * ∑ i, w i * w i
      = (∑ i, u i * w i) ^ 2 * ∑ i, (w i * c) * (w i * c) := by
  have h1 : ∑ i, u i * (w i * c) = (∑ i, u i * w i) * c := by
    rw [sum_mul]; exact sum_congr rfl fun i _ => by ring
  have h2 : ∑ i, (w i * c) * (w i * c) = (∑ i, w i * w i) * (c * c) := by
    rw [sum_mul]; exact sum_congr rfl fun i _ => by ring
  rw [h1, h2]; ring

end QOU.Nuclear.AlphaHolePair
