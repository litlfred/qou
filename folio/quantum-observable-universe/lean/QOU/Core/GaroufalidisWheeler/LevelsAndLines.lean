/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.PeriodLattice
import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction


set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: levels, lines and half planes

The level of a point `y` is the sum of its coordinates in the real basis `1`, `τ`. The inequalities
here say on which side of a line the poles of the integrand lie, and which directions and base
points are admissible. No analysis is used.

-- Ref: [garoufalidis-wheeler-modular] §3, Theorem 1.4.
-/
open Set Complex
open scoped MatrixGroups

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT cutPlane)

variable {ι : Type*} [Fintype ι]

/-! ### The level of a point -/

/-- the level of `y`: the sum of its coordinates in the real basis `1, τ` -/
noncomputable def latLevel (τ y : ℂ) : ℝ := y.re + y.im / τ.im * (1 - τ.re)

theorem latLevel_add (τ x y : ℂ) : latLevel τ (x + y) = latLevel τ x + latLevel τ y := by unfold latLevel; rw [add_re, add_im]; ring

theorem latLevel_neg (τ x : ℂ) : latLevel τ (-x) = -latLevel τ x := by unfold latLevel; rw [neg_re, neg_im]; ring

theorem latLevel_sub (τ x y : ℂ) : latLevel τ (x - y) = latLevel τ x - latLevel τ y := by rw [sub_eq_add_neg, latLevel_add, latLevel_neg, sub_eq_add_neg]

theorem latLevel_real_mul (τ x : ℂ) (r : ℝ) : latLevel τ (r * x) = r * latLevel τ x := by unfold latLevel; rw [re_ofReal_mul, im_ofReal_mul]; ring

theorem latLevel_one (τ : ℂ) : latLevel τ 1 = 1 := by simp [latLevel]

theorem latLevel_tau {τ : ℂ} (h : τ.im ≠ 0) : latLevel τ τ = 1 := by simp [latLevel, h]

theorem latLevel_nat_mul (τ x : ℂ) (n : ℕ) : latLevel τ (n * x) = n * latLevel τ x := by exact_mod_cast latLevel_real_mul τ x n

theorem latLevel_int_mul (τ x : ℂ) (n : ℤ) : latLevel τ (n * x) = n * latLevel τ x := by exact_mod_cast latLevel_real_mul τ x n

theorem latLevel_nat (τ : ℂ) (n : ℕ) : latLevel τ n = n := by simp [latLevel]

theorem latLevel_int (τ : ℂ) (n : ℤ) : latLevel τ n = n := by simp [latLevel]

theorem latLevel_line {τ : ℂ} (h : τ.im ≠ 0) (c : ℂ) (s : ℝ) : latLevel τ (c + s * (τ - 1)) = latLevel τ c := by
  rw [latLevel_add, latLevel_real_mul, latLevel_sub, latLevel_tau h, latLevel_one]; ring

theorem latLevel_eq {τ : ℂ} (h : τ.im ≠ 0) (y : ℂ) : y = latLevel τ y + (y.im / τ.im : ℝ) * (τ - 1) := by
  apply Complex.ext
  · rw [add_re, ofReal_re, re_ofReal_mul, sub_re, one_re, latLevel]; ring
  · rw [add_im, ofReal_im, im_ofReal_mul, sub_im, one_im, sub_zero, div_mul_cancel₀ _ h, zero_add]

theorem latLevel_cone {τ y : ℂ} (h : τ.im ≠ 0) (hc : LatCone τ y) : 0 ≤ latLevel τ y := by
  obtain ⟨m, n, rfl⟩ := hc
  rw [latLevel_add, latLevel_nat, latLevel_nat_mul, latLevel_tau h]; positivity

theorem latLevel_cone_int {τ y : ℂ} (h : τ.im ≠ 0) (hc : LatCone τ y) : ∃ n : ℤ, latLevel τ y = n := by
  obtain ⟨m, n, rfl⟩ := hc
  exact ⟨m + n, by rw [latLevel_add, latLevel_nat, latLevel_nat_mul, latLevel_tau h]; push_cast; ring⟩

theorem not_cone_neg {τ y : ℂ} (h : τ.im ≠ 0) (hy : 0 < latLevel τ y) : ¬ LatCone τ (-y) := fun hc => by
  have := latLevel_cone h hc; rw [latLevel_neg] at this; linarith

