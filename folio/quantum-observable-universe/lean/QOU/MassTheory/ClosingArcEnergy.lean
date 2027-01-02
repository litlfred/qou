import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Pi
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Energies carried by caps and cups of a closure

A braid on `n` strands closes with `n` closing arcs, each one a cup followed
by a cap. In the state sum of the closure
(`thm:braid-closure-quantum-trace`) an arc labelled `a` weighs
`q^(2a - 1 - d)`, and a state is a labelling of the arcs.

This file proves two facts about energies that one might attach to caps
and cups.

* `closed_value_gauge`: the cap and the cup enter a closed value only
  through their product on each label. Moving a unit `λ a` from the cup to
  the cap leaves every closed value unchanged, so a cap alone or a cup alone
  has no weight of its own.
* `arc_energy_label_symmetric`: at `q = 1` the braiding is the flip and the
  arc weight is `1`, so the states of a closure are the labellings fixed by
  the braid's permutation (read off the state sum by hand, and taken as a
  definition here). On any set of states that is kept by renaming the
  labels, an energy `f` given to each arc by its label adds up, over the
  states, to `n * (mean of f) * (number of states)`. It depends on the braid
  only through the number of states, never on which arc or which word.
  `arc_energy_fixed` and `arc_energy_fixed_injective` apply it to the plain
  closure and to the closure with distinct labels on distinct arcs (the
  three-colour channel).
-/

namespace QOU.MassTheory.ClosingArcEnergy

open Finset

variable {R : Type*} [CommRing R]

/-- A set of arc labellings is *label-symmetric* if renaming the labels by
any permutation maps it to itself. -/
def LabelSymmetric {n d : ℕ} (S : Finset (Fin n → Fin d)) : Prop :=
  ∀ σ : Equiv.Perm (Fin d), ∀ s ∈ S, (σ ∘ s) ∈ S

/-- The cap and cup weights enter a closed value only through their product:
a unit moved from the cup to the cap on each label changes nothing. -/
theorem closed_value_gauge {n d : ℕ} (w : (Fin n → Fin d) → R)
    (cap cup lam lamInv : Fin d → R) (h : ∀ a, lam a * lamInv a = 1) :
    ∑ s, w s * ∏ i, (cap (s i) * lam (s i)) * (cup (s i) * lamInv (s i)) =
      ∑ s, w s * ∏ i, cap (s i) * cup (s i) := by
  refine Finset.sum_congr rfl fun s _ => ?_
  congr 1
  refine Finset.prod_congr rfl fun i _ => ?_
  have := h (s i)
  linear_combination (cap (s i) * cup (s i)) * this

/-- In a label-symmetric set, as many states give arc `i` the label `a` as
give it the label `b`. -/
theorem card_label_eq {n d : ℕ} {S : Finset (Fin n → Fin d)}
    (hS : LabelSymmetric S) (i : Fin n) (a b : Fin d) :
    (S.filter fun s => s i = a).card = (S.filter fun s => s i = b).card := by
  refine Finset.card_nbij' (fun s => (Equiv.swap a b) ∘ s)
    (fun s => (Equiv.swap a b) ∘ s) ?_ ?_ ?_ ?_
  · intro s hs
    simp only [Finset.coe_filter, Set.mem_ofPred_eq] at hs ⊢
    exact ⟨hS _ s hs.1, by simp [hs.2]⟩
  · intro s hs
    simp only [Finset.coe_filter, Set.mem_ofPred_eq] at hs ⊢
    exact ⟨hS _ s hs.1, by simp [hs.2]⟩
  · intro s _
    funext j
    simp
  · intro s _
    funext j
    simp

