import Mathlib.Analysis.Real.Hyperreal

/-!
# The standard part of the value of a sequence at the index `ω`

The hyperreal `ofSeq f` has standard part `r` if and only if `f` tends to `r` along the
hyperfilter. Mathlib had this statement, `IsSt` and `InfinitePos` before Lean v4.35.

Archimedean step: T3 `Hyperreal.isSt_ofSeq_iff_tendsto`
-/

open Filter Topology

namespace Hyperreal

/-- `x` has standard part `r`. This was `Hyperreal.IsSt` in Mathlib before Lean v4.35. -/
def IsSt (x : ℝ*) (r : ℝ) : Prop :=
  ∀ δ : ℝ, 0 < δ → (r - δ : ℝ*) < x ∧ x < r + δ

/-- `x` exceeds every real number. This was `Hyperreal.InfinitePos` in Mathlib before Lean
v4.35. -/
def InfinitePos (x : ℝ*) : Prop :=
  ∀ r : ℝ, (r : ℝ*) < x

/-- The value of `f` at `ω` has standard part `r` iff `f` tends to `r` along the
hyperfilter. -/
theorem isSt_ofSeq_iff_tendsto {f : ℕ → ℝ} {r : ℝ} :
    IsSt (ofSeq f) r ↔ Tendsto f (hyperfilter ℕ) (𝓝 r) := by
  rw [(nhds_basis_Ioo_pos r).tendsto_right_iff]
  refine forall₂_congr fun δ _ => ?_
  exact ((ofSeq_lt_ofSeq (f := fun _ => r - δ)).and (ofSeq_lt_ofSeq (g := fun _ => r + δ))).trans
    eventually_and.symm

end Hyperreal
