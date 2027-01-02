import MathlibExt.TileIntegral.Regions

/-!
# A colour with a highest state

A strand of a finite colour has the states `0, …, N`. The tiles of a crossing stop one line at its lowest
state and the other, which is counted from its highest state, at its highest. Nothing in `MathlibExt.TileIntegral.weight` stops a line at
the other end. So the state sum of a finite colour has **walls**, factors `wall (N - state)` or `wall state`, which are `1` at the allowed
states and `0` beyond.

* `wall_step`: a wall is not changed by a shift, after both sides are multiplied by the same product `wallFactor`. The reason is that
  the two sides differ only between the wall and its shift, and there one of the factors `1 - p ^ 0` is zero.
* `diagram_step_walls`: **the exact equations of a diagram with any number of walls** are those without walls, with both sides
  multiplied by the same factor.
* `peak_walls_iff`: at `q = 1` the factor is a product of powers of `1 - z`, with `z` the value at the wall. If each `1 - z` is a unit,
  the peak equations with walls are the peak equations without them. For a wall on an arc of a diagram `1 - z` is the difference of the two regions
  beside it, up to a unit (`isUnit_one_sub_div`), so it is a unit at every point in `Good`.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral

variable {R : Type*} [CommRing R]

/-- **A wall**: `1` for `0 ≤ k` and `0` for `k < 0`. -/
def wall (k : ℤ) : R := if 0 ≤ k then 1 else 0

/-- The factor that a wall puts on both sides, for the shift `m` at the value `z`. -/
def wallFactor (p : Rˣ) (m : ℤ) (z : Rˣ) : R := fall p m.toNat z * fall p (-m).toNat (p ^ (-m) * z)

theorem fall_eq_zero (p : Rˣ) {m : ℕ} {k : ℤ} (h0 : 0 ≤ k) (hm : k < m) : fall p m (p ^ k) = (0 : R) := by
  refine prod_eq_zero (i := k.toNat) (mem_range.2 (by omega)) ?_
  rw [Int.toNat_of_nonneg h0, ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one, sub_self]

theorem fall_mul_wall (p : Rˣ) (m : ℕ) (k : ℤ) :
    fall p m (p ^ k) * wall k = (fall p m (p ^ k) * wall (k - m) : R) := by
  by_cases h0 : 0 ≤ k
  · by_cases hm : k < m
    · rw [fall_eq_zero p h0 hm, zero_mul, zero_mul]
    · rw [wall, wall, ite_eq_left h0, ite_eq_left (by omega)]
  · rw [wall, wall, ite_eq_right h0, ite_eq_right (by omega)]

/-- **A shift does not see a wall**, up to a factor that is the same on both sides. -/
theorem wall_step (p : Rˣ) (m k : ℤ) :
    wallFactor p m (p ^ k) * wall k = (wallFactor p m (p ^ k) * wall (k - m) : R) := by
  have e : p ^ (-m) * p ^ k = p ^ (k - m) := by rw [← zpow_add]; congr 1; ring
  rw [wallFactor, e]
  rcases le_total 0 m with h | h
  · have h' := fall_mul_wall p m.toNat k
    rw [Int.toNat_of_nonneg h] at h'
    linear_combination fall p (-m).toNat (p ^ (k - m)) * h'
  · have h' := fall_mul_wall p (-m).toNat (k - m)
    rw [Int.toNat_of_nonneg (by omega), show k - m - -m = k by ring] at h'
    linear_combination (-fall p m.toNat (p ^ k)) * h'

theorem wallFactor_one (m : ℤ) (z : Rˣ) : wallFactor 1 m z = (1 - (z : R)) ^ m.natAbs := by
  rw [wallFactor, fall_at_one, fall_at_one, one_zpow, one_mul, ← pow_add]; congr 1; omega

section Diagram

variable {κ χ ω : Type*} [Fintype χ] [Fintype ω] (c : χ → Crossing κ)

/-- The state sum of a diagram with walls: the wall `a` has the parameter `π a` and stands where the charge `ℓ a k + o a` is zero. -/
def walledWeight (p : χ → Rˣ) (f : χ → ℤ → R) (oj or : χ → ℤ) (ℓ : ω → (κ → ℤ) →+ ℤ) (o : ω → ℤ) (k : κ → ℤ) : R :=
  weight c p f oj or k * ∏ a, wall (ℓ a k + o a)

