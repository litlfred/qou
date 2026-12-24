import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47IteratedDerivPowEq

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 2 of 38: `Taylor47.diffAt_iterDeriv`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.diffAt_iterDeriv
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

-- helper 2: differentiability of iterated derivative (proved green earlier)
lemma Taylor47.diffAt_iterDeriv {f : ℝ → ℝ} {x : ℝ} {k : ℕ}
    (hf : ContDiffAt ℝ (k + 1 : ℕ) f x) :
    DifferentiableAt ℝ (iteratedDeriv k f) x := by
  obtain ⟨u, hu, hfu⟩ := hf.contDiffOn (m := (k + 1 : ℕ)) le_rfl (by simp)
  have hxu : x ∈ interior u := mem_interior_iff_mem_nhds.mpr hu
  have hopen : IsOpen (interior u) := isOpen_interior
  have hfv : ContDiffOn ℝ (k + 1 : ℕ) f (interior u) := hfu.mono interior_subset
  have hdiff : DifferentiableOn ℝ (iteratedDerivWithin k f (interior u)) (interior u) :=
    hfv.differentiableOn_iteratedDerivWithin (by exact_mod_cast Nat.lt_succ_self k)
      hopen.uniqueDiffOn
  have hda : DifferentiableAt ℝ (iteratedDerivWithin k f (interior u)) x :=
    (hdiff x hxu).differentiableAt (hopen.mem_nhds hxu)
  refine hda.congr_of_eventuallyEq ?_
  filter_upwards [hopen.mem_nhds hxu] with y hy
  exact (iteratedDerivWithin_of_isOpen hopen hy).symm
end QBetaTaylorOrders47
end QOU.BraidKnot
