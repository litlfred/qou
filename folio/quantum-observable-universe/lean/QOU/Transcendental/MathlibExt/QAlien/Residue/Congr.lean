import QOU.Transcendental.MathlibExt.QAlien.Residue.Unique

/-!
# Residues of meromorphic functions: `congr`

A step of `Residue`.

Archimedean step: T1 congr
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology Metric Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F]

namespace HasResidue

variable {f g : ℂ → E} {c : ℂ} {R R' : E}

/-- The residue depends only on the values near `c`, without `c`. -/
theorem congr (h : HasResidue f c R) (hfg : ∀ᶠ z in 𝓝[≠] c, f z = g z) : HasResidue g c R := by
  obtain ⟨ε, hε, h1⟩ := Metric.eventually_nhds_iff_ball.1 (eventually_nhdsWithin_iff.1 hfg)
  filter_upwards [h, Ioo_mem_nhdsGT hε] with r hr hrε
  rw [← hr]
  congr 1
  refine circleIntegral.integral_congr hrε.1.le fun z hz => (h1 z ?_ ?_).symm
  · rw [mem_ball, mem_sphere.1 hz]; exact hrε.2
  · rintro rfl
    rw [mem_sphere, dist_self] at hz
    exact hrε.1.ne hz

end HasResidue

end MathlibExt.QAlien
