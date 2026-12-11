import QOU.Observations.GenuineDyadicBirthday
import QOU.Observations.DyadicBirthdayHyperreal
import QOU.Observations.SignSequence
import QOU.Observations.BirthdayGrading
import QOU.Observations.DiophantineBirthdayScope
import QOU.Observations.GonshorConvergence
import QOU.Observations.HoefsmitBridge
import QOU.Observations.BirthdayAxiomAuditAlgebraic

/-!
# `QOU.Transcendental.BirthdayAxiomAudit` — Mechanical `flatBirthday` Audit across the 11 Modules

Beans `bday` (`qou-6qbv`) and `cj1b7` (`qou-3kkl` / `qou-s028`).

The purely algebraic `[CommRing R]` / `ℚ` / `ℤ` Gonshor bisection and census-birthday theorems live
in `QOU.Observations.BirthdayAxiomAuditAlgebraic`. This module retains the `ℝ*` (`Hyperreal`)
`flatBirthday` and `surrealFieldHyperrealDyadic` separation theorems.

Archimedean step: T3 flatScalarGrading_collapses_at_one
-/

namespace QOU.AppendixSurreals

open SurrealField

universe u

/-! ## §0 — Bridges from `BirthdayField` / `SurrealField` to the `ℝ`-free `RingBirthday` spine -/

/-- Every `BirthdayField K` is a `RingBirthday K` (`m * 2 = x + y` implies `m = (x + y) / 2`
in characteristic zero). -/
instance (priority := 100) BirthdayField.toRingBirthday (K : Type u) [BirthdayField K] :
    RingBirthday K where
  birthday := BirthdayField.birthday
  birthday_zero := BirthdayField.birthday_zero
  birthday_one := BirthdayField.birthday_one
  birthday_neg := BirthdayField.birthday_neg
  birthday_add_le := BirthdayField.birthday_add_le
  birthday_midpoint_le m x y hm := by
    have h2pos : (0 : K) < 2 := by
      have h01 : (0 : K) < 1 := zero_lt_one
      linarith
    have h2ne : (2 : K) ≠ 0 := ne_of_gt h2pos
    have hmeq : m = (x + y) / 2 := by
      apply (eq_div_iff h2ne).mpr
      exact hm
    rw [hmeq]
    exact BirthdayField.birthday_avg_le x y

instance (priority := 100) BirthdayFaithful.toNaturalBirthdayFaithful
    (K : Type u) [BirthdayField K] [BirthdayFaithful K] :
    NaturalBirthdayFaithful K where
  birthday_natCast := BirthdayFaithful.birthday_natCast

instance (priority := 100) SurrealField.toNaturalBirthdayFaithful
    (K : Type u) [SurrealField K] :
    NaturalBirthdayFaithful K where
  birthday_natCast := SurrealField.birthday_natCast

/-! ## §1 — `SignSequence.lean` audit under `surrealFieldHyperreal` vs `DyadicBirthdayLowerBound` -/

section FlatSignSequenceAudit

-- Scoped strictly to this section (`bday` warning: NEVER promote `surrealFieldHyperreal` globally).
attribute [local instance] HyperrealTransfer.surrealFieldHyperreal

/-- Specialised to `surrealFieldHyperreal`, `birthday_gonshorIn_le_omega` carries no
`gonshor`-specific content: `birthday x ≤ ω` holds for *every* `x : ℝ*` from
`flatBirthday_le_one` alone. -/
theorem flatBirthday_gonshorIn_le_omega_vacuous (s : List Sign) :
    SurrealField.birthday (gonshorIn ℝ* s) ≤ Ordinal.omega0 ∧
      ∀ x : ℝ*, SurrealField.birthday x ≤ Ordinal.omega0 :=
  ⟨birthday_gonshorIn_le_omega ℝ* s,
   fun x => (HyperrealTransfer.flatBirthday_le_one x).trans Ordinal.one_lt_omega0.le⟩

