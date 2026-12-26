import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Algebra.Group.End
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The two recursions of the tetrahedron index

Let `K` be a commutative ring and `u` a unit of `K` (the paper's `q^{1/2}`). A function
`f : ℤ → ℤ → K` is a *solution* when, for all `m` and `e`,

* `u^e f(m+1, e) + u^{-m} f(m, e+1) = f(m, e)`,
* `u^e f(m-1, e) + u^{-m} f(m, e-1) = f(m, e)`.

The pair `(f(m,e), f(m,e+1))` determines the pair at `(m+1,e)` and at `(m,e+1)`, and both steps can
be undone. The two steps commute (`stepE_stepM`). So the pair at `(0,0)` can be chosen freely and
determines `f`:

* `solution_unique`: a solution that vanishes at `(0,0)` and `(0,1)` is zero;
* `solve_isSolution`, `solve_zero_zero`, `solve_zero_one`: every pair of values occurs;
* `IsSolution.threeTerm_e`, `IsSolution.threeTerm_m`: the three-term recursion in each variable;
* `IsSolution.triality`, `IsSolution.triality'`: the symmetry of order three.

-- Ref: [garoufalidis2012] Garoufalidis, arXiv 1208.1663, Definition 3.1 and Theorem 3.2.
-/

namespace TetrahedronIndex

variable {K : Type*} [CommRing K] (u : Kˣ)

/-- The integer power `u^k`, as an element of `K`. -/
def pw (k : ℤ) : K := ((u ^ k : Kˣ) : K)

theorem pw_zero : pw u 0 = 1 := by simp [pw]

theorem pw_add (a b : ℤ) : pw u (a + b) = pw u a * pw u b := by simp [pw, zpow_add]

theorem pw_neg_mul (a : ℤ) : pw u (-a) * pw u a = 1 := by rw [← pw_add, neg_add_cancel, pw_zero]

/-- The two recursions. -/
structure IsSolution (f : ℤ → ℤ → K) : Prop where
  rec1 : ∀ m e, pw u e * f (m + 1) e + pw u (-m) * f m (e + 1) - f m e = 0
  rec2 : ∀ m e, pw u e * f (m - 1) e + pw u (-m) * f m (e - 1) - f m e = 0

/-- The coefficient `u^{2e+m} - u^{-m} - u^m` of the three-term recursion in `e`. -/
def cf (m e : ℤ) : K := pw u (2 * e + m) - pw u (-m) - pw u m

variable {u}

/-- **The three-term recursion in `e`.** -/
theorem IsSolution.threeTerm_e {f : ℤ → ℤ → K} (h : IsSolution u f) (m e : ℤ) :
    f m (e + 1) + (pw u (2 * e + m) - pw u (-m) - pw u m) * f m e + f m (e - 1) = 0 := by
  have a := h.rec1 m e
  have b := h.rec2 (m + 1) e
  have c := h.rec1 m (e - 1)
  have hm := pw_neg_mul u m
  rw [add_sub_cancel_right, neg_add, pw_add] at b
  rw [sub_add_cancel, show e - 1 = e + -1 by ring, pw_add] at c
  rw [show 2 * e + m = e + e + m by ring, pw_add, pw_add, show e - 1 = e + -1 by ring]
  rw [show e - 1 = e + -1 by ring] at b
  generalize pw u m = x at *
  generalize pw u (-m) = x' at *
  generalize pw u e = y at *
  generalize pw u (-1) = v' at *
  generalize f m (e + 1) = F1 at *
  generalize f m (e + -1) = F0 at *
  generalize f m e = F at *
  generalize f (m + 1) e = G at *
  generalize f (m + 1) (e + -1) = G0 at *
  linear_combination x * a + x * y * b - c - (F1 + y * v' * G0) * hm

/-- The map `f ↦ f(-e, -m)` preserves solutions; it exchanges the two recursions. -/
theorem IsSolution.swap {f : ℤ → ℤ → K} (h : IsSolution u f) :
    IsSolution u fun m e => f (-e) (-m) where
  rec1 m e := by
    have := h.rec2 (-e) (-m)
    rw [neg_neg, show -e - 1 = -(e + 1) by ring, show -m - 1 = -(m + 1) by ring] at this
    linear_combination this
  rec2 m e := by
    have := h.rec1 (-e) (-m)
    rw [neg_neg, show -e + 1 = -(e - 1) by ring, show -m + 1 = -(m - 1) by ring] at this
    linear_combination this

/-- **The three-term recursion in `m`.** -/
theorem IsSolution.threeTerm_m {f : ℤ → ℤ → K} (h : IsSolution u f) (m e : ℤ) :
    f (m + 1) e + (pw u (-e - 2 * m) - pw u (-e) - pw u e) * f m e + f (m - 1) e = 0 := by
  have := h.swap.threeTerm_e (-e) (-m)
  simp only [neg_neg, neg_add_rev, neg_sub] at this
  rw [show 2 * -m + -e = -e - 2 * m by ring, show (-1 : ℤ) + m = m - 1 by ring,
    show 1 - -m = m + 1 by ring] at this
  linear_combination this

/-! ### Uniqueness -/

/-- **A solution that vanishes at `(0,0)` and `(0,1)` is zero.** -/
theorem solution_unique {f : ℤ → ℤ → K} (h : IsSolution u f) (h0 : f 0 0 = 0) (h1 : f 0 1 = 0)
    (m e : ℤ) : f m e = 0 := by
  have col : ∀ e : ℤ, f 0 e = 0 ∧ f 0 (e + 1) = 0 := by
    intro e
    induction e using Int.induction_on with
    | zero => exact ⟨h0, by simpa using h1⟩
    | succ i ih =>
      have := h.threeTerm_e 0 (i + 1)
      rw [add_sub_cancel_right, ih.1, ih.2, mul_zero, add_zero, add_zero] at this
      exact ⟨ih.2, this⟩
    | pred i ih =>
      have := h.threeTerm_e 0 (-i)
      rw [ih.1, ih.2, mul_zero, zero_add, zero_add] at this
      exact ⟨this, by simpa using ih.1⟩
  have cancel : ∀ (k : ℤ) (x : K), pw u k * x = 0 → x = 0 := fun k x hx => by
    have := pw_neg_mul u k
    linear_combination pw u (-k) * hx - x * this
  induction m using Int.induction_on generalizing e with
  | zero => exact (col e).1
  | succ i ih =>
    have := h.rec1 i e
    rw [ih, ih, mul_zero, add_zero, sub_zero] at this
    exact cancel _ _ this
  | pred i ih =>
    have := h.rec2 (-i) e
    rw [ih, ih, mul_zero, add_zero, sub_zero] at this
    exact cancel _ _ this

theorem IsSolution.sub {f g : ℤ → ℤ → K} (hf : IsSolution u f) (hg : IsSolution u g) :
    IsSolution u fun m e => f m e - g m e where
  rec1 m e := by linear_combination hf.rec1 m e - hg.rec1 m e
  rec2 m e := by linear_combination hf.rec2 m e - hg.rec2 m e

/-- Two solutions with the same values at `(0,0)` and `(0,1)` are equal. -/
theorem IsSolution.ext {f g : ℤ → ℤ → K} (hf : IsSolution u f) (hg : IsSolution u g)
    (h0 : f 0 0 = g 0 0) (h1 : f 0 1 = g 0 1) (m e : ℤ) : f m e = g m e :=
  sub_eq_zero.1 (solution_unique (hf.sub hg) (sub_eq_zero.2 h0) (sub_eq_zero.2 h1) m e)

/-! ### Triality -/

theorem pw_neg_unit_succ (k : ℤ) : pw (-u) (k + 1) = -(pw (-u) k * pw u 1) := by
  rw [pw_add]; simp [pw]

/-- The rotated function `(-u)^{-e} f(e, -e-m)`. -/
def rot (u : Kˣ) (f : ℤ → ℤ → K) (m e : ℤ) : K := pw (-u) (-e) * f e (-e - m)

theorem IsSolution.rot {f : ℤ → ℤ → K} (h : IsSolution u f) : IsSolution u (rot u f) where
  rec1 m e := by
    have a := h.rec1 e (-e - m - 1)
    have s := pw_neg_unit_succ (u := u) (-e - 1)
    have he := pw_neg_mul u e
    have h1 := pw_neg_mul u 1
    rw [sub_add_cancel] at s a
    rw [show -e - m - 1 = -e + -m + -1 by ring, pw_add, pw_add] at a
    unfold TetrahedronIndex.rot
    rw [show -(e + 1) = -e - 1 by ring, show -e - (m + 1) = -e + -m + -1 by ring,
      show -e - 1 - m = -e + -m + -1 by ring, s]
    linear_combination pw (-u) (-e - 1) * pw u 1 * pw u e * a
      + pw (-u) (-e - 1) * (-(pw u (-m) * f (e + 1) (-e + -m + -1)) * (pw u (-1) * pw u 1) * he
        - pw u (-m) * f (e + 1) (-e + -m + -1) * h1 - pw u 1 * f e (-e - m) * he)
  rec2 m e := by
    have a := h.rec2 e (-e - m + 1)
    have s := pw_neg_unit_succ (u := u) (-e)
    have he := pw_neg_mul u e
    rw [add_sub_cancel_right] at a
    rw [show -e - m + 1 = -e + -m + 1 by ring, pw_add, pw_add] at a
    unfold TetrahedronIndex.rot
    rw [show -(e - 1) = -e + 1 by ring, show -e - (m - 1) = -e + -m + 1 by ring,
      show -e + 1 - m = -e + -m + 1 by ring, s]
    linear_combination -pw (-u) (-e) * pw u e * a
      + pw (-u) (-e) * (pw u (-m) * pw u 1 * f (e - 1) (-e + -m + 1) + f e (-e - m)) * he

/-- `f(m,e) = (-u)^{-e} f(e, -e-m)`. -/
theorem IsSolution.triality {f : ℤ → ℤ → K} (h : IsSolution u f) (m e : ℤ) :
    f m e = pw (-u) (-e) * f e (-e - m) := by
  refine h.ext h.rot (by simp [TetrahedronIndex.rot, pw_zero]) ?_ m e
  have a := h.rec1 0 (-1)
  have b := h.threeTerm_e 0 0
  have s := pw_neg_unit_succ (u := u) (-1)
  have h1 := pw_neg_mul u 1
  norm_num [pw_zero] at a b s
  unfold TetrahedronIndex.rot
  norm_num
  linear_combination -(pw (-u) (-1) * pw u 1) * (a + b)
    + (pw (-u) (-1) * f 1 (-1)) * h1 + f 0 1 * s

/-- `f(m,e) = (-u)^m f(-e-m, m)`. -/
theorem IsSolution.triality' {f : ℤ → ℤ → K} (h : IsSolution u f) (m e : ℤ) :
    f m e = pw (-u) m * f (-e - m) m := by
  have a := h.triality (-e - m) m
  rw [show -m - (-e - m) = e by ring] at a
  rw [a, ← mul_assoc, ← pw_add, add_neg_cancel, pw_zero, one_mul]

/-! ### Existence -/

variable (u)

/-- One step in `e` on `(m, e, f(m,e), f(m,e+1))`. -/
def stepE : Equiv.Perm (ℤ × ℤ × K × K) where
  toFun y := (y.1, y.2.1 + 1, y.2.2.2, -(cf u y.1 (y.2.1 + 1) * y.2.2.2) - y.2.2.1)
  invFun y := (y.1, y.2.1 - 1, -(cf u y.1 y.2.1 * y.2.2.1) - y.2.2.2, y.2.2.1)
  left_inv y := by
    obtain ⟨m, e, a, b⟩ := y
    simp
  right_inv y := by
    obtain ⟨m, e, a, b⟩ := y
    simp

/-- One step in `m` on `(m, e, f(m,e), f(m,e+1))`. -/
def stepM : Equiv.Perm (ℤ × ℤ × K × K) where
  toFun y := (y.1 + 1, y.2.1, pw u (-y.2.1) * (y.2.2.1 - pw u (-y.1) * y.2.2.2),
    pw u (y.2.1 + 1) * y.2.2.2
      + pw u (-y.2.1 - 1 - y.1) * (y.2.2.1 - pw u (-y.1) * y.2.2.2))
  invFun y := (y.1 - 1, y.2.1,
    pw u (-y.2.1) * (y.2.2.1 + pw u (-y.1) * (cf u y.1 y.2.1 * y.2.2.1 + y.2.2.2)),
    pw u (-y.2.1 - 1) * (y.2.2.2 - pw u (-y.1) * y.2.2.1))
  left_inv y := by
    obtain ⟨m, e, a, b⟩ := y
    have hm := pw_neg_mul u m
    have he := pw_neg_mul u e
    have h1 := pw_neg_mul u 1
    simp only [cf, Prod.mk.injEq, true_and, sub_eq_add_neg, neg_add, two_mul,
      add_neg_cancel_right, pw_add]
    generalize pw u m = x at *
    generalize pw u (-m) = x' at *
    generalize pw u e = y at *
    generalize pw u (-e) = y' at *
    generalize pw u 1 = v at *
    generalize pw u (-1) = v' at *
    constructor <;> grind
  right_inv y := by
    obtain ⟨m, e, a, b⟩ := y
    have hm := pw_neg_mul u m
    have he := pw_neg_mul u e
    have h1 := pw_neg_mul u 1
    simp only [cf, Prod.mk.injEq, true_and, sub_eq_add_neg, neg_add, neg_neg, two_mul,
      neg_add_cancel_right, pw_add]
    generalize pw u m = x at *
    generalize pw u (-m) = x' at *
    generalize pw u e = y at *
    generalize pw u (-e) = y' at *
    generalize pw u 1 = v at *
    generalize pw u (-1) = v' at *
    constructor <;> grind

/-- **The two steps commute.** -/
theorem stepE_stepM : Commute (stepE u) (stepM u) := by
  ext1 ⟨m, e, a, b⟩
  have hm := pw_neg_mul u m
  have he := pw_neg_mul u e
  have h1 := pw_neg_mul u 1
  simp only [Equiv.Perm.mul_apply, stepE, stepM, cf, Equiv.coe_fn_mk, Prod.mk.injEq, true_and,
    sub_eq_add_neg, neg_add, two_mul, pw_add]
  generalize pw u m = x at *
  generalize pw u (-m) = x' at *
  generalize pw u e = y at *
  generalize pw u (-e) = y' at *
  generalize pw u 1 = v at *
  generalize pw u (-1) = v' at *
  constructor <;> grind

/-- The state at `(m,e)`, from the values `A` at `(0,0)` and `B` at `(0,1)`. -/
def state (A B : K) (m e : ℤ) : ℤ × ℤ × K × K := (stepM u ^ m * stepE u ^ e) (0, 0, A, B)

theorem state_succ_m (A B : K) (m e : ℤ) : state u A B (m + 1) e = stepM u (state u A B m e) := by
  rw [state, add_comm, zpow_one_add]; rfl

theorem state_succ_e (A B : K) (m e : ℤ) : state u A B m (e + 1) = stepE u (state u A B m e) := by
  rw [state, add_comm, zpow_one_add, ← mul_assoc, ← ((stepE_stepM u).zpow_right m).eq]; rfl

theorem state_pred_m (A B : K) (m e : ℤ) :
    state u A B (m - 1) e = (stepM u).symm (state u A B m e) := by
  rw [Equiv.eq_symm_apply, ← state_succ_m, sub_add_cancel]

theorem state_pred_e (A B : K) (m e : ℤ) :
    state u A B m (e - 1) = (stepE u).symm (state u A B m e) := by
  rw [Equiv.eq_symm_apply, ← state_succ_e, sub_add_cancel]

/-- A property of the state that both steps and their inverses keep holds everywhere. -/
theorem state_induction {A B : K} (P : ℤ → ℤ → ℤ × ℤ × K × K → Prop) (h0 : P 0 0 (0, 0, A, B))
    (hM : ∀ m e y, P m e y → P (m + 1) e (stepM u y))
    (hM' : ∀ m e y, P m e y → P (m - 1) e ((stepM u).symm y))
    (hE : ∀ m e y, P m e y → P m (e + 1) (stepE u y))
    (hE' : ∀ m e y, P m e y → P m (e - 1) ((stepE u).symm y)) (m e : ℤ) :
    P m e (state u A B m e) := by
  have col : ∀ e, P 0 e (state u A B 0 e) := by
    intro e
    induction e using Int.induction_on with
    | zero => simpa [state] using h0
    | succ i ih => rw [state_succ_e]; exact hE _ _ _ ih
    | pred i ih => rw [state_pred_e]; exact hE' _ _ _ ih
  induction m using Int.induction_on with
  | zero => exact col e
  | succ i ih => rw [state_succ_m]; exact hM _ _ _ ih
  | pred i ih => rw [state_pred_m]; exact hM' _ _ _ ih

theorem state_index (A B : K) (m e : ℤ) :
    (state u A B m e).1 = m ∧ (state u A B m e).2.1 = e :=
  state_induction u (fun m e y => y.1 = m ∧ y.2.1 = e) ⟨rfl, rfl⟩
    (fun _ _ _ h => ⟨congrArg (· + 1) h.1, h.2⟩) (fun _ _ _ h => ⟨congrArg (· - 1) h.1, h.2⟩)
    (fun _ _ _ h => ⟨h.1, congrArg (· + 1) h.2⟩) (fun _ _ _ h => ⟨h.1, congrArg (· - 1) h.2⟩) m e

/-- The solution with the value `A` at `(0,0)` and `B` at `(0,1)`. -/
def solve (A B : K) (m e : ℤ) : K := (state u A B m e).2.2.1

theorem solve_zero_zero (A B : K) : solve u A B 0 0 = A := by simp [solve, state]

theorem solve_zero_one (A B : K) : solve u A B 0 1 = B := by simp [solve, state, stepE]

/-- **Every pair of values at `(0,0)` and `(0,1)` belongs to a solution.** -/
theorem solve_isSolution (A B : K) : IsSolution u (solve u A B) where
  rec1 m e := by
    have he := pw_neg_mul u e
    obtain ⟨h1, h2⟩ := state_index u A B m e
    simp only [solve, state_succ_m, state_succ_e, stepM, stepE, Equiv.coe_fn_mk, h1, h2]
    linear_combination ((state u A B m e).2.2.1 - pw u (-m) * (state u A B m e).2.2.2) * he
  rec2 m e := by
    have he := pw_neg_mul u e
    obtain ⟨h1, h2⟩ := state_index u A B m e
    simp only [solve, state_pred_m, state_pred_e, stepM, stepE, Equiv.coe_fn_symm_mk, h1, h2]
    linear_combination ((state u A B m e).2.2.1 + pw u (-m) * (cf u m e * (state u A B m e).2.2.1
      + (state u A B m e).2.2.2)) * he

end TetrahedronIndex
