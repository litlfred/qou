import QOU.Observations.Conjectures

/-!
# Every real power series is the expansion of a surreal number at `ε = 1/ω`

For every sequence `a : ℕ → ℝ`, convergent or not, there is a surreal number `x` with
`(x - ∑_{k ≤ N} a_k ε^k) ω^N` infinitesimal for every `N`. Among these numbers one is born before
all others: it is the number Conway writes `∑ a_k ω^{-k}`. The expansion does not determine the
number, because a number smaller than all powers of `ε` can be added.

The theorems are stated for a field `K` of surreal numbers in which two sequences, the first below
the second, have a simplest number between them (`CountableCuts K`). Conway's surreal numbers have
this property: `countableCutsConway`, in
`QOU/Transcendental/Observations/SurrealCountableCuts.lean`.

* `IsExpansion a x`: the condition above;
* `isExpansion_iff_between`: the numbers with a given expansion fill the gap between two sequences;
* `exists_simplest_expansion`: existence, with the simplest solution;
* `exists_pos_lt_all_pow`: a positive number below every power of `ε`;
* `not_unique_expansion`: the expansion does not determine the number;
* `surreal_power_series`: these statements together;
* `hahnSubstrate_surreal`: the class `HahnSubstrate` holds for every transcendental power series
  with constant term `0` and linear term `1`;
* `hahnSubstrate_logSeries`: an example, `-log (1 - X)`.

-- Ref: [conway1976] Ch. 3 (the normal form); [gonshor1986] Ch. 5; [ehrlich2012] §4.
-/

set_option autoImplicit false

open MathlibExt

universe u

namespace QOU.AppendixSurreals

section Expansion

variable {K : Type u} [SurrealBase K]

/-- The partial sum `∑_{k ≤ N} a_k ε^k`. -/
noncomputable def partialSum (K : Type u) [SurrealBase K] (a : ℕ → ℝ) (N : ℕ) : K :=
  ∑ k ∈ Finset.range (N + 1), SurrealField.ofReal (K := K) (a k) * (epsilonSurreal K) ^ k

/-- `x` has the expansion `∑ a_k ε^k`: the error of the `N`-th partial sum is infinitesimal
compared with `ε^N`, for every `N`. -/
def IsExpansion (a : ℕ → ℝ) (x : K) : Prop :=
  ∀ N : ℕ, SurrealField.IsInfinitesimal ((x - partialSum K a N) * (omegaSurreal K) ^ N)

/-- The powers of `ε` and `ω` are inverse to each other. -/
theorem eps_pow_mul_omega_pow (N : ℕ) : (epsilonSurreal K) ^ N * (omegaSurreal K) ^ N = 1 := by
  rw [← _root_.mul_pow, epsilonSurreal_mul_omegaSurreal, _root_.one_pow]

/-- `r ε` lies strictly between `-1` and `1` for every real `r`. -/
theorem abs_ofReal_mul_eps_lt_one (r : ℝ) :
    |SurrealField.ofReal (K := K) r * epsilonSurreal K| < 1 := by
  have h := ((epsilonSurreal_isInfinitesimal K).mul_finite (ofReal_isFinite (K := K) r)) 1 one_pos
  rwa [map_one, _root_.mul_comm] at h

