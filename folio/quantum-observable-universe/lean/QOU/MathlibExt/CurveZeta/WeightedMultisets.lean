import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Data.Finset.Finsupp
import Mathlib.NumberTheory.Divisors
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# Counting multisets of weighted points

`P` is a type of points with a weight `deg : P → ℕ`, positive and with finitely many points of
each weight. An effective divisor is `f : P →₀ ℕ`, of weight `∑ f p * deg p`; there are
`effCard deg n` of weight `n`, and `zetaSeries deg = ∑ effCard deg n X ^ n`. With
`pointCount deg r = ∑_{d ∣ r} d * #{p | deg p = d}`:

* `n * effCard n = ∑_{i + j = n} pointCount i * effCard j` (`mul_effCard`), that is
  `X * Z' = N * Z` for the generating series (`X_mul_derivative_zetaSeries`);
* the Euler product `Z = ∏ p, (1 - X ^ deg p)⁻¹` is in
  `QOU.Transcendental.CurveZeta.EulerProduct`, behind the transcendental boundary.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset PowerSeries

namespace RiemannRoch

variable {P : Type*} (deg : P → ℕ)

/-- The weight of an effective divisor. -/
def wt (f : P →₀ ℕ) : ℕ := f.sum fun p n => n * deg p

theorem wt_add (f g : P →₀ ℕ) : wt deg (f + g) = wt deg f + wt deg g :=
  Finsupp.sum_add_index' (by simp) (fun _ _ _ => add_mul _ _ _)

theorem wt_single (p : P) (n : ℕ) : wt deg (Finsupp.single p n) = n * deg p := by
  simp [wt]

