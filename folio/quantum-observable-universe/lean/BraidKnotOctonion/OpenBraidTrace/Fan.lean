import BraidKnotOctonion.OpenBraidTrace.Curve

/-!
# The fan of tetrahedra

`FanData n`: units `T`, `g` and the units `V i = 1 + T^i / (T g²)`, `i ≤ n + 2`. The `n + 1` shapes are
`V (i+1)² / (V i · V (i+2))`. `fan_sum`: inside the fan they telescope, one five-term relation for each step.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

variable {R G : Type*} [CommRing R] [AddCommGroup G] {L : Rˣ → G}

/-- A fan: `V i = 1 - y i` for the geometric sequence `y i = -T^i / (T g²)`. The equations of `T`, `g` and `n` are those
of the saddle curve. -/
structure FanData (R : Type*) [CommRing R] (n : ℕ) where
  (T g h a b : Rˣ)
  V : ℕ → Rˣ
  hh : (h : R) = g + 1
  ha : (a : R) = g ^ 2 + 1
  hb : (b : R) = g ^ 2 + T
  eT : (T : R) * (g * (g + 1)) = g - 1
  en : (T : R) ^ n = g ^ 4
  hV : ∀ i ≤ n + 2, (V i : R) = 1 + ((T ^ i / (T * g ^ 2) : Rˣ) : R)

namespace FanData

variable {n : ℕ} (D : FanData R n)

/-- Minus the position of the `i`-th letter. -/
def y (i : ℕ) : Rˣ := D.T ^ i / (D.T * D.g ^ 2)

/-- `1 - T`. -/
def w : Rˣ := D.a / (D.g * D.h)

/-- The shapes. -/
def shape (i : ℕ) : Rˣ := D.V (i + 1) ^ 2 / (D.V i * D.V (i + 2))

/-- The complementary shapes. -/
def coshape (i : ℕ) : Rˣ := D.y (i + 1) * D.w ^ 2 / (D.T * (D.V i * D.V (i + 2)))

theorem hw : (D.w : R) = 1 - D.T := by
  rw [w, div_eq_mul_inv, Units.val_mul, Units.mul_inv_eq_iff_eq_mul, Units.val_mul, D.ha, D.hh]
  linear_combination D.eT

theorem y_succ (i : ℕ) : D.y (i + 1) = D.T * D.y i := by simp only [y, pow_succ]; mono

theorem one_sub_shape {i : ℕ} (hi : i ≤ n) : 1 - (D.shape i : R) = D.coshape i := by
  have e0 := D.hV i (by omega)
  have e1 := D.hV (i + 1) (by omega)
  have e2 := D.hV (i + 2) (by omega)
  change _ = 1 + (D.y i : R) at e0
  change _ = 1 + (D.y (i + 1) : R) at e1
  change _ = 1 + (D.y (i + 2) : R) at e2
  have hc : D.coshape i = D.y i * D.w ^ 2 / (D.V i * D.V (i + 2)) := by rw [coshape, y_succ]; mono
  rw [hc, shape, div_eq_mul_inv, div_eq_mul_inv, Units.val_mul, Units.val_mul]
  have e := (D.V i * D.V (i + 2)).mul_inv
  have h : ((D.V i * D.V (i + 2) : Rˣ) : R) - ((D.V (i + 1) ^ 2 : Rˣ) : R) = ((D.y i * D.w ^ 2 : Rˣ) : R) := by
    push_cast
    rw [e0, e1, e2, D.hw, y_succ, y_succ]; push_cast; ring
  linear_combination ((D.V i * D.V (i + 2))⁻¹ : Rˣ) * h - e

/-- The boundary term of the fan. -/
def edge (L : Rˣ → G) (i : ℕ) : G := L (D.V (i + 1) / (D.T * D.V i)) - L (-(D.V (i + 1) / (D.y i * D.w)))

