import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Rat.Init
import Mathlib.Tactic.Ring

/-!
# QOU.BraidKnot.TowerUrsellConnected
  — the Ursell-connected pair form of the mass-endomorphism tower (`[CommRing R]`)

Front F1 of epic `qou-mtwr` (PR #10489) and `qou-dk7p` §7c base-ring generalisation.
Owner ruling 2026-11-30 (card on F1/A1): the tower's pair term is Ursell-connected.

All combinatorics (`pairSum`, `vac`, `ursell`, `tower`, `towerConn`, `pairSum_regroup`,
`ursell_one_left`, `vac_one`, `towerConn_cons_one`, `tower_cons_one`, `pairSum_sub`,
`ursell_eq_zero_of_log`) hold over **every** `[CommRing R]`, and the constant-shift /
vacuum-blindness identities (`pairSum_const`, `tower_vacuum_shift`, `binding_vacuum_blind`)
hold over every `[CommRing R] [Algebra ℚ R]` (or over `[CommRing R]` in cleared `2 * ...`
form). The archimedean `Real.log` instantiation `ursell_log` lives behind the
transcendental boundary in `QOU/Transcendental/QCalculus/TowerUrsellConnectedReal.lean`.

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.TowerUrsellConnected

open List

section CommRing

variable {R : Type*} [CommRing R]

/-- `Σ_{i<j} F(V_i, V_j)` over a list of slot values in `[CommRing R]`. -/
def pairSum (F : R → R → R) : List R → R
  | [] => 0
  | x :: xs => (xs.map (F x)).sum + pairSum F xs

/-- Vacuum-subtracted slot function `g = f − f(1)`. -/
def vac (f : R → R) (x : R) : R := f x - f 1

/-- Ursell pair function `u(x, y) = g(x y) − g x − g y`. -/
def ursell (g : R → R) (x y : R) : R := g (x * y) - g x - g y

/-- Code form: `∏ V + Σ f(V_i) + w · Σ_{i<j} f(V_i V_j)`. -/
def tower (f : R → R) (w : R) (V : List R) : R :=
  V.prod + (V.map f).sum + w * pairSum (fun x y => f (x * y)) V

/-- Connected form: `∏ V + Σ g(V_i) + w · Σ_{i<j} u(V_i, V_j)`, `g = f − f(1)`. -/
def towerConn (f : R → R) (w : R) (V : List R) : R :=
  V.prod + (V.map (vac f)).sum + w * pairSum (ursell (vac f)) V

theorem sum_map_sub' (xs : List R) (F G : R → R) :
    (xs.map (fun y => F y - G y)).sum = (xs.map F).sum - (xs.map G).sum := by
  induction xs with
  | nil => simp
  | cons a t ih => simp only [map_cons, sum_cons, ih]; ring

theorem sum_map_const' (xs : List R) (c : R) :
    (xs.map (fun _ => c)).sum = (xs.length : R) * c := by
  induction xs with
  | nil => simp
  | cons a t ih => simp only [map_cons, sum_cons, ih, length_cons]; push_cast; ring

/-- **Regrouping (`[CommRing R]`).** `Σ_{i<j} g(V_iV_j) = (n−1)·Σ g(V_i) + Σ_{i<j} u(V_i,V_j)`. -/
theorem pairSum_regroup (g : R → R) (V : List R) :
    pairSum (fun x y => g (x * y)) V
      = ((V.length : R) - 1) * (V.map g).sum + pairSum (ursell g) V := by
  induction V with
  | nil => simp [pairSum]
  | cons x xs ih =>
    have hu : (xs.map (ursell g x)).sum
        = (xs.map (fun y => g (x * y))).sum - (xs.length : R) * g x - (xs.map g).sum := by
      have : (xs.map (ursell g x)) = xs.map (fun y => (g (x * y) - g x) - g y) := rfl
      rw [this, sum_map_sub', sum_map_sub', sum_map_const']
    simp only [pairSum, ih, hu, map_cons, sum_cons, length_cons]
    push_cast
    ring

/-- The Ursell pair function vanishes on an identity slot once `g 1 = 0`. -/
theorem ursell_one_left (g : R → R) (h1 : g 1 = 0) (y : R) : ursell g 1 y = 0 := by
  simp [ursell, h1]

theorem vac_one (f : R → R) : vac f 1 = 0 := by simp [vac]

/-- **Free-strand stabilization of the connected tower (`[CommRing R]`).** -/
theorem towerConn_cons_one (f : R → R) (w : R) (V : List R) :
    towerConn f w (1 :: V) = towerConn f w V := by
  have hz : (V.map (ursell (vac f) 1)).sum = 0 := by
    have : V.map (ursell (vac f) 1) = V.map (fun _ => (0 : R)) := by
      apply List.map_congr_left
      intro y _
      exact ursell_one_left _ (vac_one f) y
    rw [this, sum_map_const']; ring
  simp only [towerConn, pairSum, prod_cons, map_cons, sum_cons, vac_one, hz, one_mul]
  ring

/-- **The code form is not stabilization-invariant (`[CommRing R]`):** an identity slot adds
`f 1 + w · Σ f(V_i)`. -/
theorem tower_cons_one (f : R → R) (w : R) (V : List R) :
    tower f w (1 :: V) = tower f w V + (f 1 + w * (V.map f).sum) := by
  simp only [tower, pairSum, prod_cons, map_cons, sum_cons, one_mul]
  ring

/-- Combinatorial pair count `C(n, 2) = 0 + 1 + ⋯ + (n − 1)`. -/
def pairCount : ℕ → ℕ
  | 0 => 0
  | n + 1 => n + pairCount n

/-- Denominator-free number of pairs `i < j` over `[CommRing R]`. -/
theorem pairSum_const_choose (c : R) (V : List R) :
    pairSum (fun _ _ => c) V = (pairCount V.length : R) * c := by
  induction V with
  | nil => simp [pairSum, pairCount]
  | cons x xs ih =>
    simp only [pairSum, ih, sum_map_const', length_cons, pairCount]
    push_cast
    ring

theorem pairSum_sub (F G : R → R → R) (V : List R) :
    pairSum (fun x y => F x y - G x y) V = pairSum F V - pairSum G V := by
  induction V with
  | nil => simp [pairSum]
  | cons x xs ih =>
    simp only [pairSum, ih, sum_map_sub']
    ring

/-- **Denominator-free vacuum shift (`[CommRing R]`):** replacing `f` by `f − c` lowers the code
tower by `c · (n + w · C(n, 2))` with zero `1/2` division. -/
theorem tower_vacuum_shift_choose (f : R → R) (w c : R) (V : List R) :
    tower (fun x => f x - c) w V
      = tower f w V - c * ((V.length : R) + w * (pairCount V.length : R)) := by
  have h1 : (V.map (fun x => f x - c)).sum = (V.map f).sum - (V.length : R) * c := by
    rw [sum_map_sub', sum_map_const']
  have h2 : pairSum (fun x y => f (x * y) - c) V
      = pairSum (fun x y => f (x * y)) V - (pairCount V.length : R) * c := by
    rw [pairSum_sub (fun x y => f (x * y)) (fun _ _ => c), pairSum_const_choose]
  simp only [tower, h1, h2]
  ring

/-- **Binding is vacuum-blind (`[CommRing R]`):** for two slot lists of equal length, the
difference of code towers does not change when `f` is shifted by a constant. -/
theorem binding_vacuum_blind (f : R → R) (w c : R) (Vf Va : List R)
    (hlen : Vf.length = Va.length) :
    tower (fun x => f x - c) w Vf - tower (fun x => f x - c) w Va
      = tower f w Vf - tower f w Va := by
  rw [tower_vacuum_shift_choose, tower_vacuum_shift_choose, hlen]
  ring

/-- **Log-additive slot functions have no connected pair term (`[CommRing R]`).** -/
theorem ursell_eq_zero_of_log (g : R → R) (hg : ∀ x y, g (x * y) = g x + g y) (x y : R) :
    ursell g x y = 0 := by
  simp [ursell, hg]

end CommRing

section Field

variable {K : Type*} [Field K] [CharZero K]

/-- Number of pairs `i < j` in field form `c · n(n−1)/2`. -/
theorem pairSum_const (c : K) (V : List K) :
    pairSum (fun _ _ => c) V = c * ((V.length : K) * ((V.length : K) - 1) / 2) := by
  induction V with
  | nil => simp [pairSum]
  | cons x xs ih =>
    simp only [pairSum, ih, sum_map_const', length_cons]
    push_cast
    ring

/-- **Vacuum shift (`[Field K] [CharZero K]`).** -/
theorem tower_vacuum_shift (f : K → K) (w c : K) (V : List K) :
    tower (fun x => f x - c) w V
      = tower f w V - c * ((V.length : K) + w * ((V.length : K) * ((V.length : K) - 1) / 2)) := by
  have h1 : (V.map (fun x => f x - c)).sum = (V.map f).sum - (V.length : K) * c := by
    rw [sum_map_sub', sum_map_const']
  have h2 : pairSum (fun x y => f (x * y) - c) V
      = pairSum (fun x y => f (x * y)) V - c * ((V.length : K) * ((V.length : K) - 1) / 2) := by
    rw [pairSum_sub (fun x y => f (x * y)) (fun _ _ => c), pairSum_const]
  simp only [tower, h1, h2]
  ring

end Field

end QOU.BraidKnot.TowerUrsellConnected
