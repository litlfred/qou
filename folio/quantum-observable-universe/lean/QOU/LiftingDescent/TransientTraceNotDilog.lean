import QOU.LiftingDescent.JetLevelTrace
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

/-!
# The transient trace is not a quantum dilogarithm

The transient trace of a cycle at a blow-up centre is additive in the cycle. A quantum dilogarithm
of a coordinate in `(0, 1]` is positive, and it is strictly increasing in the coordinate. These two
facts do not fit together:

* no additive function of the cycle takes positive values at both `ϱ` and `-ϱ`
  (`additive_not_pos`), whatever the coordinates are;
* on a jet level two centres of the same rank have the same transient trace
  (`trTrans_eq_of_rank_eq`), while two different coordinates have different dilogarithms.

Two functions are called the quantum dilogarithm, and both are covered.

* The series `∑_{n ≥ 1} (-1)^{n+1} c n · z^n` with `c n = 1/(n [n]_q)`. Only `c 1 = 1`, `0 ≤ c n`
  and `(n+1) c (n+1) ≤ n c n` are used (`IsDilogCoeff`). This holds for every increasing
  `q`-integer (`isDilogCoeff_of_monotone`), so for both usual conventions (`qInteger_mono`).
* The product `∏_{k ≥ 1} (1 - p^k z)⁻¹` with `p = q⁻¹` (`IsPhiProd`).

The base is an ordered commutative ring `K`; no completeness is assumed. A value of the infinite
series or product is any element that the partial ones approach (`Approaches`).
-/

set_option autoImplicit false

namespace QOU.Torsion.TransientTraceNotDilog

open Finset QOU.Torsion.JetLevelTrace

/-! ## The algebraic half -/

/-- An additive function that is constant on cycles is zero. -/
theorem additive_const_eq_zero {M R : Type*} [AddGroup M] [AddGroup R] (f : M →+ R) (c : R)
    (h : ∀ x, f x = c) : c = 0 := by rw [← h 0, map_zero]

