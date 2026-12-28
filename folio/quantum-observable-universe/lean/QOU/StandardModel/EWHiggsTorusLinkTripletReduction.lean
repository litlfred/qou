import Mathlib.Tactic

/-!
# The electroweak triplet from the restated N12 premises (bean qou-odi6)

The block `ident:electroweak-higgs-torus-link-triplet` states the identification
`W ↔ T(2,4)`, `Z ↔ T(2,6)`, `H ↔ T(2,8)` as a lattice of classes with no instance:
the selection postulate `EWSelectionPrinciple` (C1), the sector postulate
`EWSectorAssignment` (C_sector) and the top node `EWHiggsTorusLinkTriplet`. This file
holds the mathematics that builds all three from explicit premises; the constructors
themselves sit in the block's sibling `.lean`, which imports this file.

## Two halves

**Selection (the genus triple).** N12 as restated on 2026-12-20 (owner rulings): among
three carriers of genus `≤ 3` with total genus `6 = -χ(Σ₄)`, the electroweak triple is
the unique maximiser of the total even-twist trace. Here the trace is any sequence
`f k` (the trace of `σ^{2k}` on two strands) with the Hecke three-term recurrence
`f (k+2) + f k = (d² - 2) f (k+1)`, where `d = q + q⁻¹` is the loop value
(`q² + q⁻² = d² - 2` when `q q⁻¹ = 1`, `loop_value_sq`). The second difference is then
`(d² - 4) f (k+1)` (`second_difference`), and at real `q > 1` one has `d² > 4`.

* `triple_of_maximiser`: a maximiser of the total trace over the admissible triples is
  `(1, 2, 3)`. Hence the carriers are `k ∈ {2, 3, 4}` with both inclusions
  (`carrier_iff_of_maximiser`), and the genera form the initial segment `{1, 2, 3}`
  (`genus_set_of_maximiser`), so the initial-segment half of the genus budget of
  `EWEulerBudget` is derived, not assumed.
* `maximiser_exists`: `(1, 2, 3)` is a maximiser, so the premise set is consistent.
* What is still assumed is listed in `SelectionPremises`: three carriers, each of
  genus `1 ≤ g ≤ 3`, total `6`, and maximality. Each is needed:
  `two_two_two_admissible` (without maximality), `one_one_four_beats` (without `g ≤ 3`
  the maximum moves to `(1,1,4)`, the saturating genus).
* `lucasTrace_premises`: an integer witness (`d = 3`, `f = 2, 7, 47, 322, …`), so the
  premises are satisfiable without fractions and without any measured value.

**Sector (the slot map).** `SlotPremises` gives a slot `slot b ∈ {2, 3, 4}` for each
boson, injective, with the tree-level masses `4 m_W² = g² v²`, `4 m_Z² = (g² + g′²) v²`,
`m_H² = 2 λ v²` and the mass-map reading "the carrier mass increases with the twist".

* `w_lt_z`: `g′ ≠ 0` gives `m_W < m_Z` (tree mixing, as in `WZSlotFromMixing`).
* `z_lt_h`: the quartic inequality `g² + g′² < 8λ` gives `m_Z < m_H`
  (the content of `MathlibExt.HiggsZOrdering.lt_iff`, owner ruling 2026-12-19).
* `slots_forced`: `slot W = 2`, `slot Z = 3`, `slot H = 4`.
* `slotPremises_witness`: an integer witness `(g, g′, v, λ) = (6, 8, 1, 18)`,
  masses `(3, 5, 6)`; these integers are not physical values, only a consistency check.

No measured value enters any statement or proof. Mathlib only, ring-first (commutative
rings and strictly ordered commutative rings), no division, no `sorry`, no axiom.
-/

namespace QOU.StandardModel.EWTripletReduction

/-! ## 1. The even-twist trace recurrence -/

section Ring

variable {R : Type*} [CommRing R]

/-- With `q q⁻¹ = 1`, `q² + q⁻² = (q + q⁻¹)² - 2`: the recurrence coefficient is a
polynomial in the loop value `d = q + q⁻¹`. -/
theorem loop_value_sq (q qi : R) (hq : q * qi = 1) :
    q ^ 2 + qi ^ 2 = (q + qi) ^ 2 - 2 := by
  linear_combination (-2 : R) * hq

/-- The Hecke three-term recurrence of the two-strand even-twist trace `f k = tr σ^{2k}`,
written through the loop value `d`. -/
def EvenTwistRec (d : R) (f : ℕ → R) : Prop :=
  ∀ k, f (k + 2) + f k = (d ^ 2 - 2) * f (k + 1)

