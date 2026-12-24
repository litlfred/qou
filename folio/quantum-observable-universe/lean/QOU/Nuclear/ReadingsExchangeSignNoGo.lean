import QOU.Nuclear.SpinReadingSWaveIsospin

/-!
# `QOU.Nuclear.ReadingsExchangeSignNoGo` — no junction word has the physical exchange sign under both readings (gap A)

A junction word `w` on the six-strand edge gives two numbers, `w₀ = 1 − r₀` and `w₁ = 1 − r₁`, one per
label channel of the interface exchange (`computations/probes/edge_isospin_channels`).  Two readings put
them on physical channels of an s-wave nucleon pair, where the channels are `(S, T) = (1, 0)` and
`(0, 1)` (`P_σ P_τ = −1`):

* **flavour reading:** label `T` is isospin, so `T = 0` carries `w₀` and `T = 1` carries `w₁`;
* **spin reading:** label `T` is spin, `w(S) = w_flav(T = S)` (`docs/audits/2026-12-03-spin-reading-14c.md`
  §1), so `S = 1` carries `w₁` and `S = 0` carries `w₀`.

The physical sign is that the `(S, T) = (1, 0)` channel (the deuteron channel) lies lower.

## What is proved (any ordered field, any ring for the operator identities)

1. `flavourOperator_eq`, `spinOperator_eq`: written on the isospin projectors, the flavour reading is
   `w₀ (1 − P_τ) + w₁ (1 + P_τ)` and the spin reading is `w₁ (1 − P_τ) + w₀ (1 + P_τ)`.  The second is
   `spinReading_eq_flavourReading` with the weights in the order the spin reading assigns them.
2. `flavour_physical_iff`, `spin_physical_iff`: with channel energies `−E₀·w`, `E₀ > 0`, the physical
   sign holds under the flavour reading iff `w₁ < w₀`, and under the spin reading iff `w₀ < w₁`.
3. `not_physical_under_both`: **no pair `(w₀, w₁)` has the physical sign under both readings.**
   `physical_under_neither_of_eq`: if `w₀ = w₁` it has it under neither.
   `physical_under_exactly_one`: if `w₀ ≠ w₁` it has it under exactly one.

The statement is about the two readings, not about words: it holds for every word of every length, in
any alphabet, identity at `q = 1` or not.  So "a word right under both readings" is not a search target.

## What is NOT proved

* Which reading is right.  That stays an owner decision (`2026-12-04-identity-word-exchange-sign-and-g5.md`
  §5); this file only shows the two cannot agree on the sign.
* Anything about the size of `|w₀ − w₁|` (gap A in size).  The search in
  `computations/probes/junction_word_long_search` measures it to 16 vertices.
* No measured value appears; `E₀` and the weights are parameters.

Refs: [leitner2026] chapter "nuclear interactions", gap A.
-/

namespace QOU.Nuclear.ReadingsExchangeSignNoGo

open QOU.Nuclear.SpinReadingSWaveIsospin

/-! ## 1. The two readings as operators on an s-wave pair (any ring) -/

section Ring

variable {A : Type*} [Ring A]

/-- The flavour reading of a word with label weights `(w₀, w₁)`: `w₀` on `2Π_{T=0} = 1 − P_τ`,
`w₁` on `2Π_{T=1} = 1 + P_τ`. -/
def flavourOperator (Pt w0 w1 : A) : A := w0 * (1 - Pt) + w1 * (1 + Pt)

/-- The spin reading of the same word: `w₁` on `2Π_{S=1} = 1 + P_σ`, `w₀` on `2Π_{S=0} = 1 − P_σ`. -/
def spinOperator (Ps w0 w1 : A) : A := w1 * (1 + Ps) + w0 * (1 - Ps)

/-- On an s-wave pair the spin reading, rewritten on the isospin projectors, puts `w₁` on `T = 0`
and `w₀` on `T = 1`: it is the flavour reading with the weights exchanged. -/
theorem spinOperator_eq {Ps Pt : A} (w0 w1 : A) (hs : Ps * Ps = 1) (hst : Ps * Pt = -1) :
    spinOperator Ps w0 w1 = flavourOperator Pt w1 w0 := by
  unfold spinOperator flavourOperator
  exact spinReading_eq_flavourReading w1 w0 hs hst

end Ring

/-! ## 2. The physical sign under each reading, and the no-go (ordered field) -/

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Physical sign under the flavour reading: the `T = 0` channel (weight `w₀`) lies below `T = 1`. -/
def FlavourPhysical (E0 w0 w1 : R) : Prop := -E0 * w0 < -E0 * w1

/-- Physical sign under the spin reading: the `T = 0` = `S = 1` channel (weight `w₁`) lies below
`T = 1` = `S = 0` (weight `w₀`). -/
def SpinPhysical (E0 w0 w1 : R) : Prop := -E0 * w1 < -E0 * w0

theorem flavour_physical_iff (E0 w0 w1 : R) (hE : 0 < E0) :
    FlavourPhysical E0 w0 w1 ↔ w1 < w0 :=
  isospinZero_lower_iff E0 w0 w1 hE

theorem spin_physical_iff (E0 w0 w1 : R) (hE : 0 < E0) :
    SpinPhysical E0 w0 w1 ↔ w0 < w1 :=
  isospinZero_lower_iff E0 w1 w0 hE

/-- **No-go.**  No pair of label weights has the physical exchange sign under both readings. -/
theorem not_physical_under_both (E0 w0 w1 : R) (hE : 0 < E0) :
    ¬ (FlavourPhysical E0 w0 w1 ∧ SpinPhysical E0 w0 w1) := by
  rintro ⟨hf, hs⟩
  rw [flavour_physical_iff E0 w0 w1 hE] at hf
  rw [spin_physical_iff E0 w0 w1 hE] at hs
  exact lt_asymm hf hs

/-- Equal weights give the physical sign under neither reading. -/
theorem physical_under_neither_of_eq (E0 w : R) (hE : 0 < E0) :
    ¬ FlavourPhysical E0 w w ∧ ¬ SpinPhysical E0 w w := by
  rw [flavour_physical_iff E0 w w hE, spin_physical_iff E0 w w hE]
  exact ⟨lt_irrefl w, lt_irrefl w⟩

/-- Unequal weights give the physical sign under exactly one reading. -/
theorem physical_under_exactly_one (E0 w0 w1 : R) (hE : 0 < E0) (hne : w0 ≠ w1) :
    (FlavourPhysical E0 w0 w1 ∨ SpinPhysical E0 w0 w1) ∧
      ¬ (FlavourPhysical E0 w0 w1 ∧ SpinPhysical E0 w0 w1) := by
  refine ⟨?_, not_physical_under_both E0 w0 w1 hE⟩
  rw [flavour_physical_iff E0 w0 w1 hE, spin_physical_iff E0 w0 w1 hE]
  rcases lt_or_gt_of_ne hne with h | h
  · exact Or.inr h
  · exact Or.inl h

end Order

end QOU.Nuclear.ReadingsExchangeSignNoGo
