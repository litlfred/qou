import QOU.Core.HorizonLockContent

/-!
# A horizon area taken from corpus objects

Bean `qou-slfm`. `HorizonLockContent.horizon_laws_iff` shows that the three laws of
`LCQHorizonPunctureAreaConjecture` define the area `A` and the boost energy `B` from the puncture
entropy `s`, so the class asserts nothing about `s`. This file fixes `A` first, from corpus objects,
and then asks the laws to hold.

* `laws_with_fixed_area_iff`: with `A` given in advance, the laws have a solution exactly when
  `A(N) = 4 ħ G c⁻³ N s` for every `N`.
* `laws_with_extensive_area_iff`: for an area `A(N) = N a₀` that becomes `a₀ = 4 ħ G c⁻³ s`.
* `LCQHorizonCorpusAreaConjecture`: the class restated with the corpus constants
  `ħ_q = 1 − q⁻¹`, `c_q = (q − 1)⁻¹`, `G_q = q²/(q − 1)⁴` and a per-puncture area `a₀`.
  `corpusConjecture_iff`: it has an instance exactly when `a₀ = 4 q s`, since `ħ_q G_q / c_q³ = q`.
  So the restated class has content: given `a₀`, it fixes `s`.
* `corpusConjecture_false_of_le`: over an ordered commutative ring with `q > 1`, `4 s > 1` and
  `q`, `q − 1`, `2q − 1`, `2π` units (automatic over an ordered field), no area with `a₀ ≤ q`
  satisfies it. The Catalan singlet rate `s = ln 2 ≈ 0.693` has `4 s > 1`.
* `corpusArea_candidates_le`: the five corpus areas named in the pre-registration
  (`computations/probes/horizon_corpus_area/PREREGISTRATION.md`) all have `a₀ ≤ q` for `q > 1`,
  so none gives `S = A/4`, at any `q > 1` (`corpusArea_candidates_refuted`).
* `coneDiscArea_never`: an area growing like `N²` (the disc swept by the causal cone) never
  satisfies the laws, whatever `s` is.

This is a scope-(a) negative: these corpus areas, alone, do not give `S = A/4`. Whether some other
corpus area does is open.

-- Ref: [leitner2026] gravity-spacetime, cr-structure-lorentzian-lift
-- Ref: [ashtekar-baez-corichi-krasnov-1998] Phys. Rev. Lett. 80 (1998), 904–907.
-- Ref: [kaul-majumdar2000] Phys. Rev. Lett. 84 (2000), 5255–5257.
-- Ref: [frodden-ghosh-perez2011] Phys. Rev. D 87 (2013), 121503.
-/

set_option autoImplicit false

namespace QOU.GravitySpacetime.HorizonCorpusArea

open QOU.GravitySpacetime.ReebLengthTimeAndLightConeEntropy
open QOU.GravitySpacetime.HorizonLockContent
open QOU.InformationTheory.UnifiedClockScaleLayers

section FixedArea

variable {R : Type*} [CommRing R]

/-- **With the area fixed in advance, the laws pin the area to `4 ħ G c⁻³ N s`.** -/
theorem laws_with_fixed_area_iff (w hbar c : Rˣ) (G s : R) (A : R → R) :
    (∃ S B : R → R, (∀ N, S N = N * s) ∧ (∀ N, S N = w * ↑hbar⁻¹ * B N) ∧
        ∀ N, A N = 4 * w * G * ↑(c⁻¹ ^ 3) * B N) ↔
      ∀ N, A N = 4 * G * hbar * ↑(c⁻¹ ^ 3) * (N * s) := by
  constructor
  · rintro ⟨S, B, h⟩
    exact ((horizon_laws_iff w hbar c G s S A B).1 h).2.2
  · intro hA
    exact ⟨fun N => N * s, fun N => hbar * ↑w⁻¹ * (N * s),
      (horizon_laws_iff w hbar c G s _ A _).2 ⟨fun _ => rfl, fun _ => rfl, hA⟩⟩

/-- **For an extensive area `A(N) = N a₀` the laws hold exactly when `a₀ = 4 ħ G c⁻³ s`.** -/
theorem laws_with_extensive_area_iff (w hbar c : Rˣ) (G s a0 : R) :
    (∃ S B : R → R, (∀ N, S N = N * s) ∧ (∀ N, S N = w * ↑hbar⁻¹ * B N) ∧
        ∀ N, N * a0 = 4 * w * G * ↑(c⁻¹ ^ 3) * B N) ↔
      a0 = 4 * G * hbar * ↑(c⁻¹ ^ 3) * s := by
  rw [laws_with_fixed_area_iff w hbar c G s (fun N => N * a0)]
  constructor
  · intro h
    have h1 := h 1
    linear_combination h1
  · intro h N
    rw [h]
    ring