/-- The second difference of the trace is `(d² - 4)` times the middle value. -/
theorem second_difference {d : R} {f : ℕ → R} (hf : EvenTwistRec d f) (k : ℕ) :
    f (k + 2) + f k - 2 * f (k + 1) = (d ^ 2 - 4) * f (k + 1) := by
  linear_combination hf k

/-- Total even-twist trace of three carriers of genera `g₁, g₂, g₃` (twists `gᵢ + 1`). -/
def totalTrace (f : ℕ → R) (g₁ g₂ g₃ : ℕ) : R := f (g₁ + 1) + f (g₂ + 1) + f (g₃ + 1)

/-- The `(1,2,3)` triple exceeds `(2,2,2)` by `(d² - 4) f 3`. -/
theorem triple_excess {d : R} {f : ℕ → R} (hf : EvenTwistRec d f) :
    totalTrace f 1 2 3 - totalTrace f 2 2 2 = (d ^ 2 - 4) * f 3 := by
  unfold totalTrace
  have := second_difference hf 2
  norm_num at this ⊢
  linear_combination this

/-- The `(1,1,4)` triple exceeds `(1,2,3)` by `(d² - 4)(f 3 + f 4)`. -/
theorem saturating_excess {d : R} {f : ℕ → R} (hf : EvenTwistRec d f) :
    totalTrace f 1 1 4 - totalTrace f 1 2 3 = (d ^ 2 - 4) * (f 3 + f 4) := by
  unfold totalTrace
  have h2 := second_difference hf 2
  have h3 := second_difference hf 3
  norm_num at h2 h3 ⊢
  linear_combination h2 + h3

end Ring

/-! ## 2. Admissible genus triples -/

/-- Three carriers, sorted, each of genus `1 ≤ g ≤ 3` (nontrivial and strictly below
the saturating genus `g(Σ₄) = 4`), with total genus `-χ(Σ₄) = 6`. -/
def Admissible (g₁ g₂ g₃ : ℕ) : Prop :=
  1 ≤ g₁ ∧ g₁ ≤ g₂ ∧ g₂ ≤ g₃ ∧ g₃ ≤ 3 ∧ g₁ + g₂ + g₃ = 2 * 4 - 2

/-- Only `(1,2,3)` and `(2,2,2)` are admissible. -/
theorem admissible_cases {g₁ g₂ g₃ : ℕ} (h : Admissible g₁ g₂ g₃) :
    (g₁ = 1 ∧ g₂ = 2 ∧ g₃ = 3) ∨ (g₁ = 2 ∧ g₂ = 2 ∧ g₃ = 2) := by
  unfold Admissible at h
  omega

theorem admissible_123 : Admissible 1 2 3 := by unfold Admissible; omega

/-- **Maximality is needed:** `(2,2,2)` is admissible too. -/
theorem two_two_two_admissible : Admissible 2 2 2 := by unfold Admissible; omega

/-! ## 3. The maximiser (ordered setting) -/

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Unique maximiser.** If `d² > 4` (real `q > 1`) and the trace of `T(2,6)` is
positive, an admissible triple maximising the total trace is `(1,2,3)`. -/
theorem triple_of_maximiser {d : R} {f : ℕ → R} (hf : EvenTwistRec d f)
    (hd : 4 < d ^ 2) (h3 : 0 < f 3) {g₁ g₂ g₃ : ℕ} (hadm : Admissible g₁ g₂ g₃)
    (hmax : ∀ h₁ h₂ h₃, Admissible h₁ h₂ h₃ → totalTrace f h₁ h₂ h₃ ≤ totalTrace f g₁ g₂ g₃) :
    g₁ = 1 ∧ g₂ = 2 ∧ g₃ = 3 := by
  rcases admissible_cases hadm with h | ⟨rfl, rfl, rfl⟩
  · exact h
  · exfalso
    have hle := hmax 1 2 3 admissible_123
    have hx := triple_excess hf
    have hp : 0 < (d ^ 2 - 4) * f 3 := mul_pos (by linarith) h3
    linarith

/-- **Existence.** `(1,2,3)` maximises the total trace over the admissible triples. -/
theorem maximiser_exists {d : R} {f : ℕ → R} (hf : EvenTwistRec d f)
    (hd : 4 < d ^ 2) (h3 : 0 < f 3) :
    ∀ h₁ h₂ h₃, Admissible h₁ h₂ h₃ → totalTrace f h₁ h₂ h₃ ≤ totalTrace f 1 2 3 := by
  intro h₁ h₂ h₃ hadm
  rcases admissible_cases hadm with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · exact le_rfl
  · have hx := triple_excess hf
    have hp : 0 < (d ^ 2 - 4) * f 3 := mul_pos (by linarith) h3
    linarith

