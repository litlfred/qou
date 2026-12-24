/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.FredholmMinor
import QOU.Core.CutLimit

/-!
# The Fredholm determinant is the limit of its finite sections

Let `b` be a Hilbert basis and `T` a bounded operator with `∑ⱼ ‖T bⱼ‖` finite. For an increasing
sequence of finite index sets `Fₙ` that exhausts the index type, the finite sections
`∑_{S ⊆ Fₙ} fredholmMinor b T S` converge to `fredholmDet b T`, as a located cut
(`fredholmDet_sections_convergesTo`, in the sense of `QOU.Core.CutLimit.ConvergesTo`).

The Fredholm series converges absolutely (`summable_norm_fredholmMinor`), so its partial sums over
finite families of subsets tend to its sum. The families `{S : S ⊆ Fₙ}` eventually contain any
given finite family, because the finitely many indices it uses all lie in some `Fₙ`. So the
sections converge, and the ε–N statement gives the located cut. In a finite-dimensional section
the sum over `S ⊆ Fₙ` is `det (1 + Tₙ)` for the compression `Tₙ` of `T`
(`Module.Basis.det_one_add_eq_sum_minor`).

Archimedean step: T3 fredholmDet_sections_convergesTo

No `sorry`, no axiom, no empirical input.
-/

open Filter Topology

namespace MathlibExt

variable {𝕜 E ι : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [DecidableEq ι]

theorem fredholmDet_sections_convergesTo (b : HilbertBasis ι 𝕜 E) (T : E →L[𝕜] E)
    (hT : Summable fun j => ‖T (b j)‖) (F : ℕ → Finset ι) (hmono : Monotone F)
    (hex : ∀ i, ∃ n, i ∈ F n) :
    QOU.Core.CutLimit.ConvergesTo
      (fun n => ‖(∑ S ∈ (F n).powerset, fredholmMinor b T S) - fredholmDet b T‖) 0 := by
  have hs : Summable fun S : Finset ι => fredholmMinor b T S :=
    (summable_norm_fredholmMinor b T hT).1.of_norm
  -- every finite set of indices lies in some section
  have hU : ∀ U : Finset ι, ∃ N, U ⊆ F N := by
    intro U
    induction U using Finset.induction_on with
    | empty => exact ⟨0, Finset.empty_subset _⟩
    | insert i U _ ih =>
      obtain ⟨N, hN⟩ := ih
      obtain ⟨m, hm⟩ := hex i
      refine ⟨max N m, Finset.insert_subset (hmono (le_max_right N m) hm)
        (hN.trans (hmono (le_max_left N m)))⟩
  have hP : Tendsto (fun n => (F n).powerset) atTop atTop := by
    refine tendsto_atTop_atTop.mpr fun 𝒮 => ?_
    obtain ⟨N, hN⟩ := hU (𝒮.biUnion id)
    refine ⟨N, fun n hn S hS => Finset.mem_powerset.mpr ?_⟩
    exact (Finset.subset_biUnion_of_mem id hS).trans (hN.trans (hmono hn))
  have hlim : Tendsto (fun n => ∑ S ∈ (F n).powerset, fredholmMinor b T S) atTop
      (𝓝 (fredholmDet b T)) := hs.hasSum.comp hP
  have hz := tendsto_iff_norm_sub_tendsto_zero.mp hlim
  refine QOU.Core.CutLimit.convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hz ε hε
  refine ⟨N, fun n hn => ?_⟩
  have := hN n hn
  rwa [Real.dist_eq] at this

end MathlibExt
