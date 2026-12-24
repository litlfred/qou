import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# QOU.MassTheory.MTower.SlotTotality

**N20 and N25 as one totality principle** (mass-tower named choices, 2026-12-07).

The slot has two binary choices left in the colour–fidelity chart:

* the statistic (N20): exclusion, slot factor `1 + x·p` with `p = q^{−(2m+1)}`, or boson, factor
  `1 − x·p` (the boson functional is `−h Σ ln(1 − x q^{−(2m+1)})`);
* the orientation (N25): the fugacity is the fidelity `x = ω²/e`, or its inverse `R̂ = e/ω²`, where
  `ω = ω̂(W)` is the Markov-state numerator of a word and `e = ω̂(E_Z(W)†E_Z(W))`.

`MassTotality` is the principle *the mass formula is defined at every admissible parameter value*,
in two directions:

* `fugacity`: no slot factor vanishes at any fugacity `x ≥ 0`, for any level weight `0 < p ≤ 1`
  (no pole of the slot product on the half-line of fugacities);
* `core`: on a reference word, the denominator of the chart argument is nonzero at every `q > 1`.

`totality_iff`: given `e > 0` on `q > 1` and a zero of `ω` at some `q > 1`,
`MassTotality s o ↔ s = exclusion ∧ o = fidelity`. Exclusion passes the fugacity direction (its
factors are `≥ 1`); boson fails it at `x = 1/p`, here `x = p = 1`. The fidelity orientation passes
the core direction (`e > 0`); the inverse fails at the zero of `ω`.

For the production Borromean core `(σ₀σ₁⁻¹)³` at colour `1` the two hypotheses hold over `ℝ` with
`ω = omegaNum`, `e = energyNum` (`QOU.MTower.NamedChoiceAttack.energyNum_pos`, and
`exists_omegaNum_zero`: the palindromic sextic `P12` changes sign on `[1, 2]`). That is the one
archimedean input (the intermediate value theorem), and it lives in
`QOU/Transcendental/MassTheory/MTower/NamedChoiceAttackN18N25Real.lean`; this file is algebraic.

`MassTotality` is a principle, stated as a class with no instance: it is the named choice. The
file proves only what it selects. The sign bit (N24 times the orientation sign) is not part of it.
Ordered commutative ring, division-free. No measured value.
-/

set_option autoImplicit false

namespace QOU.MTower.SlotTotality

/-- The slot statistic (N20). -/
inductive Statistic
  | exclusion
  | boson
  deriving DecidableEq

/-- The orientation of the fugacity (N25). -/
inductive Orientation
  | fidelity
  | inverse
  deriving DecidableEq

variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]

/-- The slot factor at fugacity `x` and level weight `p = q^{−(2m+1)}`. -/
def slotFactor : Statistic → S → S → S
  | .exclusion, p, x => 1 + x * p
  | .boson, p, x => 1 - x * p

/-- Totality in the fugacity: no slot factor vanishes on `x ≥ 0`, for any level weight in `(0, 1]`. -/
def FugacityTotal (s : Statistic) : Prop :=
  ∀ p : S, 0 < p → p ≤ 1 → ∀ x : S, 0 ≤ x → slotFactor s p x ≠ 0

/-- The denominator of the chart argument: `e` for the fidelity `ω²/e`, `ω²` for `R̂ = e/ω²`. -/
def chartDenom (ω e : S → S) : Orientation → S → S
  | .fidelity, q => e q
  | .inverse, q => ω q ^ 2

/-- Totality in `q` on the reference word: the chart argument is defined at every `q > 1`. -/
def CoreTotal (ω e : S → S) (o : Orientation) : Prop :=
  ∀ q : S, 1 < q → chartDenom ω e o q ≠ 0

/-- **The totality principle.** The mass formula is defined at every fugacity `x ≥ 0` and every
`q > 1`. A hypothesis only (no instance): this is the named choice that replaces N20 and N25. -/
class MassTotality (ω e : S → S) (s : Statistic) (o : Orientation) : Prop where
  fugacity : FugacityTotal (S := S) s
  core : CoreTotal ω e o

theorem fugacityTotal_exclusion : FugacityTotal (S := S) .exclusion := by
  intro p hp _ x hx
  have : 0 ≤ x * p := mul_nonneg hx hp.le
  simp only [slotFactor]
  exact (lt_of_lt_of_le one_pos (le_add_of_nonneg_right this)).ne'

theorem not_fugacityTotal_boson : ¬ FugacityTotal (S := S) .boson := by
  intro h
  exact h 1 one_pos le_rfl 1 zero_le_one (by simp [slotFactor])

theorem coreTotal_fidelity (ω e : S → S) (he : ∀ q : S, 1 < q → 0 < e q) :
    CoreTotal ω e .fidelity :=
  fun q hq => (he q hq).ne'

theorem not_coreTotal_inverse (ω e : S → S) (hω : ∃ q : S, 1 < q ∧ ω q = 0) :
    ¬ CoreTotal ω e .inverse := by
  intro h
  obtain ⟨q, hq, hz⟩ := hω
  exact h q hq (by simp [chartDenom, hz])

/-- **The principle selects the production cell**: exclusion statistic, fidelity orientation. -/
theorem totality_iff (ω e : S → S) (he : ∀ q : S, 1 < q → 0 < e q)
    (hω : ∃ q : S, 1 < q ∧ ω q = 0) (s : Statistic) (o : Orientation) :
    MassTotality ω e s o ↔ s = .exclusion ∧ o = .fidelity := by
  constructor
  · rintro ⟨hf, hc⟩
    refine ⟨?_, ?_⟩
    · cases s
      · rfl
      · exact absurd hf not_fugacityTotal_boson
    · cases o
      · rfl
      · exact absurd hc (not_coreTotal_inverse ω e hω)
  · rintro ⟨rfl, rfl⟩
    exact ⟨fugacityTotal_exclusion, coreTotal_fidelity ω e he⟩

/-- Each direction is needed: the fugacity direction alone admits the inverse orientation, the
core direction alone admits the boson statistic. -/
theorem directions_independent (ω e : S → S) (he : ∀ q : S, 1 < q → 0 < e q)
    (hω : ∃ q : S, 1 < q ∧ ω q = 0) :
    (FugacityTotal (S := S) .exclusion ∧ ¬ CoreTotal ω e .inverse) ∧
      (CoreTotal ω e .fidelity ∧ ¬ FugacityTotal (S := S) .boson) :=
  ⟨⟨fugacityTotal_exclusion, not_coreTotal_inverse ω e hω⟩,
    ⟨coreTotal_fidelity ω e he, not_fugacityTotal_boson⟩⟩

end QOU.MTower.SlotTotality