/-- The effective divisors of weight `n`. -/
abbrev Eff (n : ℕ) : Type _ := {f : P →₀ ℕ // wt deg f = n}

/-- The number of effective divisors of weight `n`. -/
noncomputable def effCard (n : ℕ) : ℕ := Nat.card (Eff deg n)

/-- The number of points of weight dividing `r`, each counted `deg p` times. -/
noncomputable def pointCount (r : ℕ) : ℕ := ∑ d ∈ r.divisors, d * Nat.card {p : P // deg p = d}

/-- The zeta function `∑ effCard n X ^ n`. -/
noncomputable def zetaSeries : ℤ⟦X⟧ := PowerSeries.mk fun n => (effCard deg n : ℤ)

variable {deg}

theorem mul_deg_le_wt (f : P →₀ ℕ) (p : P) : f p * deg p ≤ wt deg f := by
  by_cases h : p ∈ f.support
  · exact Finset.single_le_sum (f := fun p => f p * deg p) (fun _ _ => Nat.zero_le _) h
  · simp [Finsupp.notMem_support_iff.1 h]

section finite

variable (hpos : ∀ p, 0 < deg p) (hfin : ∀ n, {p | deg p = n}.Finite)

include hfin in
theorem finite_deg_le (n : ℕ) : {p | deg p ≤ n}.Finite := by
  have : {p | deg p ≤ n} = ⋃ i ∈ Set.Iic n, {p | deg p = i} := by ext; simp
  rw [this]
  exact (Set.finite_Iic n).biUnion fun i _ => hfin i

include hpos in
theorem deg_le_of_mem {n : ℕ} {f : P →₀ ℕ} (hf : wt deg f = n) {p : P} (hp : f p ≠ 0) :
    deg p ≤ n := by
  have := mul_deg_le_wt (deg := deg) f p
  have h1 := Nat.le_mul_of_pos_left (deg p) (Nat.pos_of_ne_zero hp)
  omega

include hpos hfin in
/-- There are finitely many effective divisors of each weight. -/
theorem finite_eff (n : ℕ) : Finite (Eff deg n) := by
  set S := (finite_deg_le hfin n).toFinset
  refine Set.Finite.subset (Finset.finsupp S fun _ => range (n + 1)).finite_toSet ?_
  intro f hf
  rw [Finset.mem_coe, Finset.mem_finsupp_iff]
  refine ⟨fun p hp => ?_, fun p _ => ?_⟩
  · simpa [S] using deg_le_of_mem hpos hf (Finsupp.mem_support_iff.1 hp)
  · have := mul_deg_le_wt (deg := deg) f p
    have h1 := Nat.le_mul_of_pos_right (f p) (hpos p)
    have hf' : wt deg f = n := hf
    rw [Finset.mem_range]; omega

include hpos in
theorem effCard_zero : effCard deg 0 = 1 := by
  rw [effCard, Nat.card_eq_one_iff_unique]
  refine ⟨⟨fun f g => ?_⟩, ⟨⟨0, by simp [wt]⟩⟩⟩
  have h : ∀ f : Eff deg 0, f.1 = 0 := fun f => by
    ext p
    by_contra hp
    have := deg_le_of_mem hpos f.2 hp
    have := hpos p
    omega
  exact Subtype.ext ((h f).trans (h g).symm)

/-- Divisors of weight `n` containing `m` copies of `p` are divisors of weight `n - m deg p`. -/
noncomputable def effShift {n j : ℕ} (p : P) (m : ℕ) (h : j + m * deg p = n) :
    {f : Eff deg n // m ≤ f.1 p} ≃ Eff deg j where
  toFun f := ⟨f.1.1 - Finsupp.single p m, by
    have e : f.1.1 - Finsupp.single p m + Finsupp.single p m = f.1.1 :=
      tsub_add_cancel_of_le (Finsupp.single_le_iff.2 f.2)
    have := congrArg (wt deg) e
    rw [wt_add, wt_single, f.1.2] at this
    omega⟩
  invFun g := ⟨⟨g.1 + Finsupp.single p m, by rw [wt_add, wt_single, g.2, h]⟩, by simp⟩
  left_inv f := Subtype.ext <| Subtype.ext <|
    tsub_add_cancel_of_le (Finsupp.single_le_iff.2 f.2)
  right_inv g := Subtype.ext <| add_tsub_cancel_right _ _

theorem card_filter_dvd {n d m : ℕ} (hd : 0 < d) (h : m * d ≤ n) :
    #{i ∈ Icc 1 n | d ∣ i ∧ i / d ≤ m} = m := by
  have : {i ∈ Icc 1 n | d ∣ i ∧ i / d ≤ m} = (Icc 1 m).image (· * d) := by
    ext i
    simp only [mem_filter, mem_Icc, mem_image]
    constructor
    · rintro ⟨⟨h1, h2⟩, ⟨c, rfl⟩, h3⟩
      rw [Nat.mul_div_cancel_left _ hd] at h3
      exact ⟨c, ⟨Nat.pos_of_ne_zero (by rintro rfl; simp at h1), h3⟩, mul_comm _ _⟩
    · rintro ⟨c, ⟨h1, h2⟩, rfl⟩
      exact ⟨⟨Nat.mul_pos h1 hd, le_trans (Nat.mul_le_mul_right d h2) h⟩, Dvd.intro_left c rfl,
        by rwa [Nat.mul_div_cancel _ hd]⟩
  rw [this, card_image_of_injective _ (fun a b h => Nat.eq_of_mul_eq_mul_right hd h), Nat.card_Icc]
  simp

include hpos hfin in
theorem sum_apply_eq (n : ℕ) (p : P) [Fintype (Eff deg n)] :
    ∑ f : Eff deg n, f.1 p = ∑ i ∈ Icc 1 n with deg p ∣ i, effCard deg (n - i) := by
  have h1 : ∀ f : Eff deg n, f.1 p =
      ∑ i ∈ Icc 1 n with deg p ∣ i, if i / deg p ≤ f.1 p then 1 else 0 := fun f => by
    rw [← sum_filter, filter_filter, ← card_eq_sum_ones, card_filter_dvd (hpos p)]
    exact (mul_deg_le_wt f.1 p).trans_eq f.2
  rw [sum_congr rfl fun f _ => h1 f, sum_comm]
  refine sum_congr rfl fun i hi => ?_
  obtain ⟨hi1, hi2⟩ := mem_filter.1 hi
  rw [mem_Icc] at hi1
  rw [← sum_filter, ← card_eq_sum_ones, effCard,
    ← Nat.card_congr (effShift (deg := deg) (n := n) p (i / deg p)
      (by rw [Nat.div_mul_cancel hi2]; omega)), Nat.card_eq_fintype_card, Fintype.card_subtype]

include hfin in
theorem pointCount_eq {n i : ℕ} (hi : i ∈ Icc 1 n) :
    pointCount deg i = ∑ p ∈ (finite_deg_le hfin n).toFinset with deg p ∣ i, deg p := by
  rw [mem_Icc] at hi
  have hmaps : ∀ p ∈ {p ∈ (finite_deg_le hfin n).toFinset | deg p ∣ i}, deg p ∈ i.divisors :=
    fun p hp => Nat.mem_divisors.2 ⟨(mem_filter.1 hp).2, by omega⟩
  rw [← sum_fiberwise_of_maps_to hmaps, pointCount]
  refine sum_congr rfl fun d hd => ?_
  have hd' := Nat.mem_divisors.1 hd
  have hdi := Nat.le_of_dvd (by omega) hd'.1
  rw [sum_congr rfl fun p hp => (mem_filter.1 hp).2, sum_const, smul_eq_mul, mul_comm]
  congr 1
  rw [filter_filter, ← Nat.card_eq_finsetCard]
  refine Nat.card_congr (Equiv.subtypeEquivRight fun p => ?_)
  simp only [mem_filter, Set.Finite.mem_toFinset, Set.mem_setOf_eq]
  exact ⟨fun h => ⟨by omega, h ▸ hd'.1, h⟩, fun h => h.2.2⟩

include hpos hfin in
/-- The recursion behind `X Z' = N Z`. -/
theorem mul_effCard (n : ℕ) :
    n * effCard deg n = ∑ x ∈ antidiagonal n, pointCount deg x.1 * effCard deg x.2 := by
  haveI := finite_eff hpos hfin n
  letI := Fintype.ofFinite (Eff deg n)
  set S := (finite_deg_le hfin n).toFinset with hS
  have h1 : ∀ f : Eff deg n, n = ∑ p ∈ S, f.1 p * deg p := fun f => by
    conv_lhs => rw [← f.2]
    refine sum_subset (fun p hp => ?_) fun p _ hp => ?_
    · simpa [hS] using deg_le_of_mem hpos f.2 (Finsupp.mem_support_iff.1 hp)
    · simp [Finsupp.notMem_support_iff.1 hp]
  calc n * effCard deg n = ∑ f : Eff deg n, ∑ p ∈ S, f.1 p * deg p := by
        rw [← sum_congr rfl fun f _ => h1 f, sum_const, effCard, Nat.card_eq_fintype_card,
          card_univ, smul_eq_mul, mul_comm]
    _ = ∑ p ∈ S, ∑ i ∈ Icc 1 n with deg p ∣ i, deg p * effCard deg (n - i) := by
        rw [sum_comm]
        refine sum_congr rfl fun p _ => ?_
        rw [← sum_mul, sum_apply_eq hpos hfin, sum_mul]
        exact sum_congr rfl fun _ _ => mul_comm _ _
    _ = ∑ i ∈ Icc 1 n, pointCount deg i * effCard deg (n - i) := by
        simp_rw [sum_filter]
        rw [sum_comm]
        refine sum_congr rfl fun i hi => ?_
        rw [← sum_filter, ← sum_mul, pointCount_eq hfin hi]
    _ = ∑ i ∈ range n.succ, pointCount deg i * effCard deg (n - i) := by
        refine sum_subset (fun i hi => ?_) fun i hi hi' => ?_
        · rw [mem_Icc] at hi; rw [mem_range]; omega
        · rw [mem_range] at hi; rw [mem_Icc] at hi'
          have : i = 0 := by omega
          simp [this, pointCount]
    _ = _ := (Nat.sum_antidiagonal_eq_sum_range_succ
        (fun i j => pointCount deg i * effCard deg j) n).symm

include hpos hfin in
/-- `X Z' = N Z`, with `N = ∑ pointCount r X ^ r`. -/
theorem X_mul_derivative_zetaSeries :
    X * PowerSeries.derivative (R := ℤ) (zetaSeries deg) =
      PowerSeries.mk (fun r => (pointCount deg r : ℤ)) * zetaSeries deg := by
  refine PowerSeries.ext fun n => ?_
  have := mul_effCard hpos hfin n
  cases n with
  | zero => simp [PowerSeries.coeff_mul, pointCount]
  | succ n =>
    rw [mul_comm X, coeff_succ_mul_X, PowerSeries.coeff_derivative, PowerSeries.coeff_mul]
    simp only [zetaSeries, coeff_mk]
    exact_mod_cast (mul_comm _ _).trans this

/-- The series `1 + X ^ d + X ^ (2 d) + ⋯`. -/
noncomputable def geomSeries (d : ℕ) : ℤ⟦X⟧ := PowerSeries.mk fun n => if d ∣ n then 1 else 0

theorem one_sub_mul_geomSeries {d : ℕ} (hd : 0 < d) : (1 - X ^ d) * geomSeries d = 1 := by
  ext n
  rw [sub_mul, one_mul, map_sub, geomSeries, coeff_mk, PowerSeries.coeff_X_pow_mul', coeff_one]
  by_cases hn : n = 0
  · subst hn; simp [hd.ne']
  by_cases h : d ≤ n
  · simp only [h, if_true, coeff_mk, hn, if_false, Nat.dvd_sub_self_right]
    by_cases h' : d ∣ n
    · simp [h']
    · have : ¬n ≤ d ∨ True := Or.inr trivial
      have h2 : ¬ d ∣ n - d := fun h3 => h' ((Nat.dvd_sub_iff_left h dvd_rfl).1 h3)
      simp_all
  · have h' : ¬d ∣ n := fun h' => h (Nat.le_of_dvd (Nat.pos_of_ne_zero hn) h')
    simp [h, h', hn]

/-- The Euler factor `(1 - X ^ d)⁻¹`. -/
noncomputable def eulerFactor (d : ℕ) : ℤ⟦X⟧ := PowerSeries.invOfUnit (1 - X ^ d) 1

theorem eulerFactor_eq {d : ℕ} (hd : 0 < d) : eulerFactor d = geomSeries d := by
  have h1 : (1 - X ^ d : ℤ⟦X⟧) * eulerFactor d = 1 :=
    PowerSeries.mul_invOfUnit _ _ (by simp [hd.ne'])
  calc eulerFactor d = eulerFactor d * ((1 - X ^ d) * geomSeries d) := by
        rw [one_sub_mul_geomSeries hd, mul_one]
    _ = ((1 - X ^ d) * eulerFactor d) * geomSeries d := by ring
    _ = _ := by rw [h1, one_mul]

include hpos in
theorem coeff_prod_geomSeries [DecidableEq P] {n : ℕ} {s : Finset P} (hs : ∀ p, deg p ≤ n → p ∈ s) :
    PowerSeries.coeff n (∏ p ∈ s, geomSeries (deg p)) = effCard deg n := by
  rw [PowerSeries.coeff_prod]
  simp only [geomSeries, coeff_mk, Finset.prod_ite_zero, Finset.prod_const_one]
  rw [Finset.sum_boole, effCard, ← Nat.card_eq_finsetCard]
  congr 1
  refine Nat.card_congr
    { toFun := fun l => ⟨Finsupp.onFinset l.1.support (fun p => l.1 p / deg p) fun p hp => by
          rw [Finsupp.mem_support_iff]; rintro h; simp [h] at hp, ?_⟩
      invFun := fun f => ⟨Finsupp.onFinset f.1.support (fun p => f.1 p * deg p) fun p hp => by
          rw [Finsupp.mem_support_iff]; rintro h; simp [h] at hp, ?_⟩
      left_inv := fun l => ?_
      right_inv := fun f => ?_ }
  · obtain ⟨l, hl⟩ := l
    obtain ⟨h1, h2⟩ := mem_filter.1 hl
    obtain ⟨h3, h4⟩ := mem_finsuppAntidiag.1 h1
    rw [wt, Finsupp.onFinset_sum _ (by simp)]
    refine Eq.trans ?_ h3
    refine (sum_subset h4 (fun p _ hp => ?_)).trans
      (sum_congr rfl fun p hp => Nat.div_mul_cancel (h2 p hp))
    simp [Finsupp.notMem_support_iff.1 hp]
  · have hsup : f.1.support ⊆ s := fun p hp =>
      hs p (deg_le_of_mem hpos f.2 (Finsupp.mem_support_iff.1 hp))
    refine mem_filter.2 ⟨mem_finsuppAntidiag.2 ⟨?_, ?_⟩, fun p _ => ?_⟩
    · conv_rhs => rw [← f.2]
      exact (sum_subset hsup (fun p _ hp => by simp [Finsupp.notMem_support_iff.1 hp])).symm
    · exact Finsupp.support_onFinset_subset.trans hsup
    · exact Dvd.intro_left _ rfl
  · refine Subtype.ext (Finsupp.ext fun p => ?_)
    obtain ⟨l, hl⟩ := l
    obtain ⟨h1, h2⟩ := mem_filter.1 hl
    obtain ⟨h3, h4⟩ := mem_finsuppAntidiag.1 h1
    simp only [Finsupp.onFinset_apply]
    by_cases hp : p ∈ s
    · exact Nat.div_mul_cancel (h2 p hp)
    · simp [Finsupp.notMem_support_iff.1 fun h => hp (h4 h)]
  · refine Subtype.ext (Finsupp.ext fun p => ?_)
    simp only [Finsupp.onFinset_apply]
    exact Nat.mul_div_cancel _ (hpos p)

end finite

end RiemannRoch