/-- **The exact equations of a diagram with walls.** -/
theorem diagram_step_walls {p : χ → Rˣ} {f : χ → ℤ → R} (hf : ∀ x, IsTile (p x) (f x)) (oj or : χ → ℤ) (π : ω → Rˣ)
    (ℓ : ω → (κ → ℤ) →+ ℤ) (o : ω → ℤ) (k m : κ → ℤ) :
    (∏ a, wallFactor (π a) (ℓ a m) (π a ^ (ℓ a k + o a))) *
      (∏ x, crossL (p x) ((c x).jj m) ((c x).rr m) ((c x).nn m)
        (fun i => p x ^ up ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k) i)
        (fun i => p x ^ down ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k) i)) * walledWeight c p f oj or ℓ o k =
      (∏ a, wallFactor (π a) (ℓ a m) (π a ^ (ℓ a k + o a))) *
      (∏ x, crossR (p x) ((c x).jj m) ((c x).rr m) ((c x).nn m)
        (fun i => p x ^ up ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k) i)
        (fun i => p x ^ down ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k) i)) *
          walledWeight c p f oj or ℓ o (k - m) := by
  have hw : (∏ a, wallFactor (π a) (ℓ a m) (π a ^ (ℓ a k + o a))) * ∏ a, wall (ℓ a k + o a) =
      ((∏ a, wallFactor (π a) (ℓ a m) (π a ^ (ℓ a k + o a))) * ∏ a, wall (ℓ a (k - m) + o a) : R) := by
    rw [← prod_mul_distrib, ← prod_mul_distrib]
    refine prod_congr rfl fun a _ => ?_
    rw [wall_step, map_sub, add_sub_right_comm]
  have hd := diagram_step c hf oj or k m
  rw [walledWeight, walledWeight]
  linear_combination (∏ a, wallFactor (π a) (ℓ a m) (π a ^ (ℓ a k + o a))) * (∏ a, wall (ℓ a k + o a)) * hd +
    (∏ x, crossR (p x) ((c x).jj m) ((c x).rr m) ((c x).nn m)
        (fun i => p x ^ up ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k) i)
        (fun i => p x ^ down ((c x).jj k + oj x) ((c x).rr k + or x) ((c x).nn k) i)) * weight c p f oj or (k - m) * hw

/-- The equation of a diagram with walls at `q = 1`, in the direction `m`: `z a` is the value at the wall `a`. -/
def PeakWalls (c : χ → Crossing κ) (e : χ → Corner R) (ℓ : ω → (κ → ℤ) →+ ℤ) (z : ω → Rˣ) (m : κ → ℤ) : Prop :=
  (∏ a, wallFactor 1 (ℓ a m) (z a)) * ∏ x, crossL 1 ((c x).jj m) ((c x).rr m) ((c x).nn m) (e x).u (e x).v =
    (∏ a, wallFactor 1 (ℓ a m) (z a)) * ∏ x, crossR 1 ((c x).jj m) ((c x).rr m) ((c x).nn m) (e x).u (e x).v

/-- **Walls do not change the peak equations**, if `1 - z` is a unit at every wall. -/
theorem peak_walls_iff (e : χ → Corner R) (ℓ : ω → (κ → ℤ) →+ ℤ) {z : ω → Rˣ} (hz : ∀ a, IsUnit (1 - (z a : R))) (m : κ → ℤ) :
    PeakWalls c e ℓ z m ↔ Peak c e m := by
  have hu : IsUnit (∏ a, wallFactor (R := R) 1 (ℓ a m) (z a)) :=
    IsUnit.prod_univ_iff.2 fun a => by rw [wallFactor_one]; exact (hz a).pow _
  exact hu.mul_right_inj

/-- The value at a wall on the arc between two regions is the quotient of their values. If the difference is a unit, `1 - z` is one. -/
theorem isUnit_one_sub_div {a b : Rˣ} (h : IsUnit ((a : R) - b)) : IsUnit (1 - ((b / a : Rˣ) : R)) := by
  have e : 1 - ((b / a : Rˣ) : R) = (a - b) * ((a⁻¹ : Rˣ) : R) := by
    rw [div_eq_mul_inv, Units.val_mul, sub_mul, Units.mul_inv]
  rw [e]; exact h.mul (Units.isUnit _)

/-- **The region equations of a finite colour.** At a point with the units of `Good`, and with walls whose values satisfy the unit
condition, the peak equations with walls hold for every shift exactly when the region equations hold. -/
theorem peak_walls_iff_regions [DecidableEq κ] [Fintype κ] {c : χ → Crossing κ} {w : κ → Rˣ} (h : Good (R := R) c w) (ℓ : ω → (κ → ℤ) →+ ℤ)
    {z : ω → Rˣ} (hz : ∀ a, IsUnit (1 - (z a : R))) :
    (∀ m, PeakWalls c h.corner ℓ z m) ↔
      ∀ r, ∏ x, (c x).regNum (fun r => (w r : R)) r = ∏ x, (c x).regDen (fun r => (w r : R)) r := by
  rw [← peak_iff_regions h]
  exact forall_congr' fun m => peak_walls_iff c h.corner ℓ hz m

end Diagram

end MathlibExt.TileIntegral
