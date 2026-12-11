import QOU.Observations.GenuineDyadicBirthday
import QOU.Observations.SignSequence
import QOU.InformationTheory.MagnitudeAxisBoundary
import QOU.InformationTheory.SkeinSurrealGrade

set_option autoImplicit false

/-!
# `QOU.Observations.BirthdayAxiomAuditAlgebraic` — Stage-`T2` `[CommRing R]` / `ℚ` / `ℤ` Birthday Audit Core

Purely algebraic Stage-`T2` (`[CommRing R]`, `ℚ`, `ℤ`; zero `ℝ`, zero `ℝ*`, zero `[Field]`, zero
`field_simp`, zero `Submodule`, zero `Matrix`) theorems extracted from
`QOU.Transcendental.BirthdayAxiomAudit` (`qou-dk7p` / `qou-tnz0`):
1. Exact rational Gonshor bisection evaluation `gonshor_plus_minus_replicate_plus`
   (`gonshor ([+, -] ++ replicate k +) * 2^(k+1) = 2^(k+1) - 1`) and `odd_two_pow_sub_one`;
2. `[CommRing R]` magnitude-axis census collapse under `ringFlatBirthday`
   (`flatBirthday_census_collapses_positive`) versus faithful separation and factorization under
   `[NaturalBirthdayFaithful R]` (`genuineBirthday_census_injective_and_factors`,
   `genuineBirthday_matches_birthdayShadow`).
-/

namespace QOU.AppendixSurreals

open SurrealField

universe u

/-- Helper: folding `k` copies of `Sign.plus` from a state `(v, lo, 1, true, true)` satisfies
`(foldl ...).value * 2^k = v + (2^k - 1)`. -/
theorem foldl_replicate_plus_hi_one :
    ∀ (k : ℕ) (v lo : ℚ),
      (((List.replicate k Sign.plus).foldl GonshorState.step
        { value := v, lo := lo, hi := 1, hasLo := true, hasHi := true }).value) * (2 : ℚ) ^ k =
        v + ((2 : ℚ) ^ k - 1)
  | 0, v, _ => by simp
  | k + 1, v, _ => by
      rw [List.replicate_succ, List.foldl_cons]
      simp only [GonshorState.step, ↓reduceIte]
      have ih := foldl_replicate_plus_hi_one k ((v + 1) / 2) v
      calc (((List.replicate k Sign.plus).foldl GonshorState.step
              { value := (v + 1) / 2, lo := v, hi := 1, hasLo := true, hasHi := true }).value) *
              (2 : ℚ) ^ (k + 1)
          = ((((List.replicate k Sign.plus).foldl GonshorState.step
              { value := (v + 1) / 2, lo := v, hi := 1, hasLo := true, hasHi := true }).value) *
              (2 : ℚ) ^ k) * 2 := by rw [pow_succ]; ring
        _ = ((v + 1) / 2 + ((2 : ℚ) ^ k - 1)) * 2 := by rw [ih]
        _ = v + ((2 : ℚ) ^ (k + 1) - 1) := by rw [pow_succ]; ring

/-- Closed dyadic identity for the bisecting Gonshor family
`s_k = [Sign.plus, Sign.minus] ++ List.replicate k Sign.plus`:
`gonshor s_k * 2^(k + 1) = 2^(k + 1) - 1` (odd integer numerator `2^(k + 1) - 1`). -/
theorem gonshor_plus_minus_replicate_plus (k : ℕ) :
    gonshor ([Sign.plus, Sign.minus] ++ List.replicate k Sign.plus) * (2 : ℚ) ^ (k + 1) =
      (((2 : ℤ) ^ (k + 1) - 1 : ℤ) : ℚ) := by
  unfold gonshor
  rw [List.foldl_append]
  have hinit : [Sign.plus, Sign.minus].foldl GonshorState.step GonshorState.init =
      { value := 1 / 2, lo := 0, hi := 1, hasLo := true, hasHi := true } := by
    norm_num [GonshorState.init, GonshorState.step]
  rw [hinit]
  have hfold := foldl_replicate_plus_hi_one k (1 / 2) 0
  push_cast
  calc (((List.replicate k Sign.plus).foldl GonshorState.step
          { value := 1 / 2, lo := 0, hi := 1, hasLo := true, hasHi := true }).value) *
          (2 : ℚ) ^ (k + 1)
      = ((((List.replicate k Sign.plus).foldl GonshorState.step
          { value := 1 / 2, lo := 0, hi := 1, hasLo := true, hasHi := true }).value) *
          (2 : ℚ) ^ k) * 2 := by rw [pow_succ]; ring
    _ = ((1 / 2 : ℚ) + ((2 : ℚ) ^ k - 1)) * 2 := by rw [hfold]
    _ = (2 : ℚ) ^ (k + 1) - 1 := by rw [pow_succ]; ring

/-- `2^(k + 1) - 1` is odd for every `k : ℕ`. -/
theorem odd_two_pow_sub_one (k : ℕ) : Odd ((2 : ℤ) ^ (k + 1) - 1) :=
  ⟨(2 : ℤ) ^ k - 1, by rw [pow_succ]; ring⟩

section InformationAudit

open QOU.Information

/-- Under `ringFlatBirthday`, the birthday-of-census functional collapses even the
*magnitude* axis for positive counts (`census ![true, false] = 1` vs `census ![true, true] = 2`
both map to day `1`). -/
theorem flatBirthday_census_collapses_positive {R : Type u} [CommRing R] [Nontrivial R]
    [CharZero R] :
    ringFlatBirthday ((census (![true, false] : Fin 2 → Bool) : ℕ) : R) =
      ringFlatBirthday ((census (![true, true] : Fin 2 → Bool) : ℕ) : R) := by
  have hc1 : census (![true, false] : Fin 2 → Bool) = 1 := by decide
  have hc2 : census (![true, true] : Fin 2 → Bool) = 2 := by decide
  rw [hc1, hc2]
  simp [ringFlatBirthday]

/-- Under `[NaturalBirthdayFaithful R]` (hence `[GenuineBirthday R]`),
`fun p => birthday (census p : R)` still factors through `census` (`census_blind_to_decision`
remains intact) and separates distinct witness counts on the magnitude axis. -/
theorem genuineBirthday_census_injective_and_factors
    {R : Type u} [CommRing R] [RingBirthday R] [NaturalBirthdayFaithful R] {k : ℕ} :
    FactorsThroughCensus (fun p : Fin k → Bool => RingBirthday.birthday ((census p : ℕ) : R)) ∧
      ∀ p q : Fin k → Bool,
        RingBirthday.birthday ((census p : ℕ) : R) = RingBirthday.birthday ((census q : ℕ) : R) ↔
          census p = census q :=
  ⟨factorsThroughCensus_comp_census (fun c : ℕ => RingBirthday.birthday ((c : ℕ) : R)),
   fun _ _ => birthday_natCast_injective⟩

/-- Under `[NaturalBirthdayFaithful R]`, `SkeinObservationSystem.birthdayShadow P` is literally
the ring birthday of the filtration length `(sys.len P : R)`. -/
theorem genuineBirthday_matches_birthdayShadow
    {R : Type} [CommRing R] [RingBirthday R] [NaturalBirthdayFaithful R]
    {S : Type*} {V : Type*} (sys : SkeinObservationSystem S V) (P : S) :
    RingBirthday.birthday ((sys.len P : ℕ) : R) = sys.birthdayShadow P :=
  NaturalBirthdayFaithful.birthday_natCast (sys.len P)

end InformationAudit

end QOU.AppendixSurreals
