import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Rat.Cast.Defs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.Nuclear.T3BondCountStrandReuse — the T3 bond count, the strand-reuse count, and capped contacts

Route B and route C of the nucleus A ≥ 5 portfolio
(`docs/audits/2026-11-29-nucleus-routes-formalised.md`). Pure combinatorics, `[CommRing R]`, and
ordered-field `1/A` rate bounds; zero `ℝ` imports, no nuclear datum, no real number from measurement.
(The `ℝ` `Filter.Tendsto` wrapper `t3Count_perNucleon_tendsto` lives in
`QOU.Transcendental.Nuclear.T3BondCountStrandReuseReal`.)

## 1. The T3 count saturates (route C)

`NucleusBondValence.card_le_of_proper_colouring` gives the colour-label cap `M(A) = 3⌊A/2⌋`.
Here:

* `t3Count_perNucleon_cleared`: `2·M(A) + 3·(A mod 2) = 3·A` over any `[CommRing R]`.
* `t3Count_perNucleon`: `M(A)/A = 3/2 − (3/2)·[A odd]/A` over `ℚ` (and any `[Field K] [CharZero K]`).
* `t3Count_perNucleon_abs_sub_le`: `|M(A)/A − 3/2| ≤ (3/2)·(1/A)` over any strict ordered field `K`,
  giving an explicit `1/A` surreal/ordered-field rate with nothing else.
* `t3Count_second_diff`: `M(A+1) + M(A−1) − 2M(A) = +3` at odd `A`, `−3` at even `A`.

## 2. The strand-reuse count (route C)

* `reuse_eq_of_inDeg_le_three` (**exact identity**): if every in-degree is at most `3`, then
  `P + A = |E| + #{v : inDeg v = 0} + #{v : inDeg v = 3}`.
* `reuse_ge_of_cubic` & `reuse_eq_min_iff_of_cubic`: for a **3-regular** bond set, `2P ≥ A + 4`
  with equality iff nucleon `0` is the unique source and nucleon `A − 1` the unique sink.

## 3. Capped contact counts (route B)

* `two_mul_card_le_sum_min`, `two_mul_card_add_deficit_le`, `deficit_sandwich`, `deficit_eq_zero_iff`.
-/

namespace QOU.Nuclear.T3BondCountStrandReuse

open Finset

/-! ## 1. The T3 count -/

/-- The colour-label (T3) bond count `3⌊A/2⌋`. -/
def t3Count (A : ℕ) : ℕ := 3 * (A / 2)

/-- **Denominator-free `[CommRing R]` T3 identity**: `2·M(A) + 3·(A mod 2) = 3·A`. -/
theorem t3Count_perNucleon_cleared {R : Type*} [CommRing R] (A : ℕ) :
    2 * (t3Count A : R) + 3 * ((A % 2 : ℕ) : R) = 3 * (A : R) := by
  have hnat : 2 * t3Count A + 3 * (A % 2) = 3 * A := by
    unfold t3Count
    omega
  have hcast := congrArg (Nat.cast (R := R)) hnat
  push_cast at hcast
  exact hcast

/-- **Per-nucleon T3 count over a commutative ring** in which `2` and `A` are units:
`M(A)/A = 3/2 − (3/2)·(A mod 2)/A`, with `/x` read as `Ring.inverse x`. -/
theorem t3Count_perNucleon_field {K : Type*} [CommRing K] (A : ℕ) (h2 : IsUnit (2 : K))
    (hA : IsUnit (A : K)) :
    (t3Count A : K) * Ring.inverse (A : K) =
      3 * Ring.inverse 2 - 3 * Ring.inverse 2 * ((A % 2 : ℕ) : K) * Ring.inverse (A : K) := by
  have hcl := t3Count_perNucleon_cleared (R := K) A
  have e2 := Ring.mul_inverse_cancel _ h2
  have eA := Ring.mul_inverse_cancel _ hA
  · linear_combination (Ring.inverse 2*Ring.inverse (A : K)) * hcl
      + (-(↑(t3Count A) : K)*Ring.inverse (A : K) - 3*(A : K)*Ring.inverse 2*Ring.inverse (A : K)
      + 3*Ring.inverse 2) * e2 + (6*Ring.inverse 2^2) * eA

