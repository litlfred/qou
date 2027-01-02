import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Fintype.Card
import Mathlib.Logic.Equiv.Basic
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.BigOperators

set_option autoImplicit false

/-!
# Exclusion for whole nucleons

A state of the nucleons in `α`, each in one of the one-nucleon states `σ`, is a function on `α → σ` with
values in an additive group without 2-torsion. Exclusion on a contact `i`, `j` means that the state
changes sign when the states of `i` and `j` are exchanged.

* `all_pairs_of_contacts`: on a connected set of contacts, exclusion on each contact gives exclusion for
  all pairs.
* `no_two_alike`: then no two nucleons are in the same one-nucleon state.
* `no_fifth`: with more nucleons than one-nucleon states there is no state at all.
* `places_allow_everything`: if each nucleon has a place of its own, every state of spin and isospin
  comes from one that satisfies exclusion.
-/

namespace QOU.Nuclear.WholeNucleonExclusion

variable {α σ M : Type*} [DecidableEq α] [AddCommGroup M]

/-- The state `ψ` changes sign when `i` and `j` are exchanged. -/
def Odd (ψ : (α → σ) → M) (i j : α) : Prop := ∀ c, ψ (c ∘ Equiv.swap i j) = -ψ c

theorem odd_trans {ψ : (α → σ) → M} {i j k : α} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (h1 : Odd ψ i j) (h2 : Odd ψ j k) : Odd ψ i k := by
  intro c
  have e : c ∘ Equiv.swap i k =
      ((c ∘ Equiv.swap i j) ∘ Equiv.swap j k) ∘ Equiv.swap i j := by
    funext x
    simp only [Function.comp_apply]
    congr 1
    by_cases hi : x = i
    · subst hi
      rw [Equiv.swap_apply_left, Equiv.swap_apply_left, Equiv.swap_apply_left,
        Equiv.swap_apply_of_ne_of_ne hik.symm hjk.symm]
    · by_cases hj : x = j
      · subst hj
        rw [Equiv.swap_apply_of_ne_of_ne hij.symm hjk, Equiv.swap_apply_right,
          Equiv.swap_apply_of_ne_of_ne hij hik, Equiv.swap_apply_left]
      · by_cases hk : x = k
        · subst hk
          rw [Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne hik.symm hjk.symm,
            Equiv.swap_apply_right, Equiv.swap_apply_right]
        · rw [Equiv.swap_apply_of_ne_of_ne hi hk, Equiv.swap_apply_of_ne_of_ne hi hj,
            Equiv.swap_apply_of_ne_of_ne hj hk, Equiv.swap_apply_of_ne_of_ne hi hj]
  rw [e, h1, h2, h1, neg_neg]

/-- Exclusion on the contacts of a connected piece is exclusion for all pairs. -/
theorem all_pairs_of_contacts (G : SimpleGraph α) (hG : G.Connected) {ψ : (α → σ) → M}
    (h : ∀ i j, G.Adj i j → Odd ψ i j) : ∀ i j, i ≠ j → Odd ψ i j := by
  intro i j
  obtain ⟨w⟩ := hG.preconnected i j
  induction w with
  | nil => intro hne; exact absurd rfl hne
  | @cons u v t huv p ih =>
    intro hut
    by_cases hvt : v = t
    · subst hvt; exact h _ _ huv
    · exact odd_trans huv.ne hut hvt (h _ _ huv) (ih hvt)

/-- Where two nucleons are in the same one-nucleon state, the state is zero. -/
theorem no_two_alike (two : ∀ m : M, m + m = 0 → m = 0) {ψ : (α → σ) → M}
    (h : ∀ i j, i ≠ j → Odd ψ i j) {c : α → σ} (hc : ψ c ≠ 0) : Function.Injective c := by
  intro i j hij
  by_contra hne
  apply hc
  apply two
  have e : c ∘ Equiv.swap i j = c := by
    funext x
    simp only [Function.comp_apply]
    by_cases hi : x = i
    · subst hi; rw [Equiv.swap_apply_left, hij]
    · by_cases hj : x = j
      · subst hj; rw [Equiv.swap_apply_right, hij]
      · rw [Equiv.swap_apply_of_ne_of_ne hi hj]
  have := h i j hne c
  rw [e] at this
  exact add_eq_zero_iff_eq_neg.mpr this

/-- A connected piece with exclusion on its contacts has at most as many nucleons as there are
one-nucleon states. With spin and isospin there are four. -/
theorem no_fifth [Fintype α] [Fintype σ] (two : ∀ m : M, m + m = 0 → m = 0) (G : SimpleGraph α)
    (hG : G.Connected) {ψ : (α → σ) → M} (h : ∀ i j, G.Adj i j → Odd ψ i j)
    (card : Fintype.card σ < Fintype.card α) : ∀ c, ψ c = 0 := by
  intro c
  by_contra hc
  have inj := no_two_alike two (all_pairs_of_contacts G hG h) hc
  exact absurd (Fintype.card_le_of_injective c inj) (not_le.mpr card)

/-- Let each nucleon `i` have a place `p i` of its own. Then for every state `φ` of spin and isospin there
is a state of places, spins and isospins that changes sign under every exchange of two nucleons and
restricts to `φ` on these places. So exclusion puts no condition on `φ`. -/
theorem places_allow_everything {ρ : Type*} [Fintype α] [DecidableEq ρ] (p : α → ρ)
    (hp : Function.Injective p) (φ : (α → σ) → M) :
    ∃ Ψ : (α → ρ × σ) → M, (∀ i j, i ≠ j → Odd Ψ i j) ∧ ∀ c, Ψ (fun i => (p i, c i)) = φ c := by
  refine ⟨fun x => ∑ π : Equiv.Perm α, if (fun i => (x (π i)).1) = p then
      ((Equiv.Perm.sign π : ℤˣ) : ℤ) • φ (fun i => (x (π i)).2) else 0, ?_, ?_⟩
  · intro i j hij x
    rw [← Finset.sum_neg_distrib]
    refine Fintype.sum_equiv (Equiv.mulLeft (Equiv.swap i j)) _ _ ?_
    intro π
    simp only [Equiv.coe_mulLeft, Equiv.Perm.mul_apply, Function.comp_apply, Equiv.Perm.sign_mul,
      Equiv.Perm.sign_swap hij]
    split_ifs with h
    · simp
    · simp
  · intro c
    beta_reduce
    rw [Finset.sum_eq_single (1 : Equiv.Perm α)]
    · simp
    · intro π _ hπ
      rw [if_neg]
      intro h
      apply hπ
      ext i
      have := congrFun h i
      exact hp this
    · intro h; exact absurd (Finset.mem_univ _) h

end QOU.Nuclear.WholeNucleonExclusion
