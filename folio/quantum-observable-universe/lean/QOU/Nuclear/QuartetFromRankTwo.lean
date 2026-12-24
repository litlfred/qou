import Mathlib.Tactic

/-!
# Only a complete quartet closes when each fibre has rank two

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-quartet-from-rank-two.md`. Builds on the observability axiom 3(b)
(the vacuum ring `R⟨τ(V)⟩/(τ(coev))` is Noetherian, equivalently fibre rank `n = 2`; PR 15560,
`VacuumRingCupHilbert.gkFinite_iff_eq_two`).

At `n = 2` a fibre `V` has weights `±1` and its only closure of two strands is the cup, which spans `Λ²V`. A nucleon
carries two such fibres, spin and isospin, so its states are the four labels `(s, t) ∈ {±1}²`, and `k` nucleons under
Pauli antisymmetry span `Λᵏ(V_s ⊗ V_t)`, whose weight basis is the `k`-subsets of the four labels.

The number of closures (copies of the trivial representation of both fibres) in a weight multiset is given by Weyl's
character formula for `SU(2) × SU(2)` (Fulton–Harris, *Representation Theory*, §11.2):
`mult = c(0,0) − c(2,0) − c(0,2) + c(2,2)`, with `c(a,b)` the number of basis vectors of weight `(a,b)`. That
formula is cited, not proved; it enters only as the definition `closureCount`.

* `closure_counts`: for `k = 0, 1, 2, 3, 4` the closure counts are `1, 0, 0, 0, 1`.
* `no_closure_below_four`: no `k` with `0 < k < 4` closes; `Λ⁴` closes once; `Λᵏ = 0` for `k > 4`.

So the premise left open in `QuartetSingletClosure` (loops route through `Λᵏ V`) is now Pauli antisymmetry on two
rank-two fibres; nothing else is assumed. Natural numbers and integers only; no `q`, no measured value.
-/

namespace QOU.Nuclear.QuartetFromRankTwo

open Finset

/-- A spin–isospin label: a sign in each rank-two fibre (`true` = weight `+1`). -/
abbrev Label := Bool × Bool

/-- Weight `±1` of a sign. -/
def w (b : Bool) : ℤ := if b then 1 else -1

/-- Spin and isospin weights of a set of occupied labels. -/
def weight (S : Finset Label) : ℤ × ℤ := (∑ x ∈ S, w x.1, ∑ x ∈ S, w x.2)

/-- Number of `k`-subsets (weight basis of `Λᵏ(V_s ⊗ V_t)`) of weight `(a, b)`. -/
def c (k : ℕ) (a b : ℤ) : ℕ :=
  ((univ : Finset Label).powersetCard k |>.filter (fun S => weight S = (a, b))).card

/-- Closures in `Λᵏ(V_s ⊗ V_t)` by the `SU(2) × SU(2)` Weyl character formula (cited). -/
def closureCount (k : ℕ) : ℤ := (c k 0 0 : ℤ) - c k 2 0 - c k 0 2 + c k 2 2

theorem closure_counts :
    (List.range 5).map closureCount = [1, 0, 0, 0, 1] := by decide

/-- No closure of `k` nucleons for `0 < k < 4`; exactly one at `k = 4`. -/
theorem no_closure_below_four (k : ℕ) (hk : 0 < k) (hk4 : k < 4) : closureCount k = 0 := by
  interval_cases k <;> decide

theorem quartet_closes_once : closureCount 4 = 1 := by decide

/-- Pauli: five nucleons do not fit in four labels, so `Λᵏ = 0` for `k > 4`. -/
theorem exterior_vanishes (k : ℕ) (hk : 4 < k) : (univ : Finset Label).powersetCard k = ∅ := by
  apply powersetCard_eq_empty.mpr
  simp [Fintype.card_prod, Fintype.card_bool]; omega

/-- Weight zero is not enough: two nucleons `(+,+), (−,−)` have weight zero but do not close. -/
theorem weight_zero_pair_not_closure : c 2 0 0 = 2 ∧ closureCount 2 = 0 := by decide

end QOU.Nuclear.QuartetFromRankTwo
