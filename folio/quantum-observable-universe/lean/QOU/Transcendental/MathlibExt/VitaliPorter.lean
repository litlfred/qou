import QOU.Transcendental.MathlibExt.VitaliPorter.TendstoOnBall

/-!
# MathlibExt.VitaliPorter — the Vitali–Porter convergence theorem

`tendsto_zero`: a locally bounded family of holomorphic functions on a connected open set `U`, along
any filter, tends to 0 on all of `U` as soon as it does at points accumulating in `U`.

At an accumulation point `c` the values tend to 0 by the Schwarz lemma (`tendsto_center`). The
difference quotients at `c` satisfy the same hypotheses, so `k` steps bound the family by
`(3|z − c|/R)^k M` up to an error tending to 0 (`eventually_le_pow`), which gives a disc about `c`.
Connectedness carries the convergence to `U`. No compactness (Montel) is used.

Archimedean step: T2 tendsto_zero

-- Ref: R. Remmert, *Classical Topics in Complex Function Theory*, GTM 172, Springer 1998, §7.3.
-/

set_option autoImplicit false

namespace MathlibExt.VitaliPorter

open Filter Topology Metric Set

variable {ι : Type*} {l : Filter ι}

/-- **Vitali–Porter**: a locally bounded family of holomorphic functions on a connected open set
that tends to 0 at points accumulating somewhere in it tends to 0 everywhere. -/
theorem tendsto_zero {F : ι → ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U) (hc : IsPreconnected U)
    (hd : ∀ᶠ i in l, DifferentiableOn ℂ (F i) U)
    (hb : ∀ w ∈ U, ∃ R > 0, ∃ M, ∀ᶠ i in l, ∀ z ∈ ball w R, ‖F i z‖ ≤ M)
    {c : ℂ} (hcU : c ∈ U) (h0 : ∃ᶠ h in 𝓝[≠] c, Tendsto (fun i => F i h) l (𝓝 0)) :
    ∀ z ∈ U, Tendsto (fun i => F i z) l (𝓝 0) := by
  have key : ∀ w ∈ U, (∃ᶠ h in 𝓝[≠] w, Tendsto (fun i => F i h) l (𝓝 0)) →
      ∀ᶠ z in 𝓝 w, Tendsto (fun i => F i z) l (𝓝 0) := by
    intro w hw h0
    obtain ⟨R, hR, M, hM⟩ := hb w hw
    obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.mp hU w hw
    have hs : 0 < min R r := lt_min hR hr
    refine eventually_of_mem (ball_mem_nhds w (by positivity : 0 < min R r / 3))
      (tendsto_on_ball (M := max M 1) hs (by positivity) ?_ ?_ h0)
    · exact hd.mono fun i h => h.mono ((ball_subset_ball (min_le_right _ _)).trans hrU)
    · exact hM.mono fun i h z hz =>
        (h z (ball_subset_ball (min_le_left _ _) hz)).trans (le_max_left _ _)
  let A : Set ℂ := {w | ∀ᶠ z in 𝓝 w, Tendsto (fun i => F i z) l (𝓝 0)}
  have hA : IsOpen A := isOpen_iff_mem_nhds.mpr fun w hw => eventually_eventually_nhds.mpr hw
  have hsub : U ⊆ A := by
    refine hc.subset_of_closure_inter_subset hA ⟨c, hcU, key c hcU h0⟩ ?_
    rintro w ⟨hwA, hwU⟩
    refine key w hwU ?_
    by_cases hw : w ∈ A
    · exact (eventually_nhdsWithin_of_eventually_nhds hw).frequently
    · have h2 : ∃ᶠ z in 𝓝 w, z ∈ A := mem_closure_iff_frequently.mp hwA
      rw [frequently_nhdsWithin_iff]
      exact h2.mono fun z hz => ⟨hz.self_of_nhds, fun h => hw (h ▸ hz)⟩
  exact fun z hz => (hsub hz).self_of_nhds

end MathlibExt.VitaliPorter
