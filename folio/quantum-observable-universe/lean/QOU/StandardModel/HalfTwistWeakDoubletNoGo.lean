/-
Copyright (c) 2026 QOU contributors. All rights reserved.

# The half twist cannot carry a left-handed weak doublet

Audit `docs/audits/2026-12-15-braid-word-per-chiral-fermion.md`, claims R2, R3 and S6
(preregistered, confirmed there by an exact probe). This file proves the general statement.

The half twist `Δ_k` induces the reversal `i ↦ k − 1 − i` of its strands (Garside 1969;
Kassel–Turaev, *Braid Groups*, §1.3), so a labelling of the strands that is constant on the
components of the closure is a labelling `ℓ : Fin k → Label` with `ℓ (Fin.rev i) = ℓ i`.
The reversal is an involution with at most one fixed strand, so:

* `count_modEq_fixed` — each label count has the parity of its fixed strands;
* `at_most_one_odd` — at most one label has an odd count;
* `no_quark_doublet`, `no_lepton_doublet` — no such labelling has the sector `(a, b) = (1, 1)`
  (`Q_L`) or `(3, 1)` (`L_L`) of `Λ(V ⊕ W*)`, whatever the number of unit strands.

Combinatorics only: natural numbers and finite types, no ring, no measured value.
-/

import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

namespace QOU.StandardModel.HalfTwistWeakDoubletNoGo

/-- Strand labels: a weak line `V`, a colour line `W*`, or the unit object `𝟙`. -/
inductive Label
  | V
  | W
  | one
  deriving DecidableEq, Fintype

/-- A labelling of `k` strands is admissible for the half twist `Δ_k` when it is constant on
the cycles of the reversal, i.e. on the components of the closure. -/
def Admissible {k : ℕ} (ℓ : Fin k → Label) : Prop := ∀ i, ℓ (Fin.rev i) = ℓ i

/-- The number of strands carrying the label `c`. -/
def count {k : ℕ} (ℓ : Fin k → Label) (c : Label) : ℕ :=
  Fintype.card {i : Fin k // ℓ i = c}

/-- The reversal has at most one fixed strand. -/
theorem rev_fixed_unique {k : ℕ} {i j : Fin k} (hi : Fin.rev i = i) (hj : Fin.rev j = j) :
    i = j := by
  have hi' := congrArg Fin.val hi
  have hj' := congrArg Fin.val hj
  simp only [Fin.val_rev] at hi' hj'
  ext
  omega

/-- The reversal restricted to the strands of one label. -/
def revOn {k : ℕ} (ℓ : Fin k → Label) (h : Admissible ℓ) (c : Label) :
    Function.End {i : Fin k // ℓ i = c} :=
  fun x => ⟨Fin.rev x.1, (h x.1).trans x.2⟩

theorem revOn_sq {k : ℕ} (ℓ : Fin k → Label) (h : Admissible ℓ) (c : Label) :
    revOn ℓ h c ^ 2 ^ 1 = 1 := by
  funext x
  apply Subtype.ext
  show Fin.rev (Fin.rev x.1) = x.1
  exact Fin.rev_rev x.1

/-- Each label count has the parity of the number of its fixed strands. -/
theorem count_modEq_fixed {k : ℕ} (ℓ : Fin k → Label) (h : Admissible ℓ) (c : Label) :
    count ℓ c ≡ Fintype.card (Function.fixedPoints (revOn ℓ h c)) [MOD 2] := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  exact Equiv.Perm.card_fixedPoints_modEq (revOn_sq ℓ h c)

/-- An odd count forces a fixed strand of that label. -/
theorem fixed_of_odd {k : ℕ} (ℓ : Fin k → Label) (h : Admissible ℓ) (c : Label)
    (hodd : count ℓ c % 2 = 1) : ∃ i : Fin k, Fin.rev i = i ∧ ℓ i = c := by
  have hm := count_modEq_fixed ℓ h c
  by_contra hno
  push_neg at hno
  have h0 : Fintype.card (Function.fixedPoints (revOn ℓ h c)) = 0 := by
    rw [Fintype.card_eq_zero_iff]
    refine ⟨fun ⟨x, hx⟩ => ?_⟩
    have hx' : Fin.rev x.1 = x.1 := congrArg Subtype.val hx
    exact hno x.1 hx' x.2
  rw [h0, Nat.ModEq] at hm
  omega

/-- At most one label has an odd count. -/
theorem at_most_one_odd {k : ℕ} (ℓ : Fin k → Label) (h : Admissible ℓ) {c d : Label}
    (hc : count ℓ c % 2 = 1) (hd : count ℓ d % 2 = 1) : c = d := by
  obtain ⟨i, hi, hic⟩ := fixed_of_odd ℓ h c hc
  obtain ⟨j, hj, hjd⟩ := fixed_of_odd ℓ h d hd
  rw [← hic, ← hjd, rev_fixed_unique hi hj]

/-- No admissible labelling of a half twist is in the quark-doublet sector `(1, 1)`. -/
theorem no_quark_doublet {k : ℕ} (ℓ : Fin k → Label) (h : Admissible ℓ) :
    ¬ (count ℓ .W = 1 ∧ count ℓ .V = 1) := by
  rintro ⟨hw, hv⟩
  exact absurd (at_most_one_odd ℓ h (c := .W) (d := .V) (by omega) (by omega)) (by decide)

/-- No admissible labelling of a half twist is in the lepton-doublet sector `(3, 1)`. -/
theorem no_lepton_doublet {k : ℕ} (ℓ : Fin k → Label) (h : Admissible ℓ) :
    ¬ (count ℓ .W = 3 ∧ count ℓ .V = 1) := by
  rintro ⟨hw, hv⟩
  exact absurd (at_most_one_odd ℓ h (c := .W) (d := .V) (by omega) (by omega)) (by decide)

/-- Non-vacuity: the ruled electron `Δ₃` with three colour strands is admissible. -/
theorem electron_admissible : Admissible (fun _ : Fin 3 => Label.W) := fun _ => rfl

/-- Non-vacuity: `Δ₃` with a colour pair around a weak middle strand is admissible and sits in
the right-handed doublet sector `(2, 1)`; the obstruction is specific to the left-handed half. -/
theorem odd_doublet_admissible :
    Admissible (![Label.W, Label.V, Label.W]) ∧
      count (![Label.W, Label.V, Label.W]) .W = 2 ∧
      count (![Label.W, Label.V, Label.W]) .V = 1 := by
  refine ⟨?_, ?_, ?_⟩
  · intro i; fin_cases i <;> rfl
  · decide
  · decide

end QOU.StandardModel.HalfTwistWeakDoubletNoGo
