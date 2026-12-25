import QOU.Core.MilnorK.Basic
import Mathlib.Tactic.FieldSimp

/-!
# PluckerTameSymbol

The tame symbol of the plane: symbols of determinants of vectors in `k²` and the Plücker relation `T₄ = 0`, the cocycle identity behind the Matsumoto central extension.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
namespace QOU.Core.MilnorK
section
variable {k : Type*} [Field k]

theorem sym2_self' (a : kˣ) : sym2 a a = sym2 (-1) a := by rw [sym2_self, sym2_neg_one_comm]

/-- the determinant of two vectors in the plane -/
def det (p q : k × k) : k := p.1 * q.2 - p.2 * q.1

theorem det_smul_left (s : k) (p q : k × k) : det (s • p) q = s * det p q := by simp only [det, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
theorem det_smul_right (s : k) (p q : k × k) : det p (s • q) = s * det p q := by simp only [det, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
theorem det_swap (p q : k × k) : det q p = -det p q := by simp only [det]; ring
theorem det_self (p : k × k) : det p p = 0 := by simp only [det]; ring
theorem det_swap_unit {d : kˣ} {p q : k × k} (h : (d : k) = det p q) : (((-1) * d : kˣ) : k) = det q p := by
  rw [det_swap, ← h]; push_cast; ring

/-- the symbol of two elements of `k`, zero when one of them is -/
def s2 [DecidableEq k] (x y : k) : MilnorK2 k :=
  if hx : x = 0 then 0 else if hy : y = 0 then 0 else sym2 (Units.mk0 x hx) (Units.mk0 y hy)

theorem s2_coe [DecidableEq k] (a b : kˣ) : s2 (a : k) (b : k) = sym2 a b := by
  unfold s2; rw [dif_neg a.ne_zero, dif_neg b.ne_zero, Units.mk0_val, Units.mk0_val]

variable [DecidableEq k]
/-- the ratio of two proportional vectors -/
def ratio (p q : k × k) : k := if q.1 = 0 then p.2 / q.2 else p.1 / q.1

/-- the determinant, or the ratio when the determinant vanishes -/
def E (p q : k × k) : k := if det p q = 0 then ratio p q else det p q

theorem ratio_smul {p : k × k} (hp : p ≠ 0) (s : k) : ratio (s • p) p = s := by
  obtain ⟨a, b⟩ := p
  unfold ratio
  simp only [Prod.smul_mk, smul_eq_mul]
  by_cases ha : a = 0
  · have hb : b ≠ 0 := fun hb => hp (by rw [ha, hb]; rfl)
    rw [if_pos ha]; exact mul_div_cancel_right₀ s hb
  · rw [if_neg ha]; exact mul_div_cancel_right₀ s ha

theorem E_same {p : k × k} (hp : p ≠ 0) (s r : kˣ) : E ((s : k) • p) ((r : k) • p) = ((s / r : kˣ) : k) := by
  have e : (s : k) • p = ((s / r : kˣ) : k) • ((r : k) • p) := by rw [smul_smul, Units.val_div_eq_div_val, div_mul_cancel₀ _ r.ne_zero]
  have hrp : (r : k) • p ≠ 0 := smul_ne_zero r.ne_zero hp
  unfold E
  rw [e, det_smul_left, det_self, mul_zero, if_pos rfl, ratio_smul hrp]

theorem E_cross {p p' : k × k} (d : kˣ) (hd : (d : k) = det p p') (s r : kˣ) : E ((s : k) • p) ((r : k) • p') = ((s * r * d : kˣ) : k) := by
  have h : det ((s : k) • p) ((r : k) • p') = ((s * r * d : kˣ) : k) := by
    rw [det_smul_left, det_smul_right, ← hd]; push_cast; ring
  unfold E
  rw [h, if_neg (Units.ne_zero _)]

theorem exists_smul' {p q : k × k} (hp : p ≠ 0) (hq : q ≠ 0) (h : det p q = 0) : ∃ t : kˣ, p = (t : k) • q := by
  obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q
  simp only [det] at h
  by_cases hc : c = 0
  · have hd : d ≠ 0 := fun h' => hq (by rw [hc, h']; rfl)
    have ha : a = 0 := by rw [hc, mul_zero, sub_zero] at h; exact (mul_eq_zero.1 h).resolve_right hd
    have hb : b ≠ 0 := fun h' => hp (by rw [ha, h']; rfl)
    refine ⟨Units.mk0 (b / d) (div_ne_zero hb hd), ?_⟩
    simp only [Units.val_mk0, Prod.smul_mk, smul_eq_mul, ha, hc, mul_zero, Prod.mk.injEq, true_and]; exact (div_mul_cancel₀ b hd).symm
  · have ha : a ≠ 0 := fun h' => hp (by
      have : b = 0 := by rw [h', zero_mul, zero_sub, neg_eq_zero] at h; exact (mul_eq_zero.1 h).resolve_right hc
      rw [h', this]; rfl)
    refine ⟨Units.mk0 (a / c) (div_ne_zero ha hc), ?_⟩
    simp only [Units.val_mk0, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
    constructor
    · exact (div_mul_cancel₀ a hc).symm
    · rw [div_eq_mul_inv]; linear_combination (-c⁻¹) * h - b * mul_inv_cancel₀ hc

theorem E_same' {p : k × k} (hp : p ≠ 0) (s : kˣ) : E ((s : k) • p) p = s := by
  have := E_same hp s 1
  rwa [Units.val_one, one_smul, div_one] at this

theorem E_ne_zero {p q : k × k} (hp : p ≠ 0) (hq : q ≠ 0) : E p q ≠ 0 := by
  by_cases h : det p q = 0
  · obtain ⟨t, rfl⟩ := exists_smul' hp hq h
    rw [E_same' hq]; exact t.ne_zero
  · unfold E; rwa [if_neg h]

/-- the homogeneous cocycle on three vectors -/
noncomputable def tau (p0 p1 p2 : k × k) : MilnorK2 k := s2 (E p1 p0 / E p2 p0) (E p2 p1 / E p2 p0)

/-- its coboundary on four vectors -/
noncomputable def T4 (q0 q1 q2 q3 : k × k) : MilnorK2 k := tau q0 q1 q2 - tau q0 q1 q3 + tau q0 q2 q3 - tau q1 q2 q3

theorem plucker {p0 p1 p2 p3 : k × k} {d10 d20 d30 d21 d31 d32 : kˣ} (hd10 : (d10 : k) = det p1 p0) (hd20 : (d20 : k) = det p2 p0)
    (hd30 : (d30 : k) = det p3 p0) (hd21 : (d21 : k) = det p2 p1) (hd31 : (d31 : k) = det p3 p1) (hd32 : (d32 : k) = det p3 p2) :
    (((d10 * d32 / (d20 * d31) : kˣ)) : k) + ((d30 * d21 / (d20 * d31) : kˣ) : k) = 1 := by
  have h1 := d20.ne_zero; have h2 := d31.ne_zero
  simp only [Units.val_div_eq_div_val, Units.val_mul]
  rw [← add_div, div_eq_one_iff_eq (mul_ne_zero h1 h2), hd10, hd20, hd30, hd21, hd31, hd32]
  simp only [det]; ring

theorem c4_0123 {p0 : k × k} (hp0 : p0 ≠ 0)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p0) ((t2 : k) • p0) ((t3 : k) • p0) = 0 := by
  unfold T4 tau
  simp only [E_same hp0 t1 t0, E_same hp0 t2 t0, E_same hp0 t3 t0, E_same hp0 t2 t1, E_same hp0 t3 t1, E_same hp0 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := 0) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew t3 t2]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3]
    abel
  · rfl

theorem c4_0_123 {p0 : k × k} {p1 : k × k} (hp0 : p0 ≠ 0) (hp1 : p1 ≠ 0)
    (d10 : kˣ) (hd10 : (d10 : k) = det p1 p0)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p1) ((t2 : k) • p1) ((t3 : k) • p1) = 0 := by
  unfold T4 tau
  simp only [E_cross d10 hd10 t1 t0, E_cross d10 hd10 t2 t0, E_cross d10 hd10 t3 t0, E_same hp1 t2 t1, E_same hp1 t3 t1, E_same hp1 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := 0) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d10 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d10 t1, sym2_skew t3 t2, sym2_skew d10 t2, sym2_skew d10 t3]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d10, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d10]
    abel
  · rfl

