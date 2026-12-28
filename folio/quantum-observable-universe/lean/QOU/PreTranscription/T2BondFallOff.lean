import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity

/-!
# When the amplitude of a bond multiplies with distance (row F37)

`A` is a nearest-step operator on a finite set of sites and `G` its response, `A G = g`.
`H` is the response with the site `y` removed, `H A = h` there. No division is used.

* `deletion`: `h (G y y G x z - G x y G y z) = g G y y H x z`.
* `defect_eq_zero_of_separated`: the left side is `0` if every route from `x` to `z` meets `y`.
* `defect_pos`: over an ordered ring it is positive as soon as `H x z` is.
* `line_solves`, `line_add`: on a line the response is `t ^ |n|`, and it is multiplicative.
* `tri_solves`, `tri_defect`: on three mutually touching sites the defect is `(c + 1)^2 (c - 2)`.
* `kernel_not_multiplicative`: a positive kernel `E(r)/r` with `E` multiplicative is not.
* `bond_fall_off`: all of these together.

The first two are the classical Schur complement identity and its cut-vertex case.
That a strand of a bond responds by such an operator is a premise, not proved here.
-/

namespace QOU.PreTranscription.T2BondFallOff

open Finset

variable {R : Type*} [CommRing R] {V : Type*} [Fintype V] [DecidableEq V]

/-- `defect G x y z = G y y * G x z - G x y * G y z`. -/
def defect (G : V → V → R) (x y z : V) : R := G y y * G x z - G x y * G y z

theorem step_defect {A G : V → V → R} {g : R} {y z : V}
    (hG : ∀ u v, ∑ w, A u w * G w v = if u = v then g else 0) {u : V} (hu : u ≠ y) :
    ∑ w ∈ univ.erase y, A u w * defect G w y z = if u = z then g * G y y else 0 := by
  have h0 : A u y * defect G y y z = 0 := by simp only [defect]; ring
  have h1 : ∑ w, A u w * defect G w y z
      = G y y * (∑ w, A u w * G w z) - (∑ w, A u w * G w y) * G y z := by
    rw [mul_sum, sum_mul, ← sum_sub_distrib]
    exact sum_congr rfl fun w _ => by simp only [defect]; ring
  have h2 := sum_erase_add univ (fun w => A u w * defect G w y z) (mem_univ y)
  simp only [h0, add_zero] at h2
  rw [h2, h1, hG, hG, if_neg hu]
  split_ifs <;> ring

/-- Deletion identity: the defect is the response with the site `y` removed. -/
theorem deletion {A G H : V → V → R} {g h : R} {y : V}
    (hG : ∀ u v, ∑ w, A u w * G w v = if u = v then g else 0)
    (hH : ∀ u v, u ≠ y → v ≠ y →
      ∑ w ∈ univ.erase y, H u w * A w v = if u = v then h else 0)
    {x z : V} (hx : x ≠ y) (hz : z ≠ y) :
    h * defect G x y z = g * G y y * H x z := by
  have e1 : ∑ w ∈ univ.erase y, (∑ u ∈ univ.erase y, H x u * A u w) * defect G w y z
      = h * defect G x y z := by
    rw [sum_congr rfl fun w hw => by rw [hH x w hx (ne_of_mem_erase hw)]]
    rw [sum_eq_single_of_mem x (mem_erase.2 ⟨hx, mem_univ x⟩)
      fun w _ hw => by rw [if_neg hw.symm, zero_mul], if_pos rfl]
  have e2 : ∑ w ∈ univ.erase y, (∑ u ∈ univ.erase y, H x u * A u w) * defect G w y z
      = ∑ u ∈ univ.erase y, H x u * ∑ w ∈ univ.erase y, A u w * defect G w y z := by
    simp only [sum_mul, mul_sum]
    rw [sum_comm]
    exact sum_congr rfl fun u _ => sum_congr rfl fun w _ => by ring
  rw [← e1, e2, sum_congr rfl fun u hu => by rw [step_defect hG (ne_of_mem_erase hu)]]
  rw [sum_eq_single_of_mem z (mem_erase.2 ⟨hz, mem_univ z⟩)
    fun u _ hu => by rw [if_neg hu, mul_zero], if_pos rfl]
  ring