/-- One step of the fan is one five-term relation. -/
theorem fan_step (hL : IsDilog L) {i : ℕ} (hi : i ≤ n) : L (D.shape i) = D.edge L i - D.edge L (i + 1) := by
  have e0 : (D.V i : R) = 1 + D.y i := D.hV i (by omega)
  have e1 : (D.V (i + 1) : R) = 1 + D.y (i + 1) := D.hV (i + 1) (by omega)
  have e2 : (D.V (i + 2) : R) = 1 + D.y (i + 2) := D.hV (i + 2) (by omega)
  have hw := D.hw
  have ys := D.y_succ i
  have ys' := D.y_succ (i + 1)
  have r := D.one_sub_shape hi
  have rc : D.coshape i = D.y i * D.w ^ 2 / (D.V i * D.V (i + 2)) := by rw [coshape, y_succ]; mono
  rw [shape, rc] at r
  simp only [shape, edge]
  rw [show i + 1 + 1 = i + 2 from rfl]
  generalize D.V i = v0 at *
  generalize D.V (i + 1) = v1 at *
  generalize D.V (i + 2) = v2 at *
  generalize D.w = w at *
  rw [ys'] at e2
  rw [ys] at e1 e2 ⊢
  generalize D.y i = y at *
  generalize D.T = T at *
  push_cast at e1 e2
  have q1 : 1 - ((v1 / (T * v0) : Rˣ) : R) = (-(w / (T * v0)) : Rˣ) :=
    rel_pn rfl rfl (by push_cast; rw [e0, e1, hw]; ring)
  have q2 : 1 - ((v2 / (T * v1) : Rˣ) : R) = (-(w / (T * v1)) : Rˣ) :=
    rel_pn rfl rfl (by push_cast; rw [e1, e2, hw]; ring)
  have q3 : 1 - ((v1 / v0 : Rˣ) : R) = (y * w / v0 : Rˣ) := rel_pp rfl rfl (by push_cast; rw [e0, e1, hw]; ring)
  have q4 : 1 - ((v2 / v1 : Rˣ) : R) = (T * y * w / v1 : Rˣ) := rel_pp rfl rfl (by push_cast; rw [e1, e2, hw]; ring)
  have k := five hL (x := v1 / (T * v0)) (y := v2 / (T * v1)) (x1 := -(w / (T * v0))) (y1 := -(w / (T * v1)))
    (m3 := (v1 ^ 2 / (v0 * v2))⁻¹) (m4 := v2 / v1) (m5 := v1 / v0) q1 q2 (inv1 r) (by mono) (by mono) (by mono)
  rw [hL.inv _ _ r] at k
  rw [orb_qinv hL q3 (X := -(v1 / (y * w))) (by mono), orb_qinv hL q4 (X := -(v2 / (T * y * w))) (by mono)]
  linear_combination (norm := module) -k

theorem fan_sum (hL : IsDilog L) : ∀ m ≤ n, ∑ i ∈ Finset.range m, L (D.shape (i + 1)) = D.edge L 1 - D.edge L (m + 1)
  | 0, _ => by simp
  | m + 1, h => by
    rw [Finset.sum_range_succ, fan_sum hL m (by omega), D.fan_step hL (by omega : m + 1 ≤ n)]; abel

/-! ### The two ends of the fan -/

theorem V_one : D.V 1 = D.a / D.g ^ 2 := Units.ext (by
  rw [D.hV 1 (by omega), pow_one, show D.T / (D.T * D.g ^ 2) = (D.g ^ 2)⁻¹ by mono, div_eq_mul_inv, Units.val_mul, D.ha]
  have := (D.g ^ 2).mul_inv
  push_cast at this ⊢; linear_combination -this)

theorem V_two : D.V 2 = D.b / D.g ^ 2 := Units.ext (by
  rw [D.hV 2 (by omega), show D.T ^ 2 / (D.T * D.g ^ 2) = D.T * (D.g ^ 2)⁻¹ by mono, div_eq_mul_inv, Units.val_mul, Units.val_mul, D.hb]
  have := (D.g ^ 2).mul_inv
  push_cast at this ⊢; linear_combination -this)

theorem a_div_h : ((D.a / D.h : Rˣ) : R) = 1 + D.T * D.g ^ 2 := by
  rw [div_eq_mul_inv, Units.val_mul, Units.mul_inv_eq_iff_eq_mul, D.ha, D.hh]; linear_combination -D.g * D.eT

theorem V_zero : D.V 0 = D.a / D.h / (D.T * D.g ^ 2) := Units.ext (by
  rw [D.hV 0 (by omega), pow_zero, one_div, div_eq_mul_inv, Units.val_mul, a_div_h]
  have := (D.T * D.g ^ 2).mul_inv
  push_cast at this ⊢; linear_combination -this)

theorem T_pow : D.T ^ n = D.g ^ 4 := Units.ext (by push_cast; exact D.en)

theorem V_last : D.V n = D.b / D.T := Units.ext (by
  rw [D.hV n (by omega), T_pow, show D.g ^ 4 / (D.T * D.g ^ 2) = D.g ^ 2 * D.T⁻¹ by mono, div_eq_mul_inv, Units.val_mul, Units.val_mul, D.hb]
  have := D.T.mul_inv
  push_cast; linear_combination -this)

theorem V_last_one : D.V (n + 1) = D.a := Units.ext (by
  rw [D.hV (n + 1) (by omega), pow_succ, T_pow, show D.g ^ 4 * D.T / (D.T * D.g ^ 2) = D.g ^ 2 by mono, D.ha]
  push_cast; ring)

theorem V_last_two : D.V (n + 2) = D.a / D.h := Units.ext (by
  rw [D.hV (n + 2) le_rfl, pow_add, T_pow, show D.g ^ 4 * D.T ^ 2 / (D.T * D.g ^ 2) = D.T * D.g ^ 2 by mono, a_div_h]
  push_cast; ring)

/-- The shape at both ends. -/
def s : Rˣ := D.T * D.a * D.h / D.b

theorem shape_zero : D.shape 0 = D.s := by
  rw [shape, s, zero_add, zero_add, V_zero, V_one, V_two]; mono

theorem shape_last : D.shape n = D.s := by rw [shape, s, V_last, V_last_one, V_last_two]; mono

/-- `g² + g - 1` and `g - 1`, as units. -/
def q : Rˣ := D.b * D.g * D.h / D.a

def m : Rˣ := D.T * D.g * D.h

theorem hm : (D.m : R) = D.g - 1 := by rw [m]; push_cast; rw [D.hh]; linear_combination D.eT

theorem hq : (D.q : R) = D.g ^ 2 + D.g - 1 := by
  rw [q, div_eq_mul_inv, Units.val_mul, Units.mul_inv_eq_iff_eq_mul]
  push_cast; rw [D.ha, D.hb, D.hh]; linear_combination D.eT

/-- **The sum over all `n + 1` shapes**, in terms of the two end shapes. -/
theorem shape_sum (hL : IsDilog L) (hn : 1 ≤ n) : ∑ i ∈ Finset.range (n + 1), L (D.shape i) =
    (-2 : ℤ) • L (1 / (D.q / D.m)) + (-2 : ℤ) • L (D.g * D.h / D.q) + (2 : ℤ) • L D.s := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have hm := D.hm
  have hq := D.hq
  have hh := D.hh
  have r1 : 1 - ((1 / (D.q / D.m) : Rˣ) : R) = (D.g ^ 2 / D.q : Rˣ) :=
    rel_pp (N := D.m) (D := D.q) (by mono) rfl (by push_cast; rw [hq, hm]; ring)
  have r2 : 1 - ((D.g * D.h / D.q : Rˣ) : R) = (-(1 / D.q) : Rˣ) := rel_pn rfl rfl (by push_cast; rw [hq, hh]; ring)
  rw [Finset.sum_range_succ, Finset.sum_range_succ', shape_zero, shape_last, D.fan_sum hL k (by omega)]
  simp only [edge]
  rw [V_one, V_two, V_last, V_last_one]
  rw [orb_inv hL r1 (X := D.b / D.g ^ 2 / (D.T * (D.a / D.g ^ 2))) (by simp only [q, m]; mono),
    orb_coinv hL r2 (X := -(D.b / D.g ^ 2 / (D.y 1 * D.w))) (by simp only [q, y, w]; mono),
    show D.a / (D.T * (D.b / D.T)) = D.g * D.h / D.q by simp only [q]; mono,
    orb_qinv hL r1 (X := -(D.a / (D.y (k + 1) * D.w))) (by
      have := D.T_pow
      simp only [q, m, y, w, this]; mono)]
  module

end FanData

end BraidKnotOctonion.OpenBraidTrace
