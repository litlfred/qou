/-
# The decay fibre from bar-parity, WITHOUT the two-row cap

Companion to `QOU.QBeta.DecayBlockCarrier`, which proved

    tr(Δ_S)(z) = g(z) · χ^(3)(Δ_S),    g(z) = (2qz − q² + 1)/(q² + 1)

with `χ^(3)(Δ_S)` a fixed rational function of `q`. This file computes how each
factor behaves under the fibre bar involution `q ↦ q⁻¹` and draws the iff.

## Why it matters

The admissible set `{q, z_D}` comes from the two-row cap `y_(1³) = 0`
(`QOU.QBeta.AdmissibleRoots`). That cap is the MASS channel's forcing; that the
DECAY channel must satisfy it is settled by the 2026-08-15 owner ruling, and the
trace-convention registry preserves the prior analysis explicitly — *"its finding
that neither convention was DERIVED for this channel stands"*. So an exclusion
resting only on the cap rests on a decision.

The results here rest on neither. They exclude `z = 1` and `z_C` from bar-parity
alone.

## The premise, stated rather than smuggled

Turning the iff below into an exclusion needs *"the decay trace must have
definite bar-parity"*. That is corpus-standard (`fig8Trace_im_odd`,
`ZBarParity`) and is **not** proved here. The theorems themselves are
unconditional facts about `Δ_S`.

## The limit

The full-bar family is `z_D + (any bar-even function)` and contains `z = q` as
well, so bar-parity NARROWS the fibre to full-bar — it does not pin a unique
`z`. `barSum_full_bar_of_full_bar` records exactly that.

Base ring: a commutative ring `R` per AGENTS.md §7c (`x⁻¹` read as `Ring.inverse x`; `q`,
`q² + 1` and `2` units where used, which over a field is `q ≠ 0`, `q² + 1 ≠ 0`, char ≠ 2). The bar involution is modelled
by evaluating at `q⁻¹`, so no ordering and nothing archimedean is needed.

-- Ref: [leitner2026] bean `qou-cds1`; probe
--      computations/qbeta/qbeta_decay_fibre_bar_parity_derivation_probe.py
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.Core.QStep

namespace QOU.QBeta.DecayFibreBarParity

-- `2` is a unit where `chi3S` divides by 2 and the iff below divides by `2q`.
variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-- `h = q − q⁻¹`. -/
noncomputable def hq (q : R) : R := QStep.stepTwo q (ri q)
/-- The decay carrier scalar `g(z) = y_(3)(z) − y_(1³)(z)`, from
`DecayBlockCarrier`. -/
noncomputable def g (q z : R) : R := (2 * q * z - q ^ 2 + 1) * ri (q ^ 2 + 1)

/-- `χ^(3)(Δ_S) = h²/2 − h·q`, from `DecayBlockCarrier.chi3_deltaS`. -/
noncomputable def chi3S (q : R) : R := hq q ^ 2 * ri 2 - hq q * q

/-- The full-bar condition on the Markov parameter: `bar(z) = z − h`. -/
def FullBar (q z zbar : R) : Prop := zbar = z - hq q

section
variable {q : R} (hq0 : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))

include hq0

omit hq0 in
private theorem inverse_eq_of_mul_eq_one' {a b : R} (h : a * b = 1) : ri a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc ri a = ri a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

/-- **The fixed character is bar-ODD.** `χ^(3)(Δ_S)` at `q⁻¹` is its negative. -/
theorem chi3S_bar_odd (h2u : IsUnit (2 : R)) : chi3S (ri q) = -chi3S q := by
  have e2 := Ring.mul_inverse_cancel _ h2u
  have hii : ri (ri q) = q :=
    inverse_eq_of_mul_eq_one' (by rw [mul_comm]; exact Ring.mul_inverse_cancel q hq0)
  unfold chi3S hq QStep.stepTwo
  rw [hii]
  linear_combination (q - ri q) ^ 2 * e2

