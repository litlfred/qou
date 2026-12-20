/-!
# QOU.Nuclear.OneBondPerQuarkMaximalGraph — the premises behind the A ≥ 5 bond count

Conditional class, **no instance**. It names the three premises that the corpus does not derive
(`docs/audits/2026-12-12-deuteron-cupcap-weight.md`, addendum 7) and proves what follows from them.
Nothing here is a measured value; the only numbers are graph counts.

Premises, as fields:

* `cap_eq`: the valence cap is `cap = 3`, one bond per quark strand (not one per strand end,
  which would be `cap = 6`). The corpus has no object for a per-strand-end cap.
* `maximal`: the realised bond count is the *largest* count that fits the structure, namely the
  simple-graph limit `C(A,2)`, the valence handshake bound `2n ≤ cap·A`, and (when bonds carry a
  colour label) the proper-colouring bound `n ≤ cap·⌊A/2⌋`. This is the selection premise; it
  holds when every added bond is attractive, which the corpus shows for an isolated bond only.
* `labelled`: whether bonds carry a colour label. It is a flag, not a derived fact.

The bounds `simple`, `valence`, `coloured` are the finite-graph facts already proved in
`QOU.MassTheory.NucleusBondValence` (`two_mul_card_le_of_valence`, `card_le_of_proper_colouring`);
they are restated here as hypotheses on the count function so the class stays over `Nat`.
-/

namespace QOU.Nuclear.OneBondPerQuarkMaximalGraph

/-- The three undetermined premises behind the A ≥ 5 bond count, over a bond-count function
`count : Nat → Nat` (nucleon number to number of bonds). No instance is claimed. -/
class OneBondPerQuarkMaximalGraph (cap : Nat) (labelled : Bool) (count : Nat → Nat) : Prop where
  cap_eq : cap = 3
  simple : ∀ A, count A ≤ A * (A - 1) / 2
  valence : ∀ A, 2 * count A ≤ cap * A
  coloured : labelled = true → ∀ A, count A ≤ cap * (A / 2)
  maximal : ∀ A n, n ≤ A * (A - 1) / 2 → 2 * n ≤ cap * A →
    (labelled = true → n ≤ cap * (A / 2)) → n ≤ count A

variable {cap : Nat} {labelled : Bool} {count : Nat → Nat}

/-- Under the premises the count is exactly the three-way minimum. -/
theorem count_eq_min_unlabelled [h : OneBondPerQuarkMaximalGraph cap false count] (A : Nat) :
    count A = min (A * (A - 1) / 2) (cap * A / 2) := by
  have h1 := h.simple A
  have h2 := h.valence A
  have h3 := h.maximal A (min (A * (A - 1) / 2) (cap * A / 2))
    (Nat.min_le_left _ _) (by have := Nat.min_le_right (A * (A - 1) / 2) (cap * A / 2); omega)
    (by intro h; cases h)
  apply Nat.le_antisymm
  · exact Nat.le_min.mpr ⟨h1, by omega⟩
  · exact h3

/-- The ruled small cases: `A = 2, 3, 4` have `1, 3, 6` bonds. -/
theorem small_cases [h : OneBondPerQuarkMaximalGraph cap false count] :
    count 2 = 1 ∧ count 3 = 3 ∧ count 4 = 6 := by
  have := h.cap_eq
  subst this
  have e := fun A => count_eq_min_unlabelled (cap := 3) (count := count) A
  refine ⟨?_, ?_, ?_⟩
  · rw [e 2]; decide
  · rw [e 3]; decide
  · rw [e 4]; decide

/-- `A = 6, 7` unlabelled: `9` and `10` bonds. -/
theorem lithium_unlabelled [h : OneBondPerQuarkMaximalGraph cap false count] :
    count 6 = 9 ∧ count 7 = 10 := by
  have := h.cap_eq
  subst this
  have e := fun A => count_eq_min_unlabelled (cap := 3) (count := count) A
  refine ⟨?_, ?_⟩
  · rw [e 6]; decide
  · rw [e 7]; decide

/-- With colour labels, `A = 7` has `9` bonds, one fewer than without. -/
theorem seven_labelled [h : OneBondPerQuarkMaximalGraph cap true count] : count 7 = 9 := by
  have := h.cap_eq
  subst this
  have h1 := h.coloured rfl 7
  have h3 := h.maximal 7 9 (by decide) (by decide) (fun _ => by decide)
  omega

end QOU.Nuclear.OneBondPerQuarkMaximalGraph
