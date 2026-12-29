import BraidKnotOctonion.Topology.PL.AlexanderTrack
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Linarith

/-!
# QOU.Core.PLScalingPieces — half-space pieces, recession cones and the scaling family

**Algebraic part, moved out of `QOU.Transcendental.BraidKnotOctonion.PLScaling`** and its chain
module `PLScaling.Definitions` (per-theorem transcendental strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace
(`QOU.MathlibExt.PL`).

* `piece φ r j = {φ j i ≤ r j i}` and its recession cone `rcone φ j = {φ j i ≤ 0}`, for linear
  forms `φ j i : E →ₗ[R] R` on a module over a linearly ordered commutative ring `R` (they were
  stated for a real normed space): `add_smul_mem_piece`, `smul_mem_rcone`.
* the scaling family `scalFun f G s x = s • f (s⁻¹ • x)` (and `G x` at `s = 0`) on a real vector
  space (it was stated for a real normed space): `scalFun_zero`, `scalFun_one`, `scalFun_of_ne`.
* `clamp01_zero`: the clamp of `ℝ` onto `[0, 1]` fixes `0`.

The cone map at infinity, its agreement on overlapping cones (a Lipschitz estimate) and the
piecewise-linearity of the scaling track are the archimedean statements and stay in the
transcendental modules.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

section pres

variable {R E : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  [AddCommGroup E] [Module R E]
  {ι : Type} {κ : ι → Type} (φ : (j : ι) → κ j → E →ₗ[R] R) (r : (j : ι) → κ j → R)

/-- The piece `{φ j i ≤ r j i}`. -/
def piece (j : ι) : Set E := {x | ∀ i, φ j i x ≤ r j i}

/-- Its recession cone `{φ j i ≤ 0}`. -/
def rcone (j : ι) : Set E := {x | ∀ i, φ j i x ≤ 0}

variable {φ r}

lemma add_smul_mem_piece {j : ι} {y x : E} (hy : y ∈ piece φ r j) (hx : x ∈ rcone φ j)
    {s : R} (hs : 0 ≤ s) : y + s • x ∈ piece φ r j := fun i => by
  have := mul_nonpos_of_nonneg_of_nonpos hs (hx i)
  simp only [map_add, map_smul, smul_eq_mul]
  linarith [hy i]

lemma smul_mem_rcone {j : ι} {x : E} (hx : x ∈ rcone φ j) {s : R} (hs : 0 ≤ s) :
    s • x ∈ rcone φ j := fun i => by
  simp only [map_smul, smul_eq_mul]
  exact mul_nonpos_of_nonneg_of_nonpos hs (hx i)

end pres

section scal

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- The scaling family: `G x` at `s = 0`, else `s • f (s⁻¹ • x)`. -/
noncomputable def scalFun (f G : E → E) (s : ℝ) (x : E) : E :=
  if s = 0 then G x else s • f (s⁻¹ • x)

lemma scalFun_zero (f G : E → E) (x : E) : scalFun f G 0 x = G x := by simp [scalFun]

lemma scalFun_of_ne (f G : E → E) {s : ℝ} (hs : s ≠ 0) (x : E) :
    scalFun f G s x = s • f (s⁻¹ • x) := by simp [scalFun, hs]

lemma scalFun_one (f G : E → E) (x : E) : scalFun f G 1 x = f x := by simp [scalFun]

end scal

lemma clamp01_zero : (clamp01 0 : ℝ) = 0 := clamp01_of_nonpos le_rfl

end QOU.MathlibExt.PL