theorem c4_01_23 {p0 : k × k} {p2 : k × k} (hp0 : p0 ≠ 0) (hp2 : p2 ≠ 0)
    (d20 : kˣ) (hd20 : (d20 : k) = det p2 p0)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p0) ((t2 : k) • p2) ((t3 : k) • p2) = 0 := by
  unfold T4 tau
  simp only [E_same hp0 t1 t0, E_cross d20 hd20 t2 t0, E_cross d20 hd20 t3 t0, E_cross d20 hd20 t2 t1, E_cross d20 hd20 t3 t1, E_same hp2 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := 0) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d20 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d20 t1, sym2_skew t3 t2, sym2_skew d20 t2, sym2_skew d20 t3]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d20, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d20]
    abel
  · rfl

theorem c4_023_1 {p0 : k × k} {p1 : k × k} (hp0 : p0 ≠ 0) (hp1 : p1 ≠ 0)
    (d10 : kˣ) (hd10 : (d10 : k) = det p1 p0)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p1) ((t2 : k) • p0) ((t3 : k) • p0) = 0 := by
  unfold T4 tau
  simp only [E_cross d10 hd10 t1 t0, E_same hp0 t2 t0, E_same hp0 t3 t0, E_cross ((-1) * d10) (det_swap_unit hd10) t2 t1, E_cross ((-1) * d10) (det_swap_unit hd10) t3 t1, E_same hp0 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := 0) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d10 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d10 t1, sym2_skew t3 t2, sym2_skew d10 t2, sym2_skew d10 t3]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d10, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d10]
    abel
  · rfl

