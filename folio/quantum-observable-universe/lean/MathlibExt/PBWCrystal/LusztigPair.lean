import MathlibExt.PBWCrystal.DividedPower
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# Identities behind Lusztig's automorphisms, simply laced case

All statements are about a few elements of an algebra over a commutative ring `K` with a unit `q`. `E, F, K, L` are the
generators at a vertex `i` (`L` is the inverse of `K`), and `e, f` or `e, f, k, l` those at a neighbour `j`. The root vectors are

  `y = Ee − q⁻¹eE = T_i(E_j)`,  `z = fF − qFf = T_i(F_j)`,

and `T_i(E_i) = −FK`, `T_i(F_i) = −LE`. The lemmas say that these elements satisfy the relations of the quantum group.
Two of them involve three vertices: `root_comm` (two neighbours of `i` that commute) and `root_serre` (a chain `i − j − k`).
They are proved after multiplication by `1 + q²`, which is assumed to be a unit.

-- Ref: Lusztig, *Introduction to quantum groups*, 37.1, 37.2, 39.2
-/

namespace QuantumWeight.PBWCrystal.Lusztig

variable {R : Type*} [CommRing R] (q : Rˣ) {A : Type*} [Ring A] [Algebra R A]

local notation "𝐪" => ((q : Rˣ) : R)
local notation "𝐩" => (((q⁻¹ : Rˣ)) : R)