/-- **Per-nucleon T3 count**: `M(A)/A = 3/2 − (3/2)·(A mod 2)/A`. -/
theorem t3Count_perNucleon (A : ℕ) (hA : 0 < A) :
    ((t3Count A : ℚ) / A) = 3 / 2 - (3 / 2) * ((A % 2 : ℕ) : ℚ) / A := by
  have h := t3Count_perNucleon_field (K := ℚ) A (by norm_num)
    (isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hA.ne'))
  simp only [Ring.inverse_eq_inv'] at h
  rw [div_eq_mul_inv, h]; ring

/-- **Constructive ordered-ring `1/A` rate bound**: `|M(A)/A − 3/2| ≤ (3/2)·(1/A)` over any
strict linearly ordered commutative ring `K` in which `2` and `A` are units (`0` `ℝ` or
`Filter.Tendsto`). -/
theorem t3Count_perNucleon_abs_sub_le {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (A : ℕ) (hA : 0 < A) (h2 : IsUnit (2 : K)) (hAu : IsUnit (A : K)) :
    |(t3Count A : K) * Ring.inverse (A : K) - 3 * Ring.inverse 2| ≤
      3 * Ring.inverse 2 * Ring.inverse (A : K) := by
  have hr := t3Count_perNucleon_field (K := K) A h2 hAu
  have hA' : (0 : K) < A := Nat.cast_pos.mpr hA
  have hm : ((A % 2 : ℕ) : K) ≤ 1 := by
    exact_mod_cast (Nat.lt_succ_iff.mp (Nat.mod_lt A two_pos))
  have hm0 : (0 : K) ≤ ((A % 2 : ℕ) : K) := Nat.cast_nonneg _
  have hi2 : 0 < Ring.inverse (2 : K) :=
    pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel _ h2]; exact one_pos) zero_le_two
  have hiA : 0 < Ring.inverse (A : K) :=
    pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel _ hAu]; exact one_pos) hA'.le
  rw [hr, show 3 * Ring.inverse 2 - 3 * Ring.inverse 2 * ((A % 2 : ℕ) : K) * Ring.inverse (A : K) -
      3 * Ring.inverse (2 : K) = -(3 * Ring.inverse 2 * (((A % 2 : ℕ) : K) * Ring.inverse (A : K)))
      by ring, abs_neg, abs_of_nonneg (by positivity)]
  have : ((A % 2 : ℕ) : K) * Ring.inverse (A : K) ≤ Ring.inverse (A : K) := by
    nlinarith
  nlinarith

/-- **Second difference of the T3 count**: `+3` at odd `A`, `−3` at even `A` (`A = n + 1 ≥ 1`). -/
theorem t3Count_second_diff (n : ℕ) :
    (t3Count (n + 2) : ℤ) + t3Count n - 2 * t3Count (n + 1)
      = if (n + 1) % 2 = 1 then 3 else -3 := by
  unfold t3Count
  split_ifs with h <;> push_cast <;> omega

/-! ## 2. The strand-reuse count -/

variable {A : ℕ}

/-- Bonds entering nucleon `v` from older nucleons. -/
def inDeg (E : Finset (Fin A × Fin A)) (v : Fin A) : ℕ := (E.filter fun p => p.2 = v).card

/-- Bonds at nucleon `v` (either end). -/
def deg (E : Finset (Fin A × Fin A)) (v : Fin A) : ℕ :=
  (E.filter fun p => p.1 = v ∨ p.2 = v).card

/-- The strand-reuse count `P = Σ_v C(inDeg v, 2)`. -/
def reuse (E : Finset (Fin A × Fin A)) : ℕ := ∑ v, (inDeg E v).choose 2