theorem c4_0_1_23 {p0 : k × k} {p1 : k × k} {p2 : k × k} (hp0 : p0 ≠ 0) (hp1 : p1 ≠ 0) (hp2 : p2 ≠ 0)
    (d10 : kˣ) (hd10 : (d10 : k) = det p1 p0)
    (d20 : kˣ) (hd20 : (d20 : k) = det p2 p0)
    (d21 : kˣ) (hd21 : (d21 : k) = det p2 p1)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p1) ((t2 : k) • p2) ((t3 : k) • p2) = 0 := by
  unfold T4 tau
  simp only [E_cross d10 hd10 t1 t0, E_cross d20 hd20 t2 t0, E_cross d20 hd20 t3 t0, E_cross d21 hd21 t2 t1, E_cross d21 hd21 t3 t1, E_same hp2 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := 0) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d10 t0, sym2_skew d20 t0, sym2_skew d21 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d10 t1, sym2_skew d20 t1, sym2_skew d21 t1, sym2_skew t3 t2, sym2_skew d10 t2, sym2_skew d20 t2, sym2_skew d21 t2, sym2_skew d10 t3, sym2_skew d20 t3, sym2_skew d21 t3, sym2_skew d20 d10, sym2_skew d21 d10, sym2_skew d21 d20]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d10, sym2_self' d20, sym2_self' d21, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d10, sym2_neg_one_comm d20, sym2_neg_one_comm d21]
    abel
  · rfl

theorem c4_012_3 {p0 : k × k} {p3 : k × k} (hp0 : p0 ≠ 0) (hp3 : p3 ≠ 0)
    (d30 : kˣ) (hd30 : (d30 : k) = det p3 p0)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p0) ((t2 : k) • p0) ((t3 : k) • p3) = 0 := by
  unfold T4 tau
  simp only [E_same hp0 t1 t0, E_same hp0 t2 t0, E_cross d30 hd30 t3 t0, E_same hp0 t2 t1, E_cross d30 hd30 t3 t1, E_cross d30 hd30 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := (-4 : ℤ) • sym2 (-1 : kˣ) t1) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d30 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d30 t1, sym2_skew t3 t2, sym2_skew d30 t2, sym2_skew d30 t3]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d30, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d30]
    abel
  · rw [sym2_neg_one_even (n := -4) (by decide) t1]
    try simp

theorem c4_03_12 {p0 : k × k} {p1 : k × k} (hp0 : p0 ≠ 0) (hp1 : p1 ≠ 0)
    (d10 : kˣ) (hd10 : (d10 : k) = det p1 p0)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p1) ((t2 : k) • p1) ((t3 : k) • p0) = 0 := by
  unfold T4 tau
  simp only [E_cross d10 hd10 t1 t0, E_cross d10 hd10 t2 t0, E_same hp0 t3 t0, E_same hp1 t2 t1, E_cross ((-1) * d10) (det_swap_unit hd10) t3 t1, E_cross ((-1) * d10) (det_swap_unit hd10) t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := (-6 : ℤ) • sym2 (-1 : kˣ) t1 + (2 : ℤ) • sym2 (-1 : kˣ) t2) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d10 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d10 t1, sym2_skew t3 t2, sym2_skew d10 t2, sym2_skew d10 t3]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d10, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d10]
    abel
  · rw [sym2_neg_one_even (n := -6) (by decide) t1]
    rw [sym2_neg_one_even (n := 2) (by decide) t2]
    simp

theorem c4_0_12_3 {p0 : k × k} {p1 : k × k} {p3 : k × k} (hp0 : p0 ≠ 0) (hp1 : p1 ≠ 0) (hp3 : p3 ≠ 0)
    (d10 : kˣ) (hd10 : (d10 : k) = det p1 p0)
    (d30 : kˣ) (hd30 : (d30 : k) = det p3 p0)
    (d31 : kˣ) (hd31 : (d31 : k) = det p3 p1)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p1) ((t2 : k) • p1) ((t3 : k) • p3) = 0 := by
  unfold T4 tau
  simp only [E_cross d10 hd10 t1 t0, E_cross d10 hd10 t2 t0, E_cross d30 hd30 t3 t0, E_same hp1 t2 t1, E_cross d31 hd31 t3 t1, E_cross d31 hd31 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := (-4 : ℤ) • sym2 (-1 : kˣ) t1) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d10 t0, sym2_skew d30 t0, sym2_skew d31 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d10 t1, sym2_skew d30 t1, sym2_skew d31 t1, sym2_skew t3 t2, sym2_skew d10 t2, sym2_skew d30 t2, sym2_skew d31 t2, sym2_skew d10 t3, sym2_skew d30 t3, sym2_skew d31 t3, sym2_skew d30 d10, sym2_skew d31 d10, sym2_skew d31 d30]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d10, sym2_self' d30, sym2_self' d31, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d10, sym2_neg_one_comm d30, sym2_neg_one_comm d31]
    abel
  · rw [sym2_neg_one_even (n := -4) (by decide) t1]
    try simp

