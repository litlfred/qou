import QOU.BraidsAndKnots.HeckeASEP
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Order
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The exclusion crossing with any number of local states

`QOU.BraidsAndKnots.HeckeASEP` treats the corpus Hecke crossing on two sites with two
states (hole, particle). This file proves the three statements that were only exact
computer-algebra checks there (A1, A6b and A3 of `computations/asep_hecke_probe.py`),
the first two for every number of states.

The local states form a linear order `S`; the higher state is the faster particle. In a
column `(a, b)` the crossing is

* `q` on `(a, a)`;
* for `a < b`: `(a, b) ↦ (q − q⁻¹)(a, b) + q⁻¹ (b, a)`;
* for `a > b`: `(a, b) ↦ q (b, a)`.

## Results

1. `cross₁₂_hecke`, `cross_braid`: the Hecke quadratic, and the braid relation on three
   sites. Both are checked on functions of the states, so `S` may be infinite. The braid
   relation compares two ways of sorting three states, and it holds in each of the
   thirteen possible orders of `(a, b, c)`.
2. `weights_forced`: give the state `k < m` the weight `t k` and trace out the second
   site. The result is a scalar iff `t k = q^{2k} t 0` for every `k < m`. The reason is
   that the rows `a` and `a + 1` of the trace differ by `q t a − q⁻¹ t (a + 1)`.
3. `markov_value`: at the forced weights the scalar `s` satisfies
   `s · [m]_q = q^m · Σ t`, so the normalised Markov parameter is `z_m = q^m / [m]_q`.
   For `m = 2` this is `z_D = q³/(q² + 1)` (`markov_value_two`).
4. `blocking_stationary`: on `n + 1` sites with reflecting ends, the blocking measure
   `∏ₓ q^{2 x ηₓ}` is an eigenvector of every nearest-neighbour crossing with eigenvalue
   `q`. So it is stationary for each step `σᵢ / q`, and for the continuous-time process
   that applies the steps in any order at any rates. This is detailed balance: moving one
   particle one site to the right multiplies the weight by `q²`, which is the hop ratio
   `asepSigma_hop_ratio`.

Everything holds over a commutative ring `K` with `q : Kˣ`. No measured value enters.
-/

namespace QOU.BraidsAndKnots.HeckeASEP

open Finset

variable {K : Type*} [CommRing K]

/-! ## The crossing for a linearly ordered set of states -/

section Crossing

variable {S : Type*} [LinearOrder S]

/-- The matrix entry of the crossing in row `i` and column `j`. -/
def crossEntry (q : Kˣ) (i j : S × S) : K :=
  if i = j then
    (if j.1 = j.2 then (q : K) else if j.1 < j.2 then (q : K) - ((q⁻¹ : Kˣ) : K) else 0)
  else if i = j.swap then (if j.1 < j.2 then ((q⁻¹ : Kˣ) : K) else (q : K))
  else 0

/-- With two states this is the crossing `asepSigma` of `HeckeASEP`. -/
theorem crossEntry_fin_two (q : Kˣ) (i j : Fin 2 × Fin 2) :
    crossEntry q i j = asepSigma q i j := by
  obtain ⟨a, b⟩ := i
  obtain ⟨c, d⟩ := j
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [crossEntry, asepSigma]

/-- The crossing acting on functions of two states: `(cross q f) j = Σᵢ f i · σ i j`. -/
def cross (q : Kˣ) (f : S → S → K) (a b : S) : K :=
  if a = b then (q : K) * f a b
  else if a < b then ((q : K) - ((q⁻¹ : Kˣ) : K)) * f a b + ((q⁻¹ : Kˣ) : K) * f b a
  else (q : K) * f b a