/-- An additive function of the cycle is not positive at both `ϱ` and `-ϱ`. -/
theorem additive_not_pos {M K : Type*} [AddGroup M] [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (f : M →+ K) (x : M) {u v : K} (hu : 0 < u) (hv : 0 < v) :
    ¬ (f x = u ∧ f (-x) = v) := by
  rintro ⟨h1, h2⟩
  rw [map_neg, h1] at h2
  linarith

section Jet

variable {R A ι : Type*} [CommRing R] [CommRing A] [Algebra R A] [Module.Free R A]
  [Module.Finite R A] [Fintype ι] [DecidableEq ι] {d : ι → ℕ}

/-- On a jet level, centres of the same rank have the same transient trace, for every cycle. -/
theorem trTrans_eq_of_rank_eq (x : Jet A d) {i j : ι} (h : d i = d j) :
    trTrans (R := R) x i = trTrans (R := R) x j := by
  rw [trTrans_eq, trTrans_eq, h]

/-- The transient trace on a jet level, as an additive function of the cycle. -/
noncomputable def trTransHom (i : ι) : Jet A d →+ R where
  toFun x := trTrans (R := R) x i
  map_zero' := by
    rw [trTrans_eq, trDesc_eq, Prod.fst_zero, LinearMap.mulLeft_zero_eq_zero, map_zero, mul_zero]
  map_add' x y := by
    have h : LinearMap.mulLeft R (x.1 + y.1) = LinearMap.mulLeft R x.1 + LinearMap.mulLeft R y.1 :=
      LinearMap.ext fun a => add_mul _ _ _
    simp only [trTrans_eq, trDesc_eq, Prod.fst_add, h, map_add, mul_add]

end Jet

/-! ## The two dilogarithms are positive and strictly increasing -/

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The sequence `s` approaches `v`. The factor `2` replaces a division; over an ordered field this
is the usual limit. -/
def Approaches (s : ℕ → K) (v : K) : Prop := ∀ ε : K, 0 < ε → ∃ N, ∀ n ≥ N, 2 * |s n - v| < ε

/-- A gap that all late terms respect passes to the limits, up to strictness. -/
theorem Approaches.lt_of_gap {s t : ℕ → K} {u v m : K} (hs : Approaches s u) (ht : Approaches t v)
    (hm : 0 < m) (h : ∃ N, ∀ n ≥ N, s n + m ≤ t n) : u < v := by
  obtain ⟨N₁, h₁⟩ := hs m hm
  obtain ⟨N₂, h₂⟩ := ht m hm
  obtain ⟨N₃, h₃⟩ := h
  have a := h₁ (max N₁ (max N₂ N₃)) (le_max_left _ _)
  have b := h₂ (max N₁ (max N₂ N₃)) ((le_max_left _ _).trans (le_max_right _ _))
  have c := h₃ (max N₁ (max N₂ N₃)) ((le_max_right _ _).trans (le_max_right _ _))
  have a' := neg_abs_le (s (max N₁ (max N₂ N₃)) - u)
  have b' := le_abs_self (t (max N₁ (max N₂ N₃)) - v)
  linarith

/-- The coefficients `1/(n [n]_q)`, through the properties that are used. -/
structure IsDilogCoeff (c : ℕ → K) : Prop where
  one : c 1 = 1
  nonneg : ∀ n, 0 ≤ c n
  step : ∀ n : ℕ, 1 ≤ n → ((n : K) + 1) * c (n + 1) ≤ n * c n

/-- `c n = 1/(n a n)` for an increasing sequence `a` with `a 1 = 1`. -/
theorem isDilogCoeff_of_monotone {a c : ℕ → K} (ha : ∀ n : ℕ, 1 ≤ n → a n ≤ a (n + 1))
    (h1 : a 1 = 1) (h0 : c 0 = 0) (hc : ∀ n : ℕ, 1 ≤ n → (n : K) * a n * c n = 1) :
    IsDilogCoeff c := by
  have hp : ∀ n : ℕ, 1 ≤ n → 1 ≤ a n := fun n hn => by
    induction n, hn using Nat.le_induction with
    | base => exact h1.ge
    | succ n hn ih => exact ih.trans (ha n hn)
  have hpos : ∀ n : ℕ, 1 ≤ n → 0 < c n := fun n hn => by
    have h2 : (0 : K) < n * a n :=
      mul_pos (Nat.cast_pos.mpr hn) (zero_lt_one.trans_le (hp n hn))
    exact pos_of_mul_pos_right (by rw [hc n hn]; exact one_pos) h2.le
  refine ⟨by simpa [h1] using hc 1 le_rfl, fun n => ?_, fun n hn => ?_⟩
  · rcases Nat.eq_zero_or_pos n with rfl | h
    · exact h0.ge
    · exact (hpos n h).le
  · have e1 := hc n hn
    have e2 := hc (n + 1) (by omega)
    push_cast at e2
    have hx : 0 < ((n : K) + 1) * c (n + 1) :=
      mul_pos (by positivity) (hpos _ (by omega))
    have hy : 0 < (n : K) * c n := mul_pos (Nat.cast_pos.mpr hn) (hpos n hn)
    have hle := mul_le_mul_of_nonneg_left (ha n hn) (mul_pos hx hy).le
    linear_combination hle + (n : K) * c n * e2 - ((n : K) + 1) * c (n + 1) * e1

/-- The `q`-integers increase when `1 ≤ q` and `0 ≤ p`. Here `a (n+1) = q · a n + p^n` is the rule
`[n+1] = q [n] + p^n`: `p = 1` gives `(q^n - 1)/(q - 1)`, and `p = q⁻¹` gives the symmetric
`q`-integer `(q^n - q⁻ⁿ)/(q - q⁻¹)`. -/
theorem qInteger_mono {q p : K} (hq : 1 ≤ q) (hp : 0 ≤ p) {a : ℕ → K} (h0 : a 0 = 0)
    (h : ∀ n, a (n + 1) = q * a n + p ^ n) (n : ℕ) : 0 ≤ a n ∧ a n ≤ a (n + 1) := by
  have hn : 0 ≤ a n := by
    induction n with
    | zero => exact h0.ge
    | succ n ih =>
      rw [h]; exact add_nonneg (mul_nonneg (zero_le_one.trans hq) ih) (pow_nonneg hp n)
  refine ⟨hn, ?_⟩
  have := mul_le_mul_of_nonneg_right hq hn
  rw [h]; linarith [pow_nonneg hp n]

/-- The partial sum `∑_{n=1}^{N} (-1)^{n+1} c n z^n`. -/
def partialSum (c : ℕ → K) (z : K) (N : ℕ) : K :=
  ∑ n ∈ range N, (-1) ^ n * (c (n + 1) * z ^ (n + 1))

/-- `n (z^{n+1} - w^{n+1}) ≤ (n+1) (z^n - w^n)` for `0 ≤ w ≤ z ≤ 1`. -/
theorem pow_sub_step {w z : K} (hw : 0 ≤ w) (hwz : w ≤ z) (hz : z ≤ 1) (n : ℕ) :
    (n : K) * (z ^ (n + 1) - w ^ (n + 1)) ≤ ((n : K) + 1) * (z ^ n - w ^ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hw1 : w ≤ 1 := hwz.trans hz
    have hd : 0 ≤ z ^ (n + 1) - w ^ (n + 1) := sub_nonneg.mpr (pow_le_pow_left₀ hw hwz _)
    have h1 := mul_le_mul_of_nonneg_left ih (mul_nonneg (hw.trans hwz) hw)
    have h2 : 0 ≤ (z ^ (n + 1) - w ^ (n + 1))
        * ((n : K) * ((1 - z) * (1 - w)) + ((1 - z) + (1 - w))) :=
      mul_nonneg hd (add_nonneg (mul_nonneg (Nat.cast_nonneg _)
        (mul_nonneg (sub_nonneg.mpr hz) (sub_nonneg.mpr hw1)))
        (add_nonneg (sub_nonneg.mpr hz) (sub_nonneg.mpr hw1)))
    push_cast
    linear_combination h1 + h2

/-- An alternating sum of a decreasing non-negative sequence lies between `0` and its first term. -/
theorem alternating_bounds (N : ℕ) : ∀ t : ℕ → K, (∀ n, 0 ≤ t n) → (∀ n, t (n + 1) ≤ t n) →
    0 ≤ ∑ n ∈ range N, (-1) ^ n * t n ∧ ∑ n ∈ range N, (-1) ^ n * t n ≤ t 0 := by
  induction N with
  | zero => intro t h0 _; simpa using h0 0
  | succ N ih =>
    intro t h0 h1
    obtain ⟨a, b⟩ := ih (fun n => t (n + 1)) (fun n => h0 _) (fun n => h1 _)
    have e : ∑ n ∈ range (N + 1), (-1) ^ n * t n
        = t 0 - ∑ n ∈ range N, (-1) ^ n * t (n + 1) := by
      rw [sum_range_succ', sub_eq_neg_add, ← sum_neg_distrib, pow_zero, one_mul]
      exact congrArg (· + t 0) (sum_congr rfl fun n _ => by ring)
    rw [e]
    exact ⟨by linarith [h1 0], by linarith⟩

/-- The partial sums at two coordinates differ by at least `(z - w)(1 - c 2 (z + w))`. -/
theorem partialSum_gap {c : ℕ → K} (hc : IsDilogCoeff c) {w z : K} (hw : 0 ≤ w) (hwz : w ≤ z)
    (hz : z ≤ 1) (N : ℕ) :
    partialSum c w (N + 2) + (z - w) * (1 - c 2 * (z + w)) ≤ partialSum c z (N + 2) := by
  set t : ℕ → K := fun n => c (n + 1) * (z ^ (n + 1) - w ^ (n + 1)) with ht
  have h0 : ∀ n, 0 ≤ t n := fun n =>
    mul_nonneg (hc.nonneg _) (sub_nonneg.mpr (pow_le_pow_left₀ hw hwz _))
  have h1 : ∀ n, t (n + 1) ≤ t n := fun n => by
    have a := mul_le_mul_of_nonneg_left (pow_sub_step hw hwz hz (n + 1))
      (mul_nonneg (by positivity : (0 : K) ≤ (n : K) + 1 + 1) (hc.nonneg (n + 2)))
    have b := mul_le_mul_of_nonneg_right (hc.step (n + 1) (by omega))
      (mul_nonneg (by positivity : (0 : K) ≤ (n : K) + 1 + 1)
        (sub_nonneg.mpr (pow_le_pow_left₀ hw hwz (n + 1))))
    push_cast at a b
    have hp : (0 : K) < ((n : K) + 1) * ((n : K) + 1 + 1) := by positivity
    refine le_of_mul_le_mul_left ?_ hp
    simp only [ht]
    linear_combination a + b
  have e : partialSum c z (N + 2) - partialSum c w (N + 2)
      = t 0 - t 1 + ∑ n ∈ range N, (-1) ^ n * t (n + 2) := by
    rw [partialSum, partialSum, ← sum_sub_distrib, sum_congr rfl fun n _ =>
      show _ = (-1 : K) ^ n * t n by simp only [ht]; ring, sum_range_succ', sum_range_succ']
    rw [sum_congr rfl fun n _ => show (-1 : K) ^ (n + 1 + 1) * t (n + 1 + 1)
      = (-1) ^ n * t (n + 2) by ring]
    ring
  have hs := (alternating_bounds N (fun n => t (n + 2)) (fun n => h0 _) (fun n => h1 _)).1
  have ht0 : t 0 = z - w := by simp [ht, hc.one]
  have ht1 : t 1 = c 2 * (z ^ 2 - w ^ 2) := rfl
  rw [ht0, ht1] at e
  linear_combination hs - e

/-- **The series is strictly increasing on `[0, 1]`.** -/
theorem series_strictMono {c : ℕ → K} (hc : IsDilogCoeff c) {w z u v : K} (hw : 0 ≤ w)
    (hwz : w < z) (hz : z ≤ 1) (hu : Approaches (partialSum c w) u)
    (hv : Approaches (partialSum c z) v) : u < v := by
  have h2 : 2 * c 2 ≤ 1 := by
    have := hc.step 1 le_rfl
    rw [hc.one] at this; push_cast at this; linarith
  have hg : 0 < 1 - c 2 * (z + w) := by
    rcases (hc.nonneg 2).eq_or_lt with h | h
    · rw [← h]; simp
    · have := mul_lt_mul_of_pos_left (show z + w < 2 by linarith) h
      linarith
  refine hu.lt_of_gap hv (mul_pos (sub_pos.mpr hwz) hg) ⟨2, fun n hn => ?_⟩
  obtain ⟨N, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact partialSum_gap hc hw hwz.le hz N

/-- **The series is positive on `(0, 1]`.** -/
theorem series_pos {c : ℕ → K} (hc : IsDilogCoeff c) {z v : K} (h0 : 0 < z) (hz : z ≤ 1)
    (hv : Approaches (partialSum c z) v) : 0 < v := by
  refine series_strictMono hc le_rfl h0 hz (fun ε hε => ⟨0, fun n _ => ?_⟩) hv
  simpa [partialSum] using hε

/-- `P n` is the partial product `∏_{k=1}^{n} (1 - p^k z)⁻¹`, given without division. -/
structure IsPhiProd (p z : K) (P : ℕ → K) : Prop where
  zero : P 0 = 1
  succ : ∀ n, P (n + 1) * (1 - p ^ (n + 1) * z) = P n

section Product

variable {p : K} (hp0 : 0 < p) (hp1 : p < 1)
include hp0 hp1

theorem factor_pos {z : K} (h0 : 0 ≤ z) (hz : z ≤ 1) (n : ℕ) :
    0 < 1 - p ^ (n + 1) * z ∧ 1 - p ^ (n + 1) * z ≤ 1 := by
  have h1 : p ^ (n + 1) < 1 := pow_lt_one₀ hp0.le hp1 (Nat.succ_ne_zero n)
  have h2 := mul_le_mul_of_nonneg_left hz (pow_nonneg hp0.le (n + 1))
  have h3 := mul_nonneg (pow_nonneg hp0.le (n + 1)) h0
  constructor <;> linarith

theorem one_le_prod {z : K} (h0 : 0 ≤ z) (hz : z ≤ 1) {P : ℕ → K} (hP : IsPhiProd p z P) (n : ℕ) :
    1 ≤ P n := by
  induction n with
  | zero => exact hP.zero.ge
  | succ n ih =>
    obtain ⟨a, b⟩ := factor_pos hp0 hp1 h0 hz n
    have h := hP.succ n
    have hpos : 0 < P (n + 1) := pos_of_mul_pos_left (by rw [h]; linarith) a.le
    have := mul_le_mul_of_nonneg_left b hpos.le
    linarith

theorem prod_gap {w z : K} (hw : 0 ≤ w) (hwz : w ≤ z) (hz : z ≤ 1) {P Q : ℕ → K}
    (hP : IsPhiProd p w P) (hQ : IsPhiProd p z Q) (n : ℕ) :
    P (n + 1) + p * (z - w) ≤ Q (n + 1) := by
  have key : ∀ n, P (n + 1) * (1 - p * w) ≤ Q (n + 1) * (1 - p * z) := fun n => by
    induction n with
    | zero =>
      have a := hP.succ 0; have b := hQ.succ 0
      rw [hP.zero] at a; rw [hQ.zero] at b
      simp only [zero_add, pow_one] at a b ⊢
      rw [a, b]
    | succ n ih =>
      obtain ⟨a, _⟩ := factor_pos hp0 hp1 hw (hwz.trans hz) (n + 1)
      have hq := one_le_prod hp0 hp1 (hw.trans hwz) hz hQ (n + 2)
      have hf := (factor_pos hp0 hp1 (hw.trans hwz) hz 0).1
      simp only [zero_add, pow_one] at hf
      have e1 := hP.succ (n + 1); have e2 := hQ.succ (n + 1)
      have h1 := mul_le_mul_of_nonneg_left hwz (pow_nonneg hp0.le (n + 1 + 1))
      have h2 := mul_le_mul_of_nonneg_left h1
        (mul_nonneg (zero_le_one.trans hq) hf.le)
      refine le_of_mul_le_mul_right ?_ a
      linear_combination ih + h2 + (1 - p * w) * e1 - (1 - p * z) * e2
  have h1 := one_le_prod hp0 hp1 hw (hwz.trans hz) hP (n + 1)
  have hf := factor_pos hp0 hp1 (hw.trans hwz) hz 0
  simp only [zero_add, pow_one] at hf
  have hd : 0 ≤ p * (z - w) := mul_nonneg hp0.le (sub_nonneg.mpr hwz)
  have h2 : p * (z - w) ≤ (Q (n + 1) - P (n + 1)) * (1 - p * z) := by
    have := mul_le_mul_of_nonneg_right h1 hd
    linear_combination key n + this
  have h3 : 0 ≤ Q (n + 1) - P (n + 1) := nonneg_of_mul_nonneg_left (hd.trans h2) hf.1
  have h4 := mul_le_mul_of_nonneg_left hf.2 h3
  linarith

/-- **The product is strictly increasing on `[0, 1]`.** -/
theorem prod_strictMono {w z u v : K} (hw : 0 ≤ w) (hwz : w < z) (hz : z ≤ 1) {P Q : ℕ → K}
    (hP : IsPhiProd p w P) (hQ : IsPhiProd p z Q) (hu : Approaches P u) (hv : Approaches Q v) :
    u < v := by
  refine hu.lt_of_gap hv (mul_pos hp0 (sub_pos.mpr hwz)) ⟨1, fun n hn => ?_⟩
  obtain ⟨N, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact prod_gap hp0 hp1 hw hwz.le hz hP hQ N

/-- **The product is positive on `[0, 1]`.** -/
theorem prod_pos {z v : K} (h0 : 0 ≤ z) (hz : z ≤ 1) {P : ℕ → K} (hP : IsPhiProd p z P)
    (hv : Approaches P v) : 0 < v := by
  refine Approaches.lt_of_gap (s := fun _ => 0) (fun ε hε => ⟨0, fun n _ => by simpa using hε⟩) hv
    one_pos ⟨0, fun n _ => ?_⟩
  simpa using one_le_prod hp0 hp1 h0 hz hP n

end Product

/-! ## The two halves together -/

/-- `F` is one of the two quantum dilogarithms on `(0, 1]`. -/
def IsQuantumDilog (F : K → K) : Prop :=
  (∃ c : ℕ → K, IsDilogCoeff c ∧ ∀ z, 0 < z → z ≤ 1 → Approaches (partialSum c z) (F z)) ∨
  (∃ p : K, 0 < p ∧ p < 1 ∧ ∀ z, 0 < z → z ≤ 1 → ∃ P, IsPhiProd p z P ∧ Approaches P (F z))

theorem IsQuantumDilog.pos {F : K → K} (hF : IsQuantumDilog F) {z : K} (h0 : 0 < z) (hz : z ≤ 1) :
    0 < F z := by
  rcases hF with ⟨c, hc, h⟩ | ⟨p, hp0, hp1, h⟩
  · exact series_pos hc h0 hz (h z h0 hz)
  · obtain ⟨P, hP, hv⟩ := h z h0 hz
    exact prod_pos hp0 hp1 h0.le hz hP hv

theorem IsQuantumDilog.strictMonoOn {F : K → K} (hF : IsQuantumDilog F) :
    StrictMonoOn F (Set.Ioc 0 1) := by
  intro w hw z hz hwz
  rcases hF with ⟨c, hc, h⟩ | ⟨p, hp0, hp1, h⟩
  · exact series_strictMono hc hw.1.le hwz hz.2 (h w hw.1 hw.2) (h z hz.1 hz.2)
  · obtain ⟨P, hP, hu⟩ := h w hw.1 hw.2
    obtain ⟨Q, hQ, hv⟩ := h z hz.1 hz.2
    exact prod_strictMono hp0 hp1 hw.1.le hwz hz.2 hP hQ hu hv

/-- **No additive readout of the cycle is a quantum dilogarithm.** Whatever coordinates in `(0, 1]`
are attached to `ϱ` and to `-ϱ`, the identification fails for one of them. -/
theorem additive_not_dilog {M : Type*} [AddGroup M] (f : M →+ K) {F : K → K}
    (hF : IsQuantumDilog F) (x : M) {z z' : K} (hz : z ∈ Set.Ioc (0 : K) 1)
    (hz' : z' ∈ Set.Ioc (0 : K) 1) : ¬ (f x = F z ∧ f (-x) = F z') :=
  additive_not_pos f x (hF.pos hz.1 hz.2) (hF.pos hz'.1 hz'.2)

/-- **`prop:transient-trace-not-dilogarithm`.** Let `F` be a quantum dilogarithm.
1. No additive readout `f` of the cycle equals `F` of a coordinate in `(0, 1]` at both `ϱ` and `-ϱ`.
2. On a jet level, two centres of the same rank with different coordinates in `(0, 1]` never both
have transient trace equal to `F` of their coordinate, for any cycle. -/
theorem transient_trace_not_dilog {R A ι : Type*} [CommRing R] [CommRing A] [Algebra R A]
    [Module.Free R A] [Module.Finite R A] [Fintype ι] [DecidableEq ι] {d : ι → ℕ} (φ : R →+* K)
    {F : K → K} (hF : IsQuantumDilog F) :
    (∀ {M : Type*} [AddGroup M] (f : M →+ K) (x : M), ∀ z ∈ Set.Ioc (0 : K) 1,
      ∀ z' ∈ Set.Ioc (0 : K) 1, ¬ (f x = F z ∧ f (-x) = F z')) ∧
    (∀ (x : Jet A d) (i j : ι), d i = d j → ∀ z ∈ Set.Ioc (0 : K) 1, ∀ z' ∈ Set.Ioc (0 : K) 1,
      z ≠ z' → ¬ (φ (trTrans (R := R) x i) = F z ∧ φ (trTrans (R := R) x j) = F z')) := by
  refine ⟨fun f x z hz z' hz' => additive_not_dilog f hF x hz hz', ?_⟩
  rintro x i j hij z hz z' hz' hne ⟨h1, h2⟩
  rw [trTrans_eq_of_rank_eq x hij, h2] at h1
  exact hne (hF.strictMonoOn.injOn hz' hz h1).symm

end QOU.Torsion.TransientTraceNotDilog