/-- **An area growing like `N²` never satisfies the laws.** For the disc swept by the causal cone,
`A(N) = κ (N r)²` with `r = q⁻¹` the one-step radius; the conclusion holds for every `κ`, `r` that
are units and every `s`, when `2` is a unit. -/
theorem coneDiscArea_never [Nontrivial R] (w hbar c : Rˣ) (G s κ r : R) (hκ : IsUnit κ)
    (hr : IsUnit r) (h2 : IsUnit (2 : R)) :
    ¬ ∃ S B : R → R, (∀ N, S N = N * s) ∧ (∀ N, S N = w * ↑hbar⁻¹ * B N) ∧
        ∀ N, κ * (N * r) ^ 2 = 4 * w * G * ↑(c⁻¹ ^ 3) * B N := by
  rw [laws_with_fixed_area_iff w hbar c G s (fun N => κ * (N * r) ^ 2)]
  intro h
  have h1 := h 1
  have h2' := h 2
  have hz : 2 * κ * r ^ 2 = 0 := by linear_combination h2' - 2 * h1
  exact ((h2.mul hκ).mul (hr.pow 2)).ne_zero hz

end FixedArea

section CorpusConjecture

variable {K : Type*} [CommRing K]

/-- **The horizon conjecture with a corpus area (OPEN).** The constants are the corpus ones:
`ħ_q = hbarQ q`, `c_q = causalSpeed q`, `G_q = gravCouplingG q`. The area of `N` punctures is
`N a₀`, with `a₀` given before the laws are imposed. Laws:
1. `S(N) = N s` (extensive puncture entropy);
2. `S(N) = (2π/ħ_q) B(N)` (modular boost law);
3. `N a₀ = (8π G_q / c_q³) B(N)` (null focusing, with `4 · twoPi = 8π`).

Unlike `LCQHorizonPunctureAreaConjecture`, this class can fail: by `corpusConjecture_iff` it has an
instance exactly when `a₀ = 4 q s`. -/
-- @conjecture: primary
class LCQHorizonCorpusAreaConjecture (q twoPi s a0 : K) (S B : K → K) : Prop where
  /-- Extensive puncture entropy `S(N) = N s`. -/
  microscopic_channel_entropy : ∀ N : K, S N = N * s
  /-- Modular boost law `S(N) = (2π/ħ_q) B(N)`. -/
  modular_boost_entropy : ∀ N : K, S N = twoPi * Ring.inverse (hbarQ q) * B N
  /-- Null focusing with the corpus area `N a₀`: `N a₀ = (8π G_q / c_q³) B(N)`. -/
  raychaudhuri_corpus_area : ∀ N : K,
    N * a0 = 4 * twoPi * gravCouplingG q * Ring.inverse (causalSpeed q) ^ 3 * B N

