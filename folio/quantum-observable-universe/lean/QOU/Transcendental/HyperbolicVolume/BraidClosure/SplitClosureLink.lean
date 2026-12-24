import QOU.Transcendental.HyperbolicVolume.BraidClosure.IsUnknotOfDeltaEquiv

/-!
# Closures of braid words that are not hyperbolic: `split_closureLink`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.BraidClosure`.

Archimedean step: T3 `split_closureLink`
-/

set_option autoImplicit false

open Set Metric
open QOU.FluidDynamics QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.BraidKnot
open _root_.MathlibExt _root_.MathlibExt.SphereChart

namespace QOU.HyperbolicVolume

/-- **The closure of a braid word that misses a generator is split.** -/
theorem split_closureLink {n : ℕ} (w : BraidWord n) {j : Fin (n - 1)} (h : ∀ c ∈ w, c.gen ≠ j) :
    SplitSphere.Split (linkInSphere (closureLink w)) := by
  have hl : Continuous fun x : Fin 3 → ℝ => 4 * (closureLevel (w.length : ℝ) (x 0, x 1) - ((j.val : ℝ) + 3 / 2)) := by
    unfold closureLevel; fun_prop
  let s : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ) :=
    { toFun := fun x => ![x 0, x 1, sideHeight w.length j x]
      invFun := fun x => ![x 0, x 1, x 2 - 4 * (closureLevel (w.length : ℝ) (x 0, x 1) - ((j.val : ℝ) + 3 / 2))]
      left_inv := fun x => by funext i; fin_cases i <;> simp [sideHeight]
      right_inv := fun x => by funext i; fin_cases i <;> simp [sideHeight]
      continuous_toFun := by
        refine continuous_pi fun i => ?_
        fin_cases i
        · exact continuous_apply 0
        · exact continuous_apply 1
        · exact (continuous_apply 2).add hl
      continuous_invFun := by
        refine continuous_pi fun i => ?_
        fin_cases i
        · exact continuous_apply 0
        · exact continuous_apply 1
        · exact (continuous_apply 2).sub hl }
  obtain ⟨Φ, hΦ⟩ := exists_extension s
  have hi : ∀ x, inner ℝ (Φ (chart x) : WithLp 2 (ℂ × ℂ)) (WithLp.toLp 2 (0, 1)) =
      2 * sideHeight w.length j x / den (s x) := fun x => by
    rw [hΦ, WithLp.prod_inner_apply]
    simp [chart, Complex.inner, s]
  have hd := fun x => den_pos (s x)
  obtain ⟨⟨a, ha, ha'⟩, b, hb, hb'⟩ := exists_sideHeight w h
  refine ⟨Φ, WithLp.toLp 2 (0, 1), ?_, ⟨chart a, mem_image_of_mem _ ha, ?_⟩, chart b, mem_image_of_mem _ hb, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    rw [hi]
    exact div_ne_zero (mul_ne_zero two_ne_zero (sideHeight_ne_zero w h hx)) (hd x).ne'
  · rw [hi]; exact div_pos (by linarith) (hd a)
  · rw [hi]; exact div_neg_of_neg_of_pos (by linarith) (hd b)

end QOU.HyperbolicVolume
