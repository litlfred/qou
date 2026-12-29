import QOU.Transcendental.QCalculus.HadamardQuotient.ApplyZeroSeq
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 10 of 14: `hadamardQuotient_local`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadamardQuotient_local
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Quotient
open ExponentOfConvergence (zeroDivisor)
variable {f : ℂ → ℂ}

/-- **Local structure at a point.** Under the hypotheses, at every `u` the product
`P = zeroProduct p f` has a zero of exactly the order of `f`, and the Hadamard quotient is
analytic and nonzero at `u` with `f u = q u · P u`. -/
theorem hadamardQuotient_local (hf : Differentiable ℂ f) (hf0 : f 0 ≠ 0) (p : ℕ) {σ : ℝ}
    (hσ0 : 0 < σ) (hσp : σ ≤ (p : ℝ) + 1)
    (hs : Summable fun u : ℂ => (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ)) (u : ℂ) :
    AnalyticAt ℂ (hadamardQuotient p f) u ∧ hadamardQuotient p f u ≠ 0 ∧
      f u = hadamardQuotient p f u * zeroProduct p f u := by
  set q := hadamardQuotient p f with hqdef
  set P := zeroProduct p f with hPdef
  have ha := zeroSeq_ne_zero hf hf0
  have hsa := summable_zeroSeq_rpow hf hs
  have hPd : Differentiable ℂ P := differentiable_canonicalProduct p ha hσ0 hσp hsa
  -- local form of `P`
  obtain ⟨h, hh, hhu, hPh⟩ := exists_local_factor p ha hσ0 hσp hsa u (fiber f u)
    (fun i => mem_fiber.symm)
  rw [card_fiber] at hPh
  have hPh' : ∀ z, P z = (z - u) ^ (zeroDivisor f u).toNat * h z := hPh
  -- local form of `f`
  obtain ⟨g, hg, hgu, hfg⟩ :=
    (hf.analyticAt u).analyticOrderAt_eq_natCast.mp (analyticOrderAt_eq_toNat hf hf0 u)
  set r : ℂ → ℂ := fun z => g z / h z with hr
  have hra : AnalyticAt ℂ r u := hg.div hh hhu
  have hru : r u ≠ 0 := div_ne_zero hgu hhu
  have hmero : MeromorphicOn (fun z => f z / P z) univ := fun z _ =>
    (hf.analyticAt z).meromorphicAt.fun_div (hPd.analyticAt z).meromorphicAt
  -- `f / P = r` on a punctured neighbourhood of `u`
  have hhne : ∀ᶠ z in 𝓝 u, h z ≠ 0 := hh.continuousAt.eventually_ne hhu
  have hfPr : (fun z => f z / P z) =ᶠ[𝓝[≠] u] r := by
    filter_upwards [nhdsWithin_le_nhds hfg, nhdsWithin_le_nhds hhne, self_mem_nhdsWithin]
      with z hz hhz hzu
    have hzu' : (z - u) ^ (zeroDivisor f u).toNat ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr hzu)
    simp only [hr, hPh' z, hz, smul_eq_mul]
    field_simp
  have hqf : q =ᶠ[𝓝[≠] u] (fun z => f z / P z) :=
    hmero.toMeromorphicNFOn_eq_self_on_nhdsNE (mem_univ u)
  have hqNF : MeromorphicNFAt q u := meromorphicNFOn_toMeromorphicNFOn _ _ (mem_univ u)
  have hqr : q =ᶠ[𝓝 u] r :=
    (hqNF.eventuallyEq_nhdsNE_iff_eventuallyEq_nhds hra.meromorphicNFAt).mp (hqf.trans hfPr)
  have hqu : q u = r u := hqr.eq_of_nhds
  refine ⟨hra.congr hqr.symm, hqu ▸ hru, ?_⟩
  rw [hqu, hPh' u, hfg.self_of_nhds, hr, smul_eq_mul]
  field_simp

end Quotient

end QOU.Mathlib.HadamardQuotient