include hq2 in
/-- **`g` at the bar point, over the SAME denominator.** `g(q⁻¹, w)` has
denominator `q⁻²+1`; clearing it to `q²+1` first is what lets every identity
below close by `linear_combination`. -/
theorem g_at_inv (w : R) : g (ri q) w = (2 * q * w - 1 + q ^ 2) * ri (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ hq2
  have hden : ri (ri q ^ 2 + 1) = q ^ 2 * ri (q ^ 2 + 1) :=
    inverse_eq_of_mul_eq_one'
      (by linear_combination (norm := ring1) (q * ri q + 1) * ri (q ^ 2 + 1) * e + e2)
  unfold g
  rw [hden]
  · linear_combination (Ring.inverse (q ^ 2 + 1)*(2*q*w - q*Ring.inverse q - 1)) * e

include hq2 in
/-- **The bar-defect of the carrier scalar, cleared of denominators.** -/
theorem g_bar_defect_mul (z zbar : R) :
    (g (ri q) zbar - g q z) * (q ^ 2 + 1) = 2 * q * (zbar - (z - hq q)) := by
  have e := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ hq2
  rw [g_at_inv hq0 hq2]
  unfold g hq QStep.stepTwo
  · linear_combination (-2*(q^4*Ring.inverse (q ^ 2 + 1) + q^3*zbar*Ring.inverse (q ^ 2
      + 1) - q^3*z*Ring.inverse (q ^ 2 + 1) - q^3*Ring.inverse q*Ring.inverse (q ^ 2 + 1) - q^2
      + q*zbar*Ring.inverse (q ^ 2 + 1) - q*zbar - q*z*Ring.inverse (q ^ 2 + 1)
      + q*z - q*Ring.inverse q*Ring.inverse (q ^ 2 + 1) + q*Ring.inverse q - Ring.inverse (q ^ 2
      + 1))) * e + (2*q^2*Ring.inverse q*(q + zbar - z - Ring.inverse q)) * e2

include hq2 in
/-- **The carrier scalar is bar-EVEN exactly on the full-bar condition.**
`g` at `(q⁻¹, zbar)` equals `g(q, z)` iff `zbar = z − h`.

From `g_bar_defect_mul`: the cleared defect is `2q·(zbar − (z−h))`, which
vanishes exactly when `zbar = z − h`, given `q ≠ 0` and `2 ≠ 0`. No ordering is
used anywhere — an earlier attempt reached for `nlinarith` and then `linarith`,
both of which need an ORDERED field and are simply unavailable over a generic
one. -/
theorem g_bar_even_iff_fullBar (h2u : IsUnit (2 : R)) (z zbar : R) :
    g (ri q) zbar = g q z ↔ FullBar q z zbar := by
  constructor
  · intro hEq
    have hdef := g_bar_defect_mul hq0 hq2 z zbar
    rw [hEq, sub_self, zero_mul] at hdef
    have hd := ((h2u.mul hq0).mul_right_eq_zero).mp hdef.symm
    unfold FullBar; linear_combination hd
  · intro hEq
    unfold FullBar at hEq
    subst hEq
    have hdef := g_bar_defect_mul hq0 hq2 z (z - hq q)
    rw [sub_self, mul_zero, hq2.mul_left_eq_zero] at hdef
    exact sub_eq_zero.mp hdef

end

section
variable {q : R} (hq0 : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))

include hq0 hq2

/-- **THE FIBRE CONSTRAINT.** When `z` satisfies the full-bar condition, the
decay trace `g(z)·χ^(3)(Δ_S)` is bar-ODD.

This is the half that does the work: it holds with no appeal to `y_(1³) = 0`,
so it is independent of the two-row cap and hence of the owner ruling that
imported the cap into this channel. -/
theorem decayTrace_bar_odd_of_fullBar (h2u : IsUnit (2 : R)) (z zbar : R)
    (hfb : FullBar q z zbar) :
    g (ri q) zbar * chi3S (ri q) = -(g q z * chi3S q) := by
  rw [(g_bar_even_iff_fullBar hq0 hq2 h2u z zbar).mpr hfb, chi3S_bar_odd hq0 h2u]
  ring

end

section
variable {q : R} (hq0 : IsUnit q)

include hq0

/-- **`z = 1` is NOT full-bar** (for `h ≠ 0`, i.e. away from `q = 1`). The
coordinate-sum point is bar-EVEN — `bar(1) = 1` — and bar-even is a DIFFERENT
condition from full-bar. This is the second, cap-free exclusion. -/
theorem one_not_fullBar (hh : hq q ≠ 0) : ¬ FullBar q (1 : R) 1 := by
  unfold FullBar
  intro hEq
  exact hh (by linear_combination hEq)

/-- **A bar-EVEN parameter is never full-bar** away from `q = 1`. `z_C` is
bar-even, which is why the C-frame ladder cannot carry a bar-odd decay trace —
the content of `decayLadder_zC_threeRow_ne_zero`, seen from the parity side. -/
theorem barEven_not_fullBar (z : R) (hh : hq q ≠ 0) : ¬ FullBar q z z := by
  unfold FullBar
  intro hEq
  exact hh (by linear_combination hEq)

end

/-- **The full-bar family is affine over the bar-even functions**, so bar-parity
narrows the fibre without pinning a unique `z`. If `z` is full-bar and `f` is
bar-even, then `z + f` is full-bar too. `z = q` and `z_D` are both in the
family. -/
theorem fullBar_add_barEven {q z zbar f : R} (h : FullBar q z zbar) :
    FullBar q (z + f) (zbar + f) := by
  unfold FullBar at h ⊢
  rw [h]; ring


