import QOU.Transcendental.HyperbolicVolume.Angled.VolumeMaximization

/-!
# Labels of the edges give a critical point of the volume

Labels of the edges of a triangulation give exponents of the shape parameters that add up to zero along every closed normal curve in the links of the
vertices (`Labels.holonomy_exponent` for a cyclic word, `FoldedLabels.holonomy_exponent` for a 2-bridge link). If the logarithms of the sines of the
angles have such exponents as differences, then the side lengths of the triangles in the links fit together, and the angle structure is a critical point
of the volume.

Archimedean step: T3 `isCritical_of_exponents`

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic structures, § 4.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.HyperbolicVolume.Angled

/-- **An angle structure is a critical point of the volume** if the differences of the logarithms of the sines add up to zero along every closed normal
curve. -/
theorem isCritical_of_exponents {N : ℕ} {G : Gluing N} (hG : G.WellFormed) {p : Fin N × Fin 3 → ℝ} (hp : IsAngled G Real.pi p) {E : Fin N × Fin 3 → ℝ}
    (hE : ∀ (γ : ℕ → Seg N) (n : ℕ), IsClosedCurve G γ n → holonomy E γ n = 0)
    (h : ∀ x, logSin p (x.1, x.2 + 1) - logSin p (x.1, x.2 + 2) = E x) : IsCritical G p := by
  rw [isCritical_iff hp]
  intro v hv
  obtain ⟨f, h1, h2⟩ := exists_scaling hG (logSin p) fun d hd b n hc => by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    obtain ⟨s, hs, hj⟩ := exists_curve hG hd hn hc
    have h3 := holonomy_eq hG hp hd hj
    have h4 : (holonomy (fun x => Complex.log (shape p x)) s n).re = 0 := by
      rw [← hE _ _ hs]
      simp only [holonomy, Complex.re_sum, ← h, log_shape hp]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp
    rw [h3] at h4
    simpa only [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero] using h4
  exact sum_mul_eq_zero hG h1 h2 hv

end QOU.Core.LayeredGluing