/-- Specialised to `surrealFieldHyperreal`, both singleton length bounds follow for *every*
`x : ℝ*` from `flatBirthday_le_one` alone. -/
theorem flatBirthday_gonshorIn_singleton_vacuous :
    SurrealField.birthday (gonshorIn ℝ* [Sign.plus]) ≤ (([Sign.plus] : List Sign).length : Ordinal) ∧
    SurrealField.birthday (gonshorIn ℝ* [Sign.minus]) ≤ (([Sign.minus] : List Sign).length : Ordinal) ∧
    ∀ x : ℝ*, SurrealField.birthday x ≤ (1 : Ordinal) :=
  ⟨birthday_gonshorIn_singleton_plus_le_length ℝ*,
   birthday_gonshorIn_singleton_minus_le_length ℝ*,
   HyperrealTransfer.flatBirthday_le_one⟩

/-- **Even Gonshor's sharper upper bound `birthday (gonshorIn K s) ≤ s.length` holds
vacuously for *every* sign sequence `s : List Sign` in the two-valued `flatBirthday` model.**
Upper bounds cannot detect the flat-birthday degeneracy; only lower bounds can. -/
theorem flatBirthday_gonshorIn_le_length_all (s : List Sign) :
    SurrealField.birthday (gonshorIn ℝ* s) ≤ (s.length : Ordinal) := by
  cases s with
  | nil =>
      simpa using birthday_gonshorIn_nil_le_length ℝ*
  | cons hd tl =>
      have h1 : SurrealField.birthday (gonshorIn ℝ* (hd :: tl)) ≤ 1 :=
        HyperrealTransfer.flatBirthday_le_one _
      have hlen : (1 : Ordinal) ≤ (((hd :: tl).length : ℕ) : Ordinal) := by
        exact_mod_cast Nat.succ_pos tl.length
      exact h1.trans hlen

end FlatSignSequenceAudit

/-- **Genuine Gonshor dyadic lower bound:** in any `[BirthdayField K]` satisfying
`[DyadicBirthdayLowerBound K]`, the bisecting sign sequence
`s_k = [+, -] ++ replicate k +` has `k + 1 ≤ birthday (gonshorIn K s_k)`. -/
theorem genuineBirthday_gonshor_bisect_lower
    (K : Type u) [BirthdayField K] [DyadicBirthdayLowerBound K] (k : ℕ) :
    ((k + 1 : ℕ) : Ordinal) ≤
      SurrealField.birthday (gonshorIn K ([Sign.plus, Sign.minus] ++ List.replicate k Sign.plus)) := by
  have hrat := gonshor_plus_minus_replicate_plus k
  have hreal : (((gonshor ([Sign.plus, Sign.minus] ++ List.replicate k Sign.plus) : ℚ) : ℝ)) *
      (2 : ℝ) ^ (k + 1) = ((((2 : ℤ) ^ (k + 1) - 1 : ℤ)) : ℝ) := by
    exact_mod_cast hrat
  have hK : gonshorIn K ([Sign.plus, Sign.minus] ++ List.replicate k Sign.plus) *
      (2 : K) ^ (k + 1) = ((((2 : ℤ) ^ (k + 1) - 1 : ℤ)) : K) := by
    unfold gonshorIn
    have hm := congrArg (SurrealField.ofReal (K := K)) hreal
    simpa [map_mul, map_pow, map_ofNat, map_intCast] using hm
  exact DyadicBirthdayLowerBound.dyadic_birthday_lower _ (k + 1)
    ((2 : ℤ) ^ (k + 1) - 1) (odd_two_pow_sub_one k) hK

/-- **`flatBirthday` is refuted directly on Gonshor dyadic sign sequences** (already at `k = 1`,
`s_1 = [+, -, +]`, i.e. `gonshor s_1 = 3/4`). -/
theorem flatBirthday_refuted_on_gonshor_dyadics :
    ¬ @DyadicBirthdayLowerBound ℝ* _ HyperrealTransfer.surrealFieldHyperreal.toRingBirthday := by
  intro h
  letI : BirthdayField ℝ* := HyperrealTransfer.surrealFieldHyperreal
  have hlow := @genuineBirthday_gonshor_bisect_lower ℝ* HyperrealTransfer.surrealFieldHyperreal h 1
  have hhi : HyperrealTransfer.flatBirthday
      (gonshorIn ℝ* ([Sign.plus, Sign.minus] ++ List.replicate 1 Sign.plus)) ≤ 1 :=
    HyperrealTransfer.flatBirthday_le_one _
  have hle : ((2 : ℕ) : Ordinal) ≤ 1 := hlow.trans hhi
  norm_num at hle

