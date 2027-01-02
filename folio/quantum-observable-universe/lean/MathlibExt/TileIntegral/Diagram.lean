import MathlibExt.TileIntegral.Crossing
import Mathlib.Tactic.Module

/-!
# The equations of a link diagram

A diagram has regions `κ` and crossings `χ`. A charge `k r` is given to every region `r`, and an arc has the difference
of the charges on its two sides. So charge is conserved at every crossing, and the three charges of a crossing are

  `j = s (k right - k bottom)`, `r = s (k left - k bottom)`, `n = s (k top + k bottom - k left - k right)`,

up to constants that depend on the colours, with `s` the sign of the crossing. Each crossing has its own parameter.

* `diagram_step`: **the exact difference equation of the state sum** for every shift of the region charges. It is a product
  over the crossings. The weight is the one of `MathlibExt.TileIntegral.entry`. It has no walls: for a
  colour that is cut off at a highest state see `MathlibExt.TileIntegral.Walls`.
* `cross_at_one`: the equation of a crossing at `q = 1`, for the shapes of its five tiles.
* `cross_eq_corner`: **the Gaussian cancels.** With one unit `w r` for each region, the equation at `q = 1` is a product
  of differences `w_b - y w_r` of neighbouring regions and of the four-term difference `w_l w_r - w_t w_b`. Nothing
  else is left of the crossing but powers of the meridians `y`.
* `peak_iff_corner`: so the peak equations of the diagram are the equations of its regions.
* `gaussian_polar`, `form_symm`: the exponent of the Gaussians is a quadratic form in the region charges, and its matrix
  is symmetric for every diagram.

-- Ref: [cho-murakami2013] Cho, Murakami, Optimistic limits of the colored Jones polynomials, J. Korean Math. Soc. 50 (2013) 641-693.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral

variable {R : Type*} [CommRing R]

/-- **A crossing**: the four regions around it, with time upwards, and its sign. -/
structure Crossing (κ : Type*) where
  /-- The region below. -/
  bot : κ
  /-- The region on the right. -/
  rgt : κ
  /-- The region above. -/
  top : κ
  /-- The region on the left. -/
  lft : κ
  /-- The sign. -/
  s : ℤˣ

namespace Crossing

variable {κ : Type*} (c : Crossing κ)

/-- The state `j` of the first line. -/
def jj (k : κ → ℤ) : ℤ := c.s * (k c.rgt - k c.bot)

/-- The state `r` of the second line, counted from the other end. -/
def rr (k : κ → ℤ) : ℤ := c.s * (k c.lft - k c.bot)

/-- The number of quanta that pass. -/
def nn (k : κ → ℤ) : ℤ := c.s * (k c.top + k c.bot - k c.lft - k c.rgt)

theorem jj_sub (k m : κ → ℤ) : c.jj (k - m) = c.jj k - c.jj m := by simp [jj]; ring
theorem rr_sub (k m : κ → ℤ) : c.rr (k - m) = c.rr k - c.rr m := by simp [rr]; ring
theorem nn_sub (k m : κ → ℤ) : c.nn (k - m) = c.nn k - c.nn m := by simp [nn]; ring

/-- The outgoing states are the differences of the regions beside the outgoing arcs. -/
theorem jj_add_nn (k : κ → ℤ) : c.jj k + c.nn k = c.s * (k c.top - k c.lft) := by simp [jj, nn]; ring
theorem rr_add_nn (k : κ → ℤ) : c.rr k + c.nn k = c.s * (k c.top - k c.rgt) := by simp [rr, nn]; ring

end Crossing

/-! ## One crossing -/

/-- Left side of the equation of a crossing, for the shift `(a, b, c)` and the shapes `u` of the upright and `v` of the
upside-down tiles. -/
def crossL (p : Rˣ) (a b c : ℤ) (u : Fin 3 → Rˣ) (v : Fin 2 → Rˣ) : R :=
  (∏ i, fall p (up a b c i).toNat (u i)) * ∏ i, fall p (-down a b c i).toNat (p ^ (-down a b c i) * v i)

/-- Right side of the equation of a crossing. -/
def crossR (p : Rˣ) (a b c : ℤ) (u : Fin 3 → Rˣ) (v : Fin 2 → Rˣ) : R :=
  (∏ i, fall p (-up a b c i).toNat (p ^ (-up a b c i) * u i)) * (∏ i, fall p (down a b c i).toNat (v i)) *
    ((u 1 ^ a * u 0 ^ b * p ^ (-(a * b)) : Rˣ) : R)

