/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import MathlibExt.GromovChains
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Data.NNReal.Basic
import Mathlib.Data.Real.Pointwise

/-!
# The Gromov ℓ¹ seminorm on real singular chains

Archimedean step: T3 abs_mul_gromovNorm_le

Gromov's simplicial volume [gromov1982] is the ℓ¹ seminorm of a fundamental class in real
singular homology: the infimum of `‖z + b‖₁` over boundaries `b`. The algebra it is
applied to (chains, the ℓ¹ norm, push-forwards, the transfer of a finite cover, and bounds
on representatives) is in `MathlibExt/GromovChains.lean`, over any ordered ring. This file
takes the infimum over the reals, once:

* the topological simplices are contractible and locally path-connected (as convex subsets
  of `ℝⁿ⁺¹`, through Mathlib's `stdSimplex`), so the transfer applies;
* `GromovNorm.gromovNorm X n z` is the infimum of `l1 (z + b)` over boundaries `b`;
* `GromovNorm.abs_mul_gromovNorm_le`, the one archimedean statement: if for every
  representative `z + b` there is a representative `a • w + b'` with
  `l1 (a • w + b') ≤ c · l1 (z + b)`, then `|a| ‖w‖ ≤ c ‖z‖`; and `‖w‖ ≥ 0`.

The consequences, one per module under `GromovSeminorm/`: functoriality (`PushLe`),
vanishing under a self-map of degree `|d| > 1` (`SelfMap`), multiplicativity under the
transfer of a finite cover (`Transfer`), and vanishing for self-covers (`SelfCover`).
`GromovSeminorm/Located` presents the seminorm as a located Lawvere cut, from probes that
are bounds on representatives, with no real number in their definition.
-/

open CategoryTheory NNReal

noncomputable section

namespace GromovNorm

/-- The topological simplex is homeomorphic to Mathlib's convex `stdSimplex ℝ`. -/
def toTopObjHomeo (x : SimplexCategory) : x.toTopObj ≃ₜ stdSimplex ℝ (Fin (x.len + 1)) where
  toFun f := ⟨fun i => (f i : ℝ), fun i => (f i).2, by
    simp only []; rw [← NNReal.coe_sum, show ∑ i, f i = 1 from f.2, NNReal.coe_one]⟩
  invFun g := ⟨fun i => ⟨g.1 i, g.2.1 i⟩, NNReal.eq (by rw [NNReal.coe_sum]; simpa using g.2.2)⟩
  left_inv f := by ext; rfl
  right_inv g := by ext; rfl
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
    exact NNReal.continuous_coe.comp ((continuous_apply i).comp continuous_subtype_val)
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
    exact (continuous_apply i).comp continuous_subtype_val |>.subtype_mk _

instance (x : SimplexCategory) : ContractibleSpace x.toTopObj :=
  (toTopObjHomeo x).contractibleSpace_iff.mpr
    ((convex_stdSimplex ℝ _).contractibleSpace ⟨_, single_mem_stdSimplex ℝ 0⟩)

instance (x : SimplexCategory) : LocallyPathConnectedSpace x.toTopObj :=
  haveI : LocallyPathConnectedSpace (stdSimplex ℝ (Fin (x.len + 1))) :=
    (convex_stdSimplex ℝ (Fin (x.len + 1))).locPathConnectedSpace
  (toTopObjHomeo x).isOpenEmbedding.locPathConnectedSpace

example (x : SimplexCategory) : SimplyConnectedSpace x.toTopObj := inferInstance

/-- **The Gromov (ℓ¹) seminorm** of a real singular `n`-chain: the infimum of the ℓ¹ norm
over the chains that differ from it by a boundary. It depends only on the homology class;
for the fundamental class of a closed oriented manifold it is the simplicial volume. -/
def gromovNorm (X : TopCat.{0}) (n : ℕ) (z : Chain ℝ X n) : ℝ :=
  ⨅ b : boundaries ℝ X n, l1 (z + (b : Chain ℝ X n))

/-- **Comparison of seminorms from a bound on representatives.** Let `a ≠ 0` and `c ≥ 0`. If
every representative `z + b` of the class of `z` has a representative `a • w + b'` of the
class of `a • w` with `l1 (a • w + b') ≤ c · l1 (z + b)`, then `|a| ‖w‖ ≤ c ‖z‖`. Also
`‖w‖ ≥ 0`. -/
theorem abs_mul_gromovNorm_le {X Y : TopCat.{0}} {n m : ℕ} (w : Chain ℝ Y m) (z : Chain ℝ X n)
    {a c : ℝ} (ha : a ≠ 0) (hc : 0 ≤ c)
    (h : ∀ b ∈ boundaries ℝ X n, ∃ b' ∈ boundaries ℝ Y m, l1 (a • w + b') ≤ c * l1 (z + b)) :
    0 ≤ gromovNorm Y m w ∧ |a| * gromovNorm Y m w ≤ c * gromovNorm X n z := by
  have hbdd : BddBelow (Set.range fun b : boundaries ℝ Y m => l1 (w + (b : Chain ℝ Y m))) :=
    ⟨0, by rintro _ ⟨b, rfl⟩; exact l1_nonneg _⟩
  have hnn : 0 ≤ gromovNorm Y m w := le_ciInf fun b => l1_nonneg _
  refine ⟨hnn, ?_⟩
  have key : ∀ b : boundaries ℝ X n, |a| * gromovNorm Y m w ≤ c * l1 (z + (b : Chain ℝ X n)) := by
    intro b
    obtain ⟨b', hb', hle⟩ := h b b.2
    have hmem : a⁻¹ • b' ∈ boundaries ℝ Y m := Submodule.smul_mem _ _ hb'
    have h1 : gromovNorm Y m w ≤ l1 (w + a⁻¹ • b') := ciInf_le hbdd ⟨_, hmem⟩
    have h2 : a • w + b' = a • (w + a⁻¹ • b') := by
      rw [smul_add, smul_smul, mul_inv_cancel₀ ha, one_smul]
    rw [h2, l1_smul] at hle
    exact (mul_le_mul_of_nonneg_left h1 (abs_nonneg a)).trans hle
  unfold gromovNorm
  rw [Real.mul_iInf_of_nonneg hc]
  exact le_ciInf key

end GromovNorm
