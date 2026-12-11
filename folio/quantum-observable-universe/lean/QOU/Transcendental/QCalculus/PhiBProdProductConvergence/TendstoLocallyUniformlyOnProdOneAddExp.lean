import QOU.Transcendental.QCalculus.LocalUniformLimitEntire
import QOU.Transcendental.QCalculus.PhiBProdMeromorphic
import QOU.Transcendental.QCalculus.PhiBProd
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
/-!
# `PhiBProdProductConvergence`, step 1 of 7: `tendstoLocallyUniformlyOn_prod_one_add_exp`

Split from `QOU.Transcendental.QCalculus.PhiBProdProductConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdProductConvergence.lean`.

Archimedean step: T2 tendstoLocallyUniformlyOn_prod_one_add_exp
-/

open Set Filter Topology Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdProductConvergence

/-- **Local-uniform convergence of `∏(1 + exp(affine + k·c))` for `Re c < 0`.** The generic
engine: for any continuous `E : ℂ → ℂ` and constant `c` with `Re c < 0`, the `Finset.range`
partial products of `1 + exp(E z + k c)` converge locally uniformly on `ℂ` to the `tprod`.
On each compact `K` the factor norms are dominated by the summable geometric
`e^{M_K}·(e^{Re c})^k`; `hasProdLocallyUniformlyOn_of_forall_compact` glues the compacts. -/
theorem tendstoLocallyUniformlyOn_prod_one_add_exp
    {E : ℂ → ℂ} (hE : Continuous E) {c : ℂ} (hc : c.re < 0) :
    TendstoLocallyUniformlyOn
      (fun (n : ℕ) (z : ℂ) => ∏ k ∈ Finset.range n, (1 + Complex.exp (E z + (k : ℂ) * c)))
      (fun z : ℂ => ∏' k : ℕ, (1 + Complex.exp (E z + (k : ℂ) * c))) atTop univ := by
  have hHP : HasProdLocallyUniformlyOn
      (fun (k : ℕ) (z : ℂ) => 1 + Complex.exp (E z + (k : ℂ) * c))
      (fun z : ℂ => ∏' k : ℕ, (1 + Complex.exp (E z + (k : ℂ) * c))) (univ : Set ℂ) := by
    apply hasProdLocallyUniformlyOn_of_forall_compact isOpen_univ
    intro K _hKsub hK
    -- `M` bounds `Re (E z)` on the compact `K`.
    obtain ⟨M, hM⟩ := hK.bddAbove_image
      (f := fun z => (E z).re) (Complex.continuous_re.comp hE).continuousOn
    -- The dominating summable geometric.
    have hu : Summable (fun k : ℕ => Real.exp M * Real.exp c.re ^ k) :=
      (summable_geometric_of_lt_one (Real.exp_pos _).le
        (Real.exp_lt_one_iff.mpr hc)).mul_left _
    -- Continuity of each factor on `K`.
    have hcts : ∀ k : ℕ, ContinuousOn (fun z => Complex.exp (E z + (k : ℂ) * c)) K :=
      fun k => (Complex.continuous_exp.comp (hE.add continuous_const)).continuousOn
    -- The norm bound is the remaining `?_`; `ι = ℕ` is inherited from the goal.
    refine Summable.hasProdUniformlyOn_one_add hK hu ?_ hcts
    refine Filter.Eventually.of_forall (fun k z hz => ?_)
    rw [Complex.norm_exp]
    have hre : (E z + (k : ℂ) * c).re = (E z).re + (k : ℝ) * c.re := by
      simp [Complex.add_re, Complex.mul_re, Complex.natCast_re, Complex.natCast_im]
    rw [hre, Real.exp_add, Real.exp_nat_mul]
    exact mul_le_mul_of_nonneg_right
      (Real.exp_le_exp.mpr (hM (Set.mem_image_of_mem _ hz)))
      (pow_nonneg (Real.exp_pos _).le k)
  exact hHP.tendstoLocallyUniformlyOn_finsetRange

/-! ## Instantiation at the numerator / denominator factors -/

end QOU.QBeta.PhiBProdProductConvergence
