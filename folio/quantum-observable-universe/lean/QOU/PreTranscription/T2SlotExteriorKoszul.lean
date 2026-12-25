import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.PreTranscription.T2SlotLevelShiftDual
import QOU.StandardModel.BraidingNaturalitySimplicityN68AndEulerPositivityN20

set_option autoImplicit false

/-!
# N20 (totality) read on the exterior side: the per-level Koszul pair (stratum V2)

One slot level of weight `w` carries two graded characters in the fugacity `x`:

* the symmetric (bosonic, `Sym`) side `h_Sym(x) = Σ_k wᵏ xᵏ`;
* the exterior (exclusion, `Λ`, `ψ² = 0`) side `h_Λ(x) = 1 + w x`.

They are Koszul dual: `h_Sym(x) · h_Λ(−x) = 1` as formal power series. The exterior factor is a
polynomial of degree one; the symmetric one is a polynomial exactly when `w` is nilpotent, and
when `w` is a non-zero-divisor none of its coefficients vanish. Over the levels `t rᵐ` of a slot
the finite products are inverse in the same way.

Totality alone (a polynomial level factor) does not force `ψ² = 0`: every truncated
(Gentile, order `n`) level `Σ_{k<n} wᵏ xᵏ` is a polynomial too. What singles out `Λ` among
polynomial level factors is that it is the Koszul (quadratic) dual of `Sym`.

Positivity: the `(q⁻²; q⁻²)_N`-cleared slot partial sum of N20 is a semiring expression in
`q, q⁻¹, q − 1, x` (no subtraction), so its positivity needs only `0 < q⁻¹`, `0 < q − 1`,
`0 ≤ x`; the `[N]_q!`-cleared Euler partial sum is a semiring expression in `q, x` and is
positive already for `0 ≤ q`.

Over `[CommRing R]` unless stated (orders only in the positivity corollaries).
-/

namespace QOU.PreTranscription.T2SlotExteriorKoszul

open PowerSeries Finset
open QOU.PreTranscription.T2SlotLevelShiftDual (LevelShiftRec tri levelShift_divided_power)
open QOU.StandardModel

/-! ## 1. One level: the Koszul pair `Sym` / `Λ` -/

section Level
variable {R : Type*} [CommRing R]

/-- Graded character of the symmetric (bosonic) side of one level of weight `w`. -/
noncomputable def hSym (w : R) : PowerSeries R := PowerSeries.mk fun k => w ^ k

/-- Graded character of the exterior side `Λ(Rψ)`, `ψ² = 0`, of one level of weight `w`. -/
noncomputable def hExt (w : R) : PowerSeries R := 1 + C w * X

/-- Fugacity reversal `x ↦ −x`. -/
noncomputable def negFug (f : PowerSeries R) : PowerSeries R := rescale (-1 : R) f

theorem negFug_hExt (w : R) : negFug (hExt w) = 1 - C w * X := by
  ext n
  rcases n with _ | _ | n <;> simp [negFug, hExt, coeff_rescale, coeff_one]

/-- **Koszul inverse on one level**: `h_Sym(x) · h_Λ(−x) = 1`. -/
theorem koszul_level (w : R) : hSym w * negFug (hExt w) = 1 := by
  rw [negFug_hExt]
  ext n
  cases n with
  | zero => simp [hSym]
  | succ n =>
    rw [mul_sub, mul_one, map_sub, ← mul_assoc, coeff_succ_mul_X, coeff_mul_C]
    simp [hSym, pow_succ]

/-- Sequence form: the bosonic coefficients `wᵏ` convolved with `(1, −w, 0, …)` give `(1, 0, 0, …)`. -/
theorem koszul_level_coeff (w : R) (n : ℕ) :
    ∑ p ∈ antidiagonal n, w ^ p.1 * coeff p.2 (1 - C w * X) = if n = 0 then 1 else 0 := by
  have h := congrArg (coeff n) (koszul_level w)
  rw [negFug_hExt, coeff_mul] at h
  simpa [hSym, coeff_one] using h

/-- `h_Sym(w)` is the unique inverse of `h_Λ(−x)`. -/
theorem hSym_unique_inverse (w : R) (g : PowerSeries R) (hg : g * negFug (hExt w) = 1) :
    g = hSym w := by
  have h1 := koszul_level w
  calc g = g * (negFug (hExt w) * hSym w) := by rw [mul_comm (negFug _), h1, mul_one]
    _ = hSym w := by rw [← mul_assoc, hg, one_mul]

