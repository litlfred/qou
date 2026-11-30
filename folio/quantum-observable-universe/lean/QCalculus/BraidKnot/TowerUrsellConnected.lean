import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# QOU.BraidKnot.TowerUrsellConnected
  — the Ursell-connected pair form of the mass-endomorphism tower

Front F1 of epic `qou-mtwr` (PR #10489). Owner ruling 2026-11-30 (card on F1/A1):
the tower's pair term is Ursell-connected. Owner, verbatim, after the card:
"keep backup if issues. make sure lean proved. formalize".

A tower is evaluated on a list of slot values `V = [V₀, …, V_{n−1}]` (real numbers; in
the code these are the Markov traces `V̂_i` of the slot words). For a slot function `f`
(in the paper `f = −Li₂^q(−|·|)`, `QOU.BraidKnot.QuantumDilogarithm.towerTerm`) and
weight `w` (in the paper `w = z²`, convention D):

* the **code form** (`mass_from_tower_safe`, `cross_mode = "full"`)
    `T(V) = ∏ V + Σ_i f(V_i) + w · Σ_{i<j} f(V_i V_j)`;
* the **connected form**, with the vacuum-subtracted `g = f − f(1)` and the Ursell pair
  function `u(x, y) = g(x y) − g x − g y`,
    `T_conn(V) = ∏ V + Σ_i g(V_i) + w · Σ_{i<j} u(V_i, V_j)`.

What is proved here (no `sorry`, no axiom, `f` and `w` arbitrary):

1. `pairSum_regroup` — `Σ_{i<j} g(V_iV_j) = (n − 1)·Σ_i g(V_i) + Σ_{i<j} u(V_i,V_j)`:
   the all-pairs sum counts every single slot `n − 1` more times. This is the exact
   source of the linear-in-A growth of B/A in the F1 probe.
2. `towerConn_cons_one` — **free-strand stabilization**: adding an identity slot does not
   change the connected tower, `T_conn(1 :: V) = T_conn(V)`.
3. `tower_cons_one` — the code form is NOT stabilization-invariant: an identity slot adds
   exactly `f 1 + w · Σ_i f(V_i)` (front F5 measured `+1.449` per slot).
4. `tower_vacuum_shift` — replacing `f` by `f − c` lowers the code tower by
   `c · (n + w · n(n−1)/2)`; it depends only on the slot count, so a binding difference of
   two towers with equal slot count is vacuum-blind (`binding_vacuum_blind`).
5. `ursell_eq_zero_of_log` — `u ≡ 0` when `g` turns products into sums (e.g. `g = c·log`
   on positive values): the connected pair term measures exactly the non-logarithmic
   part of `f`.

Pair sums are defined by recursion on the list (`pairSum F (x :: xs) = Σ_{y ∈ xs} F x y +
pairSum F xs`), which is `Σ_{i<j} F(V_i, V_j)`.
-/

namespace QOU.BraidKnot.TowerUrsellConnected

open List

/-- `Σ_{i<j} F(V_i, V_j)` over a list of slot values. -/
def pairSum (F : ℝ → ℝ → ℝ) : List ℝ → ℝ
  | [] => 0
  | x :: xs => (xs.map (F x)).sum + pairSum F xs

/-- Vacuum-subtracted slot function `g = f − f(1)`. -/
def vac (f : ℝ → ℝ) (x : ℝ) : ℝ := f x - f 1

/-- Ursell pair function `u(x, y) = g(x y) − g x − g y`. -/
def ursell (g : ℝ → ℝ) (x y : ℝ) : ℝ := g (x * y) - g x - g y

/-- Code form: `∏ V + Σ f(V_i) + w · Σ_{i<j} f(V_i V_j)`. -/
def tower (f : ℝ → ℝ) (w : ℝ) (V : List ℝ) : ℝ :=
  V.prod + (V.map f).sum + w * pairSum (fun x y => f (x * y)) V

/-- Connected form: `∏ V + Σ g(V_i) + w · Σ_{i<j} u(V_i, V_j)`, `g = f − f(1)`. -/
def towerConn (f : ℝ → ℝ) (w : ℝ) (V : List ℝ) : ℝ :=
  V.prod + (V.map (vac f)).sum + w * pairSum (ursell (vac f)) V

theorem sum_map_sub' (xs : List ℝ) (F G : ℝ → ℝ) :
    (xs.map (fun y => F y - G y)).sum = (xs.map F).sum - (xs.map G).sum := by
  induction xs with
  | nil => simp
  | cons a t ih => simp only [map_cons, sum_cons, ih]; ring

theorem sum_map_const' (xs : List ℝ) (c : ℝ) :
    (xs.map (fun _ => c)).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons a t ih => simp only [map_cons, sum_cons, ih, length_cons]; push_cast; ring

/-- **Regrouping.** `Σ_{i<j} g(V_iV_j) = (n−1)·Σ g(V_i) + Σ_{i<j} u(V_i,V_j)`, written
without truncated subtraction as `n·Σg = Σg + …`. -/
theorem pairSum_regroup (g : ℝ → ℝ) (V : List ℝ) :
    pairSum (fun x y => g (x * y)) V
      = ((V.length : ℝ) - 1) * (V.map g).sum + pairSum (ursell g) V := by
  induction V with
  | nil => simp [pairSum]
  | cons x xs ih =>
    have hu : (xs.map (ursell g x)).sum
        = (xs.map (fun y => g (x * y))).sum - xs.length * g x - (xs.map g).sum := by
      have : (xs.map (ursell g x)) = xs.map (fun y => (g (x * y) - g x) - g y) := rfl
      rw [this, sum_map_sub', sum_map_sub', sum_map_const']
    simp only [pairSum, ih, hu, map_cons, sum_cons, length_cons]
    push_cast
    ring

/-- The Ursell pair function vanishes on an identity slot once `g 1 = 0`. -/
theorem ursell_one_left (g : ℝ → ℝ) (h1 : g 1 = 0) (y : ℝ) : ursell g 1 y = 0 := by
  simp [ursell, h1]

theorem vac_one (f : ℝ → ℝ) : vac f 1 = 0 := by simp [vac]

/-- **Free-strand stabilization of the connected tower.** -/
theorem towerConn_cons_one (f : ℝ → ℝ) (w : ℝ) (V : List ℝ) :
    towerConn f w (1 :: V) = towerConn f w V := by
  have hz : (V.map (ursell (vac f) 1)).sum = 0 := by
    have : V.map (ursell (vac f) 1) = V.map (fun _ => (0 : ℝ)) := by
      apply List.map_congr_left
      intro y _
      exact ursell_one_left _ (vac_one f) y
    rw [this, sum_map_const']; ring
  simp only [towerConn, pairSum, prod_cons, map_cons, sum_cons, vac_one, hz, one_mul]
  ring

/-- **The code form is not stabilization-invariant:** an identity slot adds exactly
`f 1 + w · Σ f(V_i)`. -/
theorem tower_cons_one (f : ℝ → ℝ) (w : ℝ) (V : List ℝ) :
    tower f w (1 :: V) = tower f w V + (f 1 + w * (V.map f).sum) := by
  have : V.map (fun y => f (1 * y)) = V.map f := by
    apply List.map_congr_left; intro y _; simp
  simp only [tower, pairSum, prod_cons, map_cons, sum_cons, one_mul]
  ring

/-- Number of pairs `i < j`. -/
theorem pairSum_const (c : ℝ) (V : List ℝ) :
    pairSum (fun _ _ => c) V = c * ((V.length : ℝ) * ((V.length : ℝ) - 1) / 2) := by
  induction V with
  | nil => simp [pairSum]
  | cons x xs ih =>
    simp only [pairSum, ih, sum_map_const', length_cons]
    push_cast
    ring

theorem pairSum_sub (F G : ℝ → ℝ → ℝ) (V : List ℝ) :
    pairSum (fun x y => F x y - G x y) V = pairSum F V - pairSum G V := by
  induction V with
  | nil => simp [pairSum]
  | cons x xs ih =>
    simp only [pairSum, ih]
    rw [show xs.map (fun y => F x y - G x y) = xs.map (fun y => F x y - G x y) from rfl,
      sum_map_sub']
    ring

/-- **Vacuum shift.** Replacing `f` by `f − c` lowers the code tower by an amount that
depends only on the slot count `n`: `c · (n + w · n(n−1)/2)`. -/
theorem tower_vacuum_shift (f : ℝ → ℝ) (w c : ℝ) (V : List ℝ) :
    tower (fun x => f x - c) w V
      = tower f w V - c * ((V.length : ℝ) + w * ((V.length : ℝ) * ((V.length : ℝ) - 1) / 2)) := by
  have h1 : (V.map (fun x => f x - c)).sum = (V.map f).sum - V.length * c := by
    rw [sum_map_sub', sum_map_const']
  have h2 : pairSum (fun x y => f (x * y) - c) V
      = pairSum (fun x y => f (x * y)) V - c * ((V.length : ℝ) * ((V.length : ℝ) - 1) / 2) := by
    rw [pairSum_sub (fun x y => f (x * y)) (fun _ _ => c), pairSum_const]
  simp only [tower, h1, h2]
  ring

/-- **Binding is vacuum-blind:** for two slot lists of equal length (atom and free), the
difference of code towers does not change when `f` is shifted by a constant. -/
theorem binding_vacuum_blind (f : ℝ → ℝ) (w c : ℝ) (Vf Va : List ℝ)
    (hlen : Vf.length = Va.length) :
    tower (fun x => f x - c) w Vf - tower (fun x => f x - c) w Va
      = tower f w Vf - tower f w Va := by
  rw [tower_vacuum_shift, tower_vacuum_shift, hlen]
  ring

/-- **Log-additive slot functions have no connected pair term.** -/
theorem ursell_eq_zero_of_log (g : ℝ → ℝ) (hg : ∀ x y, g (x * y) = g x + g y) (x y : ℝ) :
    ursell g x y = 0 := by
  simp [ursell, hg]

/-- Example: `c · log` is log-additive on nonzero reals, so its Ursell function vanishes
there. -/
theorem ursell_log (c x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    ursell (fun t => c * Real.log t) x y = 0 := by
  simp only [ursell, Real.log_mul hx hy]
  ring

end QOU.BraidKnot.TowerUrsellConnected
