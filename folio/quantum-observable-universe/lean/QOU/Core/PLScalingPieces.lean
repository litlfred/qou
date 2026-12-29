import BraidKnotOctonion.Topology.PL.AlexanderTrack

/-!
# QOU.Core.PLScalingPieces — the scaling family `s • f (s⁻¹ • x)`

**Algebraic part, moved out of `QOU.Transcendental.BraidKnotOctonion.PLScaling`** and its chain
module `PLScaling.Definitions` (per-theorem transcendental strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace
(`QOU.MathlibExt.PL`).

* the scaling family `scalFun f G s x = s • f (s⁻¹ • x)` (and `G x` at `s = 0`), for any action of
  the multiplicative monoid of `ℝ` on `E` (it was stated for a real normed space):
  `scalFun_zero`, `scalFun_one`, `scalFun_of_ne`;
* `clamp01_zero`: the clamp of `ℝ` onto `[0, 1]` fixes `0`.

The pieces, their recession cones, the cone map at infinity (a Lipschitz estimate) and the
piecewise-linearity of the scaling track stay in the transcendental modules.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

variable {E : Type*} [MulAction ℝ E]

/-- The scaling family: `G x` at `s = 0`, else `s • f (s⁻¹ • x)`. -/
noncomputable def scalFun (f G : E → E) (s : ℝ) (x : E) : E :=
  if s = 0 then G x else s • f (s⁻¹ • x)

lemma scalFun_zero (f G : E → E) (x : E) : scalFun f G 0 x = G x := by simp [scalFun]

lemma scalFun_of_ne (f G : E → E) {s : ℝ} (hs : s ≠ 0) (x : E) :
    scalFun f G s x = s • f (s⁻¹ • x) := by simp [scalFun, hs]

lemma scalFun_one (f G : E → E) (x : E) : scalFun f G 1 x = f x := by simp [scalFun]

lemma clamp01_zero : (clamp01 0 : ℝ) = 0 := clamp01_of_nonpos le_rfl

end QOU.MathlibExt.PL
