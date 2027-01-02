/-
Copyright (c) 2026 QOU contributors. All rights reserved.

# Information content of the hypercharge battery

`folio/quantum-observable-universe/eightfold-way/eightfold-open-problems.md`
item 2 records hypercharge `Y` as **open**: the writhe map is falsified as a
`Y` assignment (proton and neutron share the strong hypercharge `Y_s = +1`,
that is `Y = 1/2`, while their writhes differ), so a second crossing
invariant independent of the writhe is required.  `flavor-charge-assignments.md` states two batteries a candidate
must pass:

* **B1** Gell-Mann--Nishijima on the nucleon doublet;
* **B2** the first-generation spectrum, `Y` of `(u, d, e⁻, νₑ)` equal to
  `{+1/6, +1/6, -1/2, -1/2}` left-handed and `{+2/3, -1/3, -1, 0}` right-handed.

Hypercharge is normalised by `Q = I₃ + Y` (PDG, owner card 2026-12-25); the
strong Gell-Mann--Nishijima hypercharge of the eightfold-way chapter is
`Y_s = 2Y` on these non-strange states.

This file measures what those batteries *constrain*.  It proves nothing
about any candidate invariant and derives no hypercharge; it is the
forward, formalize-first prune of AGENTS.md §"Formalize-first probe
discipline" -- narrow the target before searching for an object to hit it.

## Division-free formulation

In the normalisation `Q = I₃ + Y` the charge relation needs no division, so
every result below holds over an arbitrary `CommRing R` with **no
characteristic hypothesis at all**: `Y` is *subtracted* out, never *divided*
out.

The physical charges are thirds and halves, so the concrete tables store
**six times** each quantum number (`sixQ = 6Q`, and so on).  Every entry is
then an integer and the whole battery is integer arithmetic, closed by
`decide`.

## Results

* `hypercharge_determined_of_isospin_zero` -- on a weak singlet (`I₃ = 0`)
  the GMN relation pins `Y` **uniquely** from `Q`.  Hence the right-handed
  half of B2 is *entailed* by the framework's already-derived `Q`: it can
  separate no two candidates, exactly the vacuity established for
  Gell-Mann--Okubo in `GellMannOkuboIdentity.lean`.
* `lh_hypercharge_eq_baryon_sub_lepton` -- the left-handed half of B2 is
  termwise `2Y = B - L`.
* `nucleon_hypercharge_eq_baryon_number` -- on the nucleon doublet `L = 0`,
  so B1 is the `L = 0` restriction `2Y = B`.

**Honest scope (AGENTS.md anti-laundering).** `2Y = B - L` on the left-handed
sector is a *standard Standard-Model identity*, not a QOU derivation, and
nothing here derives `B`, `L`, or `Y` from the substrate.  The content is
the **reduction**: B2 imposes one independent condition, not two, and B1 is
its `L = 0` restriction.  A candidate supplying `B` alone therefore closes
B1 and the quark rows of B2-LH while leaving the lepton-number half open.
This is a scope-(a) statement about the battery, not a scope-(b) exclusion
of any invariant.

Base ring is a generic `CommRing R` (§7c): no field, no ordering, no
`Real`, no division, no archimedean construct.
-/

import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace QOU.StandardModel

/-- The Gell-Mann--Nishijima charge relation in the normalisation `Q = I₃ + Y`,
division-free over an arbitrary commutative ring. -/
def GellMannNishijima {R : Type*} [CommRing R] (Q I₃ Y : R) : Prop :=
  Q = I₃ + Y

/-- **The right-handed battery is an identity, not a test.**

On a weak singlet (`I₃ = 0`) the Gell-Mann--Nishijima relation determines
`Y` outright from `Q`.  So two candidate hypercharge assignments that both
satisfy GMN against the *same* derived charge agree on every right-handed
row: the right-handed half of B2 has no discriminating power.

No characteristic hypothesis is needed -- in this form `Y` is
subtracted out, never divided out. -/
theorem hypercharge_determined_of_isospin_zero {R : Type*} [CommRing R]
    (Q Y₁ Y₂ : R)
    (h₁ : GellMannNishijima Q 0 Y₁)
    (h₂ : GellMannNishijima Q 0 Y₂) :
    Y₁ = Y₂ := by
  unfold GellMannNishijima at h₁ h₂
  linear_combination h₂ - h₁

/-- The right-handed hypercharge forced by GMN at `I₃ = 0` is `Q`. -/
theorem rh_hypercharge_eq_charge {R : Type*} [CommRing R]
    (Q Y : R) (h : GellMannNishijima Q 0 Y) :
    Y = Q := by
  unfold GellMannNishijima at h
  linear_combination -h

