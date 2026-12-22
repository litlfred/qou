import QOU.Transcendental.MathlibExt.ArgumentPrinciple.ArgumentPrinciple
import QOU.Transcendental.MathlibExt.ArgumentPrinciple

/-!
# `ArgumentPrinciple`, step 9 of 9: `entire_zero_count`

Split from `QOU.Transcendental.MathlibExt.ArgumentPrinciple` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 entire_zero_count
-/

open Filter Topology Complex

namespace ArgumentPrinciple

/-- **Zero count of an entire function (canonical-product application).** For `f`
entire (`Differentiable ℂ f`) — in particular a Hadamard canonical product (PI-1) —
there are no poles, so `divisor ≥ 0` and the argument principle counts *zeros*:
`(2πi)⁻¹ ∮_{C(c,R)} f'/f = zeroCount = #zeros in B(c,R)` with multiplicity.

This is the PI-3 payload for the pentagon program: it makes the number of zeros of
the canonical minimal Faddeev product `phiBProd` inside a disc an explicit contour
integral, the tool that pins `phiBProd` among its elliptic multiples.

**PROVED fully sorry-free** — a specialization of
`argument_principle` to the entire (pole-free) case. `f` entire ⇒ analytic
everywhere (so the `hfU` hypothesis is free) and `meromorphicOrderAt f w ≥ 0` at
every `w` (`AnalyticAt.meromorphicOrderAt_nonneg`), hence `divisor f ≥ 0` on `S`, so
`Σ_{w∈S} divisor w = zeroCount`. `hfne` (no zeros off `S`) is passed through — it is
the precise "`S` enumerates all zeros in the disc" hypothesis. -/
theorem entire_zero_count {f : ℂ → ℂ} {c : ℂ} {R : ℝ} (hR : 0 < R)
    (hf : Differentiable ℂ f)
    (S : Finset ℂ)
    (hfne : ∀ z ∈ Metric.closedBall c R, z ∉ S → f z ≠ 0)
    (hS : (S : Set ℂ) =
      {z | z ∈ Metric.ball c R ∧
        (MeromorphicOn.divisor f (Metric.closedBall c R)) z ≠ 0}) :
    (2 * (Real.pi : ℂ) * Complex.I)⁻¹ * (∮ z in C(c, R), logDeriv f z)
      = (zeroCount (fun z => (MeromorphicOn.divisor f (Metric.closedBall c R)) z) S : ℂ) := by
  have hAuniv : AnalyticOnNhd ℂ f Set.univ := hf.differentiableOn.analyticOnNhd isOpen_univ
  have hMero : MeromorphicOn f (Metric.closedBall c R) :=
    (hAuniv.mono (Set.subset_univ _)).meromorphicOn
  have hfU : AnalyticOnNhd ℂ f (Metric.closedBall c R \ (S : Set ℂ)) :=
    hAuniv.mono (Set.subset_univ _)
  have key := argument_principle hR hMero S hfU hfne hS
  -- Entire ⇒ no poles ⇒ divisor ≥ 0 on `S`, so `Σ divisor = zeroCount`.
  have hnn : ∀ w ∈ S, 0 ≤ (MeromorphicOn.divisor f (Metric.closedBall c R)) w := by
    intro w hw
    have hwcb : w ∈ Metric.closedBall c R := by
      have hmem : w ∈ {z | z ∈ Metric.ball c R ∧
          (MeromorphicOn.divisor f (Metric.closedBall c R)) z ≠ 0} := hS ▸ Finset.mem_coe.mpr hw
      exact Metric.ball_subset_closedBall hmem.1
    rw [hMero.divisor_apply hwcb]
    exact WithTop.untop₀_nonneg.mpr ((hAuniv w (Set.mem_univ w)).meromorphicOrderAt_nonneg)
  have hZ : (∑ w ∈ S, (MeromorphicOn.divisor f (Metric.closedBall c R)) w)
      = ((zeroCount (fun z => (MeromorphicOn.divisor f (Metric.closedBall c R)) z) S : ℕ) : ℤ) := by
    rw [zeroCount, Nat.cast_sum]
    exact (Finset.sum_congr rfl (fun w hw => (Int.toNat_of_nonneg (hnn w hw)).symm))
  rw [key, hZ, Int.cast_natCast]

end ArgumentPrinciple
