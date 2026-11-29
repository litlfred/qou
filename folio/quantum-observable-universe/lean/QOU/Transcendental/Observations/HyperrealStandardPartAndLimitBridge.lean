/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.HyperrealLimitTransfer
import QOU.Observations.DyadicBirthdayHyperreal
import QOU.Observations.LocalInfinitesimalJetAndHaloRigidity

/-!
# Hyperreal Standard-Part Coherence, `TendstoReal ↔ Filter.Tendsto`, and Non-Vacuity Witnesses (`hypr`, `cj52`)

Isolated inside `QOU/Transcendental/` per the transcendental-boundary discipline (`qou-dk7p`),
this module completes the analytic bridge between QOU's `SurrealBase` / `standardPart` /
`LocalInfinitesimalField` layer and Mathlib's `Hyperreal` (`ℝ*`) ultrapower:

1. **`tendstoReal_iff_tendsto_atTop`**: full two-way equivalence between `QOU.AppendixSurreals.TendstoReal`
   and `Filter.Tendsto a Filter.atTop (nhds L)`.
2. **`qou_isFinite_iff_not_infinite` & `qou_standardPart_eq_hyperreal_st`**: proves that on `ℝ*`
   (under `HyperrealTransfer.surrealBaseHyperreal`), `SurrealField.IsFinite x ↔ ¬ Hyperreal.Infinite x`
   and for every finite `x : ℝ*`, QOU's `QOU.AppendixSurreals.standardPart x` equals Mathlib's
   `Hyperreal.st x` on the nose.
3. **`no_surrealField_with_dyBirthday` & `no_surrealField_with_flatBirthday`**: specializes the
   universal algebraic obstruction `not_forall_birthday_le_omega0` to certify that neither
   `flatBirthday` nor `dyBirthday` on `ℝ*` can extend to a Conway `SurrealField`.
4. **`hyperreal_localInfinitesimalField_witness` (`def`, never global `instance`)**: concrete
   non-vacuity realization of `LocalInfinitesimalField` on `ℝ*` via `localInfinitesimalField_omegaInv_model`.

-- Ref: [robinson1966] Robinson, Non-standard Analysis, North-Holland (1966) §3.2
-- Ref: [conway1976] Conway, On Numbers and Games, Academic Press (1976)
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.HyperrealStandardPartBridge

open QOU.AppendixSurreals
open QOU.AppendixSurreals.HyperrealTransfer
open QOU.AppendixSurreals.JetAndHaloRigidity

/-! ## §1 Full Two-Way Equivalence `TendstoReal ↔ Filter.Tendsto` -/

/-- `TendstoReal a L` (the topology-free ε–N convergence of `SurrealLimitTransfer.lean`)
is equivalent to Mathlib's `Filter.Tendsto a Filter.atTop (nhds L)`. -/
theorem tendstoReal_iff_tendsto_atTop (a : ℕ → ℝ) (L : ℝ) :
    TendstoReal a L ↔ Filter.Tendsto a Filter.atTop (nhds L) := by
  refine ⟨tendsto_atTop_of_tendstoReal, fun h => ?_⟩
  rw [Metric.tendsto_atTop] at h
  intro ε hε
  obtain ⟨N, hN⟩ := h ε hε
  exact ⟨N, fun n hn => by rw [← Real.dist_eq]; exact hN n hn⟩

/-! ## §2 Coherence of QOU `IsFinite` & `standardPart` with Mathlib `Hyperreal.Infinite` & `Hyperreal.st` -/

/-- On `ℝ*` (via `surrealBaseHyperreal`), QOU's `SurrealField.IsFinite x` holds if and only if
`x` is not `Hyperreal.Infinite`. -/
theorem qou_isFinite_iff_not_infinite (x : ℝ*) :
    SurrealField.IsFinite x ↔ ¬ Hyperreal.Infinite x := by
  rw [Hyperreal.not_infinite_iff_exist_lt_gt]
  constructor
  · rintro ⟨n, hn⟩
    refine ⟨-(n : ℝ) - 1, (n : ℝ) + 1, ?_, ?_⟩
    · have h1 : -((n : ℝ*)) ≤ x := (abs_le.mp hn).1
      have hlt0 := Hyperreal.coe_lt_coe.mpr (by linarith : -(n : ℝ) - 1 < -(n : ℝ))
      have hcast : (((-(n : ℝ)) : ℝ) : ℝ*) = -((n : ℝ*)) := by push_cast; rfl
      rw [hcast] at hlt0
      exact lt_of_lt_of_le hlt0 h1
    · have h2 : x ≤ (n : ℝ*) := (abs_le.mp hn).2
      have hlt0 := Hyperreal.coe_lt_coe.mpr (by linarith : (n : ℝ) < (n : ℝ) + 1)
      have hcast : (((n : ℝ) : ℝ) : ℝ*) = (n : ℝ*) := rfl
      rw [hcast] at hlt0
      exact lt_of_le_of_lt h2 hlt0
  · rintro ⟨a, b, ha, hb⟩
    set M : ℕ := Nat.ceil (max |a| |b|)
    refine ⟨M, abs_le.mpr ⟨?_, ?_⟩⟩
    · have haM : -(M : ℝ) ≤ a := by
        have hle : |a| ≤ (M : ℝ) := le_trans (le_max_left _ _) (Nat.le_ceil _)
        linarith [neg_abs_le a]
      have hcoe : (((-(M : ℝ)) : ℝ) : ℝ*) ≤ (a : ℝ*) := Hyperreal.coe_le_coe.mpr haM
      have hlt : -((M : ℝ*)) < x := by
        have hcast : (((-(M : ℝ)) : ℝ) : ℝ*) = -((M : ℝ*)) := by push_cast; rfl
        rw [hcast] at hcoe
        exact lt_of_le_of_lt hcoe ha
      exact le_of_lt hlt
    · have hbM : b ≤ (M : ℝ) := by
        have hle : |b| ≤ (M : ℝ) := le_trans (le_max_right _ _) (Nat.le_ceil _)
        linarith [le_abs_self b]
      have hcoe : (b : ℝ*) ≤ (((M : ℝ) : ℝ) : ℝ*) := Hyperreal.coe_le_coe.mpr hbM
      have hcast : (((M : ℝ) : ℝ) : ℝ*) = (M : ℝ*) := rfl
      rw [hcast] at hcoe
      exact le_of_lt (lt_of_lt_of_le hb hcoe)