/-! ### What actually pins `z_D`, and what bar-parity does NOT do

Three conditions are in play and they do different jobs. Keeping them apart is
the point of this section, because conflating them is how "bar-parity closes the
gap" would get written down, and that is false.

* **the two-row cap** `y_(1³) = 0` — narrows to `{q, z_D}` (`AdmissibleRoots`).
  For the DECAY channel this is a RULING, not a derivation.
* **faithfulness** `y_(2,1) ≠ 0` — the corpus's own `hfaith` hypothesis.
  `y_(2,1)(q) = 0` exactly, so the augmentation is the trivial-block-only trace
  and is not faithful. Within the admissible pair this picks `z_D`.
* **full-bar** — derived above. Excludes `z_C` and the CONSTANT `z ≡ 1`.

**The limitation, stated so it cannot be quoted away.** `fullBar_add_barEven`
plus the fact that every constant is bar-even means `z_D + c` is full-bar for
ANY constant `c`. So a full-bar parameter can take ANY value at the substrate
pin, and bar-parity therefore constrains the FUNCTIONAL FORM of `z(q)`, not its
value. `one_not_fullBar` excludes `z ≡ 1` as a choice of parameter; it does NOT
exclude the required VALUE (`z_required ≈ 0.99850`), which a full-bar function
could attain.

Consequently the narrowing to `{q, z_D}` — and hence the exclusion of what the
data wants — still rests on the cap, which for this channel is the ruling. -/

/-- The `(2,1)` Ocneanu weight, as a function of `q` and the Markov parameter. -/
noncomputable def y21 (q z : R) : R :=
  q * (q - z) * (q * z + 1) * ri ((q ^ 2 - q + 1) * (q ^ 2 + q + 1))

/-- **The augmentation is NOT faithful:** `y_(2,1)(q) = 0` exactly. This is what
picks `z_D` out of the admissible pair `{q, z_D}` — and it is structural, being
the corpus's own `hfaith` hypothesis, rather than a further ruling. -/
theorem y21_at_augmentation (q : R) : y21 q q = 0 := by
  unfold y21
  rw [sub_self]
  simp

/-- **Every constant is bar-even**, hence `z_D + c` is full-bar whenever `z_D`
is. Together with `fullBar_add_barEven` this is the precise sense in which
bar-parity cannot constrain the value at a point. -/
theorem fullBar_add_const {q z zbar : R} (c : R) (h : FullBar q z zbar) :
    FullBar q (z + c) (zbar + c) := fullBar_add_barEven h


/-! ### Why the cap had to be a ruling: the decay channel is BLIND to it

`DecayBlockCarrier` proved `tr(Δ_S)(z) = (y_(3) − y_(1³)) · χ^(3)(Δ_S)`. The
decay pairing therefore depends on the block weights ONLY through the difference
`y_(3) − y_(1³)`. Together with normalisation that is two constraints on three
unknowns, so a one-parameter family of normalised weight triples produces the
SAME Q-value — and the family sweeps every value of `y_(1³)`.

So the two-row cap `y_(1³) = 0` is not merely un-derived for this channel: it is
**undeterminable by it**. No decay measurement, at any precision, can establish
or refute it. It selects one member of a family the channel cannot tell apart.

That is why it arrived as a ruling, and it says where a derivation would have to
come from: another channel, or a structural argument — never from Q_β itself. -/

/-- **The decay channel cannot determine the three-row weight.** For ANY
prescribed value `t` of `y_(1³)`, there is a normalised weight triple whose
decay pairing is the given `g`. The cap picks one member of this family; the
data cannot. -/
theorem threeRow_undetermined_by_decay (h2u : IsUnit (2 : R)) (g t : R) :
    ∃ y3 y21 y111 : R,
      y3 - y111 = g ∧ y3 + 2 * y21 + y111 = 1 ∧ y111 = t := by
  refine ⟨g + t, (1 - g - 2 * t) * ri 2, t, by ring, ?_, rfl⟩
  linear_combination (1 - g - 2 * t) * Ring.mul_inverse_cancel _ h2u

/-- **The `y_(1³) = 0` member of that family**, exhibited: the cap is a choice
of representative, not a consequence. -/
theorem cap_member_of_family (h2u : IsUnit (2 : R)) (g : R) :
    (g : R) - 0 = g ∧ g + 2 * ((1 - g) * ri 2) + 0 = 1 := by
  refine ⟨by ring, ?_⟩
  linear_combination (1 - g) * Ring.mul_inverse_cancel _ h2u

end QOU.QBeta.DecayFibreBarParity