theorem c4_02_13 {p0 : k × k} {p1 : k × k} (hp0 : p0 ≠ 0) (hp1 : p1 ≠ 0)
    (d10 : kˣ) (hd10 : (d10 : k) = det p1 p0)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p1) ((t2 : k) • p0) ((t3 : k) • p1) = 0 := by
  unfold T4 tau
  simp only [E_cross d10 hd10 t1 t0, E_same hp0 t2 t0, E_cross d10 hd10 t3 t0, E_cross ((-1) * d10) (det_swap_unit hd10) t2 t1, E_same hp1 t3 t1, E_cross d10 hd10 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := (6 : ℤ) • sym2 (-1 : kˣ) t0 + (-2 : ℤ) • sym2 (-1 : kˣ) t2) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d10 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d10 t1, sym2_skew t3 t2, sym2_skew d10 t2, sym2_skew d10 t3]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d10, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d10]
    abel
  · rw [sym2_neg_one_even (n := 6) (by decide) t0]
    rw [sym2_neg_one_even (n := -2) (by decide) t2]
    simp

theorem c4_013_2 {p0 : k × k} {p2 : k × k} (hp0 : p0 ≠ 0) (hp2 : p2 ≠ 0)
    (d20 : kˣ) (hd20 : (d20 : k) = det p2 p0)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p0) ((t2 : k) • p2) ((t3 : k) • p0) = 0 := by
  unfold T4 tau
  simp only [E_same hp0 t1 t0, E_cross d20 hd20 t2 t0, E_same hp0 t3 t0, E_cross d20 hd20 t2 t1, E_same hp0 t3 t1, E_cross ((-1) * d20) (det_swap_unit hd20) t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := (-2 : ℤ) • sym2 (-1 : kˣ) t1 + (6 : ℤ) • sym2 (-1 : kˣ) t0) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d20 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d20 t1, sym2_skew t3 t2, sym2_skew d20 t2, sym2_skew d20 t3]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d20, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d20]
    abel
  · rw [sym2_neg_one_even (n := -2) (by decide) t1]
    rw [sym2_neg_one_even (n := 6) (by decide) t0]
    simp

theorem c4_0_13_2 {p0 : k × k} {p1 : k × k} {p2 : k × k} (hp0 : p0 ≠ 0) (hp1 : p1 ≠ 0) (hp2 : p2 ≠ 0)
    (d10 : kˣ) (hd10 : (d10 : k) = det p1 p0)
    (d20 : kˣ) (hd20 : (d20 : k) = det p2 p0)
    (d21 : kˣ) (hd21 : (d21 : k) = det p2 p1)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p1) ((t2 : k) • p2) ((t3 : k) • p1) = 0 := by
  unfold T4 tau
  simp only [E_cross d10 hd10 t1 t0, E_cross d20 hd20 t2 t0, E_cross d10 hd10 t3 t0, E_cross d21 hd21 t2 t1, E_same hp1 t3 t1, E_cross ((-1) * d21) (det_swap_unit hd21) t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := (-2 : ℤ) • sym2 (-1 : kˣ) t1 + (2 : ℤ) • sym2 (-1 : kˣ) d20 + (-2 : ℤ) • sym2 (-1 : kˣ) d21) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d10 t0, sym2_skew d20 t0, sym2_skew d21 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d10 t1, sym2_skew d20 t1, sym2_skew d21 t1, sym2_skew t3 t2, sym2_skew d10 t2, sym2_skew d20 t2, sym2_skew d21 t2, sym2_skew d10 t3, sym2_skew d20 t3, sym2_skew d21 t3, sym2_skew d20 d10, sym2_skew d21 d10, sym2_skew d21 d20]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d10, sym2_self' d20, sym2_self' d21, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d10, sym2_neg_one_comm d20, sym2_neg_one_comm d21]
    abel
  · rw [sym2_neg_one_even (n := -2) (by decide) t1]
    rw [sym2_neg_one_even (n := 2) (by decide) d20]
    rw [sym2_neg_one_even (n := -2) (by decide) d21]
    simp

theorem c4_01_2_3 {p0 : k × k} {p2 : k × k} {p3 : k × k} (hp0 : p0 ≠ 0) (hp2 : p2 ≠ 0) (hp3 : p3 ≠ 0)
    (d20 : kˣ) (hd20 : (d20 : k) = det p2 p0)
    (d30 : kˣ) (hd30 : (d30 : k) = det p3 p0)
    (d32 : kˣ) (hd32 : (d32 : k) = det p3 p2)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p0) ((t2 : k) • p2) ((t3 : k) • p3) = 0 := by
  unfold T4 tau
  simp only [E_same hp0 t1 t0, E_cross d20 hd20 t2 t0, E_cross d30 hd30 t3 t0, E_cross d20 hd20 t2 t1, E_cross d30 hd30 t3 t1, E_cross d32 hd32 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := 0) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d20 t0, sym2_skew d30 t0, sym2_skew d32 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d20 t1, sym2_skew d30 t1, sym2_skew d32 t1, sym2_skew t3 t2, sym2_skew d20 t2, sym2_skew d30 t2, sym2_skew d32 t2, sym2_skew d20 t3, sym2_skew d30 t3, sym2_skew d32 t3, sym2_skew d30 d20, sym2_skew d32 d20, sym2_skew d32 d30]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d20, sym2_self' d30, sym2_self' d32, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d20, sym2_neg_one_comm d30, sym2_neg_one_comm d32]
    abel
  · rfl