theorem coeff_hExt_zero (w : R) : coeff 0 (hExt w) = 1 := by simp [hExt]
theorem coeff_hExt_one (w : R) : coeff 1 (hExt w) = w := by simp [hExt, coeff_one]

/-- **The exterior level is a polynomial of degree ≤ 1** (`ψ² = 0`). -/
theorem coeff_hExt_of_two_le (w : R) (k : ℕ) (hk : 2 ≤ k) : coeff k (hExt w) = 0 := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
  simp only [hExt, map_add, coeff_one, coeff_C_mul, coeff_X]
  simp

theorem coeff_hSym (w : R) (k : ℕ) : coeff k (hSym w) = w ^ k := by simp [hSym]

/-- **The bosonic level is not a polynomial** when `w` is a non-zero-divisor (nontrivial `R`):
no coefficient vanishes. -/
theorem coeff_hSym_ne_zero [Nontrivial R] (w : R) (hw : ∀ y : R, w * y = 0 → y = 0) :
    ∀ k, coeff k (hSym w) ≠ 0 := by
  intro k
  rw [coeff_hSym]
  induction k with
  | zero => simp
  | succ k ih => intro h; exact ih (hw _ (by rw [← pow_succ']; exact h))

/-- The bosonic level is a polynomial iff `w` is nilpotent. -/
theorem hSym_polynomial_iff (w : R) :
    (∃ N, ∀ k, N ≤ k → coeff k (hSym w) = 0) ↔ ∃ n : ℕ, w ^ n = 0 := by
  constructor
  · rintro ⟨N, hN⟩; exact ⟨N, by simpa [coeff_hSym] using hN N le_rfl⟩
  · rintro ⟨n, hn⟩
    refine ⟨n, fun k hk => ?_⟩
    rw [coeff_hSym, ← Nat.add_sub_cancel' hk, pow_add, hn, zero_mul]

/-- The bosonic level has a pole at `w x = 1`: `1 − w x` has no inverse there. -/
theorem hSym_pole [Nontrivial R] (w x : R) (h : w * x = 1) : ¬ ∃ y : R, y * (1 - w * x) = 1 := by
  rintro ⟨y, hy⟩; rw [h, sub_self, mul_zero] at hy; exact zero_ne_one hy

/-- Truncated (Gentile, order `n`) level `Σ_{k<n} (w x)ᵏ`. -/
noncomputable def hTrunc (n : ℕ) (w : R) : PowerSeries R :=
  PowerSeries.mk fun k => if k < n then w ^ k else 0

/-- Every truncated level is a polynomial, so polynomiality alone does not force `ψ² = 0`. -/
theorem coeff_hTrunc_of_le (n : ℕ) (w : R) (k : ℕ) (hk : n ≤ k) : coeff k (hTrunc n w) = 0 := by
  simp [hTrunc, not_lt.mpr hk]

/-- Order two truncation is the exterior level. -/
theorem hTrunc_two (w : R) : hTrunc 2 w = hExt w := by
  ext k
  rcases k with _ | _ | k
  · simp [hTrunc, hExt]
  · simp [hTrunc, hExt, coeff_one]
  · rw [coeff_hExt_of_two_le w _ (by omega)]; simp [hTrunc]

end Level

/-! ## 2. The slot: finite products over the levels `t rᵐ` -/

section Slot
variable {R : Type*} [CommRing R]

/-- Exterior slot over `M` levels: `∏_{m<M} (1 + x t rᵐ)`. -/
noncomputable def slotExt (t r : R) (M : ℕ) : PowerSeries R := ∏ m ∈ range M, hExt (t * r ^ m)

/-- Bosonic slot over `M` levels: `∏_{m<M} 1/(1 − x t rᵐ)`. -/
noncomputable def slotSym (t r : R) (M : ℕ) : PowerSeries R := ∏ m ∈ range M, hSym (t * r ^ m)

/-- **Koszul inverse on the slot**: `P_Sym(x) · P_Λ(−x) = 1` over any number of levels. -/
theorem koszul_slot (t r : R) (M : ℕ) : slotSym t r M * negFug (slotExt t r M) = 1 := by
  simp only [slotSym, slotExt, negFug, map_prod, ← prod_mul_distrib]
  exact prod_eq_one fun m _ => koszul_level (t * r ^ m)

/-- The exterior slot is a finite product of degree-one polynomials with constant term `1`
(so it is a polynomial and is a unit in `R⟦x⟧`). -/
theorem slotExt_constantCoeff (t r : R) (M : ℕ) : constantCoeff (slotExt t r M) = 1 := by
  simp [slotExt, hExt, map_prod]

/-- Coefficient form of the bosonic level-shift equation `(1 − x t) B(x) = B(r x)`. -/
def BoseShiftRec (t r : R) (b : ℕ → R) : Prop :=
  ∀ k, (1 - r ^ (k + 1)) * b (k + 1) = t * b k

/-- Cleared bosonic divided powers: `(r; r)_k · b_k = tᵏ b₀` (no `r^{tri k}`). -/
theorem boseShift_divided_power (t r : R) (b : ℕ → R) (hb : BoseShiftRec t r b) :
    ∀ k, (∏ i ∈ range k, (1 - r ^ (i + 1))) * b k = t ^ k * b 0
  | 0 => by simp
  | k + 1 => by
      have ih := boseShift_divided_power t r b hb k
      rw [prod_range_succ, pow_succ]
      linear_combination (∏ i ∈ range k, (1 - r ^ (i + 1))) * hb k + t * ih

/-- **At the inverse level `x t = 1` (N20's `x = q`, `t = q⁻¹`)** the cleared exclusion term is
`r^{tri k} c₀` (with `r = t²`: order `k(k−1)` in `t`, so the series converges `t`-adically),
while the cleared bosonic term is `b₀` for every `k` (constant, no convergence). -/
theorem statistics_at_inverse_level (t r x : R) (hx : x * t = 1)
    (c b : ℕ → R) (hc : LevelShiftRec t r c) (hb : BoseShiftRec t r b) (k : ℕ) :
    (∏ i ∈ range k, (1 - r ^ (i + 1))) * (x ^ k * c k) = r ^ tri k * c 0 ∧
      (∏ i ∈ range k, (1 - r ^ (i + 1))) * (x ^ k * b k) = b 0 := by
  have hxt : x ^ k * t ^ k = 1 := by rw [← mul_pow, hx, one_pow]
  constructor
  · have h := levelShift_divided_power t r c hc k
    linear_combination x ^ k * h + r ^ tri k * c 0 * hxt
  · have h := boseShift_divided_power t r b hb k
    linear_combination x ^ k * h + b 0 * hxt

end Slot

/-! ## 3. Positivity without subtraction -/

section Positivity

/-- `1 − q⁻²ʲ = q⁻²ʲ (q − 1)(q + 1) Σ_{i<j} q²ⁱ` (given `q q⁻¹ = 1`). -/
theorem one_sub_qi_pow {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (j : ℕ) :
    1 - qi ^ (2 * j) = qi ^ (2 * j) * (q - 1) * (q + 1) * ∑ i ∈ range j, q ^ (2 * i) := by
  have hg : (∑ i ∈ range j, (q ^ 2) ^ i) * (q ^ 2 - 1) = (q ^ 2) ^ j - 1 := geom_sum_mul _ _
  have hs : ∑ i ∈ range j, q ^ (2 * i) = ∑ i ∈ range j, (q ^ 2) ^ i :=
    sum_congr rfl fun i _ => by rw [pow_mul]
  have hu : qi ^ (2 * j) * q ^ (2 * j) = 1 := by rw [← mul_pow, mul_comm, hq, one_pow]
  rw [hs]
  have hp : (q ^ 2) ^ j = q ^ (2 * j) := by rw [pow_mul]
  linear_combination (-1 : R) * hu - qi ^ (2 * j) * hg - qi ^ (2 * j) * hp

/-- The cleared slot partial sum as a subtraction-free semiring expression in `q, q⁻¹, s, x`
(`s` stands for `q − 1`). -/
def slotEulerPos {S : Type*} [CommSemiring S] (q qi s x : S) : ℕ → S
  | 0 => 1
  | n + 1 => qi ^ (2 * (n + 1)) * s * (q + 1) * (∑ i ∈ range (n + 1), q ^ (2 * i)) *
      slotEulerPos q qi s x n + x ^ (n + 1) * qi ^ ((n + 1) * (n + 1))

/-- N20's `(q⁻²; q⁻²)_N`-cleared slot partial sum equals the subtraction-free expression at `s = q − 1`. -/
theorem clearedSlotEuler_eq_pos {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (x : R) :
    ∀ N, clearedSlotEuler qi x N = slotEulerPos q qi (q - 1) x N
  | 0 => rfl
  | n + 1 => by
      simp only [clearedSlotEuler, slotEulerPos, clearedSlotEuler_eq_pos hq x n,
        one_sub_qi_pow hq (n + 1)]

/-- Naturality: `slotEulerPos` commutes with every semiring hom, i.e. it is the image of the
universal (ℕ-coefficient) polynomial. -/
theorem slotEulerPos_map {S T : Type*} [CommSemiring S] [CommSemiring T] (φ : S →+* T)
    (q qi s x : S) : ∀ N, φ (slotEulerPos q qi s x N) = slotEulerPos (φ q) (φ qi) (φ s) (φ x) N
  | 0 => by simp [slotEulerPos]
  | n + 1 => by
      simp [slotEulerPos, slotEulerPos_map φ q qi s x n, map_sum]

/-- Positivity from positive generators only. -/
theorem slotEulerPos_pos {S : Type*} [CommSemiring S] [PartialOrder S] [IsStrictOrderedRing S]
    {q qi s x : S} (hqi : 0 < qi) (hs : 0 < s) (hq : 0 ≤ q) (hx : 0 ≤ x) :
    ∀ N, 0 < slotEulerPos q qi s x N
  | 0 => by simp [slotEulerPos]
  | n + 1 => by
      have ih := slotEulerPos_pos hqi hs hq hx n
      have hsum : 0 < ∑ i ∈ range (n + 1), q ^ (2 * i) := by
        rw [sum_range_succ']
        exact add_pos_of_nonneg_of_pos
          (sum_nonneg fun i _ => pow_nonneg hq _) (by simp)
      have hq1 : 0 < q + 1 := add_pos_of_nonneg_of_pos hq one_pos
      have h1 : 0 < qi ^ (2 * (n + 1)) * s * (q + 1) * (∑ i ∈ range (n + 1), q ^ (2 * i)) *
          slotEulerPos q qi s x n :=
        mul_pos (mul_pos (mul_pos (mul_pos (pow_pos hqi _) hs) hq1) hsum) ih
      exact add_pos_of_pos_of_nonneg h1
        (mul_nonneg (pow_nonneg hx _) (pow_nonneg hqi.le _))

/-- N20's slot positivity recovered: for `q > 1`, `x ≥ 0`, every cleared partial sum is positive;
the order enters only through `0 < q⁻¹` and `0 < q − 1`. -/
theorem clearedSlotEuler_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) {x : R} (hx : 0 ≤ x) (N : ℕ) :
    0 < clearedSlotEuler qi x N := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi : 0 < qi := by
    rcases lt_or_ge 0 qi with h | h
    · exact h
    · have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
      rw [hq] at this; exact absurd this (not_le.mpr one_pos)
  rw [clearedSlotEuler_eq_pos hq x N]
  exact slotEulerPos_pos hqi (sub_pos.mpr hq1) hq0.le hx N

/-- N20's `[N]_q!`-cleared Euler partial sum is positive for every `q ≥ 0` and `x > 0`
(no `q > 1` needed): it is a subtraction-free expression in `q, x`. -/
theorem clearedEulerQExp_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q x : R} (hq : 0 ≤ q) (hx : 0 < x) : ∀ N, 0 < clearedEulerQExp q x N
  | 0 => by simp [clearedEulerQExp]
  | n + 1 => by
      have ih := clearedEulerQExp_pos hq hx n
      have hint : ∀ k, 0 ≤ jacksonQInt q k := by
        intro k; induction k with
        | zero => simp [jacksonQInt]
        | succ k ihk => simp only [jacksonQInt]; positivity
      simp only [clearedEulerQExp]
      exact add_pos_of_nonneg_of_pos (mul_nonneg (hint _) ih.le) (pow_pos hx _)

end Positivity

end QOU.PreTranscription.T2SlotExteriorKoszul

#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.koszul_level
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.koszul_level_coeff
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.hSym_unique_inverse
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.coeff_hExt_of_two_le
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.coeff_hSym_ne_zero
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.hSym_polynomial_iff
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.hSym_pole
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.coeff_hTrunc_of_le
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.hTrunc_two
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.koszul_slot
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.slotExt_constantCoeff
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.boseShift_divided_power
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.statistics_at_inverse_level
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.one_sub_qi_pow
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.clearedSlotEuler_eq_pos
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.slotEulerPos_map
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.slotEulerPos_pos
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.clearedSlotEuler_pos
#print axioms QOU.PreTranscription.T2SlotExteriorKoszul.clearedEulerQExp_pos