/-- First-generation quantum numbers, stored as **six times** the physical
value so every entry is an integer and no division ever occurs:
`sixQ = 6Q`, `sixI₃ = 6I₃`, `sixB = 6B`, `sixL = 6L`. -/
structure FermionCharges where
  sixQ : ℤ
  sixI₃ : ℤ
  sixB : ℤ
  sixL : ℤ
  deriving DecidableEq

namespace FermionCharges

/-- Six times the hypercharge forced by GMN: from `Q = I₃ + Y` we get
`Y = Q - I₃`, hence `6Y = 6Q - 6I₃`. -/
def sixHypercharge (f : FermionCharges) : ℤ := f.sixQ - f.sixI₃

/-- Six times the anomaly-free combination `B - L`. -/
def sixBaryonMinusLepton (f : FermionCharges) : ℤ := f.sixB - f.sixL

/-- `sixHypercharge` is not an independent stipulation: it is exactly what
the cleared Gell-Mann--Nishijima relation forces from `sixQ` and `sixI₃`. -/
theorem gmn_sixHypercharge (f : FermionCharges) :
    GellMannNishijima f.sixQ f.sixI₃ f.sixHypercharge := by
  unfold GellMannNishijima sixHypercharge
  ring

end FermionCharges

open FermionCharges

/-- Left-handed up quark: `Q = 2/3`, `I₃ = 1/2`, `B = 1/3`, `L = 0`. -/
def upL : FermionCharges := ⟨4, 3, 2, 0⟩

/-- Left-handed down quark: `Q = -1/3`, `I₃ = -1/2`, `B = 1/3`, `L = 0`. -/
def downL : FermionCharges := ⟨-2, -3, 2, 0⟩

/-- Left-handed electron neutrino: `Q = 0`, `I₃ = 1/2`, `B = 0`, `L = 1`. -/
def nuEL : FermionCharges := ⟨0, 3, 0, 6⟩

/-- Left-handed electron: `Q = -1`, `I₃ = -1/2`, `B = 0`, `L = 1`. -/
def electronL : FermionCharges := ⟨-6, -3, 0, 6⟩

/-- **The left-handed battery is exactly `B - L`.**

For each of the four first-generation left-handed fermions, twice the
hypercharge forced by Gell-Mann--Nishijima equals baryon number minus lepton
number. Pure integer arithmetic in the `6×` normalisation. -/
theorem lh_hypercharge_eq_baryon_sub_lepton :
    2 * upL.sixHypercharge = upL.sixBaryonMinusLepton ∧
    2 * downL.sixHypercharge = downL.sixBaryonMinusLepton ∧
    2 * nuEL.sixHypercharge = nuEL.sixBaryonMinusLepton ∧
    2 * electronL.sixHypercharge = electronL.sixBaryonMinusLepton := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- The B2-LH targets, in the `6×` normalisation: `6Y = {1, 1, -3, -3}`,
i.e. `Y = {+1/6, +1/6, -1/2, -1/2}` for `(u, d, νₑ, e⁻)`. -/
theorem lh_hypercharge_values :
    upL.sixHypercharge = 1 ∧ downL.sixHypercharge = 1 ∧
    nuEL.sixHypercharge = -3 ∧ electronL.sixHypercharge = -3 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- Proton: `Q = 1`, `I₃ = 1/2`, `B = 1`, `L = 0`. -/
def proton : FermionCharges := ⟨6, 3, 6, 0⟩

/-- Neutron: `Q = 0`, `I₃ = -1/2`, `B = 1`, `L = 0`. -/
def neutron : FermionCharges := ⟨0, -3, 6, 0⟩

/-- **B1 is the `L = 0` restriction of B2-LH.**

On the nucleon doublet lepton number vanishes, so twice the GMN-forced
hypercharge equals the baryon number (`Y_s = 2Y = B = 1`) for *both* the
proton and the neutron.  This is the same degeneracy the chapter records as
falsifying the writhe map: `Y` does not separate `p` from `n`, while the
writhe does. -/
theorem nucleon_hypercharge_eq_baryon_number :
    2 * proton.sixHypercharge = proton.sixB ∧
    2 * neutron.sixHypercharge = neutron.sixB ∧
    proton.sixHypercharge = neutron.sixHypercharge := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- The nucleon hypercharge is `Y = 1/2` (i.e. `6Y = 3`, strong `Y_s = 1`) for both. -/
theorem nucleon_hypercharge_eq_half :
    proton.sixHypercharge = 3 ∧ neutron.sixHypercharge = 3 := by
  refine ⟨?_, ?_⟩ <;> decide

end QOU.StandardModel
