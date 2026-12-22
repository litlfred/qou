import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Tactic.Abel

/-!
# Bar parity of a carrier is forced by how its coupling treats antiparticles (N12)

Setting, ring-free: `A` is a monoid of braid-algebra elements with a multiplicative involution
`bar` (the bar involution: deck `q ↦ q⁻¹` together with the mirror). `L` is an additive group of
values (Laurent quantities) with an additive involution `barL` (the deck on scalars). A coupling
is read through a trace `τ : A → L` compatible with the bars, `τ (bar y) = barL (τ y)`.

* The carrier `x` has bar parity `ε`: `bar x = ε • x`, written here for `ε = ±1` as
  `bar x = x` or `bar x = -x` (we work in a ring for the sign).
* The CP image of a matter word `w` is `bar w` (N32 with Route A: mirror word, dual weights).
* The observed antiparticle coupling is the deck of the computed one (N32: read at `q⁻¹`).

Then the observed antiparticle coupling is `ε` times the particle coupling (`observed_cp`). So a
coupling that is equal on particle and antiparticle (mass, by CPT) forces `ε = +1`, and one that
flips sign (hypercharge, by Route A) forces `ε = -1`, whenever the coupling is not 2-torsion.
-/

namespace BarParityCoupling

variable {A L : Type*} [Ring A] [AddCommGroup L]

/-- A bar-compatible trace: `bar` is multiplicative and involutive on `A`, `barL` is additive and
involutive on `L`, and `τ` is additive and intertwines them. -/
structure BarTrace (A L : Type*) [Ring A] [AddCommGroup L] where
  bar : A → A
  bar_mul : ∀ x y, bar (x * y) = bar x * bar y
  bar_neg : ∀ x, bar (-x) = -bar x
  bar_bar : ∀ x, bar (bar x) = x
  barL : L →+ L
  barL_barL : ∀ v, barL (barL v) = v
  τ : A →+ L
  τ_bar : ∀ y, τ (bar y) = barL (τ y)

variable (T : BarTrace A L)

/-- Coupling of carrier `x` to matter word `w`. -/
def coupling (x w : A) : L := T.τ (x * w)

/-- Observed coupling to the CP image: computed on `bar w`, read through the deck. -/
def observedCP (x w : A) : L := T.barL (coupling T x (T.bar w))

/-- A bar-even carrier couples to the CP image exactly as to the particle. -/
theorem observed_cp_even {x : A} (hx : T.bar x = x) (w : A) :
    observedCP T x w = coupling T x w := by
  unfold observedCP coupling
  conv_lhs => rw [← hx, ← T.bar_mul, T.τ_bar, T.barL_barL]

/-- A bar-odd carrier couples to the CP image with the opposite sign. -/
theorem observed_cp_odd {x : A} (hx : T.bar x = -x) (w : A) :
    observedCP T x w = - coupling T x w := by
  unfold observedCP coupling
  have hx' : x = -T.bar x := by rw [hx, neg_neg]
  conv_lhs => rw [hx', neg_mul, ← T.bar_mul, map_neg, T.τ_bar, map_neg, T.barL_barL]

/-- **Mass-type coupling forces bar-even.** If the carrier has a definite bar parity, the
observed antiparticle coupling equals the particle coupling (CPT), and that coupling is not
2-torsion, the carrier is not bar-odd. -/
theorem not_odd_of_cpt_equal {x w : A} (hx : T.bar x = -x)
    (heq : observedCP T x w = coupling T x w) (h2 : coupling T x w + coupling T x w ≠ 0) :
    False := by
  rw [observed_cp_odd T hx] at heq
  apply h2
  nth_rewrite 1 [← heq]
  exact neg_add_cancel _

/-- **Charge-type coupling forces bar-odd.** If the observed antiparticle coupling is minus the
particle coupling (Route A: weights flip) and the coupling is not 2-torsion, the carrier is not
bar-even. -/
theorem not_even_of_cp_flip {x w : A} (hx : T.bar x = x)
    (hflip : observedCP T x w = - coupling T x w) (h2 : coupling T x w + coupling T x w ≠ 0) :
    False := by
  rw [observed_cp_even T hx] at hflip
  apply h2
  nth_rewrite 2 [hflip]
  exact add_neg_cancel _

end BarParityCoupling
