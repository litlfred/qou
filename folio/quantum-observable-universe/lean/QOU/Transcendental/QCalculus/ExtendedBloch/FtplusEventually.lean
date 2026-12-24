import QOU.Transcendental.QCalculus.ExtendedBloch.LiftedFiveTerm

/-!
# The lifted five-term relation is the most general lift

If integers `pᵢ, qᵢ` are such that `Σ (−1)ⁱ R(xᵢ; pᵢ, qᵢ)` vanishes modulo `π²` for all
configurations over the upper half plane, then `(p, q)` lies in Neumann's subgroup `V`. The
sum is `πi/2` times an integer combination of `log x`, `log y`, `log(1−x)`, `log(1−y)`,
`log(1−y/x)`; since it takes discrete values its derivatives vanish, and evaluating them at
three points gives that all five integers are zero.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem ftplus_eventually {x y : ℂ} (h : FTplus x y) :
    ∀ᶠ e in 𝓝 (x, y), FTplus e.1 e.2 := by
  have h1 : ∀ᶠ e in 𝓝 (x, y), Good e.1 e.2 := isOpen_good.mem_nhds h.1
  have h2 : ∀ i, ∀ᶠ e : ℂ × ℂ in 𝓝 (x, y), 0 < (five e.1 e.2 i).im := fun i => by
    have hc : ContinuousAt (fun e : ℂ × ℂ => (five e.1 e.2 i).im) (x, y) :=
      continuous_im.continuousAt.comp (differentiableAt_five (e := (x, y)) h.1 i).continuousAt
    exact continuousAt_const.eventually_lt hc (h.2 i)
  filter_upwards [h1, eventually_all.mpr h2] with e he hi using ⟨he, hi⟩

end ExtendedBloch
