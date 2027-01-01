import Mathlib.Tactic
import QOU.Nuclear.CrossingStrandBondRange

/-!
# The nuclear spacing is free: models of the nuclear premises that differ only in `d`

Named choice N47 has two clauses: a bond of two strands has range `a` with `2a = ℓ`, and the
nearest-neighbour spacing is `2d = 3ℓ`. This file keeps every other premise on the nuclear lattice
and drops the second clause.

`Premises` lists what is kept: the decay law of one strand (`CrossingStrandBondRangeHypothesis`),
two strands per bond, the sites of the face-centred cubic lattice at a scale `d > 0` (N48), and
contacts as the pairs of sites at least distance. The strong energy of a placement is read from the
contacts alone.

* `contact_iff`: in every model the contacts are the pairs at integer squared distance two. So the
  contacts do not depend on `d`, and neither does any quantity computed from them
  (`strong_same`).
* `exists_model`: every `d > 0` occurs, with the same strand law, unit and range.
* `no_spacing_rule`: no rule computes `d` from the strand law, `ℓ`, `a` and the contacts.
* `pairSum_strictAnti`, `pairSum_determines_spacing`: a sum over site pairs of a strictly decreasing
  repulsion falls strictly with `d`, so its value fixes `d`. A Coulomb energy does depend on `d`.
* `fermi_determines_spacing`: so does a kinetic energy `ε` with `ε·d²` fixed.
* `spacing_iff_strand_counts`: two strands over `d` decay as much as `k` strands over `ℓ` iff
  `2d = kℓ`. The value `3/2` is the case `k = 3`; that equality of decays is not a premise.

The axioms of the quantum observable universe and S0--S2 name no length, so they add no condition
on `d`. No measured value is used.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NuclearSpacingIndependence

open QOU.Nuclear.CrossingStrandBondRange

