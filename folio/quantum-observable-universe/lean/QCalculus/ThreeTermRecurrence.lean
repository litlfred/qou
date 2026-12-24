import Mathlib.Data.Int.Init
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The two-sided three-term recurrence `y_{m+1} = a_m y_m - y_{m-1}`

Over a commutative ring `A`, with coefficients `a : ℤ → A`, the recurrence

  `y (m + 1) - a m * y m + y (m - 1) = 0`   for every integer `m`

has exactly one solution with given `y 0` and `y 1`, because both `y (m + 1)` and `y (m - 1)` are
polynomials in the other two values. Write `u`, `v` for the solutions starting `(1, 0)` and
`(0, 1)`. Then every solution is `y m = u m * y 0 + v m * y 1`, and the Casoratian
`y m * z (m + 1) - z m * y (m + 1)` of two solutions does not depend on `m`. No division is used.
-/

set_option autoImplicit false

namespace QCalculus.ThreeTerm

variable {A : Type*} [CommRing A]

/-- `y` solves the recurrence with coefficients `a`, at every integer index. -/
def IsSol (a y : ℤ → A) : Prop := ∀ m : ℤ, y (m + 1) - a m * y m + y (m - 1) = 0

/-- The pair `(y n, y (n + 1))` for `n ≥ 0`, from `(y 0, y 1)`. -/
def fwd (a : ℤ → A) (p : A × A) : ℕ → A × A
  | 0 => p
  | n + 1 => ((fwd a p n).2, a (n + 1) * (fwd a p n).2 - (fwd a p n).1)

/-- The pair `(y (-n), y (-n + 1))` for `n ≥ 0`, from `(y 0, y 1)`. -/
def bwd (a : ℤ → A) (p : A × A) : ℕ → A × A
  | 0 => p
  | n + 1 => (a (-n) * (bwd a p n).1 - (bwd a p n).2, (bwd a p n).1)

/-- The solution with `y 0 = p.1` and `y 1 = p.2`. -/
def sol (a : ℤ → A) (p : A × A) : ℤ → A
  | Int.ofNat n => (fwd a p n).1
  | Int.negSucc n => (bwd a p (n + 1)).1

@[simp] theorem sol_zero (a : ℤ → A) (p : A × A) : sol a p 0 = p.1 := rfl

@[simp] theorem sol_one (a : ℤ → A) (p : A × A) : sol a p 1 = p.2 := rfl

theorem isSol_sol (a : ℤ → A) (p : A × A) : IsSol a (sol a p) := by
  rintro (n | n)
  · cases n with
    | zero =>
      change p.2 - a 0 * p.1 + (a (-((0 : ℕ) : ℤ)) * p.1 - p.2) = 0
      simp
    | succ k =>
      have h : (Int.ofNat (k + 1) : ℤ) - 1 = Int.ofNat k := by simp
      rw [h]
      change a (k + 1) * (fwd a p k).2 - (fwd a p k).1 - a (((k + 1 : ℕ) : ℤ)) * (fwd a p k).2 +
        (fwd a p k).1 = 0
      push_cast
      ring
  · have h1 : (Int.negSucc n : ℤ) - 1 = Int.negSucc (n + 1) := by omega
    have h2 : (-((n + 1 : ℕ) : ℤ)) = Int.negSucc n := rfl
    rw [h1]
    have h3 : sol a p (Int.negSucc n + 1) = (bwd a p (n + 1)).2 := by
      cases n with
      | zero => rfl
      | succ k => rfl
    rw [h3]
    change (bwd a p (n + 1)).2 - a (Int.negSucc n) * (bwd a p (n + 1)).1 +
      (a (-((n + 1 : ℕ) : ℤ)) * (bwd a p (n + 1)).1 - (bwd a p (n + 1)).2) = 0
    rw [h2]
    ring

/-- A solution is determined by its values at `0` and `1`. -/
theorem IsSol.eq_of_eq {a y z : ℤ → A} (hy : IsSol a y) (hz : IsSol a z) (h0 : y 0 = z 0)
    (h1 : y 1 = z 1) (m : ℤ) : y m = z m := by
  suffices h : y m = z m ∧ y (m + 1) = z (m + 1) from h.1
  induction m using Int.induction_on with
  | zero => exact ⟨h0, by simpa using h1⟩
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have e1 := hy (n + 1)
    have e2 := hz (n + 1)
    rw [add_sub_cancel_right] at e1 e2
    linear_combination e1 - e2 + a (n + 1) * ih.2 - ih.1
  | pred n ih =>
    have e1 := hy (-n)
    have e2 := hz (-n)
    refine ⟨?_, by simpa using ih.1⟩
    linear_combination e1 - e2 + a (-n) * ih.1 - ih.2