/-- **The window `g ≤ 3` is needed:** without it, `(1,1,4)` (a carrier at the saturating
genus `4`) has the larger total trace. -/
theorem one_one_four_beats {d : R} {f : ℕ → R} (hf : EvenTwistRec d f)
    (hd : 4 < d ^ 2) (h3 : 0 < f 3) (h4 : 0 < f 4) :
    totalTrace f 1 2 3 < totalTrace f 1 1 4 := by
  have hx := saturating_excess hf
  have hp : 0 < (d ^ 2 - 4) * (f 3 + f 4) := mul_pos (by linarith) (by linarith)
  linarith

end Ordered

/-! ## 4. The selection premises (restated N12) -/

/-- The restated N12 selection premises: a trace sequence with the Hecke recurrence at a
loop value `d² > 4` and positive `T(2,6)` trace, and three carrier genera that are
admissible (count three, `1 ≤ g ≤ 3`, total `6`) and maximise the total trace. -/
structure SelectionPremises (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    where
  d : R
  f : ℕ → R
  trace_rec : EvenTwistRec d f
  loop_gt : 4 < d ^ 2
  trace_pos : 0 < f 3
  g₁ : ℕ
  g₂ : ℕ
  g₃ : ℕ
  admissible : Admissible g₁ g₂ g₃
  maximal : ∀ h₁ h₂ h₃, Admissible h₁ h₂ h₃ → totalTrace f h₁ h₂ h₃ ≤ totalTrace f g₁ g₂ g₃

namespace SelectionPremises

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable (P : SelectionPremises R)

/-- The carriers' genera are `(1, 2, 3)`. -/
theorem genera : P.g₁ = 1 ∧ P.g₂ = 2 ∧ P.g₃ = 3 :=
  triple_of_maximiser P.trace_rec P.loop_gt P.trace_pos P.admissible P.maximal

/-- The carrier predicate on the twist `k` of `T(2, 2k)`: `k - 1` is one of the genera. -/
def IsCarrier (k : ℕ) : Prop := k = P.g₁ + 1 ∨ k = P.g₂ + 1 ∨ k = P.g₃ + 1

/-- **C2, both inclusions:** the carriers are exactly `k ∈ {2, 3, 4}`. -/
theorem carrier_iff (k : ℕ) : P.IsCarrier k ↔ (k = 2 ∨ k = 3 ∨ k = 4) := by
  obtain ⟨h1, h2, h3⟩ := P.genera
  unfold IsCarrier
  rw [h1, h2, h3]

/-- **C1 window:** every carrier has `0 < g < 4`. -/
theorem window (k : ℕ) (hk : P.IsCarrier k) : 0 < k - 1 ∧ k - 1 < 4 := by
  rw [carrier_iff] at hk
  omega

/-- The `W` twist `k = 2` is a carrier. -/
theorem carrier_two : P.IsCarrier 2 := (P.carrier_iff 2).2 (Or.inl rfl)

/-- **The initial-segment half of the genus budget is derived:** the genera are
`{1, …, m}` with `m = 3`, and they total `-χ(Σ₄) = 6`. -/
theorem genus_set : ({P.g₁, P.g₂, P.g₃} : Finset ℕ) = Finset.Icc 1 3 ∧
    P.g₁ + P.g₂ + P.g₃ = 2 * 4 - 2 := by
  obtain ⟨h1, h2, h3⟩ := P.genera
  rw [h1, h2, h3]
  exact ⟨by decide, rfl⟩

end SelectionPremises

/-! ## 5. Integer witness for the selection premises -/

/-- The trace `q^{2k} + q^{-2k}` at loop value `d = 3`, as an integer sequence:
`2, 7, 47, 322, 2207, …`. -/
def lucasTrace : ℕ → ℤ
  | 0 => 2
  | 1 => 7
  | (k + 2) => 7 * lucasTrace (k + 1) - lucasTrace k

theorem lucasTrace_rec : EvenTwistRec (3 : ℤ) lucasTrace := by
  intro k
  show 7 * lucasTrace (k + 1) - lucasTrace k + lucasTrace k = (3 ^ 2 - 2) * lucasTrace (k + 1)
  ring

/-- The selection premises are satisfiable over `ℤ`. -/
def lucasTrace_premises : SelectionPremises ℤ where
  d := 3
  f := lucasTrace
  trace_rec := lucasTrace_rec
  loop_gt := by norm_num
  trace_pos := by decide
  g₁ := 1
  g₂ := 2
  g₃ := 3
  admissible := admissible_123
  maximal := maximiser_exists lucasTrace_rec (by norm_num) (by decide)

/-! ## 6. The slot map -/

/-- The three massive electroweak bosons. -/
inductive Boson
  | W
  | Z
  | H
  deriving DecidableEq

/-- Sector premises. `slot b` is the twist `k` of the carrier `T(2, 2k)` of boson `b`;
the masses obey the tree-level relations; `mass_mono` is the mass-map reading (the
carrier mass increases with the twist, as the proved ladder `2P_2 < 2P_3 < 2P_4` of
`EWCarrierLadder` does); `hg'` is a non-zero hypercharge coupling; `quartic` is the
quartic inequality `g² + g′² < 8λ`. -/
structure SlotPremises (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    where
  slot : Boson → ℕ
  slot_mem : ∀ b, slot b = 2 ∨ slot b = 3 ∨ slot b = 4
  slot_inj : ∀ a b, slot a = slot b → a = b
  mass : Boson → R
  mass_nonneg : ∀ b, 0 ≤ mass b
  mass_mono : ∀ a b, slot a < slot b → mass a < mass b
  v : R
  g : R
  g' : R
  lam : R
  hv : v ≠ 0
  hg' : g' ≠ 0
  hW : 4 * mass .W ^ 2 = g ^ 2 * v ^ 2
  hZ : 4 * mass .Z ^ 2 = (g ^ 2 + g' ^ 2) * v ^ 2
  hH : mass .H ^ 2 = 2 * lam * v ^ 2
  quartic : g ^ 2 + g' ^ 2 < 8 * lam

namespace SlotPremises

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable (P : SlotPremises R)

/-- Tree mixing: a non-zero hypercharge coupling puts `W` below `Z`. -/
theorem w_lt_z : P.mass .W < P.mass .Z := by
  have hv2 : 0 < P.v ^ 2 := by have := P.hv; positivity
  have hg2 : 0 < P.g' ^ 2 := by have := P.hg'; positivity
  have h : P.mass .W ^ 2 < P.mass .Z ^ 2 := by
    nlinarith [P.hW, P.hZ, mul_pos hg2 hv2]
  exact lt_of_pow_lt_pow_left₀ 2 (P.mass_nonneg .Z) h

/-- The quartic inequality puts `H` above `Z`. -/
theorem z_lt_h : P.mass .Z < P.mass .H := by
  have hv2 : 0 < P.v ^ 2 := by have := P.hv; positivity
  have hq : 0 < 8 * P.lam - (P.g ^ 2 + P.g' ^ 2) := by linarith [P.quartic]
  have h : P.mass .Z ^ 2 < P.mass .H ^ 2 := by
    nlinarith [P.hH, P.hZ, mul_pos hv2 hq]
  exact lt_of_pow_lt_pow_left₀ 2 (P.mass_nonneg .H) h

/-- If `a` is lighter than `b`, its slot is lower. -/
theorem slot_lt_of_mass_lt {a b : Boson} (hab : a ≠ b) (h : P.mass a < P.mass b) :
    P.slot a < P.slot b := by
  rcases lt_trichotomy (P.slot a) (P.slot b) with hlt | heq | hgt
  · exact hlt
  · exact absurd (P.slot_inj a b heq) hab
  · exact absurd (P.mass_mono b a hgt) (not_lt.mpr h.le)

/-- **The slot map is forced:** `W ↦ 2`, `Z ↦ 3`, `H ↦ 4`. -/
theorem slots_forced : P.slot .W = 2 ∧ P.slot .Z = 3 ∧ P.slot .H = 4 := by
  have h1 := P.slot_lt_of_mass_lt (a := .W) (b := .Z) (by decide) P.w_lt_z
  have h2 := P.slot_lt_of_mass_lt (a := .Z) (b := .H) (by decide) P.z_lt_h
  have m1 := P.slot_mem .W
  have m2 := P.slot_mem .Z
  have m3 := P.slot_mem .H
  omega

end SlotPremises

/-! ## 7. Integer witness for the slot premises -/

/-- Integer slot data: `(g, g′, v, λ) = (6, 8, 1, 18)` and masses `(3, 5, 6)`. Only a
consistency check of the premises; no physical value. -/
def slotPremises_witness : SlotPremises ℤ where
  slot := fun b => match b with | .W => 2 | .Z => 3 | .H => 4
  slot_mem := fun b => by cases b <;> decide
  slot_inj := fun a b h => by cases a <;> cases b <;> simp_all
  mass := fun b => match b with | .W => 3 | .Z => 5 | .H => 6
  mass_nonneg := fun b => by cases b <;> decide
  mass_mono := fun a b h => by cases a <;> cases b <;> simp_all
  v := 1
  g := 6
  g' := 8
  lam := 18
  hv := by norm_num
  hg' := by norm_num
  hW := by norm_num
  hZ := by norm_num
  hH := by norm_num
  quartic := by norm_num

end QOU.StandardModel.EWTripletReduction