/-! ## §2 — `BirthdayGrading.lean` audit: scalar filtration collapses at day `1` under `flatBirthday` -/

section FlatGradingAudit

attribute [local instance] HyperrealTransfer.surrealFieldHyperreal

/-- Scalar-birthday filtration on `ℝ*` induced by `flatBirthday`: `⊥` at day `0`, `⊤` from
day `1` onward (because every `x : ℝ*` has `flatBirthday x ≤ 1`). -/
noncomputable def flatScalarGrading : BirthdayGrading ℝ* ℝ* where
  filter α := if α = 0 then ⊥ else ⊤
  mono {α β} hαβ := by
    by_cases hα : α = 0
    · simp [hα]
    · have hβ : β ≠ 0 := fun h0 => hα (le_antisymm (h0 ▸ hαβ) (Ordinal.zero_le α))
      simp [hα, hβ]
  exhaustive := by
    apply top_unique
    have hmem : (⊤ : Submodule ℝ* ℝ*) ≤ ⨆ α : Ordinal, (if α = 0 then (⊥ : Submodule ℝ* ℝ*) else ⊤) := by
      simpa using le_iSup (fun α : Ordinal => if α = 0 then (⊥ : Submodule ℝ* ℝ*) else ⊤) (1 : Ordinal)
    exact hmem

/-- Under `flatBirthday`, the scalar birthday grading saturates at day `1`, so
`archimedeanPart` (`filter ω`) and `firstOrderPart` (`filter (ω + 1)`) both degenerate to `⊤`. -/
theorem flatScalarGrading_collapses_at_one :
    (∀ x : ℝ*, x ∈ flatScalarGrading.filter (SurrealField.birthday x)) ∧
      flatScalarGrading.filter 1 = ⊤ ∧
      flatScalarGrading.archimedeanPart = ⊤ ∧
      flatScalarGrading.archimedeanPart = flatScalarGrading.firstOrderPart := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro x
    by_cases hx : x = 0
    · subst hx; simp [flatScalarGrading]
    · have hb : SurrealField.birthday x = 1 := by
        change HyperrealTransfer.flatBirthday x = 1
        simp [HyperrealTransfer.flatBirthday, hx]
      simp [flatScalarGrading, hb]
  · simp [flatScalarGrading]
  · simp [BirthdayGrading.archimedeanPart, flatScalarGrading, Ordinal.omega0_ne_zero]
  · have hsucc_ne : Order.succ Ordinal.omega0 ≠ 0 :=
      (Ordinal.omega0_pos.trans (Order.lt_succ Ordinal.omega0)).ne'
    simp [BirthdayGrading.archimedeanPart, BirthdayGrading.firstOrderPart,
      flatScalarGrading, Ordinal.omega0_ne_zero]
    exact hsucc_ne

end FlatGradingAudit

/-! ## §3 — `DiophantineBirthdayScope` & `DyadicBirthdayHyperreal` (`bday` + `cj1b7`) -/

section FlatDiophantineAudit

attribute [local instance] HyperrealTransfer.surrealFieldHyperreal

/-- Under `flatBirthday`, `no_birthday_only_separation` collapses *every* pair of nonzero
reals `a, b ≠ 0` (even `1` and `2`, or `1/2` and `π`), because all nonzero elements share
birthday `1`. -/
theorem flatBirthday_nonzero_reals_collide {a b : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) :
    ∀ P : Ordinal → Prop,
      P (SurrealField.birthday (SurrealField.ofReal a : ℝ*)) ↔
        P (SurrealField.birthday (SurrealField.ofReal b : ℝ*)) := by
  apply no_birthday_only_separation (K := ℝ*)
  have ha' : (SurrealField.ofReal a : ℝ*) ≠ 0 := by
    intro h0
    exact ha ((SurrealField.ofReal_strictMono (K := ℝ*)).injective (by simpa using h0))
  have hb' : (SurrealField.ofReal b : ℝ*) ≠ 0 := by
    intro h0
    exact hb ((SurrealField.ofReal_strictMono (K := ℝ*)).injective (by simpa using h0))
  change HyperrealTransfer.flatBirthday (SurrealField.ofReal a) =
    HyperrealTransfer.flatBirthday (SurrealField.ofReal b)
  simp [HyperrealTransfer.flatBirthday, ha', hb']

