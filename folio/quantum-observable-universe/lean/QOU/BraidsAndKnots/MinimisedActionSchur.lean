import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The minimised action: interior terms cancel, and the Hessian is a Schur complement

Two algebraic facts behind "a coupling is the second variation of the minimised action"
(`docs/audits/2027-01-02-minimised-action-coupling.md`, bean `qou-vwl3`).

* **Discrete non-abelian Stokes, the cancellation step.** Chain the face terms
  `f k * (f (k+1))⁻¹` in order, in any group. Each interior `f k` is cancelled by its
  neighbour, so only the two ends survive: `f 0 * (f n)⁻¹` (`ordered_telescope`).
  The group need not be commutative.
* **Eliminating an interior variable.** Take the quadratic form
  `Q(b, i) = kbb b² + 2 kbi b i + kii i²` over a commutative ring with `kii` a unit. At
  `i* = −kii⁻¹ kbi b` the derivative in `i` vanishes (`schur_stationary`), and there
  `Q = (kbb − kbi² kii⁻¹) b²` (`schur_value`), the Schur complement. Rescale the whole
  form by `c` and the Schur complement rescales by `c` too (`schur_scale`). So the
  ratio of two such Hessians does not depend on `c`, but each one does.

The block (matrix) form of the Schur complement is standard and is not re-proved here.
-/

namespace QOU.BraidsAndKnots.MinimisedActionSchur

/-- Ordered telescoping in any group: `∏_{k<n} f k (f (k+1))⁻¹ = f 0 (f n)⁻¹`. -/
theorem ordered_telescope {G : Type*} [Group G] (f : ℕ → G) (n : ℕ) :
    ((List.range n).map (fun k => f k * (f (k + 1))⁻¹)).prod = f 0 * (f n)⁻¹ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.prod_append, ih]
    simp [mul_assoc]

variable {R : Type*} [CommRing R]

/-- The quadratic form in a boundary variable `b` and an interior variable `i`. -/
def Q (kbb kbi kii b i : R) : R := kbb * b ^ 2 + 2 * kbi * b * i + kii * i ^ 2

/-- Half the derivative of `Q` in `i`. -/
def dQi (kbi kii b i : R) : R := kbi * b + kii * i

/-- The interior value at the minimum. -/
def istar (kbi b : R) (u : Rˣ) : R := -(↑u⁻¹ * kbi * b)

theorem schur_stationary (kbi b : R) (u : Rˣ) :
    dQi kbi (u : R) b (istar kbi b u) = 0 := by
  unfold dQi istar
  have : (u : R) * ↑u⁻¹ = 1 := u.mul_inv
  linear_combination (-(kbi * b)) * this

theorem schur_value (kbb kbi b : R) (u : Rˣ) :
    Q kbb kbi (u : R) b (istar kbi b u) = (kbb - kbi ^ 2 * ↑u⁻¹) * b ^ 2 := by
  unfold Q istar
  have : (u : R) * ↑u⁻¹ = 1 := u.mul_inv
  linear_combination (kbi ^ 2 * b ^ 2 * ↑u⁻¹) * this

/-- Rescaling the form by `c` (with `c kii` a unit) rescales the Schur complement by `c`. -/
theorem schur_scale (c kbb kbi : R) (u v : Rˣ) (h : (v : R) = c * u) :
    c * kbb - (c * kbi) ^ 2 * ↑v⁻¹ = c * (kbb - kbi ^ 2 * ↑u⁻¹) := by
  have hv : (v : R) * ↑v⁻¹ = 1 := v.mul_inv
  have hu : (u : R) * ↑u⁻¹ = 1 := u.mul_inv
  have key : c * ↑v⁻¹ = ↑u⁻¹ := by
    calc c * ↑v⁻¹ = (c * ↑v⁻¹) * ((u : R) * ↑u⁻¹) := by rw [hu, mul_one]
      _ = ((v : R) * ↑v⁻¹) * ↑u⁻¹ := by rw [h]; ring
      _ = ↑u⁻¹ := by rw [hv, one_mul]
  linear_combination (-(c * kbi ^ 2)) * key

end QOU.BraidsAndKnots.MinimisedActionSchur