/-- If every route from `x` to `z` passes through `y`, the defect vanishes. -/
theorem defect_eq_zero_of_separated {A G H : V → V → R} {g h : R} {y : V}
    (hG : ∀ u v, ∑ w, A u w * G w v = if u = v then g else 0)
    (hH : ∀ u v, u ≠ y → v ≠ y →
      ∑ w ∈ univ.erase y, H u w * A w v = if u = v then h else 0)
    (S : Finset V) {x z : V} (hx : x ∈ S) (hy : y ∉ S) (hz : z ∉ S)
    (hS : ∀ u v, u ≠ y → v ≠ y → (u ∈ S ↔ v ∉ S) → A u v = 0) :
    h * defect G x y z = 0 := by
  have hxy : x ≠ y := fun e => hy (e ▸ hx)
  let f : V → R := fun w => if w ∈ S then defect G w y z else 0
  have hf : ∀ u, u ≠ y → ∑ w ∈ univ.erase y, A u w * f w = 0 := by
    intro u hu
    by_cases huS : u ∈ S
    · have : ∑ w ∈ univ.erase y, A u w * f w
          = ∑ w ∈ univ.erase y, A u w * defect G w y z := by
        refine sum_congr rfl fun w hw => ?_
        by_cases hw' : w ∈ S
        · simp only [f, if_pos hw']
        · rw [hS u w hu (ne_of_mem_erase hw) ⟨fun _ => hw', fun _ => huS⟩, zero_mul, zero_mul]
      rw [this, step_defect hG hu, if_neg (fun e : u = z => hz (e ▸ huS))]
    · refine sum_eq_zero fun w hw => ?_
      by_cases hw' : w ∈ S
      · rw [hS u w hu (ne_of_mem_erase hw)
          ⟨fun a => absurd a huS, fun a => absurd hw' a⟩, zero_mul]
      · simp only [f, if_neg hw', mul_zero]
  have e1 : ∑ w ∈ univ.erase y, (∑ u ∈ univ.erase y, H x u * A u w) * f w = h * f x := by
    rw [sum_congr rfl fun w hw => by rw [hH x w hxy (ne_of_mem_erase hw)]]
    rw [sum_eq_single_of_mem x (mem_erase.2 ⟨hxy, mem_univ x⟩)
      fun w _ hw => by rw [if_neg hw.symm, zero_mul], if_pos rfl]
  have e2 : ∑ w ∈ univ.erase y, (∑ u ∈ univ.erase y, H x u * A u w) * f w
      = ∑ u ∈ univ.erase y, H x u * ∑ w ∈ univ.erase y, A u w * f w := by
    simp only [sum_mul, mul_sum]
    rw [sum_comm]
    exact sum_congr rfl fun u _ => sum_congr rfl fun w _ => by ring
  have e3 : f x = defect G x y z := if_pos hx
  rw [← e3, ← e1, e2]
  exact sum_eq_zero fun u hu => by rw [hf u (ne_of_mem_erase hu), mul_zero]

/-! ### The line -/

/-- Response on the line at `n` steps from the source. -/
def line (t : Rˣ) (n : ℤ) : R := ((t ^ n.natAbs : Rˣ) : R)

theorem line_solves (t : Rˣ) (n : ℤ) :
    ((t : R) + (t⁻¹ : Rˣ)) * line t n - line t (n - 1) - line t (n + 1)
      = if n = 0 then ((t⁻¹ : Rˣ) : R) - t else 0 := by
  have key : ∀ k : ℕ, ((t : R) + (t⁻¹ : Rˣ)) * (t : R) ^ (k + 1) - (t : R) ^ k
      - (t : R) ^ (k + 2) = 0 := fun k => by
    linear_combination (t : R) ^ k * t.inv_mul
  rcases lt_trichotomy n 0 with h | rfl | h
  · obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = -((k : ℤ) + 1) := ⟨(-n - 1).toNat, by omega⟩
    have a : (-((k : ℤ) + 1)).natAbs = k + 1 := by omega
    have b : (-((k : ℤ) + 1) - 1).natAbs = k + 2 := by omega
    have c : (-((k : ℤ) + 1) + 1).natAbs = k := by omega
    simp only [line, a, b, c, if_neg h.ne, Units.val_pow_eq_pow_val]
    linear_combination key k
  · simp [line]
  · obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = (k : ℤ) + 1 := ⟨(n - 1).toNat, by omega⟩
    have a : ((k : ℤ) + 1).natAbs = k + 1 := by omega
    have b : ((k : ℤ) + 1 - 1).natAbs = k := by omega
    have c : ((k : ℤ) + 1 + 1).natAbs = k + 2 := by omega
    simp only [line, a, b, c, if_neg h.ne', Units.val_pow_eq_pow_val]
    exact key k

theorem line_add (t : Rˣ) {m n : ℤ} (hm : 0 ≤ m) (hn : 0 ≤ n) :
    line t (m + n) = line t m * line t n := by
  simp only [line, Int.natAbs_add_of_nonneg hm hn, pow_add, Units.val_mul]

/-! ### Three mutually touching sites -/

/-- Nearest-neighbour operator on three mutually touching sites. -/
def triA (c : R) (u v : Fin 3) : R := if u = v then c else -1

/-- Its response, scaled by the determinant `(c + 1)^2 * (c - 2)`. -/
def triG (c : R) (u v : Fin 3) : R := if u = v then c ^ 2 - 1 else c + 1

theorem tri_solves (c : R) (u v : Fin 3) :
    ∑ w, triA c u w * triG c w v = if u = v then (c + 1) ^ 2 * (c - 2) else 0 := by
  fin_cases u <;> fin_cases v <;> simp [triA, triG, Fin.sum_univ_three] <;> ring

theorem tri_defect (c : R) : defect (triG c) 0 1 2 = (c + 1) ^ 2 * (c - 2) := by
  simp [defect, triG]; ring

/-! ### The kernel `E(r)/r` -/

/-- If `r * k r = E r` with `E` multiplicative at `(r, s)`, the failure of `k` to be
multiplicative there is `(r * s - (r + s)) * (k r * k s)`. -/
theorem kernel_defect {E k : R → R} {r s : R} (hE : E (r + s) = E r * E s)
    (hr : r * k r = E r) (hs : s * k s = E s) (hrs : (r + s) * k (r + s) = E (r + s)) :
    (r + s) * (k (r + s) - k r * k s) = (r * s - (r + s)) * (k r * k s) := by
  linear_combination hrs + hE - E s * hr - r * k r * hs

/-- A positive kernel `E(r)/r` with `E` multiplicative is not multiplicative: it fails at
`1 + 1`, over every ordered commutative ring. -/
theorem kernel_not_multiplicative {F : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] {E k : F → F} (hE : ∀ r s, 0 < r → 0 < s → E (r + s) = E r * E s)
    (hk : ∀ r, 0 < r → r * k r = E r) (hpos : ∀ r, 0 < r → 0 < k r) :
    ¬ ∀ r s, 0 < r → 0 < s → k (r + s) = k r * k s := by
  intro h
  have p : (0 : F) < 1 := one_pos
  have d := kernel_defect (hE 1 1 p p) (hk 1 p) (hk 1 p) (hk (1 + 1) (add_pos p p))
  rw [h 1 1 p p] at d
  have q := mul_pos (hpos 1 p) (hpos 1 p)
  exact q.ne' (by linear_combination d)

/-- In an ordered ring a positive route avoiding `y` makes the defect strictly positive. -/
theorem defect_pos {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {A G H : V → V → F} {g h : F} {y : V}
    (hG : ∀ u v, ∑ w, A u w * G w v = if u = v then g else 0)
    (hH : ∀ u v, u ≠ y → v ≠ y →
      ∑ w ∈ univ.erase y, H u w * A w v = if u = v then h else 0)
    {x z : V} (hx : x ≠ y) (hz : z ≠ y) (hg : 0 < g) (hh : 0 < h) (hy : 0 < G y y)
    (hr : 0 < H x z) : 0 < defect G x y z :=
  pos_of_mul_pos_right (by rw [deletion hG hH hx hz]; positivity) hh.le

/-- Row F37: the amplitude of a bond multiplies at a site that every route meets, in particular along
a line; it does not when a positive route avoids the site; and the kernel `E(r)/r` never does. -/
theorem bond_fall_off :
    (∀ (A G H : V → V → R) (g h : R) (y : V),
      (∀ u v, ∑ w, A u w * G w v = if u = v then g else 0) →
      (∀ u v, u ≠ y → v ≠ y →
        ∑ w ∈ univ.erase y, H u w * A w v = if u = v then h else 0) →
      (∀ x z, x ≠ y → z ≠ y → h * defect G x y z = g * G y y * H x z) ∧
      ∀ (S : Finset V) (x z : V), x ∈ S → y ∉ S → z ∉ S →
        (∀ u v, u ≠ y → v ≠ y → (u ∈ S ↔ v ∉ S) → A u v = 0) → h * defect G x y z = 0) ∧
    (∀ t : Rˣ, (∀ n : ℤ, ((t : R) + (t⁻¹ : Rˣ)) * line t n - line t (n - 1) - line t (n + 1)
        = if n = 0 then ((t⁻¹ : Rˣ) : R) - t else 0) ∧
      ∀ m n : ℤ, 0 ≤ m → 0 ≤ n → line t (m + n) = line t m * line t n) ∧
    (∀ c : R, (∀ u v, ∑ w, triA c u w * triG c w v
        = if u = v then (c + 1) ^ 2 * (c - 2) else 0) ∧
      defect (triG c) 0 1 2 = (c + 1) ^ 2 * (c - 2)) ∧
    (∀ (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K],
      (∀ (A G H : V → V → K) (g h : K) (y x z : V),
        (∀ u v, ∑ w, A u w * G w v = if u = v then g else 0) →
        (∀ u v, u ≠ y → v ≠ y →
          ∑ w ∈ univ.erase y, H u w * A w v = if u = v then h else 0) →
        x ≠ y → z ≠ y → 0 < g → 0 < h → 0 < G y y → 0 < H x z → 0 < defect G x y z) ∧
      ∀ E k : K → K, (∀ r s, 0 < r → 0 < s → E (r + s) = E r * E s) →
        (∀ r, 0 < r → r * k r = E r) → (∀ r, 0 < r → 0 < k r) →
        ¬ ∀ r s, 0 < r → 0 < s → k (r + s) = k r * k s) :=
  ⟨fun _ _ _ _ _ _ hG hH => ⟨fun _ _ hx hz => deletion hG hH hx hz,
      fun S _ _ hx hy hz hS => defect_eq_zero_of_separated hG hH S hx hy hz hS⟩,
    fun t => ⟨line_solves t, fun _ _ => line_add t⟩,
    fun c => ⟨tri_solves c, tri_defect c⟩,
    fun _ _ _ _ => ⟨fun _ _ _ _ _ _ _ _ hG hH hx hz hg hh hy hr =>
      defect_pos hG hH hx hz hg hh hy hr, fun _ _ => kernel_not_multiplicative⟩⟩

end QOU.PreTranscription.T2BondFallOff