/-- Sites of the face-centred cubic lattice, in units of half the cube edge. -/
abbrev Site : Type := {v : ℤ × ℤ × ℤ // Even (v.1 + v.2.1 + v.2.2)}

/-- Integer squared distance of two sites; nearest neighbours have the value two. -/
def norm2 (x y : Site) : ℤ :=
  (x.1.1 - y.1.1) ^ 2 + (x.1.2.1 - y.1.2.1) ^ 2 + (x.1.2.2 - y.1.2.2) ^ 2

theorem norm2_even (x y : Site) : Even (norm2 x y) := by
  have e : norm2 x y = (x.1.1 - y.1.1) * (x.1.1 - y.1.1 - 1)
      + (x.1.2.1 - y.1.2.1) * (x.1.2.1 - y.1.2.1 - 1)
      + (x.1.2.2 - y.1.2.2) * (x.1.2.2 - y.1.2.2 - 1)
      + ((x.1.1 + x.1.2.1 + x.1.2.2) - (y.1.1 + y.1.2.1 + y.1.2.2)) := by
    simp only [norm2]; ring
  rw [e]
  exact (((Int.even_mul_pred_self _).add (Int.even_mul_pred_self _)).add
    (Int.even_mul_pred_self _)).add (x.2.sub y.2)

theorem two_le_norm2 {x y : Site} (h : x ≠ y) : 2 ≤ norm2 x y := by
  have hpos : 0 < norm2 x y := by
    by_contra hn
    apply h
    have h1 := sq_nonneg (x.1.1 - y.1.1)
    have h2 := sq_nonneg (x.1.2.1 - y.1.2.1)
    have h3 := sq_nonneg (x.1.2.2 - y.1.2.2)
    simp only [norm2] at hn
    have e1 : x.1.1 - y.1.1 = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp (by linarith)
    have e2 : x.1.2.1 - y.1.2.1 = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp (by linarith)
    have e3 : x.1.2.2 - y.1.2.2 = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp (by linarith)
    exact Subtype.ext (Prod.ext (by linarith) (Prod.ext (by linarith) (by linarith)))
  obtain ⟨k, hk⟩ := norm2_even x y
  omega

/-- Two sites in contact: the origin and `(1,1,0)`. -/
def origin : Site := ⟨(0, 0, 0), by decide⟩

/-- A nearest neighbour of the origin. -/
def neighbour : Site := ⟨(1, 1, 0), by decide⟩

section Models

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- The premises on the nuclear lattice without the spacing clause of N47. `dist2` is the squared
distance of two sites and `contact` the relation that carries the bonds. -/
structure Premises {ℓ : F} (h : CrossingStrandBondRangeHypothesis F ℓ) (a d : F)
    (dist2 : Site → Site → F) (contact : Site → Site → Prop) : Prop where
  /-- a bond has two strands of range `ℓ` -/
  two_strands : 2 * a = ℓ
  /-- two strands over `a` decay as one strand over `ℓ` -/
  pair_decay : h.amp a ^ 2 = h.amp ℓ
  spacing_pos : 0 < d
  /-- the face-centred cubic lattice with nearest-neighbour distance `d` -/
  lattice : ∀ x y, 2 * dist2 x y = d ^ 2 * (norm2 x y : F)
  /-- contacts are the pairs of distinct sites at least distance -/
  contact_least : ∀ x y, contact x y ↔ x ≠ y ∧ ∀ u v, u ≠ v → dist2 x y ≤ dist2 u v

variable {ℓ a d : F} {h : CrossingStrandBondRangeHypothesis F ℓ} {dist2 : Site → Site → F}
  {contact : Site → Site → Prop}

/-- **The contacts do not depend on the spacing.** -/
theorem Premises.contact_iff (P : Premises h a d dist2 contact) (x y : Site) :
    contact x y ↔ norm2 x y = 2 := by
  have hd : 0 < d ^ 2 := pow_pos P.spacing_pos 2
  have key : ∀ u v w z : Site, dist2 u v ≤ dist2 w z ↔ norm2 u v ≤ norm2 w z := by
    intro u v w z
    have e1 := P.lattice u v
    have e2 := P.lattice w z
    rw [← Int.cast_le (R := F), ← mul_le_mul_iff_right₀ (two_pos : (0 : F) < 2), e1, e2]
    exact mul_le_mul_iff_right₀ hd
  rw [P.contact_least]
  constructor
  · rintro ⟨hne, hmin⟩
    have h1 := (key _ _ _ _).mp (hmin origin neighbour (by decide))
    have h2 : norm2 origin neighbour = 2 := by decide
    have := two_le_norm2 hne
    omega
  · intro h2
    refine ⟨?_, fun u v huv => (key _ _ _ _).mpr (by rw [h2]; exact two_le_norm2 huv)⟩
    rintro rfl
    simp [norm2] at h2

/-- **The strong part is the same in every model.** Two models at any two spacings give the same
value to every quantity computed from the contacts. -/
theorem strong_same {d' : F} {dist2' : Site → Site → F} {contact' : Site → Site → Prop}
    (P : Premises h a d dist2 contact) (P' : Premises h a d' dist2' contact') {E : Type*}
    (strong : (Site → Site → Prop) → E) : strong contact = strong contact' := by
  congr 1
  funext x y
  exact propext ((P.contact_iff x y).trans (P'.contact_iff x y).symm)

/-- **Every spacing occurs.** -/
theorem exists_model (h : CrossingStrandBondRangeHypothesis F ℓ) (ha : 2 * a = ℓ) (hd : 0 < d) :
    Premises h a d (fun x y => d ^ 2 * ((norm2 x y / 2 : ℤ) : F)) (fun x y => norm2 x y = 2) := by
  have hlat : ∀ x y : Site, 2 * (d ^ 2 * ((norm2 x y / 2 : ℤ) : F)) = d ^ 2 * (norm2 x y : F) := by
    intro x y
    obtain ⟨k, hk⟩ := norm2_even x y
    have e : norm2 x y / 2 = k := by omega
    rw [e, hk]
    push_cast
    ring
  have ha0 : 0 ≤ a := by linarith [h.lam_pos]
  refine ⟨ha, ?_, hd, hlat, fun x y => ?_⟩
  · rw [sq, ← h.amp_add a a ha0 ha0, ← two_mul]
    exact congrArg h.amp ha
  · have hd2 : 0 < d ^ 2 := pow_pos hd 2
    constructor
    · intro h2
      refine ⟨?_, fun u v huv => ?_⟩
      · rintro rfl
        simp [norm2] at h2
      · have h3 := two_le_norm2 huv
        refine mul_le_mul_of_nonneg_left ?_ hd2.le
        exact_mod_cast (by omega : norm2 x y / 2 ≤ norm2 u v / 2)
    · rintro ⟨hne, hmin⟩
      have h1 := le_of_mul_le_mul_left (hmin origin neighbour (by decide)) hd2
      have h2 : norm2 origin neighbour = 2 := by decide
      rw [h2] at h1
      have h3 : norm2 x y / 2 ≤ 2 / 2 := by exact_mod_cast h1
      have := two_le_norm2 hne
      obtain ⟨k, hk⟩ := norm2_even x y
      omega

/-- **No rule gives the spacing.** Whatever is computed from the strand law, the unit `ℓ`, the range
`a` and the contacts, some model of the premises has another spacing. -/
theorem no_spacing_rule (h : CrossingStrandBondRangeHypothesis F ℓ) (ha : 2 * a = ℓ)
    (rule : (F → F) → F → F → (Site → Site → Prop) → F) :
    ∃ (d : F) (dist2 : Site → Site → F) (contact : Site → Site → Prop),
      Premises h a d dist2 contact ∧ d ≠ rule h.amp ℓ a contact := by
  by_cases hr : rule h.amp ℓ a (fun x y => norm2 x y = 2) = 1
  · exact ⟨2, _, _, exists_model h ha two_pos, by rw [hr]; norm_num⟩
  · exact ⟨1, _, _, exists_model h ha one_pos, Ne.symm hr⟩

/-- Two models with one strand law, one unit and one range: in the first `2d = 3ℓ`, in the second
`d = ℓ`, and the contacts agree. -/
theorem two_models (h : CrossingStrandBondRangeHypothesis F ℓ) (ha : 2 * a = ℓ) :
    ∃ (d d' : F) (dist2 dist2' : Site → Site → F) (contact : Site → Site → Prop),
      Premises h a d dist2 contact ∧ Premises h a d' dist2' contact ∧
        2 * d = 3 * ℓ ∧ d' = ℓ ∧ d ≠ d' := by
  have ha0 : 0 < a := by linarith [h.lam_pos]
  refine ⟨3 * a, 2 * a, _, _, _, exists_model h ha (by linarith), exists_model h ha (by linarith),
    by linear_combination 3 * ha, ha, fun e => by linarith⟩

/-- **The strand count that `3/2` stands for.** Two strands over the spacing decay as much as `k`
strands over the unit iff `2d = kℓ`. -/
theorem spacing_iff_strand_counts (hanti : ∀ r s, 0 ≤ r → r < s → h.amp s < h.amp r) (hd : 0 ≤ d)
    (k : ℕ) : h.amp d ^ 2 = h.amp ℓ ^ k ↔ 2 * d = (k : F) * ℓ := by
  have hpow : ∀ (j : ℕ) (r : F), 0 ≤ r → h.amp r ^ j = h.amp ((j : F) * r) := by
    intro j r hr
    induction j with
    | zero => simp [h.amp_zero]
    | succ j ih =>
      rw [pow_succ, ih, ← h.amp_add _ _ (by positivity) hr]
      congr 1
      push_cast
      ring
  have hk : 0 ≤ (k : F) * ℓ := mul_nonneg (Nat.cast_nonneg k) h.lam_pos.le
  rw [hpow 2 d hd, hpow k ℓ h.lam_pos.le]
  push_cast
  constructor
  · intro e
    rcases lt_trichotomy (2 * d) ((k : F) * ℓ) with hl | he | hg
    · exact absurd e (hanti _ _ (by linarith) hl).ne'
    · exact he
    · exact absurd e (hanti _ _ hk hg).ne
  · intro e
    rw [e]

end Models

section WhatSeesTheSpacing

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- The sum over pairs `i` of sites, at distance `ρ i` in units of `d` and with weight `w i`, of a
pair energy `V`. -/
def pairSum {ι : Type*} (s : Finset ι) (w ρ : ι → F) (V : F → F) (d : F) : F :=
  ∑ i ∈ s, w i * V (ρ i * d)

/-- **A repulsion sees the spacing.** -/
theorem pairSum_strictAnti {ι : Type*} {s : Finset ι} {w ρ : ι → F} {V : F → F}
    (hV : ∀ r r', 0 < r → r < r' → V r' < V r) (hw : ∀ i ∈ s, 0 ≤ w i) (hρ : ∀ i ∈ s, 0 < ρ i)
    (hne : ∃ i ∈ s, 0 < w i) {d d' : F} (hd : 0 < d) (hdd : d < d') :
    pairSum s w ρ V d' < pairSum s w ρ V d := by
  have hlt : ∀ i ∈ s, V (ρ i * d') < V (ρ i * d) := fun i hi =>
    hV _ _ (mul_pos (hρ i hi) hd) (mul_lt_mul_of_pos_left hdd (hρ i hi))
  obtain ⟨j, hj, hwj⟩ := hne
  exact Finset.sum_lt_sum (fun i hi => mul_le_mul_of_nonneg_left (hlt i hi).le (hw i hi))
    ⟨j, hj, mul_lt_mul_of_pos_left (hlt j hj) hwj⟩

/-- One value of the pair sum fixes the spacing. -/
theorem pairSum_determines_spacing {ι : Type*} {s : Finset ι} {w ρ : ι → F} {V : F → F}
    (hV : ∀ r r', 0 < r → r < r' → V r' < V r) (hw : ∀ i ∈ s, 0 ≤ w i) (hρ : ∀ i ∈ s, 0 < ρ i)
    (hne : ∃ i ∈ s, 0 < w i) {d d' : F} (hd : 0 < d) (hd' : 0 < d')
    (e : pairSum s w ρ V d = pairSum s w ρ V d') : d = d' := by
  rcases lt_trichotomy d d' with hl | he | hg
  · exact absurd e (pairSum_strictAnti hV hw hρ hne hd hl).ne'
  · exact he
  · exact absurd e (pairSum_strictAnti hV hw hρ hne hd' hg).ne

/-- A kinetic energy with `ε·d² = κ ≠ 0` fixes the spacing. -/
theorem fermi_determines_spacing {ε κ d d' : F} (hκ : κ ≠ 0) (hd : 0 < d) (hd' : 0 < d')
    (e : ε * d ^ 2 = κ) (e' : ε * d' ^ 2 = κ) : d = d' := by
  have hε : ε ≠ 0 := by
    rintro rfl
    exact hκ (by rw [← e, zero_mul])
  exact (pow_left_inj₀ hd.le hd'.le two_ne_zero).mp (mul_left_cancel₀ hε (e.trans e'.symm))

end WhatSeesTheSpacing

end QOU.Nuclear.NuclearSpacingIndependence
