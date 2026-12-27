import QOU.Core.LayeredGluing.Shapes
import QOU.Transcendental.HyperbolicVolume.Angled.VolumeMaximization

/-!
# Labels of the edges give a critical point of the volume

If the sines of the angles of a layered triangulation come from positive labels of the edges, then the side lengths of the triangles in the
links of the vertices fit together, and the angle structure is a critical point of the volume.

Archimedean step: T3 `isCritical_of_labels`

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic structures, § 4.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.HyperbolicVolume.Angled

/-- **An angle structure with labels is a critical point of the volume.** The labels are the logarithms of the lengths of the edges. -/
theorem isCritical_of_labels {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {p : Fin (m * 2) × Fin 3 → ℝ}
    (hp : IsAngled (layered σ w) Real.pi p) (ℓ : Labels σ w ℝ)
    (h : ∀ x, logSin p (x.1, x.2 + 1) - logSin p (x.1, x.2 + 2) = ℓ.exponent 0 x) : IsCritical (layered σ w) p := by
  have hG := layered_wellFormed (σ := σ) (w := w)
  rw [isCritical_iff hp]
  intro v hv
  obtain ⟨f, h1, h2⟩ := exists_scaling hG (logSin p) fun d hd b N hc => by
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp
    obtain ⟨s, hs, hj⟩ := exists_curve hG hd hN hc
    have h3 := holonomy_eq hG hp hd hj
    have h4 : (holonomy (fun x => Complex.log (shape p x)) s N).re = 0 := by
      rw [← ℓ.holonomy_exponent (s := 0) (add_zero 0) hs]
      simp only [holonomy, Complex.re_sum, ← h, log_shape hp]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp
    rw [h3] at h4
    simpa only [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero] using h4
  exact sum_mul_eq_zero hG h1 h2 hv

end QOU.Core.LayeredGluing
