import QOU.Transcendental.QCalculus.PhiBProdProductConvergence.TendstoLocallyUniformlyOnProdOneAddExp

/-!
# `PhiBProdProductConvergence`, step 2 of 7: `tendstoLocallyUniformlyOn_numFactor`

Split from `QOU.Transcendental.QCalculus.PhiBProdProductConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdProductConvergence.lean`.

Archimedean step: T2 tendstoLocallyUniformlyOn_numFactor
-/

open Set Filter Topology Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdProductConvergence

/-- **Numerator partial products converge locally uniformly** (branch `Im b² > 0`). -/
theorem tendstoLocallyUniformlyOn_numFactor (b : ℂ) (hβ : 0 < (b ^ 2).im) :
    TendstoLocallyUniformlyOn
      (fun n z => ∏ k ∈ Finset.range n, numFactor b z k)
      (fun z => ∏' k, numFactor b z k) atTop univ := by
  have hE : Continuous fun z : ℂ =>
      (Real.pi : ℂ) * I * b ^ 2 + (2 * (Real.pi : ℂ) * b) * z :=
    continuous_const.add (continuous_const.mul continuous_id)
  have hc : (2 * (Real.pi : ℂ) * I * b ^ 2).re < 0 := by
    have h : (2 * (Real.pi : ℂ) * I * b ^ 2).re = -(2 * Real.pi * (b ^ 2).im) := by
      simp [Complex.mul_re, Complex.mul_im]
    rw [h]; have : (0 : ℝ) < 2 * Real.pi * (b ^ 2).im := by positivity
    linarith
  have key := tendstoLocallyUniformlyOn_prod_one_add_exp hE hc
  have hfeq : ∀ (z : ℂ) (k : ℕ),
      1 + Complex.exp (((Real.pi : ℂ) * I * b ^ 2 + (2 * (Real.pi : ℂ) * b) * z)
        + (k : ℂ) * (2 * (Real.pi : ℂ) * I * b ^ 2)) = numFactor b z k := by
    intro z k
    unfold numFactor
    rw [show ((Real.pi : ℂ) * I * b ^ 2 + (2 * (Real.pi : ℂ) * b) * z)
          + (k : ℂ) * (2 * (Real.pi : ℂ) * I * b ^ 2)
        = (Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * b * z from by
      ring]
  have hseq : (fun (n : ℕ) (z : ℂ) => ∏ k ∈ Finset.range n,
        (1 + Complex.exp (((Real.pi : ℂ) * I * b ^ 2 + (2 * (Real.pi : ℂ) * b) * z)
          + (k : ℂ) * (2 * (Real.pi : ℂ) * I * b ^ 2))))
      = fun n z => ∏ k ∈ Finset.range n, numFactor b z k := by
    funext n z; exact Finset.prod_congr rfl (fun k _ => hfeq z k)
  have hlim : (fun z : ℂ => ∏' k : ℕ,
        (1 + Complex.exp (((Real.pi : ℂ) * I * b ^ 2 + (2 * (Real.pi : ℂ) * b) * z)
          + (k : ℂ) * (2 * (Real.pi : ℂ) * I * b ^ 2))))
      = fun z => ∏' k, numFactor b z k := by
    funext z; exact tprod_congr (fun k => hfeq z k)
  rw [hseq, hlim] at key
  exact key

end QOU.QBeta.PhiBProdProductConvergence