/-- The step `r ε^(N+1)` is smaller than `ε^N`. -/
theorem abs_ofReal_mul_eps_pow_succ_lt (r : ℝ) (N : ℕ) :
    |SurrealField.ofReal (K := K) r * (epsilonSurreal K) ^ (N + 1)| < (epsilonSurreal K) ^ N := by
  have hp : (0 : K) < (epsilonSurreal K) ^ N := pow_pos (epsilonSurreal_pos K) N
  have h := mul_lt_mul_of_pos_right (abs_ofReal_mul_eps_lt_one (K := K) r) hp
  rwa [_root_.one_mul, ← abs_of_pos hp, ← abs_mul, abs_of_pos hp, _root_.mul_assoc, ← pow_succ'] at h

/-- The lower (`s = -1`) and upper (`s = 1`) bounds `∑_{k ≤ N} a_k ε^k + s ε^N`. -/
noncomputable def bound (K : Type u) [SurrealBase K] (s : ℝ) (a : ℕ → ℝ) (N : ℕ) : K :=
  partialSum K a N + SurrealField.ofReal (K := K) s * (epsilonSurreal K) ^ N

theorem bound_succ_sub (s : ℝ) (a : ℕ → ℝ) (N : ℕ) :
    bound K s a (N + 1) - bound K s a N =
      SurrealField.ofReal (K := K) (a (N + 1) + s) * (epsilonSurreal K) ^ (N + 1) -
        SurrealField.ofReal (K := K) s * (epsilonSurreal K) ^ N := by
  simp only [bound, partialSum, Finset.sum_range_succ _ (N + 1), map_add]
  ring

/-- The lower bounds increase. -/
theorem lower_strictMono (a : ℕ → ℝ) : StrictMono (bound K (-1) a) :=
  strictMono_nat_of_lt_succ fun N => by
    have h := (abs_lt.1 (abs_ofReal_mul_eps_pow_succ_lt (K := K) (a (N + 1) + -1) N)).1
    have e := bound_succ_sub (K := K) (-1) a N
    simp only [map_neg, map_one] at e h ⊢
    linarith

/-- The upper bounds decrease. -/
theorem upper_strictAnti (a : ℕ → ℝ) : StrictAnti (bound K 1 a) :=
  strictAnti_nat_of_succ_lt fun N => by
    have h := (abs_lt.1 (abs_ofReal_mul_eps_pow_succ_lt (K := K) (a (N + 1) + 1) N)).2
    have e := bound_succ_sub (K := K) 1 a N
    simp only [map_one] at e h ⊢
    linarith

/-- Every lower bound is below every upper bound. -/
theorem lower_lt_upper (a : ℕ → ℝ) (m n : ℕ) : bound K (-1) a m < bound K 1 a n := by
  have h : bound K (-1) a (max m n) < bound K 1 a (max m n) := by
    have := pow_pos (epsilonSurreal_pos K) (max m n)
    simp only [bound, map_neg, map_one]
    linarith
  exact ((lower_strictMono a).monotone (le_max_left m n)).trans_lt
    (h.trans_le ((upper_strictAnti a).antitone (le_max_right m n)))

/-- **A number has the expansion `∑ a_k ε^k` exactly when it lies between all the bounds.** -/
theorem isExpansion_iff_between (a : ℕ → ℝ) (x : K) :
    IsExpansion a x ↔ (∀ N, bound K (-1) a N < x) ∧ ∀ N, x < bound K 1 a N := by
  constructor
  · intro h
    have key : ∀ N, |x - partialSum K a N| < (epsilonSurreal K) ^ N := fun N => by
      have hp := pow_pos (epsilonSurreal_pos K) N
      have h1 := h N 1 one_pos
      rw [map_one] at h1
      have h2 := mul_lt_mul_of_pos_right h1 hp
      rwa [_root_.one_mul, ← abs_of_pos hp, ← abs_mul, abs_of_pos hp, _root_.mul_assoc,
        _root_.mul_comm (omegaSurreal K ^ N), eps_pow_mul_omega_pow, _root_.mul_one] at h2
    refine ⟨fun N => ?_, fun N => ?_⟩ <;> have := abs_lt.1 (key N) <;>
      simp only [bound, map_neg, map_one] <;> linarith [this.1, this.2]
  · rintro ⟨h1, h2⟩ N r hr
    have hω : (0 : K) < (omegaSurreal K) ^ N := pow_pos (omegaSurreal_pos K) N
    have hε : (0 : K) < (epsilonSurreal K) ^ N := pow_pos (epsilonSurreal_pos K) N
    -- the error is at most `(|a_{N+1}| + 1) ε^{N+1}`, which is below `r ε^N`
    have l := h1 (N + 1)
    have u := h2 (N + 1)
    simp only [bound, partialSum, Finset.sum_range_succ _ (N + 1), map_neg, map_one] at l u
    have hS : partialSum K a N =
        ∑ k ∈ Finset.range (N + 1), SurrealField.ofReal (K := K) (a k) * (epsilonSurreal K) ^ k := rfl
    rw [← hS] at l u
    have hle : ∀ t : ℝ, SurrealField.ofReal (K := K) t * epsilonSurreal K < SurrealField.ofReal (K := K) r :=
      fun t => (le_abs_self _).trans_lt (by
        rw [_root_.mul_comm]
        exact ((epsilonSurreal_isInfinitesimal K).mul_finite (ofReal_isFinite (K := K) t)) r hr)
    have hup := mul_lt_mul_of_pos_right (hle (a (N + 1) + 1)) hε
    have hlo := mul_lt_mul_of_pos_right (hle (-a (N + 1) + 1)) hε
    simp only [map_add, map_neg, map_one] at hup hlo
    have hpow : (epsilonSurreal K) ^ (N + 1) = epsilonSurreal K * (epsilonSurreal K) ^ N :=
      pow_succ' _ _
    rw [hpow] at l u
    have habs : |x - partialSum K a N| < SurrealField.ofReal (K := K) r * (epsilonSurreal K) ^ N := by
      rw [abs_lt]; constructor <;> nlinarith [l, u, hup, hlo]
    have := mul_lt_mul_of_pos_right habs hω
    rwa [_root_.mul_assoc, eps_pow_mul_omega_pow, _root_.mul_one, ← abs_of_pos hω,
      ← abs_mul] at this

/-- A number below all powers of `ε` can be added to an expansion. -/
theorem IsExpansion.add_flat {a : ℕ → ℝ} {x y : K} (hx : IsExpansion a x)
    (hy : ∀ N, |y| < (epsilonSurreal K) ^ N) : IsExpansion a (x + y) := by
  intro N
  have hω : (0 : K) < (omegaSurreal K) ^ N := pow_pos (omegaSurreal_pos K) N
  have h2 : SurrealField.IsInfinitesimal (y * (omegaSurreal K) ^ N) := by
    intro r hr
    have h1 := mul_lt_mul_of_pos_right (hy (N + 1)) hω
    rw [pow_succ', _root_.mul_assoc, eps_pow_mul_omega_pow, _root_.mul_one] at h1
    rw [abs_mul, abs_of_pos hω]
    exact h1.trans ((le_abs_self _).trans_lt (epsilonSurreal_isInfinitesimal K r hr))
  have := (hx N).add h2
  rwa [← _root_.add_mul, show x - partialSum K a N + y = x + y - partialSum K a N by ring] at this

end Expansion

section Cuts

/-- **Countable cuts**: between two sequences, the first below the second, there is a number that is
born before every other number between them. -/
class CountableCuts (K : Type u) [SurrealField K] : Prop where
  /-- The simplest number of the gap. -/
  exists_simplest : ∀ L R : ℕ → K, (∀ m n, L m < R n) → ∃ x : K, (∀ m, L m < x) ∧ (∀ n, x < R n) ∧
    ∀ z : K, (∀ m, L m < z) → (∀ n, z < R n) → z ≠ x →
      BirthdayField.birthday x < BirthdayField.birthday z

variable {K : Type u} [SurrealField K] [CountableCuts K]

/-- **There is a positive number below every power of `ε`**, for example `ω^{-ω}`. -/
theorem exists_pos_lt_all_pow : ∃ y : K, 0 < y ∧ ∀ N : ℕ, y < (epsilonSurreal K) ^ N := by
  obtain ⟨y, h1, h2, -⟩ := CountableCuts.exists_simplest (fun _ => (0 : K))
    (fun N => (epsilonSurreal K) ^ N) fun _ N => pow_pos (epsilonSurreal_pos K) N
  exact ⟨y, h1 0, h2⟩

/-- **Every real power series is the expansion of a number at `ε`, and among the numbers with this
expansion one is born before all the others.** No convergence is assumed. -/
theorem exists_simplest_expansion (a : ℕ → ℝ) :
    ∃ x : K, IsExpansion a x ∧ ∀ z : K, IsExpansion a z → z ≠ x →
      BirthdayField.birthday x < BirthdayField.birthday z := by
  obtain ⟨x, h1, h2, h3⟩ := CountableCuts.exists_simplest (bound K (-1) a) (bound K 1 a)
    (lower_lt_upper a)
  refine ⟨x, (isExpansion_iff_between a x).2 ⟨h1, h2⟩, fun z hz hne => ?_⟩
  obtain ⟨h4, h5⟩ := (isExpansion_iff_between a z).1 hz
  exact h3 z h4 h5 hne

/-- **The expansion does not determine the number.** -/
theorem not_unique_expansion (a : ℕ → ℝ) :
    ∃ x z : K, x ≠ z ∧ IsExpansion a x ∧ IsExpansion a z := by
  obtain ⟨x, hx, -⟩ := exists_simplest_expansion (K := K) a
  obtain ⟨y, hy, hy'⟩ := exists_pos_lt_all_pow (K := K)
  exact ⟨x, x + y, by simpa using hy.ne', hx, hx.add_flat fun N => by
    rw [abs_of_pos hy]; exact hy' N⟩

/-- **`prop:surreal-power-series`.** Let `a` be any sequence of real numbers.

1. There is a number `x` with the expansion `∑ a_k ε^k`, and it is born before every other
   number with this expansion.
2. The numbers with this expansion are those between the bounds `∑_{k ≤ N} a_k ε^k ± ε^N`.
3. If `|y| < ε^N` for every `N`, then `x + y` has the same expansion as `x`, and there is such a
   number `y > 0`. -/
theorem surreal_power_series (a : ℕ → ℝ) :
    (∃ x : K, IsExpansion a x ∧ ∀ z : K, IsExpansion a z → z ≠ x →
      BirthdayField.birthday x < BirthdayField.birthday z) ∧
    (∀ x : K, IsExpansion a x ↔
      (∀ N, bound K (-1) a N < x) ∧ ∀ N, x < bound K 1 a N) ∧
    (∀ x y : K, IsExpansion a x → (∀ N, |y| < (epsilonSurreal K) ^ N) →
      IsExpansion a (x + y)) ∧
    ∃ y : K, 0 < y ∧ ∀ N : ℕ, |y| < (epsilonSurreal K) ^ N :=
  ⟨exists_simplest_expansion a, isExpansion_iff_between a, fun _ _ hx hy => hx.add_flat hy,
    exists_pos_lt_all_pow.imp fun _ h => ⟨h.1, fun N => by rw [abs_of_pos h.1]; exact h.2 N⟩⟩

/-- **`HahnSubstrate` holds** for every transcendental power series with constant term `0` and
linear term `1`. The function is constant because the class only evaluates it at `1 + ε`. -/
theorem hahnSubstrate_surreal (f : PowerSeries ℚ) (h0 : PowerSeries.constantCoeff f = 0)
    (h1 : PowerSeries.coeff 1 f = 1)
    (hf : MathlibExt.CategoricalPolyJets.IsTranscendentalFormalJet f) :
    ∃ x : K, HahnSubstrate K f fun _ => x := by
  obtain ⟨x, hx, -⟩ := exists_simplest_expansion (K := K) fun k => ((PowerSeries.coeff k f : ℚ) : ℝ)
  exact ⟨x, h0, h1, hf, hx⟩

/-- **The series `-log (1 - X)` at `X = ε`** gives an instance of `HahnSubstrate`. -/
theorem hahnSubstrate_logSeries : ∃ x : K,
    HahnSubstrate K MathlibExt.CategoricalPolyJets.logSeries fun _ => x :=
  hahnSubstrate_surreal _
    (by simp [CategoricalPolyJets.logSeries, ← PowerSeries.coeff_zero_eq_constantCoeff_apply])
    (by simp [CategoricalPolyJets.logSeries]) CategoricalPolyJets.logSeries_transcendental

end Cuts

end QOU.AppendixSurreals