/-- **The corpus conjecture holds exactly when `a₀ = 4 q s`.** Here `q`, `q − 1`, `2q − 1` and
`twoPi` are units; `q` is the corpus Planck area `ħ_q G_q / c_q³`. -/
theorem corpusConjecture_iff {q twoPi s a0 : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (h2q : IsUnit (2 * q - 1)) (htw : IsUnit twoPi) :
    (∃ S B : K → K, LCQHorizonCorpusAreaConjecture q twoPi s a0 S B) ↔ a0 = 4 * q * s := by
  have hP := (gravCoupling_planck_units_and_newton_area hq hq1 h2q).2.1
  have eh := Ring.mul_inverse_cancel _ (hbarQ_isUnit hq hq1)
  have et := Ring.mul_inverse_cancel _ htw
  constructor
  · rintro ⟨S, B, h⟩
    have h1 := h.microscopic_channel_entropy 1
    have h2 := h.modular_boost_entropy 1
    have h3 := h.raychaudhuri_corpus_area 1
    linear_combination h3
      - 4 * twoPi * gravCouplingG q * Ring.inverse (causalSpeed q) ^ 3 * B 1 * eh
      - 4 * hbarQ q * gravCouplingG q * Ring.inverse (causalSpeed q) ^ 3 * (h2 - h1)
      + 4 * s * hP
  · intro ha
    refine ⟨fun N => N * s, fun N => hbarQ q * Ring.inverse twoPi * (N * s), ⟨?_, ?_, ?_⟩⟩
    · intro N; rfl
    · intro N
      linear_combination (-(N * s) * (twoPi * Ring.inverse twoPi)) * eh - (N * s) * et
    · intro N
      rw [ha]
      linear_combination (-4 * N * s) * hP
        - 4 * hbarQ q * gravCouplingG q * Ring.inverse (causalSpeed q) ^ 3 * (N * s) * et

end CorpusConjecture

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **No area with `a₀ ≤ q` satisfies the corpus conjecture when `4 s > 1`.** Here `q > 1`, and
`q`, `q − 1`, `2q − 1` and `twoPi` are units (over an ordered field, `q > 1` and `twoPi ≠ 0` give
all four). -/
theorem corpusConjecture_false_of_le {q twoPi s a0 : K} (hq : 1 < q) (u : IsUnit q)
    (u1 : IsUnit (q - 1)) (u2 : IsUnit (2 * q - 1)) (htw : IsUnit twoPi)
    (hs : 1 < 4 * s) (ha : a0 ≤ q) :
    ¬ ∃ S B : K → K, LCQHorizonCorpusAreaConjecture q twoPi s a0 S B := by
  rw [corpusConjecture_iff u u1 u2 htw]
  intro h
  nlinarith

/-- **The five pre-registered corpus areas are all at most `q` when `q > 1`:**
C1 `(q⁻¹)²` (one-step cone radius, squared), C2 `q⁻¹ ħ_q` (one null step), C3 `ℓ_P(q)² = 1`
(unit Reeb circuit), C4 `q⁻¹` (cone radius times unit circuit width), C5 `ħ_q G_q / c_q³ = q`
(one corpus Planck area). Here `q`, `q − 1` and `2q − 1` are units, and `q⁻¹` is
`Ring.inverse q`. -/
theorem corpusArea_candidates_le {q : K} (hq : 1 < q) (u : IsUnit q) (u1 : IsUnit (q - 1))
    (u2 : IsUnit (2 * q - 1)) :
    horizConeRadius q 1 ^ 2 ≤ q ∧ horizConeRadius q 1 * reebCompTime q 1 ≤ q ∧
      normalisedCircuitLength q ^ 2 ≤ q ∧ horizConeRadius q 1 ≤ q ∧
      hbarQ q * gravCouplingG q * Ring.inverse (causalSpeed q) ^ 3 ≤ q := by
  have hqi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ u
  have hi0 : 0 < Ring.inverse q := by
    rcases lt_or_ge 0 (Ring.inverse q) with h | h
    · exact h
    · nlinarith
  have hi1 : Ring.inverse q < 1 := by nlinarith
  have hr : horizConeRadius q 1 = Ring.inverse q := by
    simp only [horizConeRadius, Nat.cast_one, one_mul]
  have ht : reebCompTime q 1 = 1 - Ring.inverse q := by
    simp only [reebCompTime, hbarQ, QStep.stepBwd, Nat.cast_one, one_mul]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [hr]; nlinarith
  · rw [hr, ht]; nlinarith
  · rw [normalisedCircuitLength_eq_one u u1]; linarith
  · rw [hr]; linarith
  · rw [(gravCoupling_planck_units_and_newton_area u u1 u2).2.1]

/-- **Scope-(a) negative: none of the five corpus areas gives `S = A/4`, for any `q > 1`,** when the
puncture entropy has `4 s > 1` (the Catalan rate `ln 2` does). Here `q`, `q − 1`, `2q − 1` and
`twoPi` are units. -/
theorem corpusArea_candidates_refuted {q twoPi s : K} (hq : 1 < q) (u : IsUnit q)
    (u1 : IsUnit (q - 1)) (u2 : IsUnit (2 * q - 1)) (htw : IsUnit twoPi)
    (hs : 1 < 4 * s) :
    (¬ ∃ S B : K → K,
        LCQHorizonCorpusAreaConjecture q twoPi s (horizConeRadius q 1 ^ 2) S B) ∧
      (¬ ∃ S B : K → K, LCQHorizonCorpusAreaConjecture q twoPi s
          (horizConeRadius q 1 * reebCompTime q 1) S B) ∧
      (¬ ∃ S B : K → K,
          LCQHorizonCorpusAreaConjecture q twoPi s (normalisedCircuitLength q ^ 2) S B) ∧
      (¬ ∃ S B : K → K, LCQHorizonCorpusAreaConjecture q twoPi s (horizConeRadius q 1) S B) ∧
      (¬ ∃ S B : K → K, LCQHorizonCorpusAreaConjecture q twoPi s
          (hbarQ q * gravCouplingG q * Ring.inverse (causalSpeed q) ^ 3) S B) := by
  obtain ⟨c1, c2, c3, c4, c5⟩ := corpusArea_candidates_le hq u u1 u2
  have f := fun {a0 : K} (ha : a0 ≤ q) => corpusConjecture_false_of_le hq u u1 u2 htw hs ha
  exact ⟨f c1, f c2, f c3, f c4, f c5⟩

end Ordered

end QOU.GravitySpacetime.HorizonCorpusArea