theorem cross_step {p : Rˣ} {f : ℤ → R} (hf : IsTile p f) (j r n a b c : ℤ) :
    crossL p a b c (fun i => p ^ up j r n i) (fun i => p ^ down j r n i) * entry p f j r n =
      crossR p a b c (fun i => p ^ up j r n i) (fun i => p ^ down j r n i) * entry p f (j - a) (r - b) (n - c) := by
  have h := crossing_step hf j r n a b c
  have e : ∀ x y : ℤ, p ^ (-x) * p ^ y = p ^ (y - x) := fun x y => by rw [← zpow_add]; congr 1; ring
  have e' : (p ^ up j r n 1) ^ a * (p ^ up j r n 0) ^ b * p ^ (-(a * b)) = p ^ (a * (r - b) + b * (j - a) + a * b) := by
    change (p ^ r) ^ a * (p ^ j) ^ b * _ = _
    rw [← zpow_mul, ← zpow_mul, ← zpow_add, ← zpow_add]; congr 1; ring
  simp only [crossL, crossR, e, e']
  exact h

/-! ## The whole diagram -/

section Diagram

variable {κ χ : Type*} [Fintype χ] (c : χ → Crossing κ)

/-- **The weight of a state of the diagram**: one entry of the braiding for each crossing. The constants `oj`, `or` come
from the colours. -/
def weight (p : χ → Rˣ) (f : χ → ℤ → R) (oj or : χ → ℤ) (k : κ → ℤ) : R :=
  ∏ x, entry (p x) (f x) ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k)

/-- **The exact equations of a diagram**, for every shift `m` of the charges of the regions. -/
theorem diagram_step {p : χ → Rˣ} {f : χ → ℤ → R} (hf : ∀ x, IsTile (p x) (f x)) (oj or : χ → ℤ) (k m : κ → ℤ) :
    (∏ x, crossL (p x) ((c x).jj m) ((c x).rr m) ((c x).nn m)
        (fun i => p x ^ up ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k) i)
        (fun i => p x ^ down ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k) i)) * weight c p f oj or k =
      (∏ x, crossR (p x) ((c x).jj m) ((c x).rr m) ((c x).nn m)
        (fun i => p x ^ up ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k) i)
        (fun i => p x ^ down ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k) i)) *
          weight c p f oj or (k - m) := by
  rw [weight, weight, ← prod_mul_distrib, ← prod_mul_distrib]
  refine prod_congr rfl fun x _ => ?_
  rw [cross_step (hf x), (c x).jj_sub, (c x).rr_sub, (c x).nn_sub, add_sub_right_comm, add_sub_right_comm]

/-! ## The quadratic form -/

/-- The charge of an arc on the regions: `1` on one side and `-1` on the other. -/
def side [DecidableEq κ] (x y r : κ) : ℤ := (if r = x then 1 else 0) - if r = y then 1 else 0

/-- The form of the diagram: each crossing adds the product of the charges of its two incoming lines. -/
def form [DecidableEq κ] (a b : κ) : ℤ := ∑ x, ((c x).s : ℤ) *
  (side (c x).lft (c x).bot a * side (c x).rgt (c x).bot b + side (c x).rgt (c x).bot a * side (c x).lft (c x).bot b)

/-- **The matrix is symmetric for every diagram.** -/
theorem form_symm [DecidableEq κ] (a b : κ) : form c a b = form c b a := sum_congr rfl fun x _ => by ring

theorem sum_side [DecidableEq κ] [Fintype κ] (x y : κ) (k : κ → ℤ) : ∑ r, side x y r * k r = k x - k y := by
  simp [side, sub_mul, sum_sub_distrib]

/-- The exponent of the Gaussians, for the parameters `t ^ s`. -/
def gaussian (k : κ → ℤ) : ℤ := ∑ x, ((c x).s : ℤ) * ((c x).jj k * (c x).rr k)