theorem c4_02_1_3 {p0 : k × k} {p1 : k × k} {p3 : k × k} (hp0 : p0 ≠ 0) (hp1 : p1 ≠ 0) (hp3 : p3 ≠ 0)
    (d10 : kˣ) (hd10 : (d10 : k) = det p1 p0)
    (d30 : kˣ) (hd30 : (d30 : k) = det p3 p0)
    (d31 : kˣ) (hd31 : (d31 : k) = det p3 p1)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p1) ((t2 : k) • p0) ((t3 : k) • p3) = 0 := by
  unfold T4 tau
  simp only [E_cross d10 hd10 t1 t0, E_same hp0 t2 t0, E_cross d30 hd30 t3 t0, E_cross ((-1) * d10) (det_swap_unit hd10) t2 t1, E_cross d31 hd31 t3 t1, E_cross d30 hd30 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := (2 : ℤ) • sym2 (-1 : kˣ) t1 + (6 : ℤ) • sym2 (-1 : kˣ) t0 + (2 : ℤ) • sym2 (-1 : kˣ) d10 + (-2 : ℤ) • sym2 (-1 : kˣ) t2 + (-2 : ℤ) • sym2 (-1 : kˣ) d30) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d10 t0, sym2_skew d30 t0, sym2_skew d31 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d10 t1, sym2_skew d30 t1, sym2_skew d31 t1, sym2_skew t3 t2, sym2_skew d10 t2, sym2_skew d30 t2, sym2_skew d31 t2, sym2_skew d10 t3, sym2_skew d30 t3, sym2_skew d31 t3, sym2_skew d30 d10, sym2_skew d31 d10, sym2_skew d31 d30]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d10, sym2_self' d30, sym2_self' d31, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d10, sym2_neg_one_comm d30, sym2_neg_one_comm d31]
    abel
  · rw [sym2_neg_one_even (n := 2) (by decide) t1]
    rw [sym2_neg_one_even (n := 6) (by decide) t0]
    rw [sym2_neg_one_even (n := 2) (by decide) d10]
    rw [sym2_neg_one_even (n := -2) (by decide) t2]
    rw [sym2_neg_one_even (n := -2) (by decide) d30]
    simp

theorem c4_03_1_2 {p0 : k × k} {p1 : k × k} {p2 : k × k} (hp0 : p0 ≠ 0) (hp1 : p1 ≠ 0) (hp2 : p2 ≠ 0)
    (d10 : kˣ) (hd10 : (d10 : k) = det p1 p0)
    (d20 : kˣ) (hd20 : (d20 : k) = det p2 p0)
    (d21 : kˣ) (hd21 : (d21 : k) = det p2 p1)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p1) ((t2 : k) • p2) ((t3 : k) • p0) = 0 := by
  unfold T4 tau
  simp only [E_cross d10 hd10 t1 t0, E_cross d20 hd20 t2 t0, E_same hp0 t3 t0, E_cross d21 hd21 t2 t1, E_cross ((-1) * d10) (det_swap_unit hd10) t3 t1, E_cross ((-1) * d20) (det_swap_unit hd20) t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := (-2 : ℤ) • sym2 (-1 : kˣ) t1 + (4 : ℤ) • sym2 (-1 : kˣ) d20 + (-4 : ℤ) • sym2 (-1 : kˣ) d10 + (2 : ℤ) • sym2 (-1 : kˣ) t2) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d10 t0, sym2_skew d20 t0, sym2_skew d21 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d10 t1, sym2_skew d20 t1, sym2_skew d21 t1, sym2_skew t3 t2, sym2_skew d10 t2, sym2_skew d20 t2, sym2_skew d21 t2, sym2_skew d10 t3, sym2_skew d20 t3, sym2_skew d21 t3, sym2_skew d20 d10, sym2_skew d21 d10, sym2_skew d21 d20]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d10, sym2_self' d20, sym2_self' d21, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d10, sym2_neg_one_comm d20, sym2_neg_one_comm d21]
    abel
  · rw [sym2_neg_one_even (n := -2) (by decide) t1]
    rw [sym2_neg_one_even (n := 4) (by decide) d20]
    rw [sym2_neg_one_even (n := -4) (by decide) d10]
    rw [sym2_neg_one_even (n := 2) (by decide) t2]
    simp

