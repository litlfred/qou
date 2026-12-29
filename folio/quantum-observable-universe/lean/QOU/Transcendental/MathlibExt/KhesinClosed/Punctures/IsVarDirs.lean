import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.IsVarProd

/-!
# The winding number on a disc with finitely many punctures: `isVar_dirs`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 isVar_dirs
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- The product of the powers of the directions winds around a puncture as its own factor. -/
lemma isVar_dirs {Z : Finset ℂ} (m : ℂ → ℤ) (hZ : ∀ z ∈ Z, z ∈ Metric.ball (0 : ℂ) 1) {z : ℂ}
    (hz : z ∈ Z) : ∀ᶠ r : ℝ in 𝓝[>] 0,
      IsVar (fun s => ∏ z' ∈ Z, dir z' (ring z r s) ^ m z') 0 1 (m z * (2 * π)) := by
  have hs := exists_small (Z := Z.erase z) (hZ z hz) (Finset.notMem_erase z Z)
  filter_upwards [hs] with r hr'
  have h2 : ∀ z' ∈ Z, IsVar (fun s => dir z' (ring z r s) ^ m z') 0 1
      (if z' = z then m z * (2 * π) else 0) := fun z' hz' => by
    split_ifs with h
    · subst h
      exact (isVar_exp.congr fun s _ =>
        dir_add (z := z') hr'.1 (Circle.exp (2 * π * s))).zpow (m z')
    · refine (isVar_disc hr'.1.le (g := fun w => dir z' w ^ m z') ?_)
      refine ContinuousOn.zpow ((continuousOn_dir_right z').mono fun w hw h4 => ?_) _
      exact hr'.2.2 w hw (Finset.mem_erase.2 ⟨h4 ▸ h, h4 ▸ hz'⟩)
  have h5 := IsVar.prod Z h2
  rwa [Finset.sum_ite_eq' Z z, if_pos hz] at h5

end MathlibExt.KhesinClosed