/-- The form is the polar form of the exponent of the Gaussians. -/
theorem gaussian_polar [DecidableEq κ] [Fintype κ] (k m : κ → ℤ) :
    gaussian c (k + m) - gaussian c k - gaussian c m = ∑ a, ∑ b, k a * form c a b * m b := by
  have key : ∑ a, ∑ b, k a * form c a b * m b = ∑ x, ((c x).s : ℤ) *
      ((k (c x).lft - k (c x).bot) * (m (c x).rgt - m (c x).bot) +
        (k (c x).rgt - k (c x).bot) * (m (c x).lft - m (c x).bot)) := by
    simp only [form, mul_sum, sum_mul]
    rw [sum_congr rfl fun a _ => sum_comm, sum_comm]
    refine sum_congr rfl fun x _ => ?_
    rw [← sum_side _ _ k, ← sum_side _ _ k, ← sum_side _ _ m, ← sum_side _ _ m, sum_mul_sum, sum_mul_sum,
      ← sum_add_distrib, mul_sum]
    refine sum_congr rfl fun a _ => ?_
    rw [← sum_add_distrib, mul_sum]
    exact sum_congr rfl fun b _ => by ring
  rw [key, gaussian, gaussian, gaussian, ← sum_sub_distrib, ← sum_sub_distrib]
  refine sum_congr rfl fun x _ => ?_
  have hs : ((c x).s : ℤ) * ((c x).s : ℤ) = 1 := by rcases Int.units_eq_one_or (c x).s with h | h <;> simp [h]
  simp only [Crossing.jj, Crossing.rr, Pi.add_apply]
  linear_combination ((c x).s : ℤ) * ((k (c x).lft - k (c x).bot) * (m (c x).rgt - m (c x).bot) +
    (k (c x).rgt - k (c x).bot) * (m (c x).lft - m (c x).bot)) * hs

end Diagram

/-! ## At `q = 1` -/

theorem cross_at_one (a b c : ℤ) (u : Fin 3 → Rˣ) (v : Fin 2 → Rˣ) :
    crossL 1 a b c u v = (∏ i, (1 - (u i : R)) ^ (up a b c i).toNat) * ∏ i, (1 - (v i : R)) ^ (-down a b c i).toNat ∧
    crossR 1 a b c u v = (∏ i, (1 - (u i : R)) ^ (-up a b c i).toNat) *
      (∏ i, (1 - (v i : R)) ^ (down a b c i).toNat) * ((u 1 ^ a * u 0 ^ b : Rˣ) : R) := by
  simp [crossL, crossR, fall_at_one]

/-- The units at a crossing: the values `w` of the four regions, the meridians `y₁`, `y₂` of the two lines, and the
differences of neighbouring regions. -/
structure Corner (R : Type*) [CommRing R] where
  /-- The region below. -/
  wb : Rˣ
  /-- The region on the right. -/
  wr : Rˣ
  /-- The region above. -/
  wt : Rˣ
  /-- The region on the left. -/
  wl : Rˣ
  /-- The meridian of the first line. -/
  y₁ : Rˣ
  /-- The meridian of the second line. -/
  y₂ : Rˣ
  /-- Below and right. -/
  br : Rˣ
  /-- Below and left. -/
  bl : Rˣ
  /-- Left and above. -/
  lt : Rˣ
  /-- Right and above. -/
  rt : Rˣ
  /-- All four. -/
  x : Rˣ
  hbr : (br : R) = wb - y₁ * wr
  hbl : (bl : R) = wb - y₂ * wl
  hlt : (lt : R) = wl - y₁ * wt
  hrt : (rt : R) = wr - y₂ * wt
  hx : (x : R) = wl * wr - wt * wb

namespace Corner

variable (e : Corner R)

/-- The shapes of the three upright tiles. -/
def u : Fin 3 → Rˣ := ![e.y₁ * e.wr / e.wb, e.y₂ * e.wl / e.wb, e.wt * e.wb / (e.wl * e.wr)]

/-- The shapes of the two tiles upside down. -/
def v : Fin 2 → Rˣ := ![e.y₁ * e.wt / e.wl, e.y₂ * e.wt / e.wr]

theorem one_sub_div {d n a : Rˣ} (h : (a : R) = d - n) : 1 - ((n / d : Rˣ) : R) = ((a / d : Rˣ) : R) := by
  have hd : (d : R) * ((d⁻¹ : Rˣ) : R) = 1 := d.mul_inv
  rw [div_eq_mul_inv, div_eq_mul_inv]; push_cast
  linear_combination (-((d⁻¹ : Rˣ) : R)) * h - hd

/-- The units `1 - u`. -/
def u' : Fin 3 → Rˣ := ![e.br / e.wb, e.bl / e.wb, e.x / (e.wl * e.wr)]

/-- The units `1 - v`. -/
def v' : Fin 2 → Rˣ := ![e.lt / e.wl, e.rt / e.wr]

theorem one_sub_u (i : Fin 3) : 1 - (e.u i : R) = e.u' i := by
  fin_cases i
  · exact one_sub_div (by rw [e.hbr]; push_cast; rfl)
  · exact one_sub_div (by rw [e.hbl]; push_cast; rfl)
  · exact one_sub_div (by rw [e.hx]; push_cast; rfl)

theorem one_sub_v (i : Fin 2) : 1 - (e.v i : R) = e.v' i := by
  fin_cases i
  · exact one_sub_div (by rw [e.hlt]; push_cast; rfl)
  · exact one_sub_div (by rw [e.hrt]; push_cast; rfl)

