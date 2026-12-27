import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# The Borel variable is the proper time of a single mode: infinitely many modes

Bean `qou-q04o`. The Laplacian of a torus has infinitely many eigenvalues. As in
`QOU.MassTheory.BorelVariableLoopModes`, let `x i > 0` be their inverses. If three
consecutive moments are the binding ones, `ς ∑ x i ^ n = 1`, then every `x i` is `1`. The three moments can start at
any order `k`, since the low ones may be infinite.

Archimedean step: T2 infinite_single_scale
-/

set_option autoImplicit false

namespace QOU.MassTheory.BorelVariableLoopModes

theorem infinite_single_scale {ι : Type*} (ς : ℝ) (x : ι → ℝ) (hς : 0 < ς) (hx : ∀ i, 0 < x i)
    (k : ℕ) (h1 : HasSum (fun i => ς * x i ^ k) 1) (h2 : HasSum (fun i => ς * x i ^ (k + 1)) 1)
    (h3 : HasSum (fun i => ς * x i ^ (k + 2)) 1) (i : ι) : x i = 1 := by
  have z : HasSum (fun i => ς * (x i ^ k * (x i - 1) ^ 2)) 0 := by
    have := (h3.sub (h2.mul_left 2)).add h1
    convert this using 1
    · funext i; ring
    · norm_num
  have nn : ∀ i, 0 ≤ ς * (x i ^ k * (x i - 1) ^ 2) := fun i =>
    mul_nonneg hς.le (mul_nonneg (pow_pos (hx i) k).le (sq_nonneg _))
  have a := congrFun ((hasSum_zero_iff_of_nonneg nn).mp z) i
  have b := (mul_eq_zero.mp a).resolve_left hς.ne'
  have c := (mul_eq_zero.mp b).resolve_left (pow_pos (hx i) k).ne'
  exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp c)

#print axioms infinite_single_scale
end QOU.MassTheory.BorelVariableLoopModes
