import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

/-!
# `prop:meson-scale-independence` — mass ratios do not fix the meson scale

Suppose the meson masses are constrained only by **ratio** conditions, such as one on
`m_K / m_π`. (That the Hecke character ratios under additional crossings are conditions of this
kind is not proved here; it is the hypothesis under which this statement applies to them.)
A ratio condition `m_i / m_j = a / b` is written without division as the
homogeneous relation `b · m_i = a · m_j` (`RatioConstraint.Holds`). Homogeneous relations are
unchanged when every mass is multiplied by the same `c`, so any positive mass assignment that
satisfies a family of ratio conditions can be rescaled to another positive assignment that
satisfies them all and gives a different `m_π`. No family of ratio conditions fixes `m_π`.

Everything is over an ordered commutative ring `R` (positivity of masses is the only order
fact used); there are no measured values.

The other half of the proposition's discussion — that the hyperbolic-volume normalisation
vanishes on the Hopf link because its complement is Seifert fibred, with simplicial volume `0`
— is a cited fact of 3-manifold topology and is not formalised here.

Ref: [leitner2026] prop:meson-scale-independence
-/

namespace QOU.ParticleInteractions

universe u v

/-- A ratio condition `m_num / m_den = a / b`, stored without division. -/
structure RatioConstraint (ι : Type u) (R : Type v) where
  /-- The particle in the numerator. -/
  num : ι
  /-- The particle in the denominator. -/
  den : ι
  /-- Numerator of the ratio value. -/
  a : R
  /-- Denominator of the ratio value. -/
  b : R

variable {ι : Type u} {R : Type v}

/-- The mass assignment `m` satisfies the ratio condition: `b · m_num = a · m_den`. -/
def RatioConstraint.Holds [Mul R] (C : RatioConstraint ι R) (m : ι → R) : Prop :=
  C.b * m C.num = C.a * m C.den

/-- **Ratio conditions are scale invariant**: if `m` satisfies one, so does `c · m`. -/
theorem RatioConstraint.Holds.smul [CommRing R] {C : RatioConstraint ι R} {m : ι → R}
    (h : C.Holds m) (c : R) : C.Holds (fun i => c * m i) := by
  unfold RatioConstraint.Holds at h ⊢
  calc C.b * (c * m C.num) = c * (C.b * m C.num) := by ring
    _ = c * (C.a * m C.den) := by rw [h]
    _ = C.a * (c * m C.den) := by ring

/-- **Rescaling.** For every `c > 0`, the rescaled assignment `c · m` is positive, satisfies
    every ratio condition that `m` satisfies, and has pion mass `c · m_π`. -/
theorem ratio_rescale [CommRing R] [PartialOrder R] [IsStrictOrderedRing R]
    (cs : Set (RatioConstraint ι R)) (m : ι → R) (hpos : ∀ i, 0 < m i)
    (hm : ∀ C ∈ cs, C.Holds m) (c : R) (hc : 0 < c) :
    (∀ i, 0 < c * m i) ∧ (∀ C ∈ cs, C.Holds (fun i => c * m i)) :=
  ⟨fun i => mul_pos hc (hpos i), fun C hC => (hm C hC).smul c⟩

/-- **`prop:meson-scale-independence`.** Ratio conditions do not determine `m_π`: given any
    positive mass assignment `m` satisfying a family `cs` of ratio conditions, (1) for every
    `c > 0` the rescaled assignment `c · m` is positive and satisfies all of `cs`, and (2) there
    is another positive assignment satisfying all of `cs` whose pion mass differs from `m_π`. -/
-- Ref: [leitner2026] prop:meson-scale-independence
theorem meson_scale_independence [CommRing R] [PartialOrder R] [IsStrictOrderedRing R]
    (cs : Set (RatioConstraint ι R)) (π : ι) (m : ι → R) (hpos : ∀ i, 0 < m i)
    (hm : ∀ C ∈ cs, C.Holds m) :
    (∀ c : R, 0 < c → (∀ i, 0 < c * m i) ∧ (∀ C ∈ cs, C.Holds (fun i => c * m i))) ∧
    ∃ m' : ι → R, (∀ i, 0 < m' i) ∧ (∀ C ∈ cs, C.Holds m') ∧ m' π ≠ m π := by
  refine ⟨fun c hc => ratio_rescale cs m hpos hm c hc, ?_⟩
  obtain ⟨hpos', hm'⟩ := ratio_rescale cs m hpos hm 2 zero_lt_two
  refine ⟨fun i => 2 * m i, hpos', hm', fun h => ?_⟩
  have h0 : m π = 0 := by linear_combination h
  exact (hpos π).ne' h0

end QOU.ParticleInteractions