/-- Every bond is counted once at its newer end. -/
theorem sum_inDeg (E : Finset (Fin A × Fin A)) : ∑ v, inDeg E v = E.card :=
  (Finset.card_eq_sum_card_fiberwise (f := Prod.snd) (t := univ)
    (fun _ _ => Finset.mem_univ _)).symm

/-- **Handshake** for ordered bonds. -/
theorem sum_deg (E : Finset (Fin A × Fin A)) (hord : ∀ p ∈ E, p.1 < p.2) :
    ∑ v, deg E v = 2 * E.card := by
  have hsplit : ∀ v, deg E v = (E.filter fun p => p.1 = v).card + inDeg E v := by
    intro v
    unfold deg inDeg
    rw [Finset.filter_or, Finset.card_union_of_disjoint]
    rw [Finset.disjoint_filter]
    intro p hp h1 h2
    have := hord p hp
    rw [h1, h2] at this
    exact lt_irrefl _ this
  simp_rw [hsplit, Finset.sum_add_distrib, sum_inDeg]
  have : ∑ v, (E.filter fun p => p.1 = v).card = E.card :=
    (Finset.card_eq_sum_card_fiberwise (f := Prod.fst) (t := univ)
      (fun _ _ => Finset.mem_univ _)).symm
  rw [this]
  ring

theorem inDeg_le_deg (E : Finset (Fin A × Fin A)) (v : Fin A) : inDeg E v ≤ deg E v :=
  Finset.card_le_card (Finset.monotone_filter_right _ fun _ h => Or.inr h)

/-- The oldest nucleon has no entering bonds. -/
theorem inDeg_zero (E : Finset (Fin A × Fin A)) (hord : ∀ p ∈ E, p.1 < p.2) (h0 : 0 < A) :
    inDeg E ⟨0, h0⟩ = 0 := by
  unfold inDeg
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro p hp h
  have := hord p hp
  rw [h, Fin.lt_def] at this
  exact Nat.not_lt_zero _ this

/-- At the newest nucleon every bond enters. -/
theorem inDeg_last (E : Finset (Fin A × Fin A)) (hord : ∀ p ∈ E, p.1 < p.2) (h0 : 0 < A) :
    inDeg E ⟨A - 1, by omega⟩ = deg E ⟨A - 1, by omega⟩ := by
  unfold inDeg deg
  congr 1
  apply Finset.filter_congr
  intro p hp
  constructor
  · exact Or.inr
  · rintro (h | h)
    · exfalso
      have h1 := hord p hp
      have h2 := p.2.isLt
      rw [h] at h1
      have : (A - 1 : ℕ) < p.2.val := h1
      omega
    · exact h

/-- Pointwise: for `d ≤ 3`, `C(d,2) + 1 = d + [d = 0] + [d = 3]`. -/
theorem choose_two_add_one (d : ℕ) (hd : d ≤ 3) :
    d.choose 2 + 1 = d + (if d = 0 then 1 else 0) + (if d = 3 then 1 else 0) := by
  interval_cases d <;> decide

/-- **Exact strand-reuse identity.** If every in-degree is at most `3`,
`P + A = |E| + #{v : inDeg v = 0} + #{v : inDeg v = 3}`. -/
theorem reuse_eq_of_inDeg_le_three (E : Finset (Fin A × Fin A)) (h3 : ∀ v, inDeg E v ≤ 3) :
    reuse E + A = E.card + (univ.filter fun v => inDeg E v = 0).card
      + (univ.filter fun v => inDeg E v = 3).card := by
  have key : ∑ v, ((inDeg E v).choose 2 + 1)
      = ∑ v, (inDeg E v + (if inDeg E v = 0 then 1 else 0) + (if inDeg E v = 3 then 1 else 0)) :=
    Finset.sum_congr rfl fun v _ => choose_two_add_one _ (h3 v)
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib, sum_inDeg,
    Finset.sum_boole, Finset.sum_boole] at key
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one] at key
  unfold reuse
  simpa using key