end FlatDiophantineAudit

/-- **`DyadicBirthday.surrealFieldHyperrealDyadic` on `ℝ*` satisfies `GenuineBirthday ℝ*`**,
while still failing `ConwaySimplicity` (`DyadicBirthday.dyBirthday_not_simple`). -/
theorem dyadicHyperreal_genuineBirthday :
    @GenuineBirthday ℝ* _ DyadicBirthday.surrealFieldHyperrealDyadic.toRingBirthday :=
  @GenuineBirthday.mk ℝ* _ DyadicBirthday.surrealFieldHyperrealDyadic.toRingBirthday
    (@NaturalBirthdayFaithful.mk ℝ* _ DyadicBirthday.surrealFieldHyperrealDyadic.toRingBirthday
      DyadicBirthday.dyBirthday_natCast)
    (@DyadicBirthdayLowerBound.mk ℝ* _ DyadicBirthday.surrealFieldHyperrealDyadic.toRingBirthday
      (fun y k m hm hy => by
        change (k : Ordinal) ≤ DyadicBirthday.dyBirthday y
        by_cases hstd : DyadicBirthday.StdDyadic y
        · obtain ⟨r, rfl, hr⟩ := hstd
          rw [DyadicBirthday.dyBirthday_coe hr]
          have hr_eq : r * (2 : ℝ) ^ k = (m : ℝ) := by
            have hy' : (((r * (2 : ℝ) ^ k : ℝ)) : ℝ*) = (((m : ℝ)) : ℝ*) := by
              push_cast; exact hy
            exact Hyperreal.coe_eq_coe.mp hy'
          have hexp_ge : k ≤ DyadicBirthday.dyExp r := by
            by_contra hlt
            push_neg at hlt
            obtain ⟨z, hz⟩ := DyadicBirthday.dyExp_spec hr
            set d := k - DyadicBirthday.dyExp r
            obtain ⟨d', hd'⟩ : ∃ d', d = d' + 1 := ⟨d - 1, by omega⟩
            have hk_split : k = DyadicBirthday.dyExp r + (d' + 1) := by omega
            have hm_real : (m : ℝ) = ((z * 2 ^ (d' + 1) : ℤ) : ℝ) := by
              calc (m : ℝ) = r * (2 : ℝ) ^ k := hr_eq.symm
                _ = (r * (2 : ℝ) ^ DyadicBirthday.dyExp r) * (2 : ℝ) ^ (d' + 1) := by
                    rw [hk_split, pow_add, mul_assoc]
                _ = (z : ℝ) * (2 : ℝ) ^ (d' + 1) := by rw [hz]
                _ = ((z * 2 ^ (d' + 1) : ℤ) : ℝ) := by push_cast; ring
            have hm_int : m = z * 2 ^ (d' + 1) := Int.cast_injective hm_real
            rcases hm with ⟨t, ht⟩
            have hpow_int : z * 2 ^ (d' + 1) = 2 * (z * 2 ^ d') := by ring
            omega
          unfold DyadicBirthday.realDay
          exact_mod_cast (show k ≤ ⌈|r|⌉₊ + DyadicBirthday.dyExp r by omega)
        · rw [DyadicBirthday.dyBirthday_of_not hstd]
          exact (Ordinal.nat_lt_omega0 k).le))

/-- **Complete 3-step hyperreal witness (`bday` + `hypr`):** `surrealFieldHyperrealDyadic`
satisfies `GenuineBirthday` (`NaturalBirthdayFaithful` + `DyadicBirthdayLowerBound`) AND
`SurrealLimitTransfer`, yet still fails `ConwaySimplicity` — proving `ConwaySimplicity` is
strictly stronger than `GenuineBirthday`. -/
theorem genuineBirthday_not_imp_conwaySimplicity :
    ∃ S : BirthdayField.{0, 0} ℝ*,
      @GenuineBirthday ℝ* S.toCommRing S.toRingBirthday ∧ ¬ @ConwaySimplicity ℝ* S :=
  ⟨DyadicBirthday.surrealFieldHyperrealDyadic, dyadicHyperreal_genuineBirthday,
   fun h => DyadicBirthday.dyBirthday_not_simple h.simplicity⟩

end QOU.AppendixSurreals