theorem c4_0_1_2_3 {p0 : k × k} {p1 : k × k} {p2 : k × k} {p3 : k × k} (hp0 : p0 ≠ 0) (hp1 : p1 ≠ 0) (hp2 : p2 ≠ 0) (hp3 : p3 ≠ 0)
    (d10 : kˣ) (hd10 : (d10 : k) = det p1 p0)
    (d20 : kˣ) (hd20 : (d20 : k) = det p2 p0)
    (d21 : kˣ) (hd21 : (d21 : k) = det p2 p1)
    (d30 : kˣ) (hd30 : (d30 : k) = det p3 p0)
    (d31 : kˣ) (hd31 : (d31 : k) = det p3 p1)
    (d32 : kˣ) (hd32 : (d32 : k) = det p3 p2)
    (t0 t1 t2 t3 : kˣ) :
    T4 ((t0 : k) • p0) ((t1 : k) • p1) ((t2 : k) • p2) ((t3 : k) • p3) = 0 := by
  unfold T4 tau
  simp only [E_cross d10 hd10 t1 t0, E_cross d20 hd20 t2 t0, E_cross d30 hd30 t3 t0, E_cross d21 hd21 t2 t1, E_cross d31 hd31 t3 t1, E_cross d32 hd32 t3 t2, ← Units.val_div_eq_div_val, s2_coe]
  refine Eq.trans (b := sym2 (d10 * d32 / (d20 * d31)) (d30 * d21 / (d20 * d31)) + (-2 : ℤ) • sym2 (-1 : kˣ) d31) ?_ ?_
  · simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, sym2_mul_left, sym2_mul_right, sym2_inv_left, sym2_inv_right]
    try simp only [sym2_skew t1 t0, sym2_skew t2 t0, sym2_skew t3 t0, sym2_skew d10 t0, sym2_skew d20 t0, sym2_skew d21 t0, sym2_skew d30 t0, sym2_skew d31 t0, sym2_skew d32 t0, sym2_skew t2 t1, sym2_skew t3 t1, sym2_skew d10 t1, sym2_skew d20 t1, sym2_skew d21 t1, sym2_skew d30 t1, sym2_skew d31 t1, sym2_skew d32 t1, sym2_skew t3 t2, sym2_skew d10 t2, sym2_skew d20 t2, sym2_skew d21 t2, sym2_skew d30 t2, sym2_skew d31 t2, sym2_skew d32 t2, sym2_skew d10 t3, sym2_skew d20 t3, sym2_skew d21 t3, sym2_skew d30 t3, sym2_skew d31 t3, sym2_skew d32 t3, sym2_skew d20 d10, sym2_skew d21 d10, sym2_skew d30 d10, sym2_skew d31 d10, sym2_skew d32 d10, sym2_skew d21 d20, sym2_skew d30 d20, sym2_skew d31 d20, sym2_skew d32 d20, sym2_skew d31 d21, sym2_skew d32 d21, sym2_skew d21 d30, sym2_skew d31 d30, sym2_skew d32 d30, sym2_skew d32 d31]
    try simp only [sym2_self' t0, sym2_self' t1, sym2_self' t2, sym2_self' t3, sym2_self' d10, sym2_self' d20, sym2_self' d21, sym2_self' d30, sym2_self' d31, sym2_self' d32, sym2_neg_one_comm t0, sym2_neg_one_comm t1, sym2_neg_one_comm t2, sym2_neg_one_comm t3, sym2_neg_one_comm d10, sym2_neg_one_comm d20, sym2_neg_one_comm d21, sym2_neg_one_comm d30, sym2_neg_one_comm d31, sym2_neg_one_comm d32]
    abel
  · rw [sym2_steinberg (plucker hd10 hd20 hd30 hd21 hd31 hd32), zero_add]
    rw [sym2_neg_one_even (n := -2) (by decide) d31]
    try simp
theorem par_symm {p q : k × k} (h : det p q = 0) : det q p = 0 := by rw [det_swap, h, neg_zero]

theorem par_trans {a b c : k × k} (hb : b ≠ 0) (h1 : det a b = 0) (h2 : det b c = 0) : det a c = 0 := by
  obtain ⟨b1, b2⟩ := b
  simp only [det] at *
  by_cases e : b1 = 0
  · have : b2 ≠ 0 := fun h => hb (by rw [e, h]; rfl)
    refine (mul_eq_zero.1 (?_ : b2 * (a.1 * c.2 - a.2 * c.1) = 0)).resolve_left this
    linear_combination a.2 * h2 + c.2 * h1
  · refine (mul_eq_zero.1 (?_ : b1 * (a.1 * c.2 - a.2 * c.1) = 0)).resolve_left e
    linear_combination a.1 * h2 + c.1 * h1