/-- **Arc energy on a label-symmetric set of states.** Give each closing arc
the energy `f a` when it carries the label `a`. Summed over the states in a
label-symmetric set `S`, the total over all `n` arcs is `n` times the sum of
`f` over the labels times the number of states, divided by the number `d`
of labels. -/
theorem arc_energy_label_symmetric {n d : ℕ} {S : Finset (Fin n → Fin d)}
    (hS : LabelSymmetric S) (f : Fin d → R) :
    (d : R) * ∑ s ∈ S, ∑ i, f (s i) = n * (∑ a, f a) * S.card := by
  -- Count, for each arc and label, the states giving that arc that label.
  have fiber : ∀ i : Fin n,
      ∑ s ∈ S, f (s i) = ∑ a, f a * ((S.filter fun s => s i = a).card : R) := by
    intro i
    rw [← Finset.sum_fiberwise S (fun s => s i) (fun s => f (s i))]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.sum_congr rfl (g := fun _ => f a)
      (fun s hs => by rw [(Finset.mem_filter.mp hs).2]), Finset.sum_const,
      nsmul_eq_mul, mul_comm]
  have total : ∀ i : Fin n,
      ∑ b : Fin d, ((S.filter fun s => s i = b).card : R) = S.card := by
    intro i
    have := Finset.card_eq_sum_card_fiberwise
      (f := fun s : Fin n → Fin d => s i) (s := S) (t := Finset.univ)
      (fun s _ => Finset.mem_univ _)
    rw [this]
    push_cast
    rfl
  have per_arc : ∀ i : Fin n,
      (d : R) * ∑ s ∈ S, f (s i) = (∑ a, f a) * S.card := by
    intro i
    rw [fiber i]
    have hd : (d : R) = ∑ _b : Fin d, (1 : R) := by simp
    rw [hd, Finset.sum_mul]
    calc ∑ b : Fin d, (1 : R) * ∑ a, f a * ((S.filter fun s => s i = a).card : R)
        = ∑ b : Fin d, ∑ a, f a * ((S.filter fun s => s i = b).card : R) := by
          refine Finset.sum_congr rfl fun b _ => ?_
          rw [one_mul]
          refine Finset.sum_congr rfl fun a _ => ?_
          rw [card_label_eq hS i a b]
      _ = (∑ a, f a) * S.card := by
          rw [← total i, Finset.sum_mul_sum, Finset.sum_comm]
  rw [Finset.sum_comm, Finset.mul_sum]
  rw [Finset.sum_congr rfl fun i _ => per_arc i, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  ring

/-- The states of a closure at `q = 1`: the labellings fixed by the braid's
permutation (each component carries one label). This set is read off the
state sum by hand (at `q = 1` the braiding is the flip); here it is taken as
the definition, not derived from the braiding. -/
def fixedLabellings {n : ℕ} (d : ℕ) (π : Equiv.Perm (Fin n)) : Finset (Fin n → Fin d) :=
  Finset.univ.filter fun s => s ∘ π = s

theorem fixedLabellings_symmetric {n : ℕ} (d : ℕ) (π : Equiv.Perm (Fin n)) :
    LabelSymmetric (fixedLabellings d π) := by
  intro σ s hs
  simp only [fixedLabellings, Finset.mem_filter, Finset.mem_univ, true_and] at hs ⊢
  rw [Function.comp_assoc, hs]

/-- **Plain closure at `q = 1`.** Any energy given to the closing arcs by
their labels adds, over the states of the closure of a braid with
permutation `π`, the amount `n * (∑ f) * (number of states) / d`. -/
theorem arc_energy_fixed {n : ℕ} (d : ℕ) (π : Equiv.Perm (Fin n)) (f : Fin d → R) :
    (d : R) * ∑ s ∈ fixedLabellings d π, ∑ i, f (s i) =
      n * (∑ a, f a) * (fixedLabellings d π).card :=
  arc_energy_label_symmetric (fixedLabellings_symmetric d π) f

/-- The states with distinct labels on distinct arcs (for `d = n = 3`, the
three-colour channel of `def:borromean-quark`). -/
def injectiveFixedLabellings {n : ℕ} (d : ℕ) (π : Equiv.Perm (Fin n)) :
    Finset (Fin n → Fin d) :=
  (fixedLabellings d π).filter fun s => Function.Injective s

theorem injectiveFixedLabellings_symmetric {n : ℕ} (d : ℕ) (π : Equiv.Perm (Fin n)) :
    LabelSymmetric (injectiveFixedLabellings d π) := by
  intro σ s hs
  simp only [injectiveFixedLabellings, Finset.mem_filter] at hs ⊢
  exact ⟨fixedLabellings_symmetric d π σ s hs.1, σ.injective.comp hs.2⟩

/-- **Distinct-label channel at `q = 1`.** The same holds when distinct arcs
must carry distinct labels: the arc energy is a multiple of the number of
states in the channel, and carries no other information about the braid. -/
theorem arc_energy_fixed_injective {n : ℕ} (d : ℕ) (π : Equiv.Perm (Fin n))
    (f : Fin d → R) :
    (d : R) * ∑ s ∈ injectiveFixedLabellings d π, ∑ i, f (s i) =
      n * (∑ a, f a) * (injectiveFixedLabellings d π).card :=
  arc_energy_label_symmetric (injectiveFixedLabellings_symmetric d π) f

end QOU.MassTheory.ClosingArcEnergy
