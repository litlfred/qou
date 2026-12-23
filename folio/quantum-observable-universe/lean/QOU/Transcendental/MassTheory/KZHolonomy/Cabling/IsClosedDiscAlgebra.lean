import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Topology.ContinuousMap.Compact
import MathlibExt.KZHolonomy.ExtendZero

/-!
# The disc algebra with values in a Banach algebra

The functions continuous on the closed disc and holomorphic inside it, with values in `A`, form a
subalgebra of the continuous functions (`discAlgebra`). It is closed, by the theorem on locally uniform
limits of holomorphic functions, hence a Banach algebra.

Archimedean step: T3 `isClosed_discAlgebra`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric KZHolonomy.General

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

variable (A) in
/-- **The disc algebra with values in `A`**: continuous on the closed disc, holomorphic inside. -/
noncomputable def discAlgebra (r : ℝ) : Subalgebra ℂ C(closedBall (0 : ℂ) r, A) where
  carrier := {f | DifferentiableOn ℂ (extendZero f) (ball 0 r)}
  mul_mem' {f g} hf hg := (hf.mul hg).congr fun z hz => by
    simp only [Pi.mul_apply, extendZero_apply _ (ball_subset_closedBall hz), ContinuousMap.mul_apply]
  add_mem' {f g} hf hg := (hf.add hg).congr fun z hz => by
    simp only [Pi.add_apply, extendZero_apply _ (ball_subset_closedBall hz), ContinuousMap.add_apply]
  algebraMap_mem' c := (differentiableOn_const (algebraMap ℂ A c)).congr fun z hz =>
    extendZero_apply _ (ball_subset_closedBall hz)

/-- **The disc algebra is closed** in the continuous functions. -/
theorem isClosed_discAlgebra [CompleteSpace A] (r : ℝ) :
    IsClosed (discAlgebra A r : Set C(closedBall (0 : ℂ) r, A)) := by
  refine IsSeqClosed.isClosed fun u f hu huf => ?_
  have h1 := ContinuousMap.tendsto_iff_tendstoUniformly.1 huf
  have h2 : TendstoUniformlyOn (fun n => extendZero (u n)) (extendZero f) atTop (ball 0 r) := by
    intro s hs
    filter_upwards [h1 s hs] with n hn z hz
    rw [extendZero_apply _ (ball_subset_closedBall hz), extendZero_apply _ (ball_subset_closedBall hz)]
    exact hn _
  exact h2.tendstoLocallyUniformlyOn.differentiableOn (Eventually.of_forall hu) isOpen_ball

end KZHolonomy.Cabling