theorem exists_smul {p q : k × k} (hp : p ≠ 0) (hq : q ≠ 0) (h : det p q = 0) : ∃ t : kˣ, p = (t : k) • q := by
  obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q
  simp only [det] at h
  by_cases hc : c = 0
  · have hd : d ≠ 0 := fun h' => hq (by rw [hc, h']; rfl)
    have ha : a = 0 := by rw [hc, mul_zero, sub_zero] at h; exact (mul_eq_zero.1 h).resolve_right hd
    have hb : b ≠ 0 := fun h' => hp (by rw [ha, h']; rfl)
    refine ⟨Units.mk0 (b / d) (div_ne_zero hb hd), ?_⟩
    simp only [Units.val_mk0, Prod.smul_mk, smul_eq_mul, ha, hc, mul_zero, Prod.mk.injEq, true_and]; exact (div_mul_cancel₀ b hd).symm
  · have ha : a ≠ 0 := fun h' => hp (by
      have : b = 0 := by rw [h', zero_mul, zero_sub, neg_eq_zero] at h; exact (mul_eq_zero.1 h).resolve_right hc
      rw [h', this]; rfl)
    refine ⟨Units.mk0 (a / c) (div_ne_zero ha hc), ?_⟩
    simp only [Units.val_mk0, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
    constructor
    · exact (div_mul_cancel₀ a hc).symm
    · rw [div_eq_mul_inv]; linear_combination (-c⁻¹) * h - b * mul_inv_cancel₀ hc

/-- **the cocycle identity on four nonzero vectors** -/
theorem T4_eq_zero {q0 q1 q2 q3 : k × k} (hq0 : q0 ≠ 0) (hq1 : q1 ≠ 0) (hq2 : q2 ≠ 0) (hq3 : q3 ≠ 0) : T4 q0 q1 q2 q3 = 0 := by
  by_cases h10 : det q1 q0 = 0
  · by_cases h20 : det q2 q0 = 0
    · by_cases h30 : det q3 q0 = 0
      · by_cases h21 : det q2 q1 = 0
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · obtain ⟨t1, e1⟩ := exists_smul hq1 hq0 h10
              obtain ⟨t2, e2⟩ := exists_smul hq2 hq0 h20
              obtain ⟨t3, e3⟩ := exists_smul hq3 hq0 h30
              subst e1
              subst e2
              subst e3
              have := c4_0123 hq0 1 t1 t2 t3
              simpa only [Units.val_one, one_smul] using this
            · exact absurd (par_symm (par_trans hq0 h20 (par_symm h30))) h32
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq0 h10 (par_symm h30))) h31
            · exact absurd (par_symm (par_trans hq0 h10 (par_symm h30))) h31
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq0 h10 (par_symm h20))) h21
            · exact absurd (par_symm (par_trans hq0 h10 (par_symm h20))) h21
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq0 h10 (par_symm h20))) h21
            · exact absurd (par_symm (par_trans hq0 h10 (par_symm h20))) h21
      · by_cases h21 : det q2 q1 = 0
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h31))) h30
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h31))) h30
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) (par_symm h32))) h30
            · obtain ⟨t1, e1⟩ := exists_smul hq1 hq0 h10
              obtain ⟨t2, e2⟩ := exists_smul hq2 hq0 h20
              subst e1
              subst e2
              have := c4_012_3 hq0 hq3 (Units.mk0 _ h30) rfl 1 t1 t2 1
              simpa only [Units.val_one, one_smul] using this
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h31))) h30
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h31))) h30
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) (par_symm h32))) h30
            · exact absurd (par_symm (par_trans hq0 h10 (par_symm h20))) h21
    · by_cases h30 : det q3 q0 = 0
      · by_cases h21 : det q2 q1 = 0
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h21))) h20
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h21))) h20
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h21))) h20
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h21))) h20
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq3 (par_symm h30) h32)) h20
            · obtain ⟨t1, e1⟩ := exists_smul hq1 hq0 h10
              obtain ⟨t3, e3⟩ := exists_smul hq3 hq0 h30
              subst e1
              subst e3
              have := c4_013_2 hq0 hq2 (Units.mk0 _ h20) rfl 1 t1 1 t3
              simpa only [Units.val_one, one_smul] using this
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq3 (par_symm h30) h32)) h20
            · exact absurd (par_symm (par_trans hq0 h10 (par_symm h30))) h31
      · by_cases h21 : det q2 q1 = 0
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h21))) h20
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h21))) h20
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h21))) h20
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h21))) h20
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h31))) h30
            · exact absurd (par_symm (par_trans hq1 (par_symm h10) (par_symm h31))) h30
          · by_cases h32 : det q3 q2 = 0
            · obtain ⟨t1, e1⟩ := exists_smul hq1 hq0 h10
              obtain ⟨t3, e3⟩ := exists_smul hq3 hq2 h32
              subst e1
              subst e3
              have := c4_01_23 hq0 hq2 (Units.mk0 _ h20) rfl 1 t1 1 t3
              simpa only [Units.val_one, one_smul] using this
            · obtain ⟨t1, e1⟩ := exists_smul hq1 hq0 h10
              subst e1
              have := c4_01_2_3 hq0 hq2 hq3 (Units.mk0 _ h20) rfl (Units.mk0 _ h30) rfl (Units.mk0 _ h32) rfl 1 t1 1 1
              simpa only [Units.val_one, one_smul] using this
  · by_cases h20 : det q2 q0 = 0
    · by_cases h30 : det q3 q0 = 0
      · by_cases h21 : det q2 q1 = 0
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) h21)) h10
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) h21)) h10
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) h21)) h10
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) h21)) h10
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq3 (par_symm h30) h31)) h10
            · exact absurd (par_symm (par_trans hq3 (par_symm h30) h31)) h10
          · by_cases h32 : det q3 q2 = 0
            · obtain ⟨t2, e2⟩ := exists_smul hq2 hq0 h20
              obtain ⟨t3, e3⟩ := exists_smul hq3 hq0 h30
              subst e2
              subst e3
              have := c4_023_1 hq0 hq1 (Units.mk0 _ h10) rfl 1 1 t2 t3
              simpa only [Units.val_one, one_smul] using this
            · exact absurd (par_symm (par_trans hq0 h20 (par_symm h30))) h32
      · by_cases h21 : det q2 q1 = 0
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) h21)) h10
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) h21)) h10
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) h21)) h10
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) h21)) h10
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) (par_symm h32))) h30
            · obtain ⟨t2, e2⟩ := exists_smul hq2 hq0 h20
              obtain ⟨t3, e3⟩ := exists_smul hq3 hq1 h31
              subst e2
              subst e3
              have := c4_02_13 hq0 hq1 (Units.mk0 _ h10) rfl 1 1 t2 t3
              simpa only [Units.val_one, one_smul] using this
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq2 (par_symm h20) (par_symm h32))) h30
            · obtain ⟨t2, e2⟩ := exists_smul hq2 hq0 h20
              subst e2
              have := c4_02_1_3 hq0 hq1 hq3 (Units.mk0 _ h10) rfl (Units.mk0 _ h30) rfl (Units.mk0 _ h31) rfl 1 1 t2 1
              simpa only [Units.val_one, one_smul] using this
    · by_cases h30 : det q3 q0 = 0
      · by_cases h21 : det q2 q1 = 0
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq3 (par_symm h30) h31)) h10
            · exact absurd (par_symm (par_trans hq3 (par_symm h30) h31)) h10
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq3 (par_symm h30) h32)) h20
            · obtain ⟨t2, e2⟩ := exists_smul hq2 hq1 h21
              obtain ⟨t3, e3⟩ := exists_smul hq3 hq0 h30
              subst e2
              subst e3
              have := c4_03_12 hq0 hq1 (Units.mk0 _ h10) rfl 1 1 t2 t3
              simpa only [Units.val_one, one_smul] using this
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq3 (par_symm h30) h31)) h10
            · exact absurd (par_symm (par_trans hq3 (par_symm h30) h31)) h10
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq3 (par_symm h30) h32)) h20
            · obtain ⟨t3, e3⟩ := exists_smul hq3 hq0 h30
              subst e3
              have := c4_03_1_2 hq0 hq1 hq2 (Units.mk0 _ h10) rfl (Units.mk0 _ h20) rfl (Units.mk0 _ h21) rfl 1 1 1 t3
              simpa only [Units.val_one, one_smul] using this
      · by_cases h21 : det q2 q1 = 0
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · obtain ⟨t2, e2⟩ := exists_smul hq2 hq1 h21
              obtain ⟨t3, e3⟩ := exists_smul hq3 hq1 h31
              subst e2
              subst e3
              have := c4_0_123 hq0 hq1 (Units.mk0 _ h10) rfl 1 1 t2 t3
              simpa only [Units.val_one, one_smul] using this
            · exact absurd (par_symm (par_trans hq1 h21 (par_symm h31))) h32
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq2 (par_symm h21) (par_symm h32))) h31
            · obtain ⟨t2, e2⟩ := exists_smul hq2 hq1 h21
              subst e2
              have := c4_0_12_3 hq0 hq1 hq3 (Units.mk0 _ h10) rfl (Units.mk0 _ h30) rfl (Units.mk0 _ h31) rfl 1 1 t2 1
              simpa only [Units.val_one, one_smul] using this
        · by_cases h31 : det q3 q1 = 0
          · by_cases h32 : det q3 q2 = 0
            · exact absurd (par_symm (par_trans hq3 (par_symm h31) h32)) h21
            · obtain ⟨t3, e3⟩ := exists_smul hq3 hq1 h31
              subst e3
              have := c4_0_13_2 hq0 hq1 hq2 (Units.mk0 _ h10) rfl (Units.mk0 _ h20) rfl (Units.mk0 _ h21) rfl 1 1 1 t3
              simpa only [Units.val_one, one_smul] using this
          · by_cases h32 : det q3 q2 = 0
            · obtain ⟨t3, e3⟩ := exists_smul hq3 hq2 h32
              subst e3
              have := c4_0_1_23 hq0 hq1 hq2 (Units.mk0 _ h10) rfl (Units.mk0 _ h20) rfl (Units.mk0 _ h21) rfl 1 1 1 t3
              simpa only [Units.val_one, one_smul] using this
            · have := c4_0_1_2_3 hq0 hq1 hq2 hq3 (Units.mk0 _ h10) rfl (Units.mk0 _ h20) rfl (Units.mk0 _ h21) rfl (Units.mk0 _ h30) rfl (Units.mk0 _ h31) rfl (Units.mk0 _ h32) rfl 1 1 1 1
              simpa only [Units.val_one, one_smul] using this


end
end QOU.Core.MilnorK