/-- **Exact Standard-Part Coherence (`hypr`):**
For every finite hyperreal `x : ℝ*`, QOU's Dedekind-cut `QOU.AppendixSurreals.standardPart x`
equals Mathlib's `Hyperreal.st x`. -/
theorem qou_standardPart_eq_hyperreal_st {x : ℝ*} (hx : SurrealField.IsFinite x) :
    QOU.AppendixSurreals.standardPart x = Hyperreal.st x := by
  have hclose : IsClose x (SurrealField.ofReal (QOU.AppendixSurreals.standardPart x)) :=
    standardPart_spec hx
  have hisSt : Hyperreal.IsSt x (QOU.AppendixSurreals.standardPart x) :=
    (isClose_iff_isSt x (QOU.AppendixSurreals.standardPart x)).mp hclose
  exact hisSt.st_eq.symm

/-! ## §3 Uniform Exclusion of `flatBirthday` and `dyBirthday` from `SurrealField ℝ*` -/

/-- No `SurrealField ℝ*` structure can have `flatBirthday` as its birthday (`flatBirthday ≤ 1 ≤ ω`). -/
theorem no_surrealField_with_flatBirthday (S : SurrealField.{0} ℝ*) :
    S.birthday ≠ flatBirthday := by
  intro heq
  apply not_forall_birthday_le_omega0 (K := ℝ*) (S := S)
  intro z
  rw [show BirthdayField.birthday z = flatBirthday z from congrFun heq z]
  exact (flatBirthday_le_one z).trans (le_of_lt Ordinal.one_lt_omega0)

/-- No `SurrealField ℝ*` structure can have `DyadicBirthday.dyBirthday` as its birthday (`dyBirthday ≤ ω`). -/
theorem no_surrealField_with_dyBirthday (S : SurrealField.{0} ℝ*) :
    S.birthday ≠ DyadicBirthday.dyBirthday := by
  intro heq
  apply not_forall_birthday_le_omega0 (K := ℝ*) (S := S)
  intro z
  rw [show BirthdayField.birthday z = DyadicBirthday.dyBirthday z from congrFun heq z]
  exact DyadicBirthday.dyBirthday_le_omega z

/-! ## §4 Concrete `ℝ*` Non-Vacuity Realization of `LocalInfinitesimalField` (`def`, never `instance`) -/

/-- Explicit non-constant second-order fluctuation profile on `Bool`. -/
def boolFluctuationProfile (b : Bool) : ℝ := if b then 1 else -1

theorem boolFluctuationProfile_varies :
    ∃ x y : Bool, boolFluctuationProfile x ≠ boolFluctuationProfile y :=
  ⟨true, false, by unfold boolFluctuationProfile; norm_num⟩

/-- **Concrete `ℝ*` Model of `LocalInfinitesimalField` (`cj52`, `def` only — never global `instance`):**
Instantiates `localInfinitesimalField_omegaInv_model` at `K = ℝ*` (`surrealBaseHyperreal`) for
any aether deformation parameter `q₀ : ℝ`, certifying non-vacuity of `LocalInfinitesimalField` over a
genuine Mathlib ordered field with infinitesimals without polluting global typeclass search. -/
theorem hyperreal_localInfinitesimalField_witness (q₀ : ℝ) :
    LocalInfinitesimalField Bool ℝ*
      (localSectionOmega2 (K := ℝ*) q₀ boolFluctuationProfile)
      (omegaInvLeadingCoeff (K := ℝ*)) q₀ :=
  localInfinitesimalField_omegaInv_model q₀ boolFluctuationProfile boolFluctuationProfile_varies

end QOU.Transcendental.Observations.HyperrealStandardPartBridge