/-- hypotheses on the base point of a line of direction `τ - 1` -/
structure GenericLine (A B : ι → ℂ) (τ c : ℂ) : Prop where
  im_pos : 0 < τ.im
  left : ∀ i, 0 < latLevel τ (c + A i)
  off : ∀ i, ∀ n : ℤ, latLevel τ (c + B i) ≠ n

omit [Fintype ι] in
theorem GenericLine.add_nat {A B : ι → ℂ} {τ c : ℂ} (h : GenericLine A B τ c) (n : ℕ) : GenericLine A B τ (c + n) :=
  ⟨h.im_pos, fun i => by rw [show c + n + A i = c + A i + n by ring, latLevel_add, latLevel_nat]; have := h.left i; positivity,
    fun i k hk => h.off i (k - n) (by
      rw [show c + n + B i = c + B i + n by ring, latLevel_add, latLevel_nat] at hk; push_cast; linarith)⟩

theorem exists_lb {ε : ι → ℝ} (h : ∀ i, 0 < ε i) : ∃ ε₀ > 0, ∀ i, ε₀ ≤ ε i := by
  have h0 : ∀ i, 0 ≤ (ε i)⁻¹ := fun i => (inv_pos.2 (h i)).le
  have h1 : 0 < 1 + ∑ i, (ε i)⁻¹ := by have := Finset.sum_nonneg fun i (_ : i ∈ Finset.univ) => h0 i; linarith
  refine ⟨(1 + ∑ i, (ε i)⁻¹)⁻¹, inv_pos.2 h1, fun i => ?_⟩
  rw [inv_le_comm₀ h1 (h i)]
  have := Finset.single_le_sum (fun i (_ : i ∈ Finset.univ) => h0 i) (Finset.mem_univ i)
  linarith

omit [Fintype ι] in
theorem polePoint_not_lattice {B : ι → ℂ} {τ : ℂ} (h : τ.im ≠ 0) (hB : GenericLower B τ) (i j : ι) (m n : ℤ) (hmn : i = j → m ≠ -1 ∨ n ≠ -1) :
    polePoint B τ j + B i + m + n * τ ≠ 0 := fun h0 => by
  by_cases hij : i = j
  · subst hij
    rw [show polePoint B τ i + B i + m + n * τ = ((m + 1 : ℤ) : ℂ) + ((n + 1 : ℤ) : ℂ) * τ by unfold polePoint; push_cast; ring] at h0
    have h1 := congrArg im h0
    rw [add_im, mul_im, intCast_re, intCast_im, intCast_im, zero_mul, add_zero, zero_add, zero_im, mul_eq_zero, or_iff_left h, Int.cast_eq_zero] at h1
    rw [h1, Int.cast_zero, zero_mul, add_zero, Int.cast_eq_zero] at h0
    have := hmn rfl; omega
  · exact hB i j hij (-m - 1) (-n - 1) (by unfold polePoint at h0; push_cast; linear_combination h0)

omit [Fintype ι] in
theorem fam_injective {B : ι → ℂ} {τ : ℂ} (h : τ.im ≠ 0) (hB : GenericLower B τ) :
    Function.Injective fun t : ι × ℕ × ℕ => polePoint B τ t.1 + t.2.1 * τ + t.2.2 := by
  rintro ⟨i, k, m⟩ ⟨j, k', m'⟩ hij
  simp only at hij
  have key : polePoint B τ j + B i + ((m' - m - 1 : ℤ) : ℂ) + ((k' - k - 1 : ℤ) : ℂ) * τ = 0 := by
    unfold polePoint at hij ⊢; push_cast; linear_combination -hij
  have := fun hc => polePoint_not_lattice h hB i j _ _ hc key
  by_cases h1 : i = j
  · subst h1
    by_contra hne
    refine this fun _ => ?_
    by_contra hc
    push_neg at hc
    exact hne (by ext <;> simp <;> omega)
  · exact absurd (fun h => absurd h h1) this

theorem lattice_unique {τ : ℂ} (h : τ.im ≠ 0) {m n m' n' : ℤ} (he : (m : ℂ) + n * τ = m' + n' * τ) : m = m' ∧ n = n' := by
  have h1 := congrArg im he
  simp [h] at h1
  subst h1
  exact ⟨by simpa using he, rfl⟩