/-- Solutions form an `A`-module: a combination of two solutions is a solution. -/
theorem IsSol.comb {a y z : ℤ → A} (hy : IsSol a y) (hz : IsSol a z) (b c : A) :
    IsSol a fun m => b * y m + c * z m := fun m => by
  linear_combination b * hy m + c * hz m

/-- Every solution is `u · y 0 + v · y 1`, with `u`, `v` starting `(1, 0)` and `(0, 1)`. -/
theorem IsSol.eq_sol {a y : ℤ → A} (hy : IsSol a y) (m : ℤ) :
    y m = sol a (1, 0) m * y 0 + sol a (0, 1) m * y 1 := by
  have h := hy.eq_of_eq ((isSol_sol a (1, 0)).comb (isSol_sol a (0, 1)) (y 0) (y 1))
    (by simp) (by simp) m
  rw [h]; ring

/-- The Casoratian of two solutions is constant. -/
theorem IsSol.casoratian {a y z : ℤ → A} (hy : IsSol a y) (hz : IsSol a z) (m : ℤ) :
    y m * z (m + 1) - z m * y (m + 1) = y 0 * z 1 - z 0 * y 1 := by
  induction m using Int.induction_on with
  | zero => simp
  | succ n ih =>
    have e1 := hy (n + 1)
    have e2 := hz (n + 1)
    rw [add_sub_cancel_right] at e1 e2
    linear_combination ih + y (n + 1) * e2 - z (n + 1) * e1
  | pred n ih =>
    have e1 := hy (-n)
    have e2 := hz (-n)
    rw [sub_add_cancel]
    linear_combination ih - y (-n) * e2 + z (-n) * e1

/-- The connection coefficient of the indices `m` and `l`: `c m l = u m * v l - v m * u l`. -/
def conn (a : ℤ → A) (m l : ℤ) : A :=
  sol a (1, 0) m * sol a (0, 1) l - sol a (0, 1) m * sol a (1, 0) l

/-- The two-index Casoratian is the connection coefficient times the Casoratian. -/
theorem IsSol.casoratian_two {a y z : ℤ → A} (hy : IsSol a y) (hz : IsSol a z) (m l : ℤ) :
    y m * z l - z m * y l = conn a m l * (y 0 * z 1 - z 0 * y 1) := by
  rw [hy.eq_sol m, hy.eq_sol l, hz.eq_sol m, hz.eq_sol l, conn]
  ring

/-- The `2 × 2` array of connection coefficients at `(m, l)` has determinant one. -/
theorem conn_det (a : ℤ → A) (m l : ℤ) :
    conn a m l * conn a (m + 1) (l + 1) - conn a m (l + 1) * conn a (m + 1) l = 1 := by
  have h1 := (isSol_sol a (1, 0)).casoratian (isSol_sol a (0, 1)) m
  have h2 := (isSol_sol a (1, 0)).casoratian (isSol_sol a (0, 1)) l
  simp only [sol_zero, sol_one, mul_one, mul_zero, sub_zero] at h1 h2
  unfold conn
  linear_combination (sol a (1, 0) l * sol a (0, 1) (l + 1) -
    sol a (0, 1) l * sol a (1, 0) (l + 1)) * h1 + h2

/-- Ring homomorphisms carry solutions to solutions. -/
theorem IsSol.map {B : Type*} [CommRing B] (f : A →+* B) {a y : ℤ → A} (hy : IsSol a y) :
    IsSol (fun m => f (a m)) fun m => f (y m) := fun m => by
  simpa using congrArg f (hy m)

theorem map_sol {B : Type*} [CommRing B] (f : A →+* B) (a : ℤ → A) (p : A × A) (m : ℤ) :
    f (sol a p m) = sol (fun k => f (a k)) (f p.1, f p.2) m :=
  ((isSol_sol a p).map f).eq_of_eq (isSol_sol _ _) (by simp) (by simp) m

theorem map_conn {B : Type*} [CommRing B] (f : A →+* B) (a : ℤ → A) (m l : ℤ) :
    f (conn a m l) = conn (fun k => f (a k)) m l := by
  simp [conn, map_sol]

end QCalculus.ThreeTerm