/-- **Strand-reuse lower bound for a 3-regular bond set**: `2P ≥ A + 4`, i.e. `P ≥ A/2 + 2`. -/
theorem reuse_ge_of_cubic (E : Finset (Fin A × Fin A)) (hord : ∀ p ∈ E, p.1 < p.2)
    (hA : 2 ≤ A) (hcub : ∀ v, deg E v = 3) : A + 4 ≤ 2 * reuse E := by
  have h0 : 0 < A := by omega
  have h3 : ∀ v, inDeg E v ≤ 3 := fun v => (inDeg_le_deg E v).trans (hcub v).le
  have hid := reuse_eq_of_inDeg_le_three E h3
  have hE : 2 * E.card = 3 * A := by
    rw [← sum_deg E hord]
    simp [hcub]
    ring
  have hs : 1 ≤ (univ.filter fun v => inDeg E v = 0).card :=
    Finset.card_pos.mpr ⟨⟨0, h0⟩, by simp [inDeg_zero E hord h0]⟩
  have ht : 1 ≤ (univ.filter fun v => inDeg E v = 3).card :=
    Finset.card_pos.mpr ⟨⟨A - 1, by omega⟩, by simp [inDeg_last E hord h0, hcub]⟩
  omega

/-- **The minimum is attained exactly at one source and one sink.** For a 3-regular bond set,
`2P = A + 4` iff nucleon `0` is the only nucleon with no entering bond and nucleon `A − 1` the only
one with three. -/
theorem reuse_eq_min_iff_of_cubic (E : Finset (Fin A × Fin A)) (hord : ∀ p ∈ E, p.1 < p.2)
    (hA : 2 ≤ A) (hcub : ∀ v, deg E v = 3) :
    2 * reuse E = A + 4 ↔
      (univ.filter fun v => inDeg E v = 0).card = 1 ∧
        (univ.filter fun v => inDeg E v = 3).card = 1 := by
  have h0 : 0 < A := by omega
  have h3 : ∀ v, inDeg E v ≤ 3 := fun v => (inDeg_le_deg E v).trans (hcub v).le
  have hid := reuse_eq_of_inDeg_le_three E h3
  have hE : 2 * E.card = 3 * A := by
    rw [← sum_deg E hord]
    simp [hcub]
    ring
  have hs : 1 ≤ (univ.filter fun v => inDeg E v = 0).card :=
    Finset.card_pos.mpr ⟨⟨0, h0⟩, by simp [inDeg_zero E hord h0]⟩
  have ht : 1 ≤ (univ.filter fun v => inDeg E v = 3).card :=
    Finset.card_pos.mpr ⟨⟨A - 1, by omega⟩, by simp [inDeg_last E hord h0, hcub]⟩
  omega

example : reuse ({(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)} : Finset (Fin 4 × Fin 4)) = 4 := by
  decide

example : reuse ({(0, 1), (0, 2), (1, 2), (0, 3), (1, 4), (2, 5), (3, 4), (3, 5), (4, 5)} :
    Finset (Fin 6 × Fin 6)) = 5 := by
  decide

/-! ## 3. Capped contact counts -/

section Capped

variable {ι V : Type*} [DecidableEq V] [Fintype V]

/-- Bonds of `E` at site `v`. -/
def degOf (E : Finset ι) (ends : ι → Finset V) (v : V) : ℕ := (E.filter fun e => v ∈ ends e).card

theorem two_mul_card_eq_sum_degOf (E : Finset ι) (ends : ι → Finset V)
    (htwo : ∀ e ∈ E, (ends e).card = 2) : 2 * E.card = ∑ v, degOf E ends v := by
  classical
  have h1 : 2 * E.card = ∑ e ∈ E, (ends e).card := by
    rw [Finset.sum_congr rfl htwo]
    simp [Finset.sum_const, mul_comm]
  rw [h1]
  have : ∀ e ∈ E, (ends e).card = ∑ v : V, if v ∈ ends e then 1 else 0 := by
    intro e _
    rw [Finset.sum_boole]
    simp
  rw [Finset.sum_congr rfl this, Finset.sum_comm]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [degOf, Finset.card_filter]