/-! ### The parameters for which a line is good -/

/-- `y` is off the poles of the integrand -/
def OffPoles (A B : ι → ℂ) (τ y : ℂ) : Prop := ∀ i, ¬ LatCone τ (-(y + A i)) ∧ ¬ LatCone τ (-(1 + τ - (y + B i)))

/-- the parameters for which the line `s ↦ s d` is good -/
structure LineRegular (d : ℂ) (p : StateParam ι) : Prop where
  im_pos : 0 < p.2.im
  d1 : 0 < d.im
  d2 : 0 < (d / p.2).im
  z_pos : 0 < (d * p.1.1 / p.2).im
  w_neg : (d * (p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i)) / p.2).im < 0
  left : ∀ i, 0 < (d * (starRingEnd ℂ) (p.1.2.1 i)).im
  right : ∀ i, (d * (starRingEnd ℂ) (p.1.2.2 i)).im < (d * (starRingEnd ℂ) (1 + p.2)).im

theorem conj_im_eq {τ : ℂ} (hτ0 : τ ≠ 0) (d : ℂ) : (d * (starRingEnd ℂ) τ).im = normSq τ * (d / τ).im := by
  rw [← im_ofReal_mul]; congr 1
  rw [normSq_eq_conj_mul_self, mul_assoc, mul_div_cancel₀ _ hτ0, mul_comm]

theorem level_cone {τ d y : ℂ} (h : 0 < τ.im) (d1 : 0 < d.im) (d2 : 0 < (d / τ).im) (hc : LatCone τ y) : 0 ≤ (d * (starRingEnd ℂ) y).im := by
  obtain ⟨m, n, rfl⟩ := hc
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at h
  have h2 : (d * (starRingEnd ℂ) τ).im = normSq τ * (d / τ).im := by
    exact conj_im_eq hτ0 d
  have h3 := normSq_pos.2 hτ0
  have : (d * (starRingEnd ℂ) (m + n * τ)).im = m * d.im + n * (d * (starRingEnd ℂ) τ).im := by
    simp; ring
  rw [this, h2]; positivity

theorem LineRegular.off {d : ℂ} {p : StateParam ι} (h : LineRegular d p) (s : ℝ) : OffPoles p.1.2.1 p.1.2.2 p.2 (0 + s * d) := fun i => by
  have e1 : ∀ x : ℂ, (d * (starRingEnd ℂ) (s * d + x)).im = (d * (starRingEnd ℂ) x).im := fun x => by
    simp; ring
  constructor
  · intro hc
    have := level_cone h.im_pos h.d1 h.d2 hc
    rw [zero_add, map_neg, mul_neg, neg_im, e1] at this
    have := h.left i; linarith
  · intro hc
    have := level_cone h.im_pos h.d1 h.d2 hc
    rw [zero_add, map_neg, map_sub, mul_neg, mul_sub, neg_im, sub_im, e1] at this
    have := h.right i; linarith