/-- What is left of a crossing for the shift `(a, b, c)`. -/
def rest (a b c : ℤ) : Rˣ := e.br ^ a * e.bl ^ b * e.x ^ c * (e.lt ^ (a + c))⁻¹ * (e.rt ^ (b + c))⁻¹ *
  (e.y₂ ^ a * e.y₁ ^ b)⁻¹

theorem pow_toNat {G : Type*} [CommGroup G] (g : G) (a : ℤ) : g ^ a.toNat = g ^ a * g ^ (-a).toNat := by
  rw [← zpow_natCast, ← zpow_natCast, ← zpow_add]; congr 1; omega

theorem cancel {G : Type*} [AddCommGroup G] (a b c : ℤ) (a' b' c' d' e' : ℕ) (wb wr wl y₁ y₂ br bl lt rt x : G) :
    a • (br - wb) + a' • (br - wb) + (b • (bl - wb) + b' • (bl - wb)) + (c • (x - (wl + wr)) + c' • (x - (wl + wr))) +
        (d' • (lt - wl) + e' • (rt - wr)) =
      a' • (br - wb) + b' • (bl - wb) + c' • (x - (wl + wr)) +
          ((a + c) • (lt - wl) + d' • (lt - wl) + ((b + c) • (rt - wr) + e' • (rt - wr))) +
          (a • (y₂ + wl - wb) + b • (y₁ + wr - wb)) +
        (a • br + b • bl + c • x + -((a + c) • lt) + -((b + c) • rt) + -(a • y₂ + b • y₁)) := by
  module

/-- **The Gaussian cancels.** -/
theorem cross_eq_corner (a b c : ℤ) :
    crossL 1 a b c e.u e.v = crossR 1 a b c e.u e.v * (e.rest a b c : R) := by
  obtain ⟨h1, h2⟩ := cross_at_one a b c e.u e.v
  rw [h1, h2]
  simp only [one_sub_u, one_sub_v]
  have key : (∏ i, e.u' i ^ (up a b c i).toNat) * ∏ i, e.v' i ^ (-down a b c i).toNat =
      (∏ i, e.u' i ^ (-up a b c i).toNat) * (∏ i, e.v' i ^ (down a b c i).toNat) * (e.u 1 ^ a * e.u 0 ^ b) *
        e.rest a b c := by
    simp only [Fin.prod_univ_two, Fin.prod_univ_three, up, down, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val]
    rw [pow_toNat (e.u' 0) a, pow_toNat (e.u' 1) b, pow_toNat (e.u' 2) c, pow_toNat (e.v' 0) (a + c),
      pow_toNat (e.v' 1) (b + c)]
    simp only [u', v', u, rest, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    exact cancel (G := Additive Rˣ) a b c _ _ _ _ _ e.wb e.wr e.wl e.y₁ e.y₂ e.br e.bl e.lt e.rt e.x
  have := congrArg (Units.val (α := R)) key
  simpa only [Units.val_mul, Units.coe_prod, Units.val_pow_eq_pow_val] using this

end Corner

/-- **The peak equations are the region equations.** At `q = 1` the equation of a diagram in the direction `m` says that
the product of what is left at the crossings is one. -/
theorem peak_iff_corner {κ χ : Type*} [Fintype χ] (c : χ → Crossing κ) (e : χ → Corner R) (m : κ → ℤ) :
    (∏ x, crossL 1 ((c x).jj m) ((c x).rr m) ((c x).nn m) (e x).u (e x).v =
      ∏ x, crossR 1 ((c x).jj m) ((c x).rr m) ((c x).nn m) (e x).u (e x).v) ↔
      ∏ x, (e x).rest ((c x).jj m) ((c x).rr m) ((c x).nn m) = 1 := by
  have hu : ∀ x, IsUnit (crossR 1 ((c x).jj m) ((c x).rr m) ((c x).nn m) (e x).u (e x).v) := fun x => by
    rw [(cross_at_one _ _ _ _ _).2]
    simp only [Corner.one_sub_u, Corner.one_sub_v]
    refine (IsUnit.mul ?_ ?_).mul (Units.isUnit _)
    · exact IsUnit.prod_univ_iff.2 fun i => (Units.isUnit _).pow _
    · exact IsUnit.prod_univ_iff.2 fun i => (Units.isUnit _).pow _
  have hU := IsUnit.prod_univ_iff.2 hu
  simp only [Corner.cross_eq_corner, prod_mul_distrib]
  rw [hU.mul_eq_left, ← Units.val_inj, Units.coe_prod, Units.val_one]

end MathlibExt.TileIntegral