/-- Expand products and compare coefficients of words. -/
local macro "words" : tactic => `(tactic| (
  simp only [mul_sub, sub_mul, mul_add, add_mul, mul_neg, neg_mul, mul_smul_comm, smul_mul_assoc, mul_assoc,
    zero_mul, mul_zero, mul_one, one_mul]
  module))

/-- The cubic Serre element. -/
def S (x y : A) : A := x * x * y - (𝐪 + 𝐩 : R) • (x * y * x) + y * (x * x)

/-- `xy − q⁻¹yx`. -/
def br (x y : A) : A := x * y - 𝐩 • (y * x)
/-- `yx − qxy`. -/
def rb (x y : A) : A := y * x - 𝐪 • (x * y)

theorem rb_eq (x y : A) : rb q x y = (-𝐪) • br q x y := by
  rw [rb, br]; linear_combination (norm := module) (-(qp q)) • (y * x)

theorem S_smul_left (a : R) (x y : A) : S q (a • x) y = a ^ 2 • S q x y := by
  simp only [S, smul_mul_assoc, mul_smul_comm]; module
theorem S_smul_right (a : R) (x y : A) : S q x (a • y) = a • S q x y := by
  simp only [S, smul_mul_assoc, mul_smul_comm]; module
theorem S_neg_left (x y : A) : S q (-x) y = S q x y := by simp only [S, neg_mul, mul_neg, neg_neg]
theorem S_neg_right (x y : A) : S q x (-y) = -S q x y := by
  simp only [S, neg_mul, mul_neg]; module

/-! ### Serre relations and `q`-commutation -/

theorem S_of_left {x y w : A} (hw : x * y - 𝐪 • (y * x) = w) (h : x * w = 𝐩 • (w * x)) : S q x y = 0 := by
  subst hw; rw [S]
  linear_combination (norm := words) h - qp q • (y * (x * x))
theorem S_of_right {x y w : A} (hw : x * y - 𝐪 • (y * x) = w) (h : w * y = 𝐩 • (y * w)) : S q y x = 0 := by
  subst hw; rw [S]
  linear_combination (norm := words) h - qp q • (y * (y * x))

variable {E F K L e f k l g : A} {r : R}

theorem E_y (h : S q E e = 0) : E * br q E e = 𝐪 • (br q E e * E) := by
  rw [S] at h; rw [br]
  linear_combination (norm := words) h + qp q • (e * (E * E))
theorem e_y (h : S q e E = 0) : e * br q E e = 𝐩 • (br q E e * e) := by
  rw [S] at h; rw [br]
  linear_combination (norm := words) (-𝐩) • h - qp q • (e * (E * e))
theorem F_z (h : S q F f = 0) : F * rb q F f = 𝐪 • (rb q F f * F) := by
  rw [S] at h; rw [rb]
  linear_combination (norm := words) (-𝐪) • h - qp q • (F * (f * F))
theorem f_z (h : S q f F = 0) : f * rb q F f = 𝐩 • (rb q F f * f) := by
  rw [S] at h; rw [rb]
  linear_combination (norm := words) h + qp q • (F * (f * f))

/-! ### The two root vectors against the generators at `i` -/

section Cross

variable (hr : r * ((q : R) - ((q⁻¹ : Rˣ) : R)) = 1) (hEF : E * F - F * E = r • (K - L))
include hr hEF

theorem F_y (he : e * F = F * e) (hKe : K * e = 𝐩 • (e * K)) (hLe : L * e = 𝐪 • (e * L)) :
    F * br q E e - br q E e * F = e * L := by
  rw [br]
  linear_combination (norm := words) -(hEF * e) + 𝐩 • (e * hEF) + 𝐩 • (he * E) - E * he - r • hKe + r • hLe
    + hr • (e * L)

theorem E_z (hf : E * f = f * E) (hKf : K * f = 𝐪 • (f * K)) (hLf : L * f = 𝐩 • (f * L)) :
    E * rb q F f - rb q F f * E = -(𝐪 • (f * K)) := by
  rw [rb]
  linear_combination (norm := words) f * hEF - 𝐪 • (hEF * f) + hf * F - 𝐪 • (F * hf) - (𝐪 * r) • hKf
    + (𝐪 * r) • hLf - 𝐪 • (hr • (f * K)) - r • (qp q • (f * K)) + r • (qp q • (f * L))

end Cross

/-- `T_i` applied to `q⁻¹`-commutator of `E_j` and `E_i` gives `E_j`. -/
theorem H_y (h : F * br q E e - br q E e * F = e * L) (hKy : K * br q E e = 𝐪 • (br q E e * K)) (hLK : L * K = 1) :
    (F * K) * br q E e - 𝐪 • (br q E e * (F * K)) = 𝐪 • e := by
  linear_combination (norm := words) F * hKy + 𝐪 • (h * K) + 𝐪 • (e * hLK)

theorem G_z (h : E * rb q F f - rb q F f * E = -(𝐪 • (f * K))) (hLz : L * rb q F f = 𝐪 • (rb q F f * L))
    (hLf : L * f = 𝐩 • (f * L)) (hLK : L * K = 1) :
    (L * E) * rb q F f - 𝐪 • (rb q F f * (L * E)) = -f := by
  linear_combination (norm := words) L * h + hLz * E - 𝐪 • (hLf * K) - qp q • (f * (L * K)) - f * hLK

theorem S_H (hw : (F * K) * br q E e - 𝐪 • (br q E e * (F * K)) = 𝐪 • e) (he : e * F = F * e)
    (hKe : K * e = 𝐩 • (e * K)) (h : S q e E = 0) :
    S q (F * K) (br q E e) = 0 ∧ S q (br q E e) (F * K) = 0 :=
  ⟨S_of_left q hw (by linear_combination (norm := words) 𝐪 • (F * hKe) - 𝐪 • (𝐩 • (he * K))),
    S_of_right q hw (by linear_combination (norm := words) 𝐪 • e_y q h)⟩

theorem S_G (hw : (L * E) * rb q F f - 𝐪 • (rb q F f * (L * E)) = -f) (hf : E * f = f * E)
    (hLf : L * f = 𝐩 • (f * L)) (h : S q f F = 0) :
    S q (L * E) (rb q F f) = 0 ∧ S q (rb q F f) (L * E) = 0 :=
  ⟨S_of_left q hw (by linear_combination (norm := words) -(L * hf) - hLf * E),
    S_of_right q hw (by linear_combination (norm := words) -(f_z q h))⟩

/-- `y(−x) − q⁻¹(−x)y = e`, for `x = FK`: this is `T_iT_j(E_i) = E_j`. -/
theorem br_back {x y : A} (h : x * y - 𝐪 • (y * x) = 𝐪 • e) : br q y (-x) = e := by
  rw [br]
  linear_combination (norm := words) 𝐩 • h + qp q • (y * x) + qp q • e
/-- `(−x)z − qz(−x) = f`, for `x = LE`: this is `T_iT_j(F_i) = F_j`. -/
theorem rb_back {x z : A} (h : x * z - 𝐪 • (z * x) = -f) : rb q z (-x) = f := by
  rw [rb]
  linear_combination (norm := words) -h

/-! ### Commutators of `E`'s and `F`'s -/

theorem y_G (hE : E * br q E e = 𝐪 • (br q E e * E)) (hLy : L * br q E e = 𝐩 • (br q E e * L)) :
    br q E e * (L * E) = (L * E) * br q E e := by
  linear_combination (norm := words) -(L * hE) - 𝐪 • (hLy * E) - qp q • (br q E e * (L * E))

theorem H_z (hF : F * rb q F f = 𝐪 • (rb q F f * F)) (hKz : K * rb q F f = 𝐩 • (rb q F f * K)) :
    (F * K) * rb q F f = rb q F f * (F * K) := by
  linear_combination (norm := words) F * hKz + 𝐩 • (hF * K) + qp q • (rb q F f * (F * K))

/-- The two root vectors at different neighbours of `i` commute. -/
theorem y_z_ne (h : F * br q E e - br q E e * F = e * L) (hEg : E * g = g * E) (heg : e * g = g * e)
    (hLg : L * g = 𝐩 • (g * L)) : br q E e * rb q F g = rb q F g * br q E e := by
  have hyg : br q E e * g = g * br q E e := by
    rw [br]; linear_combination (norm := words) E * heg + hEg * e - 𝐩 • (e * hEg) - 𝐩 • (heg * E)
  generalize br q E e = y at *
  rw [rb]
  linear_combination (norm := words) hyg * F - g * h - 𝐪 • (F * hyg) + 𝐪 • (h * g) + 𝐪 • (e * hLg)
    + qp q • (e * (g * L)) + heg * L

/-- `[y, z] = r(Kk − lL)`. -/
theorem y_z (hr : r * (𝐪 - 𝐩) = 1) (hEF : E * F - F * E = r • (K - L)) (hef : e * f - f * e = r • (k - l))
    (h : F * br q E e - br q E e * F = e * L) (hf : E * f = f * E)
    (hkE : k * E = 𝐩 • (E * k)) (hlE : l * E = 𝐪 • (E * l)) (hkF : k * F = 𝐪 • (F * k))
    (hLf : L * f = 𝐩 • (f * L)) (hLk : L * k = k * L) :
    br q E e * rb q F f - rb q F f * br q E e = r • (K * k - l * L) := by
  have hB : br q E e * f - f * br q E e = 𝐩 • (E * k) := by
    rw [br]
    linear_combination (norm := words) E * hef + hf * e - 𝐩 • (e * hf) - 𝐩 • (hef * E) - (𝐩 * r) • hkE
      + (𝐩 * r) • hlE + 𝐩 • (hr • (E * k)) - r • (qp q • (E * k)) + r • (qp q • (E * l))
  generalize br q E e = y at *
  rw [rb]
  linear_combination (norm := words) hB * F - f * h + 𝐪 • (h * f) - 𝐪 • (F * hB) + 𝐩 • (E * hkF) + 𝐪 • (e * hLf)
    + qp q • (E * (F * k)) + qp q • (e * (f * L)) - qp q • (F * (E * k)) + hEF * k + hef * L - r • hLk

/-- `[FK, LE] = r(L − K)`. -/
theorem H_G (hEF : E * F - F * E = r • (K - L)) (hLE : L * E = 𝐩 ^ 2 • (E * L)) (hLF : L * F = 𝐪 ^ 2 • (F * L))
    (hKL : K * L = 1) (hLK : L * K = 1) : (F * K) * (L * E) - (L * E) * (F * K) = r • (L - K) := by
  have h2 : 𝐪 ^ 2 * 𝐩 ^ 2 = 1 := by rw [← mul_pow, qp, one_pow]
  linear_combination (norm := words) F * hKL * E - hLE * (F * K) - 𝐩 ^ 2 • (E * hLF * K)
    - (𝐪 ^ 2 * 𝐩 ^ 2 : R) • (E * F * hLK) - h2 • (E * F) - hEF

/-! ### Three vertices -/

/-- The Serre relation without `q⁻¹`. -/
theorem S_poly {x y : A} (h : S q x y = 0) :
    𝐪 • (x * x * y) - (𝐪 ^ 2 + 1 : R) • (x * y * x) + 𝐪 • (y * (x * x)) = 0 := by
  rw [S] at h
  linear_combination (norm := words) 𝐪 • h + qp q • (x * (y * x))

theorem smul_br (x y : A) : 𝐪 • br q x y = 𝐪 • (x * y) - y * x := by
  rw [br]; linear_combination (norm := module) -(qp q • (y * x))

theorem unit_cancel {c : R} (hc : IsUnit c) {M : Type*} [AddCommGroup M] [Module R M] {x : M} (h : c • x = 0) :
    x = 0 := by
  obtain ⟨u, rfl⟩ := hc
  rw [← one_smul R x, ← u.inv_mul, mul_smul, h, smul_zero]

variable (h2 : IsUnit (1 + (q : R) ^ 2)) {X a b : A}
include h2

/-- Two neighbours `a`, `b` of `X` that commute have commuting root vectors. -/
theorem root_comm (hab : a * b = b * a) (h1 : S q X a = 0) (h3 : S q X b = 0) :
    br q X a * br q X b = br q X b * br q X a := by
  have h1' := S_poly q h1
  have h3' := S_poly q h3
  have key : (𝐪 • br q X a) * (𝐪 • br q X b) - (𝐪 • br q X b) * (𝐪 • br q X a) = 0 := by
    refine unit_cancel (R := R) h2 (M := A) ?_
    rw [smul_br q, smul_br q]
    linear_combination (norm := words) (-𝐪 ^ 2 : R) • (h1' * (b))
      + (1 : R) • ((b) * h1')
      + (𝐪 ^ 2 : R) • (h3' * (a))
      + (-1 : R) • ((a) * h3')
      + (𝐪 : R) • (hab * (X * X))
      + (-𝐪 ^ 3 - 𝐪 : R) • ((X) * hab * (X))
      + (𝐪 ^ 3 : R) • ((X * X) * hab)
  have : (𝐪 * 𝐪 : R) • (br q X a * br q X b - br q X b * br q X a) = 0 := by
    rw [← key]; words
  exact sub_eq_zero.1 (unit_cancel (R := R) (M := A) (q.isUnit.mul q.isUnit) this)

/-- **The Serre relation of a chain** `X − a − b`. -/
theorem root_serre (hXb : X * b = b * X) (h1 : S q X a = 0) (h3 : S q a b = 0) : S q (br q X a) b = 0 := by
  have h1' := S_poly q h1
  have h3' := S_poly q h3
  have key : 𝐪 • ((𝐪 • br q X a) * (𝐪 • br q X a) * b) - (𝐪 ^ 2 + 1 : R) • ((𝐪 • br q X a) * b * (𝐪 • br q X a))
      + 𝐪 • (b * ((𝐪 • br q X a) * (𝐪 • br q X a))) = 0 := by
    refine unit_cancel (R := R) h2 (M := A) ?_
    rw [smul_br q]
    linear_combination (norm := words) (-𝐪 ^ 4 : R) • (hXb * (X * a * a))
      + (-𝐪 ^ 4 : R) • ((X) * hXb * (a * a))
      + (𝐪 ^ 6 + 2 * 𝐪 ^ 4 + 𝐪 ^ 2 : R) • ((X * a) * hXb * (a))
      + (-𝐪 ^ 4 - 𝐪 ^ 2 : R) • ((X * a * a) * hXb)
      + (𝐪 ^ 3 + 𝐪 : R) • ((a) * hXb * (X * a))
      + (-𝐪 ^ 5 - 𝐪 ^ 3 : R) • ((a * X) * hXb * (a))
      + (𝐪 ^ 4 + 𝐪 ^ 2 : R) • (hXb * (a * a * X))
      + (-𝐪 ^ 4 - 2 * 𝐪 ^ 2 - 1 : R) • ((a) * hXb * (a * X))
      + (𝐪 ^ 2 : R) • ((a * a) * hXb * (X))
      + (𝐪 ^ 2 : R) • ((a * a * X) * hXb)
      + (-𝐪 ^ 3 : R) • (h1' * (a * b))
      + (-𝐪 : R) • ((a) * h1' * (b))
      + (𝐪 ^ 2 + 1 : R) • ((a * b) * h1')
      + (𝐪 ^ 4 + 𝐪 ^ 2 : R) • (h1' * (b * a))
      + (-𝐪 ^ 3 : R) • ((b) * h1' * (a))
      + (-𝐪 : R) • ((b * a) * h1')
      + (𝐪 : R) • (h3' * (X * X))
      + (-𝐪 ^ 3 - 𝐪 : R) • ((X) * h3' * (X))
      + (𝐪 ^ 3 : R) • ((X * X) * h3')
  have : (𝐪 * 𝐪 * 𝐪) • S q (br q X a) b = 0 := by
    rw [← key, S]
    linear_combination (norm := words) -((𝐪 * 𝐪 : R) • (qp q • (br q X a * (b * br q X a))))
  exact unit_cancel (R := R) (M := A) ((q.isUnit.mul q.isUnit).mul q.isUnit) this

omit h2 in
theorem root_serre' (hXb : X * b = b * X) (h3 : S q b a = 0) : S q b (br q X a) = 0 := by
  rw [S] at h3 ⊢; rw [br]
  linear_combination (norm := words) (𝐪 + 𝐩 : R) • (hXb * (a * b))
      + (-𝐩 : R) • ((a) * hXb * (b))
      + (-𝐩 : R) • ((a * b) * hXb)
      + (-1 : R) • (hXb * (b * a))
      + (-1 : R) • ((b) * hXb * (a))
      + (𝐪 * 𝐩 + 𝐩 ^ 2 : R) • ((b * a) * hXb)
      + (-𝐩 : R) • (h3 * (X))
      + (1 : R) • ((X) * h3)

end QuantumWeight.PBWCrystal.Lusztig
