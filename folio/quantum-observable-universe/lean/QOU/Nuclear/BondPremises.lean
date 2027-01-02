import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# Which conditions on four energies give the light nuclei

The energies are those of a nucleon (`e`), of a pair with isospin zero and spin one (`d`), and of a pair with isospin one and
spin zero (`n`). Four nucleons closed in both labels have energy zero, and three nucleons have the labels of one nucleon, so
energy `e`. These labels are assumed here; they are those of one space state with exclusion at `q = 1`. Energies of separate
pieces add, and a gain is the energy of the nucleons apart minus that of the piece.

* `Pattern`: the deuteron gains, two neutrons do not, tritium gains more than the deuteron, and helium-4 gains more than
  tritium and more than two deuterons.
* `pattern_iff`: this holds exactly when `0 < d`, `d < 2 e` and `2 e ≤ n`. `closing_free`: if the deuteron gains and `0 < d`, the
  last three parts follow, whatever `n` is.
* `linear_iff`: with unit `u` for isospin and `v` for spin, it holds exactly when `0 < v` and `3 v ≤ u`.
* `deuteron_iff`, `neutrons_iff`, `tritium_iff`, `helium_iff`, `two_deuterons_iff`, `order_iff`: the range of `u`, `v` for each.
* `general`: the same outcomes when three nucleons have energy `t` and four have energy `a`.
* `five_no_gain`: a piece of five nucleons with energy at least `e` gains at most what helium-4 gains.
* `closed_pair`: if a pair may be closed in both labels and then has energy zero, it gains as much as three nucleons do, and two such pairs gain as much
  as four nucleons.
-/

namespace QOU.Nuclear.BondPremises

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The five outcomes, each as a comparison of gains. -/
structure Pattern (e d n : R) : Prop where
  deuteron : 0 < 2 * e - d
  neutrons : 2 * e - n ≤ 0
  tritium : 2 * e - d < 3 * e - e
  helium : 3 * e - e < 4 * e - 0
  two_deuterons : 2 * (2 * e - d) < 4 * e - 0

theorem pattern_iff (e d n : R) : Pattern e d n ↔ 0 < d ∧ d < 2 * e ∧ 2 * e ≤ n :=
  ⟨fun h => ⟨by linarith [h.tritium], by linarith [h.deuteron], by linarith [h.neutrons]⟩,
   fun h => by obtain ⟨h1, h2, h3⟩ := h; constructor <;> linarith⟩

/-- Tritium above the deuteron and helium-4 above both do not involve the two neutrons. -/
theorem closing_free {e d : R} (h1 : 0 < d) (h2 : d < 2 * e) :
    2 * e - d < 3 * e - e ∧ 3 * e - e < 4 * e - 0 ∧ 2 * (2 * e - d) < 4 * e - 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- No assumption on three and four nucleons: their energies are `t` and `a`. -/
theorem general (e d n t a : R) :
    (0 < 2 * e - d ∧ 2 * e - n ≤ 0 ∧ 2 * e - d < 3 * e - t ∧ 3 * e - t < 4 * e - a ∧ 2 * (2 * e - d) < 4 * e - a) ↔
      d < 2 * e ∧ 2 * e ≤ n ∧ t < e + d ∧ a < e + t ∧ a < 2 * d := by
  constructor <;> rintro ⟨h1, h2, h3, h4, h5⟩ <;> refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem five_no_gain {e f : R} (h : e ≤ f) : 5 * e - f ≤ 4 * e - 0 := by linarith

section Linear

/-! Energies in half steps of the exponent: a nucleon `3 (u + v)`, the two pairs `8 v` and `8 u`. -/

variable (u v : R)

theorem deuteron_iff : 0 < 2 * (3 * (u + v)) - 8 * v ↔ v < 3 * u := by constructor <;> intro h <;> linarith

theorem neutrons_iff : 2 * (3 * (u + v)) - 8 * u ≤ 0 ↔ 3 * v ≤ u := by constructor <;> intro h <;> linarith

/-- Tritium above the deuteron. -/
theorem tritium_iff : 2 * (3 * (u + v)) - 8 * v < 3 * (3 * (u + v)) - 3 * (u + v) ↔ 0 < v := by
  constructor <;> intro h <;> linarith

/-- Helium-4 above tritium. -/
theorem helium_iff : 3 * (3 * (u + v)) - 3 * (u + v) < 4 * (3 * (u + v)) - 0 ↔ 0 < u + v := by
  constructor <;> intro h <;> linarith

/-- Helium-4 above two deuterons. -/
theorem two_deuterons_iff : 2 * (2 * (3 * (u + v)) - 8 * v) < 4 * (3 * (u + v)) - 0 ↔ 0 < v := by
  constructor <;> intro h <;> linarith

/-- The pair with isospin zero above the pair with isospin one. -/
theorem order_iff : 2 * (3 * (u + v)) - 8 * u < 2 * (3 * (u + v)) - 8 * v ↔ v < u := by
  constructor <;> intro h <;> linarith

theorem linear_iff : Pattern (3 * (u + v)) (8 * v) (8 * u) ↔ 0 < v ∧ 3 * v ≤ u := by
  rw [pattern_iff]
  exact ⟨fun h => ⟨by linarith [h.1], by linarith [h.2.2]⟩,
    fun h => ⟨by linarith [h.1], by linarith [h.1, h.2], by linarith [h.2]⟩⟩

end Linear

end Ordered

/-- If a closed pair has energy zero, it gains as much as three nucleons, and two such pairs gain as much as four. -/
theorem closed_pair {S : Type*} [CommRing S] (e : S) : 2 * e - 0 = 3 * e - e ∧ 2 * (2 * e - 0) = 4 * e - 0 := by constructor <;> ring

end QOU.Nuclear.BondPremises