theorem cross_eq_sum [Fintype S] (q : Kˣ) (f : S → S → K) (a b : S) :
    cross q f a b = ∑ i : S × S, f i.1 i.2 * crossEntry q i (a, b) := by
  have h : ∀ i : S × S, f i.1 i.2 * crossEntry q i (a, b)
      = (if i = (a, b) then f a b * crossEntry q (a, b) (a, b) else 0)
        + (if i = (b, a) then (if a = b then 0 else f b a * crossEntry q (b, a) (a, b))
            else 0) := by
    intro i
    by_cases h1 : i = (a, b)
    · subst h1
      by_cases hab : a = b
      · simp [hab]
      · simp [hab]
    · by_cases h2 : i = (b, a)
      · subst h2
        have hab : a ≠ b := fun h => h1 (by rw [h])
        simp [hab, hab.symm]
      · simp [h1, h2, crossEntry]
  simp only [h, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
  rcases lt_trichotomy a b with hab | hab | hab
  · simp [cross, crossEntry, hab, hab.ne, hab.ne']; ring
  · simp [cross, crossEntry, hab]; ring
  · simp [cross, crossEntry, hab.not_gt, hab.ne, hab.ne']; ring

/-- **Conservation.** The constant function is an eigenvector: columns sum to `q`. -/
theorem cross_one (q : Kˣ) (a b : S) : cross q (fun _ _ => (1 : K)) a b = q := by
  unfold cross; split_ifs <;> ring

/-- **Hecke quadratic**, `σ² = (q − q⁻¹) σ + 1`, for any number of states. -/
theorem cross_hecke (q : Kˣ) (f : S → S → K) (a b : S) :
    cross q (cross q f) a b
      = ((q : K) - ((q⁻¹ : Kˣ) : K)) * cross q f a b + f a b := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  rcases lt_trichotomy a b with h | h | h
  · simp only [cross, h, h.ne, h.ne', h.not_gt, if_true, if_false]
    linear_combination f a b * hq
  · subst h
    simp only [cross, if_true]
    linear_combination f a a * hq
  · simp only [cross, h, h.ne, h.ne', h.not_gt, if_true, if_false]
    linear_combination f a b * hq

/-- The crossing of sites 1 and 2 of three. -/
def cross₁₂ (q : Kˣ) (f : S → S → S → K) (a b c : S) : K := cross q (fun x y => f x y c) a b

/-- The crossing of sites 2 and 3 of three. -/
def cross₂₃ (q : Kˣ) (f : S → S → S → K) (a b c : S) : K := cross q (fun y z => f a y z) b c

/-- **The braid relation on three sites**, `σ₁σ₂σ₁ = σ₂σ₁σ₂`, for any number of states. -/
theorem cross_braid (q : Kˣ) (f : S → S → S → K) :
    cross₁₂ q (cross₂₃ q (cross₁₂ q f)) = cross₂₃ q (cross₁₂ q (cross₂₃ q f)) := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  funext a b c
  rcases lt_trichotomy a b with h1 | h1 | h1 <;> rcases lt_trichotomy b c with h2 | h2 | h2 <;>
    rcases lt_trichotomy a c with h3 | h3 | h3 <;>
    first
    | (exfalso; order)
    | (try subst h1
       try subst h2
       try subst h3
       simp only [cross₁₂, cross₂₃, cross, *, lt_irrefl, if_true, if_false, ne_of_lt, ne_of_gt,
        not_lt_of_gt]
       try ring1)

end Crossing

/-! ## The Markov property forces the weights -/

section Weights

/-- The trace of the `m`-state crossing over the second site, with weight `t`. -/
def weightedTrace (q : Kˣ) (m : ℕ) (t : Fin m → K) (a b : Fin m) : K :=
  ∑ c, crossEntry q (a, c) (b, c) * t c

lemma weightedTrace_offDiag (q : Kˣ) {m : ℕ} (t : Fin m → K) {a b : Fin m} (h : a ≠ b) :
    weightedTrace q m t a b = 0 := by
  refine sum_eq_zero fun c _ => ?_
  have h2 : (a, c) ≠ (b, c).swap := by
    rintro h2
    simp only [Prod.swap_prod_mk, Prod.mk.injEq] at h2
    exact h (h2.1.trans h2.2)
  rw [crossEntry, if_neg (by simp [h]), if_neg h2, zero_mul]

lemma weightedTrace_diag (q : Kˣ) {m : ℕ} (t : ℕ → K) (a : Fin m) :
    weightedTrace q m (fun k => t k) a a
      = (q : K) * t a + ((q : K) - ((q⁻¹ : Kˣ) : K)) * ∑ c ∈ Ico ((a : ℕ) + 1) m, t c := by
  have h : ∀ c : Fin m, crossEntry q (a, c) (a, c) * t c
      = (if c = a then (q : K) * t a else 0)
        + if a < c then ((q : K) - ((q⁻¹ : Kˣ) : K)) * t c else 0 := by
    intro c
    rcases lt_trichotomy a c with h | h | h
    · simp [crossEntry, h, h.ne, h.ne']
    · simp [crossEntry, h]
    · simp [crossEntry, h.ne, h.ne', h.not_gt]
  have h2 : ∑ c : Fin m, (if a < c then ((q : K) - ((q⁻¹ : Kˣ) : K)) * t c else 0)
      = ((q : K) - ((q⁻¹ : Kˣ) : K)) * ∑ c ∈ Ico ((a : ℕ) + 1) m, t c := by
    simp only [Fin.lt_def]
    rw [Fin.sum_univ_eq_sum_range
      (fun c => if (a : ℕ) < c then ((q : K) - ((q⁻¹ : Kˣ) : K)) * t c else 0) m,
      ← sum_filter, mul_sum]
    refine sum_congr ?_ fun _ _ => rfl
    ext c
    simp only [mem_filter, mem_range, mem_Ico]
    omega
  simp only [weightedTrace, h, sum_add_distrib, sum_ite_eq', mem_univ, if_true, h2]

/-- At the weights `q^{2k} t₀`, every diagonal entry of the trace is `q^{2m−1} t₀`. -/
lemma diag_value (q : Kˣ) (t₀ : K) (a d : ℕ) :
    (q : K) * ((q : K) ^ (2 * a) * t₀)
      + ((q : K) - ((q⁻¹ : Kˣ) : K)) * ∑ c ∈ Ico (a + 1) (a + 1 + d), (q : K) ^ (2 * c) * t₀
      = (q : K) ^ (2 * (a + d) + 1) * t₀ := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  induction d with
  | zero => simp; ring
  | succ d ih =>
    rw [← add_assoc (a + 1) d 1, sum_Ico_succ_top (by omega), mul_add, ← add_assoc, ih]
    have h1 : 2 * (a + 1 + d) = 2 * (a + d) + 1 + 1 := by ring
    have h2 : 2 * (a + (d + 1)) + 1 = 2 * (a + d) + 1 + 2 := by ring
    rw [h1, h2, pow_succ, pow_add _ _ 2]
    linear_combination (-((q : K) ^ (2 * (a + d) + 1) * t₀)) * hq

/-- **The Markov property forces the weights.** The trace of the `m`-state crossing over
the second site is a scalar iff the state `k` has weight `q^{2k} t₀`. -/
theorem weights_forced (q : Kˣ) (m : ℕ) (t : ℕ → K) :
    (∃ s : K, ∀ a b : Fin m,
        weightedTrace q m (fun k => t k) a b = if a = b then s else 0) ↔
      ∀ k < m, t k = (q : K) ^ (2 * k) * t 0 := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  constructor
  · rintro ⟨s, hs⟩ k
    induction k with
    | zero => simp
    | succ k ih =>
      intro hk
      have ha := hs ⟨k, by omega⟩ ⟨k, by omega⟩
      have hb := hs ⟨k + 1, hk⟩ ⟨k + 1, hk⟩
      rw [if_pos rfl, weightedTrace_diag] at ha hb
      simp only at ha hb
      rw [sum_eq_sum_Ico_succ_bot hk] at ha
      have hstep : t (k + 1) = (q : K) ^ 2 * t k := by
        linear_combination (-(q : K)) * (ha - hb) - t (k + 1) * hq
      rw [hstep, ih (by omega)]
      ring
  · intro h
    refine ⟨(q : K) ^ (2 * m - 1) * t 0, fun a b => ?_⟩
    by_cases hab : a = b
    · subst hab
      obtain ⟨d, hd⟩ : ∃ d, m = a + 1 + d := ⟨m - (a + 1), by omega⟩
      rw [if_pos rfl, weightedTrace_diag, h a a.2,
        sum_congr rfl fun c hc => h c (mem_Ico.1 hc).2]
      have h1 : 2 * m - 1 = 2 * ((a : ℕ) + d) + 1 := by omega
      rw [h1, ← diag_value q (t 0) a d, ← hd]
    · rw [if_neg hab, weightedTrace_offDiag q _ hab]

/-- The balanced quantum integer `[m]_q = Σ_{k<m} q^{2k − (m−1)}`. -/
def qInt (q : Kˣ) (m : ℕ) : K := ∑ k ∈ range m, ((q ^ (2 * (k : ℤ) - ((m : ℤ) - 1)) : Kˣ) : K)

/-- **The Markov parameter is `z_m = q^m / [m]_q`.** If the trace is the scalar `s`, then
`s · [m]_q = q^m · Σ t`, with no division. -/
theorem markov_value (q : Kˣ) {m : ℕ} (hm : 0 < m) (t : ℕ → K) (s : K)
    (hs : ∀ a b : Fin m, weightedTrace q m (fun k => t k) a b = if a = b then s else 0) :
    s * qInt q m = (q : K) ^ m * ∑ k ∈ range m, t k := by
  have ht := (weights_forced q m t).1 ⟨s, hs⟩
  have hval : s = (q : K) ^ (2 * m - 1) * t 0 := by
    have h := hs ⟨m - 1, by omega⟩ ⟨m - 1, by omega⟩
    rw [if_pos rfl, weightedTrace_diag] at h
    simp only [show m - 1 + 1 = m by omega, Ico_self, sum_empty, mul_zero, add_zero] at h
    rw [← h, ht (m - 1) (by omega), ← mul_assoc, ← pow_succ',
      show 2 * (m - 1) + 1 = 2 * m - 1 by omega]
  rw [hval, qInt, mul_sum, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  rw [ht k (mem_range.1 hk)]
  have : q ^ (2 * m - 1) * q ^ (2 * (k : ℤ) - ((m : ℤ) - 1)) = q ^ m * q ^ (2 * k) := by
    rw [← zpow_natCast, ← zpow_natCast, ← zpow_natCast, ← zpow_add, ← zpow_add]
    congr 1
    push_cast [show 1 ≤ 2 * m by omega]
    ring
  have h' := congrArg (Units.val) this
  simp only [Units.val_mul, Units.val_pow_eq_pow_val] at h'
  linear_combination t 0 * h'

/-- For two states the parameter is `z_D = q³/(q² + 1)`, the convention-D value. -/
theorem markov_value_two (q : Kˣ) (t : ℕ → K) (s : K)
    (hs : ∀ a b : Fin 2, weightedTrace q 2 (fun k => t k) a b = if a = b then s else 0) :
    s * ((q : K) ^ 2 + 1) = (q : K) ^ 3 * (t 0 + t 1) := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  have h := markov_value q (by norm_num) t s hs
  simp [qInt, sum_range_succ] at h
  linear_combination (q : K) * h - s * hq

end Weights

/-! ## The blocking measure -/

section Blocking

variable {n : ℕ}

/-- Exchange the contents of sites `i` and `i + 1`. -/
def swapSites (i : Fin n) (η : Fin (n + 1) → Fin 2) : Fin (n + 1) → Fin 2 :=
  η ∘ Equiv.swap i.castSucc i.succ

/-- The crossing `σᵢ` acting on measures on configurations:
`(σᵢ μ)(η) = Σ_ζ σᵢ(η, ζ) μ(ζ)`, where only `ζ = η` and `ζ = swapSites i η` contribute. -/
def stepMeasure (q : Kˣ) (i : Fin n) (μ : (Fin (n + 1) → Fin 2) → K)
    (η : Fin (n + 1) → Fin 2) : K :=
  crossEntry q (η i.castSucc, η i.succ) (η i.castSucc, η i.succ) * μ η
    + if η i.castSucc = η i.succ then 0
      else crossEntry q (η i.castSucc, η i.succ) (η i.succ, η i.castSucc) * μ (swapSites i η)

/-- The blocking measure: a particle at site `x` has weight `q^{2x}`. -/
def blocking (q : Kˣ) (η : Fin (n + 1) → Fin 2) : K :=
  ∏ x : Fin (n + 1), (q : K) ^ (2 * (x : ℕ) * (η x : ℕ))

/-- **Detailed balance.** Moving a particle one site to the right multiplies the blocking
weight by the hop ratio `q²`. -/
theorem blocking_swap (q : Kˣ) (i : Fin n) (η : Fin (n + 1) → Fin 2)
    (h0 : η i.castSucc = 0) (h1 : η i.succ = 1) :
    blocking q η = (q : K) ^ 2 * blocking q (swapSites i η) := by
  have hne : i.castSucc ≠ i.succ := i.castSucc_lt_succ.ne
  have key : ∀ g : Fin (n + 1) → K, ∏ x, g x
      = g i.castSucc * (g i.succ * ∏ x ∈ (univ.erase i.castSucc).erase i.succ, g x) :=
    fun g => by
      rw [mul_prod_erase _ g (mem_erase.2 ⟨hne.symm, mem_univ _⟩),
        mul_prod_erase _ g (mem_univ _)]
  have hrest : ∏ x ∈ (univ.erase i.castSucc).erase i.succ,
        (q : K) ^ (2 * (x : ℕ) * (swapSites i η x : ℕ))
      = ∏ x ∈ (univ.erase i.castSucc).erase i.succ, (q : K) ^ (2 * (x : ℕ) * (η x : ℕ)) := by
    refine prod_congr rfl fun x hx => ?_
    simp only [mem_erase, mem_univ, and_true] at hx
    simp [swapSites, Equiv.swap_apply_of_ne_of_ne hx.2 hx.1]
  unfold blocking
  rw [key, key (fun x : Fin (n + 1) => (q : K) ^ (2 * (x : ℕ) * (swapSites i η x : ℕ))), hrest]
  simp [swapSites, h0, h1]
  ring

lemma swapSites_swapSites (i : Fin n) (η : Fin (n + 1) → Fin 2) :
    swapSites i (swapSites i η) = η := by
  funext x; simp [swapSites]

/-- **The blocking measure is stationary.** Every nearest-neighbour crossing multiplies it
by `q`, so every step `σᵢ / q` of the reflecting chain fixes it. -/
theorem blocking_stationary (q : Kˣ) (i : Fin n) :
    stepMeasure q i (blocking q) = fun η : Fin (n + 1) → Fin 2 => (q : K) * blocking q η := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  funext η
  have h2 : ∀ x : Fin 2, x = 0 ∨ x = 1 := by decide
  rcases h2 (η i.castSucc) with ha | ha <;> rcases h2 (η i.succ) with hb | hb
  · simp [stepMeasure, crossEntry, ha, hb]
  · have h := blocking_swap q i η ha hb
    simp only [stepMeasure, ha, hb]
    simp [crossEntry]
    rw [h]
    linear_combination (-((q : K) * blocking q (swapSites i η))) * hq
  · have h := blocking_swap q i (swapSites i η) (by simpa [swapSites] using hb)
      (by simpa [swapSites] using ha)
    rw [swapSites_swapSites] at h
    simp only [stepMeasure, ha, hb]
    simp [crossEntry]
    rw [h]
    linear_combination ((q : K) * blocking q η) * hq
  · simp [stepMeasure, crossEntry, ha, hb]

end Blocking

end QOU.BraidsAndKnots.HeckeASEP
