import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.IsVarDirs

/-!
# The winding number on a disc with finitely many punctures

Let `g` be a continuous map from the closed unit disc of `ℂ`, without finitely many inner points
`z`, to the circle, that winds `n z` times around `z`. Then `g` winds `∑ n z` times along the unit
circle (`isVar_punctured`). If all `n z` are zero, `g` can be changed near each puncture to a map
that is continuous there. In general, one divides by powers of the direction `(w - z)/|w - z|`.

Archimedean step: T2 isVar_punctured numbers on a punctured disc
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- **The winding number along the unit circle is the sum of the winding numbers around the
punctures.** -/
theorem isVar_punctured {Z : Finset ℂ} {g : ℂ → Circle} {n : ℂ → ℤ}
    (hg : ContinuousOn g (Metric.closedBall 0 1 \ (Z : Set ℂ)))
    (hZ : ∀ z ∈ Z, z ∈ Metric.ball (0 : ℂ) 1)
    (hn : ∀ z ∈ Z, ∀ᶠ r : ℝ in 𝓝[>] 0, IsVar (fun s => g (ring z r s)) 0 1 (n z * (2 * π))) :
    IsVar (fun s => g (ring 0 1 s)) 0 1 ((∑ z ∈ Z, n z : ℤ) * (2 * π)) := by
  have hP : ContinuousOn (fun w => ∏ z ∈ Z, dir z w ^ (-n z))
      (Metric.closedBall 0 1 \ (Z : Set ℂ)) := by
    refine continuousOn_finset_prod _ fun z hz => ContinuousOn.zpow ?_ _
    exact (continuousOn_dir_right z).mono fun w hw h => hw.2 (h ▸ hz)
  have h1 := isVar_zero Z (fun w => g w * ∏ z ∈ Z, dir z w ^ (-n z)) (hg.mul hP) hZ
    fun z hz => by
      filter_upwards [hn z hz, isVar_dirs (fun z => -n z) hZ hz] with r hr hr'
      have h5 := hr.mul hr'
      have h6 : (n z : ℝ) * (2 * π) + (-n z : ℤ) * (2 * π) = 0 := by push_cast; ring
      rwa [h6] at h5
  have h2 : IsVar (fun s => ∏ z ∈ Z, dir z (ring 0 1 s) ^ (-n z)) 0 1
      (∑ z ∈ Z, (-n z : ℤ) * (2 * π)) :=
    IsVar.prod Z fun z hz => (isVar_dir (mem_ball_zero_iff.1 (hZ z hz))).zpow (-n z)
  have h3 := (h1.mul h2.inv).congr (g := fun s => g (ring 0 1 s)) fun s _ => by
    beta_reduce; rw [mul_inv_cancel_right]
  convert h3 using 1
  rw [← Finset.sum_mul]
  push_cast
  rw [Finset.sum_neg_distrib]
  ring

end MathlibExt.KhesinClosed
