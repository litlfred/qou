import QOU.Transcendental.MathlibExt.PoincareLemma.ContinuousRay

/-!
# The Poincaré lemma on an open star-shaped set, step 6 of 18: `contDiffOn_coneIntegrand`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.contDiffOn_coneIntegrand`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- The integrand of the cone operator. -/
noncomputable def coneIntegrand (p : E) (η : E → E [⋀^Fin (n + 1)]→L[ℝ] F) (z : E × ℝ) :
    E [⋀^Fin n]→L[ℝ] F :=
  z.2 ^ n • (η (ray p z)).curryLeft (z.1 - p)

/-- The cone operator on forms of degree `n + 1`. -/
noncomputable def cone (p : E) (η : E → E [⋀^Fin (n + 1)]→L[ℝ] F) (x : E) :
    E [⋀^Fin n]→L[ℝ] F :=
  ∫ t in (0 : ℝ)..1, coneIntegrand p η (x, t)

variable {U : Set E} {p : E}

theorem contDiffOn_coneIntegrand {m : WithTop ℕ∞} {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F}
    (hη : ContDiffOn ℝ m η U) : ContDiffOn ℝ m (coneIntegrand p η) (ray p ⁻¹' U) := by
  have h : ContDiffOn ℝ m (fun z => η (ray p z)) (ray p ⁻¹' U) :=
    hη.comp (ContDiff.add (𝕜 := ℝ) contDiff_const (ContDiff.smul (𝕜 := ℝ) (𝕜' := ℝ) contDiff_snd
      (ContDiff.sub (𝕜 := ℝ) contDiff_fst contDiff_const))).contDiffOn fun _ h => h
  have h₂ : ContDiff ℝ m (fun z : E × ℝ => z.1 - p) := ContDiff.sub contDiff_fst contDiff_const
  have h₃ : ContDiff ℝ m (fun z : E × ℝ => z.2 ^ n) := ContDiff.pow contDiff_snd n
  exact h₃.contDiffOn.smul (contDiffOn_curryLeft h h₂.contDiffOn)

end MathlibExt.Poincare