/-- **Capped bond count.** Bonds chosen among contacts `C`, at most `k` per site:
`2|E| ≤ Σ_v min(deg_C v, k)`. -/
theorem two_mul_card_le_sum_min (C E : Finset ι) (ends : ι → Finset V) (hEC : E ⊆ C)
    (htwo : ∀ e ∈ E, (ends e).card = 2) (k : ℕ) (hcap : ∀ v, degOf E ends v ≤ k) :
    2 * E.card ≤ ∑ v, min (degOf C ends v) k := by
  rw [two_mul_card_eq_sum_degOf E ends htwo]
  refine Finset.sum_le_sum fun v _ => le_min ?_ (hcap v)
  exact Finset.card_le_card (Finset.filter_subset_filter _ hEC)

/-- The capped deficit `D_k = Σ_v (k − min(d_v, k))` of a degree function `d`. -/
def deficit (d : V → ℕ) (k : ℕ) : ℕ := ∑ v, (k - min (d v) k)

/-- Capped bond count in deficit form: `2|E| + D_k ≤ k·|V|`. -/
theorem two_mul_card_add_deficit_le (C E : Finset ι) (ends : ι → Finset V) (hEC : E ⊆ C)
    (htwo : ∀ e ∈ E, (ends e).card = 2) (k : ℕ) (hcap : ∀ v, degOf E ends v ≤ k) :
    2 * E.card + deficit (degOf C ends) k ≤ k * Fintype.card V := by
  have h := two_mul_card_le_sum_min C E ends hEC htwo k hcap
  have hsum : ∑ v, min (degOf C ends v) k + deficit (degOf C ends) k = k * Fintype.card V := by
    unfold deficit
    rw [← Finset.sum_add_distrib]
    rw [Finset.sum_congr rfl fun v _ => Nat.add_sub_of_le (min_le_right (degOf C ends v) k)]
    simp [Finset.card_univ, mul_comm]
  omega

omit [DecidableEq V] in
/-- **Deficit sandwich**: `#{v : d v < k} ≤ D_k ≤ k·#{v : d v < k}`. -/
theorem deficit_sandwich (d : V → ℕ) (k : ℕ) :
    (univ.filter fun v => d v < k).card ≤ deficit d k ∧
      deficit d k ≤ k * (univ.filter fun v => d v < k).card := by
  have hpt : ∀ v, (k - min (d v) k) = if d v < k then k - d v else 0 := by
    intro v
    split_ifs with h
    · rw [min_eq_left h.le]
    · rw [min_eq_right (not_lt.mp h), Nat.sub_self]
  unfold deficit
  simp_rw [hpt]
  rw [← Finset.sum_filter]
  constructor
  · rw [Finset.card_eq_sum_ones]
    exact Finset.sum_le_sum fun v hv => by
      have := (Finset.mem_filter.mp hv).2
      omega
  · calc ∑ v ∈ univ.filter (fun v => d v < k), (k - d v)
        ≤ ∑ _v ∈ univ.filter (fun v => d v < k), k := Finset.sum_le_sum fun v _ => Nat.sub_le _ _
      _ = k * (univ.filter fun v => d v < k).card := by simp [Finset.sum_const, mul_comm]

omit [DecidableEq V] in
/-- **No deficit iff the cap is at most the minimum contact degree.** -/
theorem deficit_eq_zero_iff (d : V → ℕ) (k : ℕ) : deficit d k = 0 ↔ ∀ v, k ≤ d v := by
  constructor
  · intro h v
    by_contra hv
    have hlt : d v < k := not_le.mp hv
    have := (deficit_sandwich d k).1
    have hpos : 0 < (univ.filter fun v => d v < k).card :=
      Finset.card_pos.mpr ⟨v, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt⟩⟩
    omega
  · intro h
    have hz : (univ.filter fun v => d v < k) = ∅ :=
      Finset.filter_eq_empty_iff.mpr fun v _ => not_lt.mpr (h v)
    have := (deficit_sandwich d k).2
    rw [hz, Finset.card_empty, mul_zero] at this
    omega

end Capped

end QOU.Nuclear.T3BondCountStrandReuse