theorem LineRegular.comb {d τ : ℂ} {x y : ℂ × (ι → ℂ) × (ι → ℂ)} (hx : LineRegular d (x, τ)) (hy : LineRegular d (y, τ)) {α β : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ β)
    (h : α + β = 1) : LineRegular d (((α : ℂ) • x + (β : ℂ) • y : ℂ × (ι → ℂ) × (ι → ℂ)), τ) := by
  have key : ∀ a b : ℝ, 0 < a → 0 < b → 0 < α * a + β * b := fun a b ha hb => by
    rcases hα.eq_or_lt with h0 | h0
    · rw [← h0] at h ⊢; rw [show β = 1 by linarith]; simpa using hb
    · have := mul_pos h0 ha; have := mul_nonneg hβ hb.le; linarith
  refine ⟨hx.im_pos, hx.d1, hx.d2, ?_, ?_, fun i => ?_, fun i => ?_⟩
  · have := key _ _ hx.z_pos hy.z_pos
    convert this using 1
    simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    rw [← im_ofReal_mul, ← im_ofReal_mul, ← add_im]; congr 1; ring
  · have := key _ _ (neg_pos.2 hx.w_neg) (neg_pos.2 hy.w_neg)
    rw [← neg_pos]
    convert this using 1
    rw [mul_neg, mul_neg, ← neg_add, neg_inj, ← im_ofReal_mul, ← im_ofReal_mul, ← add_im]
    congr 1
    simp only [Prod.fst_add, Prod.smul_fst, Prod.snd_add, Prod.smul_snd, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    have : ∑ i, ((α : ℂ) * x.2.1 i + β * y.2.1 i - (α * x.2.2 i + β * y.2.2 i)) =
        α * ∑ i, (x.2.1 i - x.2.2 i) + β * ∑ i, (y.2.1 i - y.2.2 i) := by
      rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun _ _ => by ring
    rw [this]; ring
  · have := key _ _ (hx.left i) (hy.left i)
    convert this using 1
    simp only [Prod.fst_add, Prod.smul_fst, Prod.snd_add, Prod.smul_snd, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    simp; ring
  · have := key _ _ (sub_pos.2 (hx.right i)) (sub_pos.2 (hy.right i))
    rw [← sub_pos]
    convert this using 1
    simp only [Prod.snd_add, Prod.smul_snd, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    have hb : β = 1 - α := by linarith
    subst hb
    simp; ring

theorem level_tau {τ d : ℂ} (h : 0 < τ.im) (d1 : 0 < d.im) (d2 : 0 < (d / τ).im) {x : ℝ} (hx : 0 < x) :
    0 < (d * (starRingEnd ℂ) (x * (1 + τ))).im := by
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at h
  have h3 := normSq_pos.2 hτ0
  have h2 : (d * (starRingEnd ℂ) τ).im = normSq τ * (d / τ).im := conj_im_eq hτ0 d
  have : (d * (starRingEnd ℂ) (x * (1 + τ))).im = x * (d.im + (d * (starRingEnd ℂ) τ).im) := by simp; ring
  rw [this, h2]; positivity

/-- a base point good for all directions at once -/
noncomputable def basePoint (ι : Type*) [Fintype ι] (τ : ℂ) : LineParam ι :=
  ((1 / 16 : ℝ) * (1 + τ), fun _ => (1 / 4 : ℝ) * (1 + τ), fun _ => (1 / 4 + 1 / (8 * Fintype.card ι) : ℝ) * (1 + τ))

theorem basePoint_sum [Nonempty ι] (τ : ℂ) : (basePoint ι τ).1 + ∑ i, ((basePoint ι τ).2.1 i - (basePoint ι τ).2.2 i) = -((1 / 16 : ℝ) * (1 + τ)) := by
  have h0 : (Fintype.card ι : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [basePoint, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [show (((1 / 4 + 1 / (8 * Fintype.card ι) : ℝ)) : ℂ) = 1 / 4 + 1 / 8 * (Fintype.card ι : ℂ)⁻¹ by push_cast; rw [one_div (8 * _), mul_inv]; ring]
  push_cast
  linear_combination -(1 + τ) / 8 * mul_inv_cancel₀ h0

theorem basePoint_card [Nonempty ι] : (0:ℝ) < 1 / (8 * Fintype.card ι) ∧ (1:ℝ) / (8 * Fintype.card ι) ≤ 1 / 8 := by
  have h1 : (1:ℝ) ≤ Fintype.card ι := by exact_mod_cast Fintype.card_pos
  exact ⟨by positivity, one_div_le_one_div_of_le (by norm_num) (by linarith)⟩

theorem basePoint_reg [Nonempty ι] {τ d : ℂ} (h : 0 < τ.im) (d1 : 0 < d.im) (d2 : 0 < (d / τ).im) : LineRegular d ((basePoint ι τ, τ) : StateParam ι) := by
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at h
  obtain ⟨c1, c2⟩ := basePoint_card (ι := ι)
  have e1 : (d * ((1 / 16 : ℝ) * (1 + τ)) / τ).im = 1 / 16 * (d.im + (d / τ).im) := by
    rw [show d * ((1 / 16 : ℝ) * (1 + τ)) / τ = (1 / 16 : ℝ) * (d + d / τ) by linear_combination (1 / 16 : ℝ) * d * mul_inv_cancel₀ hτ0, im_ofReal_mul, add_im]
  refine ⟨h, d1, d2, ?_, ?_, fun i => level_tau h d1 d2 (by norm_num), fun i => ?_⟩
  · simp only [basePoint]; rw [e1]; positivity
  · simp only; rw [basePoint_sum, mul_neg, neg_div, neg_im, e1]; have : 0 < 1 / 16 * (d.im + (d / τ).im) := by positivity
    linarith
  · have := level_tau h d1 d2 (x := 1 - (1 / 4 + 1 / (8 * Fintype.card ι))) (by linarith)
    rw [← sub_pos]
    convert this using 1
    simp only [basePoint, ← sub_im, ← mul_sub, ← map_sub]; congr 3; push_cast; ring

theorem basePoint_good [Nonempty ι] {τ₀ : ℂ} (h0 : 0 < τ₀.re) : OffTruePoles ((basePoint ι τ₀, τ₀) : StateParam ι) := by
  obtain ⟨c1, c2⟩ := basePoint_card (ι := ι)
  have key : ∀ x : ℝ, 0 < x → ¬ LatCone τ₀ (-((x : ℂ) * (1 + τ₀))) := by
    rintro x hx ⟨m, n, h⟩
    have := congrArg re h
    simp at this
    have h1 : 0 < x * (1 + τ₀.re) := by positivity
    have h2 : 0 ≤ m + n * τ₀.re := by positivity
    linarith
  refine ⟨key (1 / 16) (by norm_num), ?_, fun i j => ?_⟩
  · simp only; rw [basePoint_sum]; exact key (1 / 16) (by norm_num)
  · have := key (1 - 1 / (8 * Fintype.card ι)) (by linarith)
    convert this using 2
    simp only [basePoint]; push_cast; ring

theorem pick_ab {u v c : ℝ} (hc : 0 < c) (h : ¬ (u ≤ 0 ∧ v ≤ 0)) : ∃ a b : ℝ, 0 < a ∧ 0 < b ∧ 0 < a * v + b * u ∧ a ^ 2 - b ^ 2 * c ≠ 0 := by
  rcases lt_or_ge 0 v with hv | hv
  · refine ⟨|u| / v + c + 1, 1, by positivity, one_pos, ?_, ?_⟩
    · have : (|u| / v + c + 1) * v = |u| + (c + 1) * v := by rw [add_assoc, add_mul, div_mul_cancel₀ _ hv.ne']
      rw [this]; have := neg_abs_le u; have : 0 < (c + 1) * v := by positivity
      linarith
    · have h1 : 0 ≤ |u| / v := by positivity
      have : c < (|u| / v + c + 1) ^ 2 := by nlinarith
      rw [one_pow, one_mul]; exact (sub_pos.2 this).ne'
  · have hu : 0 < u := by by_contra hu; exact h ⟨not_lt.1 hu, hv⟩
    refine ⟨1, |v| / u + 1 / c + 1, one_pos, by positivity, ?_, ?_⟩
    · have : (|v| / u + 1 / c + 1) * u = |v| + (1 / c + 1) * u := by rw [add_assoc, add_mul, div_mul_cancel₀ _ hu.ne']
      rw [this]; have := neg_abs_le v; have : 0 < (1 / c + 1) * u := by positivity
      linarith
    · have h1 : 0 ≤ |v| / u := by positivity
      have h2 : 0 < 1 / c := by positivity
      have : 1 / c < (|v| / u + 1 / c + 1) ^ 2 := by nlinarith
      have := mul_lt_mul_of_pos_right this hc
      rw [one_div_mul_cancel hc.ne'] at this
      rw [one_pow]; exact (sub_neg.2 this).ne

/-- directions of lines -/
theorem pick_d {τ : ℂ} (h : 0 < τ.im) {u v : ℝ} (huv : ¬ (u ≤ 0 ∧ v ≤ 0)) : ∃ d : ℂ, 0 < d.im ∧ 0 < (d / τ).im ∧
    0 < (d * (u + v * τ) / τ).im ∧ (d * d / τ).im ≠ 0 := by
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at h
  have hN := normSq_pos.2 hτ0
  have hi : (1 / τ).im = -(τ.im / normSq τ) := by rw [one_div, inv_im, neg_div]
  obtain ⟨a, b, ha, hb, h1, h2⟩ := pick_ab (u := u / normSq τ) (v := v) (c := 1 / normSq τ) (by positivity) (fun h3 => huv ⟨by
    have := mul_nonpos_of_nonpos_of_nonneg h3.1 hN.le; rwa [div_mul_cancel₀ _ hN.ne'] at this, h3.2⟩)
  refine ⟨a * τ - b, ?_, ?_, ?_, ?_⟩
  · simp; positivity
  · rw [show (a * τ - b) / τ = (a : ℂ) + (-b : ℝ) * (1 / τ) by push_cast; linear_combination a * mul_inv_cancel₀ hτ0, add_im, im_ofReal_mul, hi, ofReal_im]
    have : 0 < b * (τ.im / normSq τ) := by positivity
    linarith
  · rw [show (a * τ - b) * (u + v * τ) / τ = ((a * u - b * v : ℝ) : ℂ) + (a * v : ℝ) * τ + (-b * u : ℝ) * (1 / τ) by push_cast; linear_combination (a * u - b * v + a * v * τ) * mul_inv_cancel₀ hτ0,
      add_im, add_im, im_ofReal_mul, im_ofReal_mul, hi, ofReal_im]
    have := mul_pos h h1
    calc (0:ℝ) < τ.im * (a * v + b * (u / normSq τ)) := this
      _ = _ := by ring
  · rw [show (a * τ - b) * (a * τ - b) / τ = ((-(2 * a * b) : ℝ) : ℂ) + (a ^ 2 : ℝ) * τ + (b ^ 2 : ℝ) * (1 / τ) by push_cast; linear_combination (a ^ 2 * τ - 2 * a * b) * mul_inv_cancel₀ hτ0,
      add_im, add_im, im_ofReal_mul, im_ofReal_mul, hi, ofReal_im]
    have := mul_ne_zero h.ne' h2
    convert this using 1; ring

theorem pick_s (K : ℝ) {α : ℝ} (hα : α ≠ 0) : ∃ s : ℝ, K + s * α < 0 :=
  ⟨-(K + 1) / α, by rw [div_mul_cancel₀ _ hα]; linarith⟩

theorem reg_of {τ d : ℂ} (h : 0 < τ.im) (d1 : 0 < d.im) (d2 : 0 < (d / τ).im) {z : ℂ} {B : ι → ℂ} {s : ℝ} (hz : 0 < (d * z / τ).im)
    (hw : (d * (z + ∑ i, (1 + τ + s * d - B i)) / τ).im < 0) (hB : ∀ i, (d * (starRingEnd ℂ) (B i)).im ≤ 0) :
    LineRegular d (((z, fun _ => 1 + τ + s * d, B), τ) : StateParam ι) := by
  have h1 := level_tau h d1 d2 (x := 1) one_pos
  rw [ofReal_one, one_mul] at h1
  refine ⟨h, d1, d2, hz, hw, fun i => ?_, fun i => (hB i).trans_lt h1⟩
  convert h1 using 1
  simp; ring

/-- the conditions on a line, without a condition on the half plane of `τ` -/
structure LineRegularTwo (d : ℂ) (p : StateParam ι) : Prop where
  d1 : 0 < d.im
  d2 : 0 < (d / p.2).im
  z_pos : 0 < (d * p.1.1 / p.2).im
  w_neg : (d * (p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i)) / p.2).im < 0
  left : ∀ i, 0 < (d * (starRingEnd ℂ) (p.1.2.1 i)).im
  right : ∀ i, (d * (starRingEnd ℂ) (p.1.2.2 i)).im < (d * (starRingEnd ℂ) (1 + p.2)).im

theorem LineRegularTwo.reg {d : ℂ} {p : StateParam ι} (h : LineRegularTwo d p) (hp : 0 < p.2.im) : LineRegular d p := ⟨hp, h.1, h.2, h.3, h.4, h.5, h.6⟩

theorem conj_scale (d x τ : ℂ) (hτ : τ ≠ 0) : (d / τ * (starRingEnd ℂ) (x / τ)).im = (normSq τ)⁻¹ * (d * (starRingEnd ℂ) x).im := by
  rw [← im_ofReal_mul]; congr 1
  rw [map_div₀, div_mul_div_comm, mul_conj, ofReal_inv, div_eq_inv_mul]

theorem LineRegularTwo.sw {d : ℂ} {p : StateParam ι} (h : LineRegularTwo d p) (hτ : p.2 ≠ 0) : LineRegularTwo (d / p.2) (swapPeriods p) := by
  have hN := inv_pos.2 (normSq_pos.2 hτ)
  refine ⟨h.d2, ?_, ?_, ?_, fun i => ?_, fun i => ?_⟩
  · simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.swapPeriods]; rw [div_inv_eq_mul, div_mul_cancel₀ _ hτ]; exact h.d1
  · have := h.z_pos
    convert this using 2; simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.swapPeriods]; rw [div_inv_eq_mul]; linear_combination d / p.2 * p.1.1 * mul_inv_cancel₀ hτ
  · rw [swapPeriods_sum]
    have := h.w_neg
    convert this using 2; simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.swapPeriods]; rw [div_inv_eq_mul]; linear_combination d / p.2 * (p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i)) * mul_inv_cancel₀ hτ
  · simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.swapPeriods]; rw [conj_scale _ _ _ hτ]; exact mul_pos hN (h.left i)
  · simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.swapPeriods]
    rw [show 1 + p.2⁻¹ = (1 + p.2) / p.2 by linear_combination -(mul_inv_cancel₀ hτ), conj_scale _ _ _ hτ, conj_scale _ _ _ hτ]
    exact mul_lt_mul_of_pos_left (h.right i) hN

theorem cone_neg_countable (τ : ℂ) : {y | LatCone τ (-y)}.Countable := by
  refine (countable_range fun p : ℕ × ℕ => (-(p.1 + p.2 * τ) : ℂ)).mono ?_
  rintro y ⟨m, n, h⟩; exact ⟨(m, n), by simp only; rw [← h, neg_neg]⟩

theorem countable_cone (τ : ℂ) : {y | LatCone τ y}.Countable := by
  refine (countable_range fun p : ℕ × ℕ => (p.1 + p.2 * τ : ℂ)).mono ?_
  rintro y ⟨m, n, h⟩; exact ⟨(m, n), h.symm⟩

theorem lattice_countable (τ : ℂ) : {y : ℂ | ∃ m n : ℤ, y = m + n * τ}.Countable := by
  refine (countable_range fun p : ℤ × ℤ => (p.1 + p.2 * τ : ℂ)).mono ?_
  rintro y ⟨m, n, h⟩; exact ⟨(m, n), h.symm⟩

theorem dual_im {τ : ℂ} (h : 0 < τ.im) : 0 < (-1 / τ).im := by
  have : τ ≠ 0 := by rintro rfl; simp at h
  rw [neg_div, one_div, neg_im, inv_im, neg_div, neg_neg]; exact div_pos h (normSq_pos.2 this)

/-! ### HalfCont planes and the action of `SL(2, ℤ)` -/

theorem inv_slit {τ : ℂ} (h : τ ∈ slitPlane) : τ⁻¹ ∈ slitPlane := by
  have h2 := normSq_pos.2 (slitPlane_ne_zero h)
  rcases h with h3 | h3
  · left; rw [inv_re]; exact div_pos h3 h2
  · right; rw [inv_im]; exact div_ne_zero (neg_ne_zero.2 h3) h2.ne'

theorem slit_add {x : ℂ} (h : x ∈ slitPlane) {r : ℝ} (hr : 0 ≤ r) : x + r ∈ slitPlane := by
  rcases h with h | h
  · left; simp; linarith
  · right; simpa using h

theorem slit_mul {x : ℂ} {r : ℝ} (hr : 0 < r) : (r : ℂ) * x ∈ slitPlane ↔ x ∈ slitPlane := by
  simp only [mem_slitPlane_iff, re_ofReal_mul, im_ofReal_mul, mul_pos_iff_of_pos_left hr, mul_ne_zero_iff, hr.ne', ne_eq, not_false_eq_true, true_and]

theorem jfac_ne (γ : SL(2, ℤ)) {τ : ℂ} (h : 0 < τ.im) : jfac γ τ ≠ 0 := by
  simpa [UpperHalfPlane.denom, jfac] using UpperHalfPlane.denom_ne_zero (γ : GL (Fin 2) ℝ) ⟨τ, h⟩

theorem actT_im (γ : SL(2, ℤ)) {τ : ℂ} (h : 0 < τ.im) : 0 < (actT γ τ).im := by
  let t : UpperHalfPlane := ⟨τ, h⟩
  have := (γ • t).im_pos
  rw [← UpperHalfPlane.coe_im, UpperHalfPlane.specialLinearGroup_apply] at this
  simpa [actT, nfac, jfac, t] using this

theorem cut_slit {γ : SL(2, ℤ)} (h : γ 1 0 = 0 → γ 1 1 = 1) {τ : ℂ} (hτ : τ ∈ cutPlane γ) : jfac γ τ ∈ slitPlane := by
  have im1 : (jfac γ τ).im = γ 1 0 * τ.im := by simp [jfac]
  have re1 : (jfac γ τ).re = γ 1 0 * τ.re + γ 1 1 := by simp [jfac]
  rw [mem_slitPlane_iff, im1, re1]
  unfold cutPlane at hτ
  dsimp only at hτ
  split_ifs at hτ with h1 h2
  · have hc : (0 : ℝ) < γ 1 0 := by exact_mod_cast h1
    by_cases hi : τ.im = 0
    · left
      have := not_le.1 fun h3 => hτ ⟨hi, h3⟩
      rw [div_lt_iff₀ hc] at this; linarith
    · right; exact mul_ne_zero hc.ne' hi
  · have hc : (γ 1 0 : ℝ) < 0 := by exact_mod_cast h2
    by_cases hi : τ.im = 0
    · left
      have := not_le.1 fun h3 => hτ ⟨hi, h3⟩
      rw [lt_div_iff_of_neg hc] at this; linarith
    · right; exact mul_ne_zero hc.ne hi
  · left
    have : γ 1 0 = 0 := by omega
    rw [this, h this]; norm_num

/-- the matrix `S T^k` -/
def invShift (k : ℤ) : SL(2, ℤ) := ModularGroup.S * ModularGroup.T ^ k

theorem invShift_entries (k : ℤ) : invShift k 0 0 = 0 ∧ invShift k 0 1 = -1 ∧ invShift k 1 0 = 1 ∧ invShift k 1 1 = k := by
  have hT : ∀ i j, (ModularGroup.T ^ k : SL(2, ℤ)) i j = _ := fun i j =>
    congrFun (congrFun (ModularGroup.coe_T_zpow k) i) j
  have hm : ∀ i j, invShift k i j = ModularGroup.S i 0 * (ModularGroup.T ^ k : SL(2, ℤ)) 0 j +
      ModularGroup.S i 1 * (ModularGroup.T ^ k : SL(2, ℤ)) 1 j := fun i j =>
    Fin.sum_univ_two fun l => ModularGroup.S i l * (ModularGroup.T ^ k : SL(2, ℤ)) l j
  simp only [hm, hT]
  simp [ModularGroup.S]

theorem jfac_invShift (k : ℤ) (τ : ℂ) : jfac (invShift k) τ = τ + k := by
  obtain ⟨-, -, h1, h2⟩ := invShift_entries k
  simp only [jfac, h1, h2]; push_cast; ring

theorem actT_invShift (k : ℤ) (τ : ℂ) : actT (invShift k) τ = -1 / (τ + k) := by
  obtain ⟨h1, h2, -, -⟩ := invShift_entries k
  rw [actT, jfac_invShift]; simp only [nfac, h1, h2]; push_cast; ring

/-- **Bernoulli's inequality, multiplied out**: it needs no division, so it holds in every ordered commutative ring. -/
theorem pow_mul_one_add_le {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {r : R} (h0 : 0 ≤ r) (h1 : r ≤ 1) (N : ℕ) :
    r ^ N * (1 + N * (1 - r)) ≤ 1 := by
  induction N with
  | zero => simp
  | succ N ih =>
    refine le_trans ?_ ih
    have h2 : 0 ≤ r ^ N * ((1 - r) ^ 2 * (1 + N)) := by have := pow_nonneg h0 N; positivity
    push_cast
    linear_combination h2

/-- `N` steps with `T ≤ N (1 - r)` bring `T` below one. -/
theorem mul_pow_lt_one {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {T r : R} (h0 : 0 ≤ r) (h1 : r ≤ 1) {N : ℕ}
    (h : T ≤ N * (1 - r)) : T * r ^ N < 1 := by
  have h2 := pow_mul_one_add_le h0 h1 N
  have h3 := mul_le_mul_of_nonneg_right h (pow_nonneg h0 N)
  rcases h0.eq_or_lt with rfl | h0
  · rcases N with - | N
    · simp at h ⊢; exact h.trans_lt one_pos
    · simp
  · have := pow_pos h0 N; nlinarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
