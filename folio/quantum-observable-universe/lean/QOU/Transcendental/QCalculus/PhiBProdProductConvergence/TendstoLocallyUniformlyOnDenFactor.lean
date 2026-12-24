import QOU.Transcendental.QCalculus.PhiBProdProductConvergence.TendstoLocallyUniformlyOnNumFactor

/-!
# `PhiBProdProductConvergence`, step 3 of 7: `tendstoLocallyUniformlyOn_denFactor`

Split from `QOU.Transcendental.QCalculus.PhiBProdProductConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdProductConvergence.lean`.

Archimedean step: T2 tendstoLocallyUniformlyOn_denFactor
-/

open Set Filter Topology Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdProductConvergence

/-- **Denominator partial products converge locally uniformly** (branch `Im b² > 0`). -/
theorem tendstoLocallyUniformlyOn_denFactor (b : ℂ) (hβ : 0 < (b ^ 2).im) :
    TendstoLocallyUniformlyOn
      (fun n z => ∏ k ∈ Finset.range n, denFactor b z k)
      (fun z => ∏' k, denFactor b z k) atTop univ := by
  have hE : Continuous fun z : ℂ =>
      -((Real.pi : ℂ) * I) / b ^ 2 + (2 * (Real.pi : ℂ) / b) * z :=
    continuous_const.add (continuous_const.mul continuous_id)
  have hc : (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re < 0 := by
    have h1 : (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re
        = -(2 * Real.pi * (b ^ 2).im) / Complex.normSq (b ^ 2) := by
      simp [Complex.div_re, Complex.mul_re, Complex.mul_im, neg_div]
    have hns : 0 < Complex.normSq (b ^ 2) :=
      Complex.normSq_pos.mpr (fun h => by simp [h] at hβ)
    rw [h1]; have : (0 : ℝ) < 2 * Real.pi * (b ^ 2).im := by positivity
    exact div_neg_of_neg_of_pos (by linarith) hns
  have key := tendstoLocallyUniformlyOn_prod_one_add_exp hE hc
  have hfeq : ∀ (z : ℂ) (k : ℕ),
      1 + Complex.exp ((-((Real.pi : ℂ) * I) / b ^ 2 + (2 * (Real.pi : ℂ) / b) * z)
        + (k : ℂ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2)) = denFactor b z k := by
    intro z k
    unfold denFactor
    rw [show (-((Real.pi : ℂ) * I) / b ^ 2 + (2 * (Real.pi : ℂ) / b) * z)
          + (k : ℂ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2)
        = -((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * z / b from by
      ring]
  have hseq : (fun (n : ℕ) (z : ℂ) => ∏ k ∈ Finset.range n,
        (1 + Complex.exp ((-((Real.pi : ℂ) * I) / b ^ 2 + (2 * (Real.pi : ℂ) / b) * z)
          + (k : ℂ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2))))
      = fun n z => ∏ k ∈ Finset.range n, denFactor b z k := by
    funext n z; exact Finset.prod_congr rfl (fun k _ => hfeq z k)
  have hlim : (fun z : ℂ => ∏' k : ℕ,
        (1 + Complex.exp ((-((Real.pi : ℂ) * I) / b ^ 2 + (2 * (Real.pi : ℂ) / b) * z)
          + (k : ℂ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2))))
      = fun z => ∏' k, denFactor b z k := by
    funext z; exact tprod_congr (fun k => hfeq z k)
  rw [hseq, hlim] at key
  exact key

/-! ## Input 1 closed on the branch: the two products are entire, and `phiBProd` is meromorphic -/

end QOU.QBeta.PhiBProdProductConvergence
